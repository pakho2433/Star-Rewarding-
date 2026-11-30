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

CREATE FUNCTION public.spark_api(p_session text,p_body jsonb) RETURNS jsonb LANGUAGE plpgsql SECURITY INVOKER SET search_path='' AS $$
DECLARE
 action text:=coalesce(p_body->>'action','read');
 actor_id text; actor_profile jsonb; teacher boolean; result jsonb;
 key text:=p_body->>'requestId'; student text:=p_body->>'studentId'; delta integer;
 gift public.spark_gifts%ROWTYPE; booking public.spark_redemptions%ROWTYPE;
 old public.spark_ledger%ROWTYPE; selected_slot text:=p_body->>'slot'; allowed_slots jsonb;
BEGIN
 -- Small demo: serialize writes in the transaction to guard balance, stock and pickup capacity.
 IF action!='read' THEN PERFORM pg_advisory_xact_lock(8301130); END IF;
 IF action='login' THEN
  SELECT profile INTO actor_profile FROM public.spark_identities WHERE id=p_body->>'identity';
  IF actor_profile IS NULL THEN RETURN jsonb_build_object('error','INVALID_IDENTITY','__http',400); END IF;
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
 IF action='points' THEN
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
 'students',coalesce((SELECT jsonb_agg(to_jsonb(s) ORDER BY id) FROM public.spark_students s WHERE teacher OR id=actor_id),'[]'::jsonb),
 'ledger',coalesce((SELECT jsonb_agg(to_jsonb(l) ORDER BY created_at DESC,id DESC) FROM public.spark_ledger l WHERE teacher OR student_id=actor_id),'[]'::jsonb),
 'redemptions',coalesce((SELECT jsonb_agg(to_jsonb(r) ORDER BY created_at DESC,id DESC) FROM public.spark_redemptions r WHERE teacher OR student_id=actor_id),'[]'::jsonb),
 'gifts',(SELECT jsonb_agg(profile||jsonb_build_object('cost',cost,'stock',stock) ORDER BY cost) FROM public.spark_gifts),
 'slots',(SELECT jsonb_agg(jsonb_build_object('slot',v,'remaining',greatest(0,3-(SELECT count(*) FROM public.spark_redemptions WHERE slot=v AND status!='cancelled'))) ORDER BY v) FROM jsonb_array_elements_text(allowed_slots) v),
 'serverTime',now()) INTO result;
 IF action='export' THEN result:=result||jsonb_build_object('schemaVersion',2,'exportedAt',now()); END IF;
 RETURN result;
END;
$$;
REVOKE ALL ON FUNCTION public.spark_api(text,jsonb) FROM PUBLIC,anon,authenticated;
GRANT EXECUTE ON FUNCTION public.spark_api(text,jsonb) TO service_role;

INSERT INTO public.spark_identities(id,profile) VALUES ('teacher-01','{"id":"teacher-01","zh":"陳老師","en":"Ms Chan","role":"teacher"}'::jsonb),('student-01','{"id":"student-01","zh":"林子晴","en":"Chloe Lam","role":"student","class":"5A","no":"01","token":"ss-a7f28c01","color":"mint","initial":120}'::jsonb),('student-02','{"id":"student-02","zh":"陳浩然","en":"Ethan Chan","role":"student","class":"5A","no":"02","token":"ss-b93d1602","color":"lavender","initial":85}'::jsonb),('student-03','{"id":"student-03","zh":"黃樂瑤","en":"Sophie Wong","role":"student","class":"5B","no":"03","token":"ss-c4e85a03","color":"peach","initial":65}'::jsonb);
INSERT INTO public.spark_students(id,zh,en,class,no,token,color,balance) VALUES ('student-01','林子晴','Chloe Lam','5A','01','ss-a7f28c01','mint',120),('student-02','陳浩然','Ethan Chan','5A','02','ss-b93d1602','lavender',85),('student-03','黃樂瑤','Sophie Wong','5B','03','ss-c4e85a03','peach',65);
INSERT INTO public.spark_gifts(id,profile,cost,stock) VALUES ('pencil','{"id":"pencil","zh":"星星文具組","en":"Star stationery set","descZh":"為每一天的學習加點色彩","descEn":"A little color for every school day","cost":30,"stock":20,"icon":"pencil","color":"mint"}'::jsonb,30,20),('notebook','{"id":"notebook","zh":"夢想筆記本","en":"Dream notebook","descZh":"寫下你的下一個大夢想","descEn":"Room for your next big idea","cost":60,"stock":12,"icon":"book","color":"lavender"}'::jsonb,60,12),('bottle','{"id":"bottle","zh":"探索家水樽","en":"Explorer bottle","descZh":"帶著好奇心，繼續出發","descEn":"Stay curious. Stay hydrated.","cost":100,"stock":8,"icon":"bottle","color":"peach"}'::jsonb,100,8),('trophy','{"id":"trophy","zh":"閃耀之星徽章","en":"Shining star badge","descZh":"每一份努力，都值得紀念","descEn":"A keepsake for your hard work","cost":150,"stock":5,"icon":"star","color":"yellow"}'::jsonb,150,5);
INSERT INTO public.spark_reasons(id,category,sign) VALUES ('participation','academic',1),('outstanding','academic',1),('improvement','academic',1),('homework','academic',1),('helpful','behavior',1),('kindness','behavior',1),('responsibility','behavior',1),('eca','activity',1),('performance','activity',1),('award','activity',1),('late-homework','academic',-1),('missing-homework','academic',-1),('unprepared','academic',-1),('disruptive','behavior',-1),('unkind','behavior',-1),('late','behavior',-1),('absence','activity',-1),('rules','activity',-1);
INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,note,actor,created_at) VALUES ('seed-student-01','student-01',120,'system','welcome','','system','2026-11-30T00:00:00Z'),('seed-student-02','student-02',85,'system','welcome','','system','2026-11-30T00:00:00Z'),('seed-student-03','student-03',65,'system','welcome','','system','2026-11-30T00:00:00Z');
