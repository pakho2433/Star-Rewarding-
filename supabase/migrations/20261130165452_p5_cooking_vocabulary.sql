ALTER TABLE public.spark_study_exercises DROP CONSTRAINT spark_study_exercises_questions_check;
ALTER TABLE public.spark_study_exercises ADD CONSTRAINT spark_study_exercises_questions_check CHECK(jsonb_array_length(questions) IN (5,10));
ALTER TABLE public.spark_study_attempts DROP CONSTRAINT spark_study_attempts_correct_check;
ALTER TABLE public.spark_study_attempts ADD CONSTRAINT spark_study_attempts_correct_check CHECK(correct BETWEEN 0 AND jsonb_array_length(questions));
INSERT INTO public.spark_study_exercises(id,profile,questions,sort_order) VALUES
('p5-bk5a-ch5-match','{"id":"p5-bk5a-ch5-match","zh":"圖片配對","en":"Read and match","kind":"vocabulary","family":"vocabulary","format":"match","level":"P5","unit":"BK 5A · Ch.5","unitId":"bk5a-ch5","descriptionZh":"讀單字，再配對相片。每張圖片使用一個單字。","descriptionEn":"Read the words and match each one to a photo."}'::jsonb,'[{"parts":[],"options":[],"photo":0,"audioIndex":0,"hintLength":4,"prompt":"","answerText":"boil","transcript":"Please boil the eggs in a pot.","explanationZh":"boil：煮沸。","explanationEn":"Boil means to cook something in bubbling hot water."},{"parts":[],"options":[],"photo":1,"audioIndex":1,"hintLength":3,"prompt":"","answerText":"fry","transcript":"Fry an egg in the frying pan.","explanationZh":"fry：煎／炒。","explanationEn":"Fry means to cook food in hot oil."},{"parts":[],"options":[],"photo":2,"audioIndex":2,"hintLength":5,"prompt":"","answerText":"steam","transcript":"We steam the fish above boiling water.","explanationZh":"steam：蒸。","explanationEn":"Steam means to cook food with hot steam, above the water."},{"parts":[],"options":[],"photo":3,"audioIndex":3,"hintLength":4,"prompt":"","answerText":"chop","transcript":"Chop the carrot into small pieces.","explanationZh":"chop：切碎。","explanationEn":"Chop means to cut food into small pieces."},{"parts":[],"options":[],"photo":4,"audioIndex":4,"hintLength":5,"prompt":"","answerText":"slice","transcript":"Slice the cucumber into thin rounds.","explanationZh":"slice：切片。","explanationEn":"Slice means to cut food into thin, flat pieces."},{"parts":[],"options":[],"photo":5,"audioIndex":5,"hintLength":4,"prompt":"","answerText":"peel","transcript":"Peel the potato before cooking it.","explanationZh":"peel：去皮。","explanationEn":"Peel means to remove the skin from a fruit or vegetable."},{"parts":[],"options":[],"photo":6,"audioIndex":6,"hintLength":4,"prompt":"","answerText":"beat","transcript":"Beat the eggs with a whisk.","explanationZh":"beat：拂打。","explanationEn":"Beat means to stir eggs quickly with a whisk or fork."},{"parts":[],"options":[],"photo":7,"audioIndex":7,"hintLength":3,"prompt":"","answerText":"mix","transcript":"Mix the flour and milk in a bowl.","explanationZh":"mix：混合。","explanationEn":"Mix means to combine ingredients together."},{"parts":[],"options":[],"photo":8,"audioIndex":8,"hintLength":4,"prompt":"","answerText":"pour","transcript":"Pour the water into the glass.","explanationZh":"pour：倒入。","explanationEn":"Pour means to make a liquid flow from one container into another."},{"parts":[],"options":[],"photo":9,"audioIndex":9,"hintLength":8,"prompt":"","answerText":"sprinkle","transcript":"Sprinkle some herbs over the soup.","explanationZh":"sprinkle：撒上。","explanationEn":"Sprinkle means to scatter small amounts over food."}]'::jsonb,10),
('p5-bk5a-ch5-spell','{"id":"p5-bk5a-ch5-spell","zh":"看圖串字","en":"Photo and spelling","kind":"vocabulary","family":"vocabulary","format":"spell","level":"P5","unit":"BK 5A · Ch.5","unitId":"bk5a-ch5","descriptionZh":"看相片，拼出正確的 cooking verb。","descriptionEn":"Look at each photo and spell the cooking verb."}'::jsonb,'[{"parts":[],"options":[],"photo":0,"audioIndex":0,"hintLength":4,"prompt":"","answerText":"boil","transcript":"Please boil the eggs in a pot.","explanationZh":"boil：煮沸。","explanationEn":"Boil means to cook something in bubbling hot water."},{"parts":[],"options":[],"photo":1,"audioIndex":1,"hintLength":3,"prompt":"","answerText":"fry","transcript":"Fry an egg in the frying pan.","explanationZh":"fry：煎／炒。","explanationEn":"Fry means to cook food in hot oil."},{"parts":[],"options":[],"photo":2,"audioIndex":2,"hintLength":5,"prompt":"","answerText":"steam","transcript":"We steam the fish above boiling water.","explanationZh":"steam：蒸。","explanationEn":"Steam means to cook food with hot steam, above the water."},{"parts":[],"options":[],"photo":3,"audioIndex":3,"hintLength":4,"prompt":"","answerText":"chop","transcript":"Chop the carrot into small pieces.","explanationZh":"chop：切碎。","explanationEn":"Chop means to cut food into small pieces."},{"parts":[],"options":[],"photo":4,"audioIndex":4,"hintLength":5,"prompt":"","answerText":"slice","transcript":"Slice the cucumber into thin rounds.","explanationZh":"slice：切片。","explanationEn":"Slice means to cut food into thin, flat pieces."},{"parts":[],"options":[],"photo":5,"audioIndex":5,"hintLength":4,"prompt":"","answerText":"peel","transcript":"Peel the potato before cooking it.","explanationZh":"peel：去皮。","explanationEn":"Peel means to remove the skin from a fruit or vegetable."},{"parts":[],"options":[],"photo":6,"audioIndex":6,"hintLength":4,"prompt":"","answerText":"beat","transcript":"Beat the eggs with a whisk.","explanationZh":"beat：拂打。","explanationEn":"Beat means to stir eggs quickly with a whisk or fork."},{"parts":[],"options":[],"photo":7,"audioIndex":7,"hintLength":3,"prompt":"","answerText":"mix","transcript":"Mix the flour and milk in a bowl.","explanationZh":"mix：混合。","explanationEn":"Mix means to combine ingredients together."},{"parts":[],"options":[],"photo":8,"audioIndex":8,"hintLength":4,"prompt":"","answerText":"pour","transcript":"Pour the water into the glass.","explanationZh":"pour：倒入。","explanationEn":"Pour means to make a liquid flow from one container into another."},{"parts":[],"options":[],"photo":9,"audioIndex":9,"hintLength":8,"prompt":"","answerText":"sprinkle","transcript":"Sprinkle some herbs over the soup.","explanationZh":"sprinkle：撒上。","explanationEn":"Sprinkle means to scatter small amounts over food."}]'::jsonb,11),
('p5-bk5a-ch5-cloze','{"id":"p5-bk5a-ch5-cloze","zh":"圖片提示填空","en":"Picture-aided blanks","kind":"vocabulary","family":"vocabulary","format":"cloze","level":"P5","unit":"BK 5A · Ch.5","unitId":"bk5a-ch5","descriptionZh":"看相片、讀句子，再填入合適的 cooking verb。","descriptionEn":"Use the picture and sentence to fill in the cooking verb."}'::jsonb,'[{"parts":[],"options":[],"photo":0,"audioIndex":0,"hintLength":4,"prompt":"Please _____ the eggs in hot water.","answerText":"boil","transcript":"Please boil the eggs in a pot.","explanationZh":"boil：煮沸。","explanationEn":"Boil means to cook something in bubbling hot water."},{"parts":[],"options":[],"photo":1,"audioIndex":1,"hintLength":3,"prompt":"_____ the egg in a little oil.","answerText":"fry","transcript":"Fry an egg in the frying pan.","explanationZh":"fry：煎／炒。","explanationEn":"Fry means to cook food in hot oil."},{"parts":[],"options":[],"photo":2,"audioIndex":2,"hintLength":5,"prompt":"We _____ the fish above boiling water.","answerText":"steam","transcript":"We steam the fish above boiling water.","explanationZh":"steam：蒸。","explanationEn":"Steam means to cook food with hot steam, above the water."},{"parts":[],"options":[],"photo":3,"audioIndex":3,"hintLength":4,"prompt":"_____ the carrot into small pieces.","answerText":"chop","transcript":"Chop the carrot into small pieces.","explanationZh":"chop：切碎。","explanationEn":"Chop means to cut food into small pieces."},{"parts":[],"options":[],"photo":4,"audioIndex":4,"hintLength":5,"prompt":"_____ the cucumber into thin rounds.","answerText":"slice","transcript":"Slice the cucumber into thin rounds.","explanationZh":"slice：切片。","explanationEn":"Slice means to cut food into thin, flat pieces."},{"parts":[],"options":[],"photo":5,"audioIndex":5,"hintLength":4,"prompt":"_____ the potato to remove its skin.","answerText":"peel","transcript":"Peel the potato before cooking it.","explanationZh":"peel：去皮。","explanationEn":"Peel means to remove the skin from a fruit or vegetable."},{"parts":[],"options":[],"photo":6,"audioIndex":6,"hintLength":4,"prompt":"_____ the eggs with a whisk.","answerText":"beat","transcript":"Beat the eggs with a whisk.","explanationZh":"beat：拂打。","explanationEn":"Beat means to stir eggs quickly with a whisk or fork."},{"parts":[],"options":[],"photo":7,"audioIndex":7,"hintLength":3,"prompt":"_____ the flour and milk with a wooden spoon.","answerText":"mix","transcript":"Mix the flour and milk in a bowl.","explanationZh":"mix：混合。","explanationEn":"Mix means to combine ingredients together."},{"parts":[],"options":[],"photo":8,"audioIndex":8,"hintLength":4,"prompt":"_____ the water from the jug into the glass.","answerText":"pour","transcript":"Pour the water into the glass.","explanationZh":"pour：倒入。","explanationEn":"Pour means to make a liquid flow from one container into another."},{"parts":[],"options":[],"photo":9,"audioIndex":9,"hintLength":8,"prompt":"_____ a few herbs over the soup.","answerText":"sprinkle","transcript":"Sprinkle some herbs over the soup.","explanationZh":"sprinkle：撒上。","explanationEn":"Sprinkle means to scatter small amounts over food."}]'::jsonb,12),
('p5-bk5a-ch5-listen','{"id":"p5-bk5a-ch5-listen","zh":"聆聽句子填詞","en":"Listen and fill","kind":"vocabulary","family":"vocabulary","format":"listen","level":"P5","unit":"BK 5A · Ch.5","unitId":"bk5a-ch5","descriptionZh":"聽完整句子，輸入聽到的 cooking verb，可重播或慢速播放。","descriptionEn":"Listen to the sentence and type the cooking verb. Replay or slow it down."}'::jsonb,'[{"parts":[],"options":[],"photo":0,"audioIndex":0,"hintLength":4,"prompt":"","answerText":"boil","transcript":"Please boil the eggs in a pot.","explanationZh":"boil：煮沸。","explanationEn":"Boil means to cook something in bubbling hot water."},{"parts":[],"options":[],"photo":1,"audioIndex":1,"hintLength":3,"prompt":"","answerText":"fry","transcript":"Fry an egg in the frying pan.","explanationZh":"fry：煎／炒。","explanationEn":"Fry means to cook food in hot oil."},{"parts":[],"options":[],"photo":2,"audioIndex":2,"hintLength":5,"prompt":"","answerText":"steam","transcript":"We steam the fish above boiling water.","explanationZh":"steam：蒸。","explanationEn":"Steam means to cook food with hot steam, above the water."},{"parts":[],"options":[],"photo":3,"audioIndex":3,"hintLength":4,"prompt":"","answerText":"chop","transcript":"Chop the carrot into small pieces.","explanationZh":"chop：切碎。","explanationEn":"Chop means to cut food into small pieces."},{"parts":[],"options":[],"photo":4,"audioIndex":4,"hintLength":5,"prompt":"","answerText":"slice","transcript":"Slice the cucumber into thin rounds.","explanationZh":"slice：切片。","explanationEn":"Slice means to cut food into thin, flat pieces."},{"parts":[],"options":[],"photo":5,"audioIndex":5,"hintLength":4,"prompt":"","answerText":"peel","transcript":"Peel the potato before cooking it.","explanationZh":"peel：去皮。","explanationEn":"Peel means to remove the skin from a fruit or vegetable."},{"parts":[],"options":[],"photo":6,"audioIndex":6,"hintLength":4,"prompt":"","answerText":"beat","transcript":"Beat the eggs with a whisk.","explanationZh":"beat：拂打。","explanationEn":"Beat means to stir eggs quickly with a whisk or fork."},{"parts":[],"options":[],"photo":7,"audioIndex":7,"hintLength":3,"prompt":"","answerText":"mix","transcript":"Mix the flour and milk in a bowl.","explanationZh":"mix：混合。","explanationEn":"Mix means to combine ingredients together."},{"parts":[],"options":[],"photo":8,"audioIndex":8,"hintLength":4,"prompt":"","answerText":"pour","transcript":"Pour the water into the glass.","explanationZh":"pour：倒入。","explanationEn":"Pour means to make a liquid flow from one container into another."},{"parts":[],"options":[],"photo":9,"audioIndex":9,"hintLength":8,"prompt":"","answerText":"sprinkle","transcript":"Sprinkle some herbs over the soup.","explanationZh":"sprinkle：撒上。","explanationEn":"Sprinkle means to scatter small amounts over food."}]'::jsonb,13);

