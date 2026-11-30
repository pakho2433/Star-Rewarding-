CREATE TABLE public.spark_identities(id text PRIMARY KEY,profile jsonb NOT NULL);
CREATE TABLE public.spark_students(id text PRIMARY KEY REFERENCES public.spark_identities(id),zh text NOT NULL,en text NOT NULL,class text NOT NULL,no text NOT NULL,token text UNIQUE NOT NULL,color text NOT NULL,balance integer NOT NULL DEFAULT 0);
CREATE TABLE public.spark_gifts(id text PRIMARY KEY,profile jsonb NOT NULL,cost integer NOT NULL CHECK(cost>0),stock integer NOT NULL CHECK(stock>=0));
CREATE TABLE public.spark_reasons(id text PRIMARY KEY,category text NOT NULL,sign integer NOT NULL CHECK(sign IN (-1,1)));
CREATE TABLE public.spark_ledger(id text PRIMARY KEY,student_id text NOT NULL REFERENCES public.spark_students(id),delta integer NOT NULL CHECK(delta!=0),category text NOT NULL,reason text NOT NULL,note text NOT NULL DEFAULT '',actor text NOT NULL,created_at timestamptz NOT NULL DEFAULT now());
CREATE INDEX spark_ledger_student_time ON public.spark_ledger(student_id,created_at DESC);
CREATE TABLE public.spark_redemptions(id text PRIMARY KEY,student_id text NOT NULL REFERENCES public.spark_students(id),gift_id text NOT NULL REFERENCES public.spark_gifts(id),cost integer NOT NULL,slot text NOT NULL,status text NOT NULL DEFAULT 'reserved' CHECK(status IN ('reserved','cancelled','collected')),created_at timestamptz NOT NULL DEFAULT now(),updated_at timestamptz NOT NULL DEFAULT now());
CREATE INDEX spark_redemption_student ON public.spark_redemptions(student_id);
CREATE INDEX spark_redemption_gift ON public.spark_redemptions(gift_id);
CREATE INDEX spark_redemption_slot ON public.spark_redemptions(slot,status);
CREATE TABLE public.spark_sessions(id text PRIMARY KEY,identity text NOT NULL REFERENCES public.spark_identities(id),expires_at timestamptz NOT NULL);
ALTER TABLE public.spark_identities ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.spark_students ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.spark_gifts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.spark_reasons ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.spark_ledger ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.spark_redemptions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.spark_sessions ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.spark_identities,public.spark_students,public.spark_gifts,public.spark_reasons,public.spark_ledger,public.spark_redemptions,public.spark_sessions FROM anon,authenticated;
GRANT ALL ON public.spark_identities,public.spark_students,public.spark_gifts,public.spark_reasons,public.spark_ledger,public.spark_redemptions,public.spark_sessions TO service_role;

CREATE TABLE public.spark_classes(id text PRIMARY KEY,sort_order integer NOT NULL UNIQUE);
ALTER TABLE public.spark_classes ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.spark_classes FROM PUBLIC,anon,authenticated;
GRANT ALL ON public.spark_classes TO service_role;
INSERT INTO public.spark_classes(id,sort_order) VALUES ('1A',1),('1B',2),('2A',3),('3B',4),('5A',5),('5B',6),('5C',7),('5Blue',8),('7A',9);
ALTER TABLE public.spark_students ADD CONSTRAINT spark_students_class_fkey FOREIGN KEY (class) REFERENCES public.spark_classes(id);

CREATE TABLE public.spark_credentials(identity text PRIMARY KEY REFERENCES public.spark_identities(id),pin_hash text NOT NULL,failed_attempts integer NOT NULL DEFAULT 0 CHECK(failed_attempts>=0),locked_until timestamptz);
ALTER TABLE public.spark_credentials ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.spark_credentials FROM PUBLIC,anon,authenticated;
GRANT ALL ON public.spark_credentials TO service_role;

CREATE TABLE public.spark_outfits(id text PRIMARY KEY,zh text NOT NULL,en text NOT NULL,cost integer NOT NULL CHECK(cost>=0));
INSERT INTO public.spark_outfits VALUES ('uniform','學校校服','School uniform',0),('sport','體育服','PE kit',0),('galaxy','星際探險裝','Galaxy explorer',50),('rainbow','彩虹休閒裝','Rainbow weekend',50),('artist','小小藝術家','Little artist',50);
ALTER TABLE public.spark_students ADD COLUMN avatar_style text NOT NULL DEFAULT 'neutral' CHECK(avatar_style IN ('neutral','boy','girl')),ADD COLUMN avatar_outfit text NOT NULL DEFAULT 'uniform' REFERENCES public.spark_outfits(id),ADD COLUMN avatar_version integer NOT NULL DEFAULT 1,ADD COLUMN avatar_updated_at timestamptz NOT NULL DEFAULT now();
CREATE TABLE public.spark_avatar_items(student_id text NOT NULL REFERENCES public.spark_students(id),outfit_id text NOT NULL REFERENCES public.spark_outfits(id),purchase_id text NOT NULL UNIQUE,cost_paid integer NOT NULL CHECK(cost_paid>0),purchased_at timestamptz NOT NULL DEFAULT now(),PRIMARY KEY(student_id,outfit_id));
ALTER TABLE public.spark_outfits ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.spark_avatar_items ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.spark_outfits,public.spark_avatar_items FROM PUBLIC,anon,authenticated;
GRANT ALL ON public.spark_outfits,public.spark_avatar_items TO service_role;

CREATE FUNCTION public.spark_api(p_session text,p_body jsonb) RETURNS jsonb LANGUAGE plpgsql SECURITY INVOKER SET search_path='' AS $$
DECLARE
 action text:=coalesce(p_body->>'action','read');
 actor_id text; actor_profile jsonb; teacher boolean; result jsonb;
 key text:=p_body->>'requestId'; student text:=p_body->>'studentId'; delta integer;
 gift public.spark_gifts%ROWTYPE; booking public.spark_redemptions%ROWTYPE;
 outfit public.spark_outfits%ROWTYPE; item public.spark_avatar_items%ROWTYPE; chosen_style text:=p_body->>'style';
 credential public.spark_credentials%ROWTYPE; login_student text;
 old public.spark_ledger%ROWTYPE; selected_slot text:=p_body->>'slot'; allowed_slots jsonb;