-- Grade access is derived from the authenticated student's stored class.
-- Only the original fictional 7A test class can exercise both year groups.
CREATE OR REPLACE FUNCTION public.spark_study_levels(p_student text) RETURNS text[]
LANGUAGE sql STABLE SECURITY INVOKER SET search_path='' AS $$
 SELECT coalesce((SELECT CASE
  WHEN class='7A' THEN ARRAY['P3','P5']
  WHEN substring(class FROM '^[0-9]+')='3' THEN ARRAY['P3']
  WHEN substring(class FROM '^[0-9]+')='5' THEN ARRAY['P5']
  ELSE ARRAY[]::text[] END FROM public.spark_students WHERE id=p_student),ARRAY[]::text[]);
$$;
REVOKE ALL ON FUNCTION public.spark_study_levels(text) FROM PUBLIC,anon,authenticated;
GRANT EXECUTE ON FUNCTION public.spark_study_levels(text) TO service_role;

CREATE OR REPLACE FUNCTION public.spark_study_summary(p_student text) RETURNS jsonb LANGUAGE sql STABLE SECURITY INVOKER SET search_path='' AS $$
 SELECT jsonb_build_object(
  'day',(now() AT TIME ZONE 'Asia/Hong_Kong')::date,
  'nextResetAt',(((now() AT TIME ZONE 'Asia/Hong_Kong')::date+1)::timestamp AT TIME ZONE 'Asia/Hong_Kong'),
  'allowedLevels',to_jsonb(public.spark_study_levels(p_student)),
  'dailyLimit',10,
  'dailyPoints',coalesce((SELECT sum(awarded_points) FROM public.spark_study_attempts WHERE student_id=p_student AND learning_day=(now() AT TIME ZONE 'Asia/Hong_Kong')::date),0),
  'exercises',coalesce((SELECT jsonb_agg(e.profile||jsonb_build_object(
    'id',e.id,'questionCount',jsonb_array_length(e.questions),
    'todayPoints',coalesce((SELECT sum(awarded_points) FROM public.spark_study_attempts WHERE student_id=p_student AND exercise_id=e.id AND learning_day=(now() AT TIME ZONE 'Asia/Hong_Kong')::date),0),
    'todayBest', (SELECT max(correct*100/jsonb_array_length(questions)) FROM public.spark_study_attempts WHERE student_id=p_student AND exercise_id=e.id AND learning_day=(now() AT TIME ZONE 'Asia/Hong_Kong')::date)
  ) ORDER BY e.sort_order) FROM public.spark_study_exercises e WHERE e.active AND (e.profile->>'level')=ANY(public.spark_study_levels(p_student))),'[]'::jsonb),
  'recent',coalesce((SELECT jsonb_agg(r ORDER BY "submittedAt" DESC,id DESC) FROM (
    SELECT id,exercise_id AS "exerciseId",exercise_profile->>'zh' AS zh,exercise_profile->>'en' AS en,exercise_profile->>'level' AS level,correct,jsonb_array_length(questions) AS total,
      awarded_points AS "awardedPoints",target_points AS "targetPoints",submitted_at AS "submittedAt",learning_day AS "learningDay"
    FROM public.spark_study_attempts WHERE student_id=p_student AND submitted_at IS NOT NULL ORDER BY submitted_at DESC,id DESC LIMIT 12
  ) r),'[]'::jsonb)
 );
$$;

CREATE OR REPLACE FUNCTION public.spark_study_api(p_student text,p_body jsonb) RETURNS jsonb LANGUAGE plpgsql SECURITY INVOKER SET search_path='' AS $$
DECLARE
 action text:=p_body->>'action'; ex public.spark_study_exercises%ROWTYPE; a public.spark_study_attempts%ROWTYPE;
 q jsonb; options jsonb; snapshot jsonb:='[]'::jsonb; chosen jsonb; n integer; answer_index integer; question_total integer; response_text text;
 correct_count integer:=0; target integer; earned integer; previous integer; award integer;
 today date:=(now() AT TIME ZONE 'Asia/Hong_Kong')::date;
BEGIN
 -- The parent API authenticates p_student and holds the shared write lock.
 IF action='study_start' THEN
  SELECT * INTO ex FROM public.spark_study_exercises WHERE id=p_body->>'exerciseId' AND active;
  IF ex.id IS NULL THEN RETURN jsonb_build_object('error','INVALID_EXERCISE','__http',404); END IF;
  IF NOT coalesce((ex.profile->>'level')=ANY(public.spark_study_levels(p_student)),false) THEN RETURN jsonb_build_object('error','STUDY_LEVEL_FORBIDDEN','__http',403); END IF;
  SELECT * INTO a FROM public.spark_study_attempts WHERE student_id=p_student AND exercise_id=ex.id AND submitted_at IS NULL;
  IF a.id IS NULL THEN
   IF ex.profile->>'family'='vocabulary' THEN
    SELECT jsonb_agg(value ORDER BY random()) INTO snapshot FROM jsonb_array_elements(ex.questions);
   ELSE
   FOR q IN SELECT value FROM jsonb_array_elements(ex.questions) LOOP
    SELECT jsonb_agg(value ORDER BY random()) INTO options FROM jsonb_array_elements(q->'options');
    SELECT ordinality::integer-1 INTO answer_index FROM jsonb_array_elements(options) WITH ORDINALITY WHERE value=q->'options'->(q->>'answer')::integer;
    snapshot:=snapshot||jsonb_build_array(q||jsonb_build_object('options',options,'answer',answer_index));
   END LOOP;
   END IF;
   INSERT INTO public.spark_study_attempts(id,student_id,exercise_id,exercise_profile,questions)
     VALUES(gen_random_uuid()::text,p_student,ex.id,ex.profile,snapshot) RETURNING * INTO a;
  END IF;
  RETURN jsonb_build_object('studyAttempt',a.exercise_profile||jsonb_build_object('id',a.id,'exerciseId',a.exercise_id,
   'questions',(SELECT jsonb_agg(value-'answer'-'indicator'-'answerText'-'transcript'-'explanationZh'-'explanationEn' ORDER BY ordinality) FROM jsonb_array_elements(a.questions) WITH ORDINALITY))||CASE WHEN a.exercise_profile->>'format' IN ('match','cloze') THEN jsonb_build_object('wordBank',(SELECT jsonb_agg(qv->'answerText' ORDER BY qv->>'answerText') FROM jsonb_array_elements(a.questions) qv)) ELSE '{}'::jsonb END);
 ELSIF action='study_submit' THEN
  SELECT * INTO a FROM public.spark_study_attempts WHERE id=p_body->>'attemptId' AND student_id=p_student FOR UPDATE;
  IF a.id IS NULL THEN RETURN jsonb_build_object('error','INVALID_ATTEMPT','__http',404); END IF;
  IF NOT coalesce((a.exercise_profile->>'level')=ANY(public.spark_study_levels(p_student)),false) THEN RETURN jsonb_build_object('error','STUDY_LEVEL_FORBIDDEN','__http',403); END IF;
  IF a.submitted_at IS NOT NULL THEN
   IF a.answers IS DISTINCT FROM p_body->'answers' THEN RETURN jsonb_build_object('error','REQUEST_CONFLICT','__http',409); END IF;
  ELSE
   IF jsonb_typeof(p_body->'answers') IS DISTINCT FROM 'array' THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
   IF jsonb_array_length(p_body->'answers')!=jsonb_array_length(a.questions) THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
   question_total:=jsonb_array_length(a.questions);
   FOR n IN 0..question_total-1 LOOP
    q:=a.questions->n; chosen:=p_body->'answers'->n;
    IF a.exercise_profile->>'family'='vocabulary' THEN
     IF jsonb_typeof(chosen) IS DISTINCT FROM 'object' OR jsonb_typeof(chosen->'text') IS DISTINCT FROM 'string' THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
     response_text:=lower(btrim(chosen->>'text'));
     IF char_length(response_text)=0 OR char_length(response_text)>40 THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
     IF response_text=q->>'answerText' THEN correct_count:=correct_count+1; END IF;
    ELSE
    IF jsonb_typeof(chosen) IS DISTINCT FROM 'object' OR jsonb_typeof(chosen->'option') IS DISTINCT FROM 'number'
      OR jsonb_typeof(chosen->'indicator') IS DISTINCT FROM 'number' THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
    IF (chosen->>'option') !~ '^[0-3]$' OR (chosen->>'indicator') !~ '^[0-9]{1,2}$' THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
    IF (chosen->>'indicator')::integer>=jsonb_array_length(q->'parts') OR q->'parts'->>((chosen->>'indicator')::integer)='_____' THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
    IF chosen->'option'=q->'answer' AND chosen->'indicator'=q->'indicator' THEN correct_count:=correct_count+1; END IF;
    END IF;
   END LOOP;
   target:=CASE WHEN correct_count=question_total THEN 2 WHEN correct_count*100>=60*question_total THEN 1 ELSE 0 END;
   SELECT coalesce(sum(awarded_points),0) INTO earned FROM public.spark_study_attempts WHERE student_id=p_student AND learning_day=today;
   SELECT coalesce(sum(awarded_points),0) INTO previous FROM public.spark_study_attempts WHERE student_id=p_student AND exercise_id=a.exercise_id AND learning_day=today;
   award:=least(greatest(0,target-previous),greatest(0,10-earned));
   UPDATE public.spark_study_attempts SET answers=p_body->'answers',correct=correct_count,target_points=target,
    awarded_points=award,learning_day=today,submitted_at=now() WHERE id=a.id RETURNING * INTO a;
   IF award>0 THEN
    INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,note,actor)
     VALUES('study-'||a.id,p_student,award,'self_study',a.exercise_id,correct_count||'/'||question_total||' · '||(a.exercise_profile->>'level')||' English · '||(a.exercise_profile->>'en'),p_student);
    UPDATE public.spark_students SET balance=balance+award WHERE id=p_student;
   END IF;
  END IF;
  RETURN jsonb_build_object('studyResult',a.exercise_profile||jsonb_build_object('id',a.id,'exerciseId',a.exercise_id,
   'questions',a.questions,'answers',a.answers,'correct',a.correct,'total',jsonb_array_length(a.questions),'percent',a.correct*100/jsonb_array_length(a.questions),
   'targetPoints',a.target_points,'awardedPoints',a.awarded_points,'learningDay',a.learning_day,'submittedAt',a.submitted_at));
 END IF;
 RETURN jsonb_build_object('error','INVALID_ACTION','__http',400);