BEGIN
 -- Small demo: serialize writes in the transaction to guard balance, stock and pickup capacity.
 IF action!='read' THEN PERFORM pg_advisory_xact_lock(8301130); END IF;
 IF action='scan_points' THEN
  SELECT id INTO student FROM public.spark_students WHERE token=p_body->>'qrToken';
  IF student IS NULL THEN RETURN jsonb_build_object('error','INVALID_QR','__http',404); END IF;
  IF key IS NULL OR key !~ '^[a-f0-9-]{36}$' OR jsonb_typeof(p_body->'delta') IS DISTINCT FROM 'number' OR coalesce(p_body->>'delta','') !~ '^-?[0-9]{1,4}$' THEN RETURN jsonb_build_object('error','INVALID_AMOUNT','__http',400); END IF;
  delta:=(p_body->>'delta')::integer;
  IF delta=0 OR abs(delta)>1000 OR length(coalesce(p_body->>'note',''))>200 THEN RETURN jsonb_build_object('error','INVALID_AMOUNT','__http',400); END IF;
  IF NOT EXISTS(SELECT 1 FROM public.spark_reasons WHERE id=p_body->>'reason' AND category=p_body->>'category' AND sign=sign(delta)) THEN RETURN jsonb_build_object('error','INVALID_REASON','__http',400); END IF;
  SELECT * INTO old FROM public.spark_ledger WHERE id=key;
  IF old.id IS NULL THEN
   INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,note,actor) VALUES(key,student,delta,p_body->>'category',p_body->>'reason',trim(coalesce(p_body->>'note','')),'qr_scan');
   UPDATE public.spark_students SET balance=balance+delta WHERE id=student;
  ELSIF old.actor!='qr_scan' OR old.student_id!=student OR old.delta!=delta OR old.category!=p_body->>'category' OR old.reason!=p_body->>'reason' OR old.note!=trim(coalesce(p_body->>'note','')) THEN RETURN jsonb_build_object('error','REQUEST_CONFLICT','__http',409);
  END IF;
  RETURN jsonb_build_object('ok',true,'delta',delta,'student',(SELECT jsonb_build_object('id',id,'zh',zh,'en',en,'class',class,'no',no,'avatar_style',avatar_style,'avatar_outfit',avatar_outfit,'avatar_version',avatar_version,'avatar_updated_at',avatar_updated_at) FROM public.spark_students WHERE id=student));
 END IF;
 IF action='login_options' THEN
  IF coalesce(p_body->>'qrToken','')!='' THEN
   SELECT id INTO login_student FROM public.spark_students WHERE token=p_body->>'qrToken';
   IF login_student IS NULL THEN RETURN jsonb_build_object('error','INVALID_QR','__http',404); END IF;
  END IF;
  RETURN jsonb_build_object('classes',(SELECT jsonb_agg(id ORDER BY sort_order) FROM public.spark_classes),
   'students',coalesce((SELECT jsonb_agg(jsonb_build_object('id',id,'zh',zh,'en',en,'class',class,'no',no)||CASE WHEN login_student IS NOT NULL THEN jsonb_build_object('avatar_style',avatar_style,'avatar_outfit',avatar_outfit,'avatar_version',avatar_version,'avatar_updated_at',avatar_updated_at) ELSE '{}'::jsonb END ORDER BY no,id) FROM public.spark_students WHERE (login_student IS NOT NULL AND id=login_student) OR (login_student IS NULL AND class=p_body->>'classId')),'[]'::jsonb));
 END IF;
 IF action='login' THEN
  SELECT profile INTO actor_profile FROM public.spark_identities WHERE id=p_body->>'identity';
  SELECT * INTO credential FROM public.spark_credentials WHERE identity=p_body->>'identity' FOR UPDATE;
  IF actor_profile IS NULL OR credential.identity IS NULL THEN RETURN jsonb_build_object('error','INVALID_LOGIN','__http',401); END IF;
  IF credential.locked_until>now() THEN RETURN jsonb_build_object('error','LOGIN_LOCKED','__http',429); END IF;
  IF credential.locked_until IS NOT NULL THEN
   UPDATE public.spark_credentials SET failed_attempts=0,locked_until=null WHERE identity=credential.identity;
   credential.failed_attempts:=0;
  END IF;
  IF coalesce(p_body->>'pin','') !~ (CASE WHEN actor_profile->>'role'='teacher' THEN '^[0-9]{8}$' ELSE '^[0-9]{6}$' END)
   OR extensions.crypt(coalesce(p_body->>'pin',''),credential.pin_hash)!=credential.pin_hash
   OR (actor_profile->>'role'='student' AND NOT EXISTS(SELECT 1 FROM public.spark_students WHERE id=credential.identity AND ((coalesce(p_body->>'qrToken','')!='' AND token=p_body->>'qrToken') OR (coalesce(p_body->>'qrToken','')='' AND class=p_body->>'classId')))) THEN
   UPDATE public.spark_credentials SET failed_attempts=failed_attempts+1,locked_until=CASE WHEN failed_attempts+1>=5 THEN now()+interval '15 minutes' ELSE null END WHERE identity=credential.identity;
   RETURN jsonb_build_object('error',CASE WHEN credential.failed_attempts+1>=5 THEN 'LOGIN_LOCKED' ELSE 'INVALID_LOGIN' END,'__http',CASE WHEN credential.failed_attempts+1>=5 THEN 429 ELSE 401 END);
  END IF;
  UPDATE public.spark_credentials SET failed_attempts=0,locked_until=null WHERE identity=credential.identity;
  actor_id:=p_body->>'identity';
  DELETE FROM public.spark_sessions WHERE expires_at<now();
  INSERT INTO public.spark_sessions(id,identity,expires_at) VALUES(p_session,actor_id,now()+interval '8 hours');
 ELSE
  SELECT i.id,i.profile INTO actor_id,actor_profile FROM public.spark_sessions s JOIN public.spark_identities i ON i.id=s.identity WHERE s.id=p_session AND s.expires_at>now();
  IF actor_id IS NULL THEN
   IF action='read' THEN RETURN jsonb_build_object('user',null); END IF;
   RETURN jsonb_build_object('error','UNAUTHORIZED','__http',401);
  END IF;
 END IF;
 teacher:=actor_profile->>'role'='teacher';
 IF action='logout' THEN DELETE FROM public.spark_sessions WHERE id=p_session;RETURN jsonb_build_object('ok',true); END IF;
 SELECT jsonb_agg(to_char(d,'YYYY-MM-DD')||'T'||tm||':00+08:00' ORDER BY d,tm) INTO allowed_slots
 FROM generate_series((now() AT TIME ZONE 'Asia/Hong_Kong')::date+1,(now() AT TIME ZONE 'Asia/Hong_Kong')::date+21,interval '1 day') d
 CROSS JOIN unnest(ARRAY['12:30','15:30','16:00']) tm WHERE extract(isodow FROM d)<6;
 IF action IN ('avatar_save','avatar_buy') THEN
  IF teacher THEN RETURN jsonb_build_object('error','FORBIDDEN','__http',403); END IF;
  IF chosen_style IS NULL OR chosen_style NOT IN ('boy','girl') THEN RETURN jsonb_build_object('error','INVALID_AVATAR','__http',400); END IF;
  SELECT * INTO outfit FROM public.spark_outfits WHERE id=p_body->>'outfitId';
  IF outfit.id IS NULL THEN RETURN jsonb_build_object('error','INVALID_AVATAR','__http',400); END IF;
  IF action='avatar_buy' THEN
   IF outfit.cost=0 THEN RETURN jsonb_build_object('error','FREE_OUTFIT','__http',400); END IF;
   IF key IS NULL OR key !~ '^[a-f0-9-]{36}$' THEN RETURN jsonb_build_object('error','INVALID_REQUEST','__http',400); END IF;
   SELECT * INTO item FROM public.spark_avatar_items WHERE purchase_id=key;
   IF item.student_id IS NOT NULL AND (item.student_id!=actor_id OR item.outfit_id!=outfit.id) THEN RETURN jsonb_build_object('error','REQUEST_CONFLICT','__http',409); END IF;
   IF NOT EXISTS(SELECT 1 FROM public.spark_avatar_items WHERE student_id=actor_id AND outfit_id=outfit.id) THEN
    IF (SELECT balance FROM public.spark_students WHERE id=actor_id)<outfit.cost THEN RETURN jsonb_build_object('error','INSUFFICIENT_POINTS','__http',409); END IF;
    INSERT INTO public.spark_avatar_items(student_id,outfit_id,purchase_id,cost_paid) VALUES(actor_id,outfit.id,key,outfit.cost);
    INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,actor) VALUES('avatar-'||key,actor_id,-outfit.cost,'avatar',outfit.id,actor_id);
    UPDATE public.spark_students SET balance=balance-outfit.cost WHERE id=actor_id;
   END IF;
  ELSIF outfit.cost>0 AND NOT EXISTS(SELECT 1 FROM public.spark_avatar_items WHERE student_id=actor_id AND outfit_id=outfit.id) THEN RETURN jsonb_build_object('error','OUTFIT_LOCKED','__http',403);
  END IF;
  UPDATE public.spark_students SET avatar_style=chosen_style,avatar_outfit=outfit.id,avatar_version=avatar_version+1,avatar_updated_at=now() WHERE id=actor_id AND (avatar_style!=chosen_style OR avatar_outfit!=outfit.id);
 ELSIF action='pin_reset' THEN
  IF NOT teacher THEN RETURN jsonb_build_object('error','FORBIDDEN','__http',403); END IF;
  IF NOT EXISTS(SELECT 1 FROM public.spark_students WHERE id=student) OR coalesce(p_body->>'newPin','') !~ '^[0-9]{6}$' THEN RETURN jsonb_build_object('error','INVALID_PIN','__http',400); END IF;
  INSERT INTO public.spark_credentials(identity,pin_hash) VALUES(student,extensions.crypt(p_body->>'newPin',extensions.gen_salt('bf',10))) ON CONFLICT(identity) DO UPDATE SET pin_hash=excluded.pin_hash,failed_attempts=0,locked_until=null;
  DELETE FROM public.spark_sessions WHERE identity=student;
 ELSIF action='points' THEN
  IF NOT teacher THEN RETURN jsonb_build_object('error','FORBIDDEN','__http',403); END IF;
  IF key IS NULL OR key !~ '^[a-f0-9-]{36}$' OR jsonb_typeof(p_body->'delta')!='number' OR (p_body->>'delta') !~ '^-?[0-9]{1,4}$' THEN RETURN jsonb_build_object('error','INVALID_AMOUNT','__http',400); END IF;
  delta:=(p_body->>'delta')::integer;
  IF delta=0 OR abs(delta)>1000 OR length(coalesce(p_body->>'note',''))>200 THEN RETURN jsonb_build_object('error','INVALID_AMOUNT','__http',400); END IF;
  IF NOT EXISTS(SELECT 1 FROM public.spark_students WHERE id=student) OR NOT EXISTS(SELECT 1 FROM public.spark_reasons WHERE id=p_body->>'reason' AND category=p_body->>'category' AND sign=sign(delta)) THEN RETURN jsonb_build_object('error','INVALID_REASON','__http',400); END IF;
  SELECT * INTO old FROM public.spark_ledger WHERE id=key;
  IF old.id IS NULL THEN
   INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,note,actor) VALUES(key,student,delta,p_body->>'category',p_body->>'reason',trim(coalesce(p_body->>'note','')),actor_id);
   UPDATE public.spark_students SET balance=balance+delta WHERE id=student;
  ELSIF old.student_id!=student OR old.delta!=delta OR old.category!=p_body->>'category' OR old.reason!=p_body->>'reason' OR old.note!=trim(coalesce(p_body->>'note','')) THEN RETURN jsonb_build_object('error','REQUEST_CONFLICT','__http',409);
  END IF;
 ELSIF action='redeem' THEN
  IF teacher THEN RETURN jsonb_build_object('error','FORBIDDEN','__http',403); END IF;
  IF key IS NULL OR key !~ '^[a-f0-9-]{36}$' OR NOT (allowed_slots ? coalesce(selected_slot,'')) THEN RETURN jsonb_build_object('error','INVALID_BOOKING','__http',400); END IF;
  SELECT * INTO booking FROM public.spark_redemptions WHERE id=key;
  IF booking.id IS NOT NULL THEN
   IF booking.student_id!=actor_id OR booking.gift_id!=p_body->>'giftId' OR booking.slot!=selected_slot THEN RETURN jsonb_build_object('error','REQUEST_CONFLICT','__http',409); END IF;
  ELSE
   SELECT * INTO gift FROM public.spark_gifts WHERE id=p_body->>'giftId';
   IF gift.id IS NULL THEN RETURN jsonb_build_object('error','INVALID_BOOKING','__http',400); END IF;
   IF (SELECT balance FROM public.spark_students WHERE id=actor_id)<gift.cost THEN RETURN jsonb_build_object('error','INSUFFICIENT_POINTS','__http',409); END IF;
   IF gift.stock<1 THEN RETURN jsonb_build_object('error','OUT_OF_STOCK','__http',409); END IF;
   IF (SELECT count(*) FROM public.spark_redemptions WHERE slot=selected_slot AND status!='cancelled')>=3 THEN RETURN jsonb_build_object('error','SLOT_FULL','__http',409); END IF;
   INSERT INTO public.spark_redemptions(id,student_id,gift_id,cost,slot) VALUES(key,actor_id,gift.id,gift.cost,selected_slot);
   INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,actor) VALUES('redeem-'||key,actor_id,-gift.cost,'redemption',gift.id,actor_id);
   UPDATE public.spark_students SET balance=balance-gift.cost WHERE id=actor_id;
   UPDATE public.spark_gifts SET stock=stock-1 WHERE id=gift.id;
  END IF;
 ELSIF action IN ('cancel','collect') THEN
  SELECT * INTO booking FROM public.spark_redemptions WHERE id=p_body->>'id';
  IF booking.id IS NULL THEN RETURN jsonb_build_object('error','NOT_FOUND','__http',404); END IF;
  IF (action='collect' AND NOT teacher) OR (NOT teacher AND booking.student_id!=actor_id) THEN RETURN jsonb_build_object('error','FORBIDDEN','__http',403); END IF;
  IF booking.status='reserved' THEN
   UPDATE public.spark_redemptions SET status=CASE WHEN action='cancel' THEN 'cancelled' ELSE 'collected' END,updated_at=now() WHERE id=booking.id;
   IF action='cancel' THEN
    INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,actor) VALUES('refund-'||booking.id,booking.student_id,booking.cost,'refund',booking.gift_id,actor_id);
    UPDATE public.spark_students SET balance=balance+booking.cost WHERE id=booking.student_id;
    UPDATE public.spark_gifts SET stock=stock+1 WHERE id=booking.gift_id;
   END IF;
  ELSIF booking.status!=(CASE WHEN action='cancel' THEN 'cancelled' ELSE 'collected' END) THEN RETURN jsonb_build_object('error','INVALID_STATUS','__http',409);
  END IF;
 ELSIF action='export' THEN
  IF NOT teacher THEN RETURN jsonb_build_object('error','FORBIDDEN','__http',403); END IF;
 ELSIF action NOT IN ('read','login') THEN RETURN jsonb_build_object('error','INVALID_ACTION','__http',400);
 END IF;
 SELECT jsonb_build_object('user',actor_profile,
 'outfits',(SELECT jsonb_agg(to_jsonb(o) ORDER BY cost,id) FROM public.spark_outfits o),
 'ownedOutfits',coalesce((SELECT jsonb_agg(id ORDER BY id) FROM public.spark_outfits WHERE cost=0 OR EXISTS(SELECT 1 FROM public.spark_avatar_items WHERE student_id=actor_id AND outfit_id=id)),'[]'::jsonb),
 'classes',(SELECT jsonb_agg(id ORDER BY sort_order) FROM public.spark_classes),
 'students',coalesce((SELECT jsonb_agg(to_jsonb(s) ORDER BY id) FROM public.spark_students s WHERE teacher OR id=actor_id),'[]'::jsonb),
 'ledger',coalesce((SELECT jsonb_agg(to_jsonb(l) ORDER BY created_at DESC,id DESC) FROM public.spark_ledger l WHERE teacher OR student_id=actor_id),'[]'::jsonb),
 'redemptions',coalesce((SELECT jsonb_agg(to_jsonb(r) ORDER BY created_at DESC,id DESC) FROM public.spark_redemptions r WHERE teacher OR student_id=actor_id),'[]'::jsonb),
 'gifts',(SELECT jsonb_agg(profile||jsonb_build_object('cost',cost,'stock',stock) ORDER BY cost) FROM public.spark_gifts),
 'slots',(SELECT jsonb_agg(jsonb_build_object('slot',v,'remaining',greatest(0,3-(SELECT count(*) FROM public.spark_redemptions WHERE slot=v AND status!='cancelled'))) ORDER BY v) FROM jsonb_array_elements_text(allowed_slots) v),
 'serverTime',now()) INTO result;
 IF action='export' THEN result:=result||jsonb_build_object('schemaVersion',3,'exportedAt',now(),'avatarItems',(SELECT coalesce(jsonb_agg(to_jsonb(i)),'[]'::jsonb) FROM public.spark_avatar_items i)); END IF;
 IF action='pin_reset' THEN result:=result||jsonb_build_object('issuedPin',p_body->>'newPin'); END IF;
 RETURN result;
END;
$$;
REVOKE ALL ON FUNCTION public.spark_api(text,jsonb) FROM PUBLIC,anon,authenticated;
GRANT EXECUTE ON FUNCTION public.spark_api(text,jsonb) TO service_role;