END;
$$;
REVOKE ALL ON FUNCTION public.spark_study_summary(text),public.spark_study_api(text,jsonb) FROM PUBLIC,anon,authenticated;
GRANT EXECUTE ON FUNCTION public.spark_study_summary(text),public.spark_study_api(text,jsonb) TO service_role;

CREATE OR REPLACE FUNCTION public.spark_api(p_session text,p_body jsonb) RETURNS jsonb LANGUAGE plpgsql SECURITY INVOKER SET search_path='' AS $$
DECLARE
 action text:=coalesce(p_body->>'action','read');
 actor_id text; actor_profile jsonb; teacher boolean; result jsonb; study_response jsonb:='{}'::jsonb;
 key text:=p_body->>'requestId'; student text:=p_body->>'studentId'; delta integer; chosen_friends integer:=0; total_cost integer;
 gift public.spark_gifts%ROWTYPE; booking public.spark_redemptions%ROWTYPE;
 hair public.spark_hairstyles%ROWTYPE; hair_item public.spark_hair_items%ROWTYPE; current_avatar public.spark_students%ROWTYPE; chosen_hair_id text; hair_color text;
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
  RETURN jsonb_build_object('ok',true,'delta',delta,'student',(SELECT jsonb_build_object('id',id,'zh',zh,'en',en,'class',class,'no',no,'avatar_style',avatar_style,'avatar_outfit',avatar_outfit,'avatar_hair',avatar_hair,'avatar_hair_color',avatar_hair_color,'avatar_version',avatar_version,'avatar_updated_at',avatar_updated_at) FROM public.spark_students WHERE id=student));
 END IF;
 IF action='login_options' THEN
  IF coalesce(p_body->>'qrToken','')!='' THEN
   SELECT id INTO login_student FROM public.spark_students WHERE token=p_body->>'qrToken';
   IF login_student IS NULL THEN RETURN jsonb_build_object('error','INVALID_QR','__http',404); END IF;
  END IF;
  RETURN jsonb_build_object('classes',(SELECT jsonb_agg(id ORDER BY sort_order) FROM public.spark_classes),
   'students',coalesce((SELECT jsonb_agg(jsonb_build_object('id',id,'zh',zh,'en',en,'class',class,'no',no)||CASE WHEN login_student IS NOT NULL THEN jsonb_build_object('avatar_style',avatar_style,'avatar_outfit',avatar_outfit,'avatar_hair',avatar_hair,'avatar_hair_color',avatar_hair_color,'avatar_version',avatar_version,'avatar_updated_at',avatar_updated_at) ELSE '{}'::jsonb END ORDER BY no,id) FROM public.spark_students WHERE (login_student IS NOT NULL AND id=login_student) OR (login_student IS NULL AND class=p_body->>'classId')),'[]'::jsonb));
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
 IF action IN ('study_start','study_submit') THEN
  IF teacher THEN RETURN jsonb_build_object('error','FORBIDDEN','__http',403); END IF;
  study_response:=public.spark_study_api(actor_id,p_body);
  IF study_response ? 'error' THEN RETURN study_response; END IF;
 ELSIF action IN ('avatar_save','avatar_buy','hair_buy') THEN
  IF teacher THEN RETURN jsonb_build_object('error','FORBIDDEN','__http',403); END IF;
  IF chosen_style IS NULL OR chosen_style NOT IN ('boy','girl') THEN RETURN jsonb_build_object('error','INVALID_AVATAR','__http',400); END IF;
  SELECT * INTO current_avatar FROM public.spark_students WHERE id=actor_id;
  SELECT * INTO outfit FROM public.spark_outfits WHERE id=CASE WHEN action='hair_buy' AND NOT(p_body ? 'outfitId') THEN current_avatar.avatar_outfit ELSE p_body->>'outfitId' END;
  IF outfit.id IS NULL THEN RETURN jsonb_build_object('error','INVALID_AVATAR','__http',400); END IF;
  chosen_hair_id:=CASE WHEN p_body ? 'hairId' THEN p_body->>'hairId' ELSE current_avatar.avatar_hair END;
  SELECT * INTO hair FROM public.spark_hairstyles WHERE id=chosen_hair_id;
  -- Old clients may change avatar style without sending hair fields.
  IF NOT(p_body ? 'hairId') AND hair.style NOT IN ('any',chosen_style) THEN SELECT * INTO hair FROM public.spark_hairstyles WHERE id='original'; END IF;
  IF hair.id IS NULL OR hair.style NOT IN ('any',chosen_style) THEN RETURN jsonb_build_object('error','INVALID_HAIR','__http',400); END IF;
  hair_color:=lower(CASE WHEN p_body ? 'hairColor' THEN p_body->>'hairColor' ELSE current_avatar.avatar_hair_color END);
  IF hair_color IS NULL OR hair_color !~ '^#[0-9a-f]{6}$' THEN RETURN jsonb_build_object('error','INVALID_HAIR_COLOR','__http',400); END IF;
  IF action!='hair_buy' AND hair.cost>0 AND NOT EXISTS(SELECT 1 FROM public.spark_hair_items WHERE student_id=actor_id AND hair_id=hair.id) THEN RETURN jsonb_build_object('error','HAIR_LOCKED','__http',403); END IF;
  IF action='avatar_buy' THEN
   IF outfit.cost=0 THEN RETURN jsonb_build_object('error','FREE_OUTFIT','__http',400); END IF;
   IF key IS NULL OR key !~ '^[a-f0-9-]{36}$' THEN RETURN jsonb_build_object('error','INVALID_REQUEST','__http',400); END IF;
   SELECT * INTO item FROM public.spark_avatar_items WHERE purchase_id=key;
   IF item.student_id IS NOT NULL AND (item.student_id!=actor_id OR item.outfit_id!=outfit.id) THEN RETURN jsonb_build_object('error','REQUEST_CONFLICT','__http',409); END IF;
   IF NOT EXISTS(SELECT 1 FROM public.spark_avatar_items WHERE student_id=actor_id AND outfit_id=outfit.id) THEN
    IF NOT public.spark_outfit_on_sale(outfit.sale_month,now()) THEN RETURN jsonb_build_object('error','OUTFIT_NOT_IN_SEASON','__http',409); END IF;
    IF (SELECT balance FROM public.spark_students WHERE id=actor_id)<outfit.cost THEN RETURN jsonb_build_object('error','INSUFFICIENT_POINTS','__http',409); END IF;
    INSERT INTO public.spark_avatar_items(student_id,outfit_id,purchase_id,cost_paid) VALUES(actor_id,outfit.id,key,outfit.cost);
    INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,actor) VALUES('avatar-'||key,actor_id,-outfit.cost,'avatar',outfit.id,actor_id);
    UPDATE public.spark_students SET balance=balance-outfit.cost WHERE id=actor_id;
   END IF;
  ELSIF outfit.cost>0 AND NOT EXISTS(SELECT 1 FROM public.spark_avatar_items WHERE student_id=actor_id AND outfit_id=outfit.id) THEN RETURN jsonb_build_object('error','OUTFIT_LOCKED','__http',403);
  END IF;
  IF action='hair_buy' THEN
   IF hair.cost=0 THEN RETURN jsonb_build_object('error','FREE_HAIR','__http',400); END IF;
   IF key IS NULL OR key !~ '^[a-f0-9-]{36}$' THEN RETURN jsonb_build_object('error','INVALID_REQUEST','__http',400); END IF;
   SELECT * INTO hair_item FROM public.spark_hair_items WHERE purchase_id=key;
   IF hair_item.student_id IS NOT NULL AND (hair_item.student_id!=actor_id OR hair_item.hair_id!=hair.id) THEN RETURN jsonb_build_object('error','REQUEST_CONFLICT','__http',409); END IF;
   IF NOT EXISTS(SELECT 1 FROM public.spark_hair_items WHERE student_id=actor_id AND hair_id=hair.id) THEN
    IF current_avatar.balance<hair.cost THEN RETURN jsonb_build_object('error','INSUFFICIENT_POINTS','__http',409); END IF;
    INSERT INTO public.spark_hair_items(student_id,hair_id,purchase_id,cost_paid) VALUES(actor_id,hair.id,key,hair.cost);
    INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,actor) VALUES('hair-'||key,actor_id,-hair.cost,'avatar',hair.id,actor_id);
    UPDATE public.spark_students SET balance=balance-hair.cost WHERE id=actor_id;
   END IF;
  END IF;
  UPDATE public.spark_students SET avatar_style=chosen_style,avatar_outfit=outfit.id,avatar_hair=hair.id,avatar_hair_color=hair_color,avatar_version=avatar_version+1,avatar_updated_at=now() WHERE id=actor_id AND (avatar_style!=chosen_style OR avatar_outfit!=outfit.id OR avatar_hair!=hair.id OR avatar_hair_color!=hair_color);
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
  IF p_body ? 'friendCount' THEN
   IF jsonb_typeof(p_body->'friendCount') IS DISTINCT FROM 'number' OR coalesce(p_body->>'friendCount','') !~ '^[01]$' THEN RETURN jsonb_build_object('error','INVALID_FRIEND','__http',400); END IF;
   chosen_friends:=(p_body->>'friendCount')::integer;
  END IF;
  IF teacher THEN RETURN jsonb_build_object('error','FORBIDDEN','__http',403); END IF;
  IF key IS NULL OR key !~ '^[a-f0-9-]{36}$' OR NOT (allowed_slots ? coalesce(selected_slot,'')) THEN RETURN jsonb_build_object('error','INVALID_BOOKING','__http',400); END IF;
  SELECT * INTO booking FROM public.spark_redemptions WHERE id=key;
  IF booking.id IS NOT NULL THEN
   IF booking.student_id!=actor_id OR booking.gift_id!=p_body->>'giftId' OR booking.slot!=selected_slot OR booking.friend_count!=chosen_friends THEN RETURN jsonb_build_object('error','REQUEST_CONFLICT','__http',409); END IF;
  ELSE
   SELECT * INTO gift FROM public.spark_gifts WHERE id=p_body->>'giftId';
   IF gift.id IS NULL THEN RETURN jsonb_build_object('error','INVALID_BOOKING','__http',400); END IF;
   IF NOT gift.active THEN RETURN jsonb_build_object('error','GIFT_UNAVAILABLE','__http',409); END IF;
   IF chosen_friends=1 AND gift.friend_cost<=0 THEN RETURN jsonb_build_object('error','INVALID_FRIEND','__http',400); END IF;
   total_cost:=gift.cost+chosen_friends*gift.friend_cost;
   IF (SELECT balance FROM public.spark_students WHERE id=actor_id)<total_cost THEN RETURN jsonb_build_object('error','INSUFFICIENT_POINTS','__http',409); END IF;
   IF gift.stock IS NOT NULL AND gift.stock<1 THEN RETURN jsonb_build_object('error','OUT_OF_STOCK','__http',409); END IF;
   IF (SELECT count(*) FROM public.spark_redemptions WHERE slot=selected_slot AND status!='cancelled')>=3 THEN RETURN jsonb_build_object('error','SLOT_FULL','__http',409); END IF;
   INSERT INTO public.spark_redemptions(id,student_id,gift_id,cost,slot,friend_count) VALUES(key,actor_id,gift.id,total_cost,selected_slot,chosen_friends);
   INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,note,actor) VALUES('redeem-'||key,actor_id,-total_cost,'redemption',gift.id,CASE WHEN chosen_friends=1 THEN '包括多 1 位朋友 / Includes one extra friend' ELSE '' END,actor_id);
   UPDATE public.spark_students SET balance=balance-total_cost WHERE id=actor_id;
   UPDATE public.spark_gifts SET stock=stock-1 WHERE id=gift.id AND stock IS NOT NULL;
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
    UPDATE public.spark_gifts SET stock=stock+1 WHERE id=booking.gift_id AND stock IS NOT NULL;
   END IF;
  ELSIF booking.status!=(CASE WHEN action='cancel' THEN 'cancelled' ELSE 'collected' END) THEN RETURN jsonb_build_object('error','INVALID_STATUS','__http',409);
  END IF;
 ELSIF action='export' THEN
  IF NOT teacher THEN RETURN jsonb_build_object('error','FORBIDDEN','__http',403); END IF;
 ELSIF action NOT IN ('read','login') THEN RETURN jsonb_build_object('error','INVALID_ACTION','__http',400);
 END IF;
 SELECT jsonb_build_object('user',actor_profile,
 'selfStudy',CASE WHEN teacher THEN null ELSE public.spark_study_summary(actor_id) END,
 'outfits',(SELECT jsonb_agg(to_jsonb(o)||jsonb_build_object('availableToBuy',public.spark_outfit_on_sale(o.sale_month,now())) ORDER BY cost,id) FROM public.spark_outfits o),
 'hairstyles',(SELECT jsonb_agg(to_jsonb(h) ORDER BY sort_order) FROM public.spark_hairstyles h),
 'ownedHairstyles',coalesce((SELECT jsonb_agg(id ORDER BY sort_order) FROM public.spark_hairstyles WHERE cost=0 OR EXISTS(SELECT 1 FROM public.spark_hair_items WHERE student_id=actor_id AND hair_id=id)),'[]'::jsonb),
 'ownedOutfits',coalesce((SELECT jsonb_agg(id ORDER BY id) FROM public.spark_outfits WHERE cost=0 OR EXISTS(SELECT 1 FROM public.spark_avatar_items WHERE student_id=actor_id AND outfit_id=id)),'[]'::jsonb),
 'classes',(SELECT jsonb_agg(id ORDER BY sort_order) FROM public.spark_classes),
 'students',coalesce((SELECT jsonb_agg(to_jsonb(s) ORDER BY id) FROM public.spark_students s WHERE teacher OR id=actor_id),'[]'::jsonb),
 'ledger',coalesce((SELECT jsonb_agg(to_jsonb(l) ORDER BY created_at DESC,id DESC) FROM public.spark_ledger l WHERE teacher OR student_id=actor_id),'[]'::jsonb),
 'redemptions',coalesce((SELECT jsonb_agg(to_jsonb(r) ORDER BY created_at DESC,id DESC) FROM public.spark_redemptions r WHERE teacher OR student_id=actor_id),'[]'::jsonb),
 'gifts',(SELECT jsonb_agg(profile||jsonb_build_object('cost',cost,'stock',stock,'active',active,'sortOrder',sort_order,'friendCost',friend_cost) ORDER BY active DESC,sort_order,cost,id) FROM public.spark_gifts),
 'slots',(SELECT jsonb_agg(jsonb_build_object('slot',v,'remaining',greatest(0,3-(SELECT count(*) FROM public.spark_redemptions WHERE slot=v AND status!='cancelled'))) ORDER BY v) FROM jsonb_array_elements_text(allowed_slots) v),
 'serverTime',now()) INTO result;
 IF action='export' THEN result:=result||jsonb_build_object('schemaVersion',8,'hairItems',(SELECT coalesce(jsonb_agg(to_jsonb(h)),'[]'::jsonb) FROM public.spark_hair_items h),'studyAttempts',(SELECT coalesce(jsonb_agg(to_jsonb(a)),'[]'::jsonb) FROM public.spark_study_attempts a),'exportedAt',now(),'avatarItems',(SELECT coalesce(jsonb_agg(to_jsonb(i)),'[]'::jsonb) FROM public.spark_avatar_items i)); END IF;
 IF action='pin_reset' THEN result:=result||jsonb_build_object('issuedPin',p_body->>'newPin'); END IF;
 RETURN result||study_response;
END;
$$;
REVOKE ALL ON FUNCTION public.spark_api(text,jsonb) FROM PUBLIC,anon,authenticated;
GRANT EXECUTE ON FUNCTION public.spark_api(text,jsonb) TO service_role;
