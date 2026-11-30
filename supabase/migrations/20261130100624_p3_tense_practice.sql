INSERT INTO public.spark_study_exercises(id,profile,questions,sort_order) VALUES
('p3-simple-present','{"id":"p3-simple-present","zh":"一般現在式","en":"Simple present","kind":"simple-present","level":"P3","descriptionZh":"用簡單句子說說每天的習慣，圈出時間提示詞。","descriptionEn":"Talk about daily habits in short sentences. Circle the time clue."}'::jsonb,'[{"parts":["I","_____","milk","every day."],"options":["drink","drinks","drank","am drinking"],"answer":0,"indicator":3,"explanationZh":"Every day 是每天，表示習慣。主語是 I，用 drink。","explanationEn":"Every day tells us it is a habit. Use drink with I."},{"parts":["She","_____","to","school","every morning."],"options":["walk","walked","walks","is walking"],"answer":2,"indicator":4,"explanationZh":"Every morning 是每天早上。主語是 she，walk 要加 s。","explanationEn":"Every morning shows a routine. Add s to walk with she: walks."},{"parts":["We","usually","_____","in","the","park."],"options":["plays","played","are playing","play"],"answer":3,"indicator":1,"explanationZh":"Usually 是通常，表示習慣。主語是 we，用 play。","explanationEn":"Usually tells us it is a habit. Use play with we."},{"parts":["Ben","_____","his","mum","on Saturdays."],"options":["help","helps","helped","is helping"],"answer":1,"indicator":4,"explanationZh":"On Saturdays 是每逢星期六。Ben 是一個人，用 helps。","explanationEn":"On Saturdays means every Saturday. Ben is one person, so use helps."},{"parts":["The","cats","often","_____","on","the","sofa."],"options":["sleep","sleeps","slept","are sleeping"],"answer":0,"indicator":2,"explanationZh":"Often 是經常。The cats 是複數，用 sleep。","explanationEn":"Often tells us it happens regularly. The cats is plural, so use sleep."}]'::jsonb,7),
('p3-present-continuous','{"id":"p3-present-continuous","zh":"現在進行式","en":"Present continuous","kind":"present-continuous","level":"P3","descriptionZh":"用 am / is / are + ing 說說現在正在做的事。","descriptionEn":"Use am / is / are + ing for things happening now."}'::jsonb,'[{"parts":["I","_____","a","book","now."],"options":["read","reads","am reading","was reading"],"answer":2,"indicator":4,"explanationZh":"Now 是現在。I 要配 am，正在閱讀是 am reading。","explanationEn":"Now means it is happening at this moment. Use am reading with I."},{"parts":["Look!","The","boy","_____","in","the","park."],"options":["jumps","is jumping","jumped","are jumping"],"answer":1,"indicator":0,"explanationZh":"Look! 提醒我們看正在發生的事。The boy 是一個人，用 is jumping。","explanationEn":"Look! points to an action happening now. Use is jumping with the boy."},{"parts":["The","girls","_____","now."],"options":["sings","sang","is singing","are singing"],"answer":3,"indicator":3,"explanationZh":"Now 表示現在。The girls 是複數，用 are singing。","explanationEn":"Now tells us the action is happening now. Use are singing with the girls."},{"parts":["Mum","_____","dinner","at the moment."],"options":["is cooking","cooks","cooked","are cooking"],"answer":0,"indicator":3,"explanationZh":"At the moment 是此刻。Mum 是一個人，用 is cooking。","explanationEn":"At the moment means now. Use is cooking with Mum."},{"parts":["Listen!","The","dog","_____","at","the","door."],"options":["barks","barked","is barking","are barking"],"answer":2,"indicator":0,"explanationZh":"Listen! 提醒我們聽正在發生的聲音。The dog 用 is barking。","explanationEn":"Listen! points to a sound happening now. Use is barking with the dog."}]'::jsonb,8),
('p3-simple-past','{"id":"p3-simple-past","zh":"一般過去式","en":"Simple past","kind":"simple-past","level":"P3","descriptionZh":"學習常用過去式，圈出 yesterday、last night 等提示詞。","descriptionEn":"Try common past forms. Circle clues like yesterday and last night."}'::jsonb,'[{"parts":["I","_____","TV","yesterday."],"options":["watch","watched","watches","am watching"],"answer":1,"indicator":3,"explanationZh":"Yesterday 是昨天，事情已發生。Watch 的過去式是 watched。","explanationEn":"Yesterday is a past time. The past form of watch is watched."},{"parts":["Sam","_____","football","last Sunday."],"options":["plays","play","is playing","played"],"answer":3,"indicator":3,"explanationZh":"Last Sunday 是上星期日。Play 的過去式是 played。","explanationEn":"Last Sunday is a past time. Use played."},{"parts":["We","_____","to","the","park","yesterday."],"options":["went","go","goes","are going"],"answer":0,"indicator":5,"explanationZh":"Yesterday 表示過去。Go 的過去式是不規則的 went。","explanationEn":"Yesterday points to the past. The past form of go is went."},{"parts":["Mum","_____","a","cake","last night."],"options":["make","makes","made","is making"],"answer":2,"indicator":4,"explanationZh":"Last night 是昨晚。Make 的過去式是 made。","explanationEn":"Last night is a past time. The past form of make is made."},{"parts":["The","children","_____","their","room","two days ago."],"options":["clean","cleaned","cleans","are cleaning"],"answer":1,"indicator":5,"explanationZh":"Two days ago 是兩天前。Clean 的過去式是 cleaned。","explanationEn":"Two days ago is in the past. Use cleaned."}]'::jsonb,9);

CREATE OR REPLACE FUNCTION public.spark_study_summary(p_student text) RETURNS jsonb LANGUAGE sql STABLE SECURITY INVOKER SET search_path='' AS $$
 SELECT jsonb_build_object(
  'day',(now() AT TIME ZONE 'Asia/Hong_Kong')::date,
  'nextResetAt',(((now() AT TIME ZONE 'Asia/Hong_Kong')::date+1)::timestamp AT TIME ZONE 'Asia/Hong_Kong'),
  'dailyLimit',10,
  'dailyPoints',coalesce((SELECT sum(awarded_points) FROM public.spark_study_attempts WHERE student_id=p_student AND learning_day=(now() AT TIME ZONE 'Asia/Hong_Kong')::date),0),
  'exercises',coalesce((SELECT jsonb_agg(e.profile||jsonb_build_object(
    'id',e.id,'questionCount',jsonb_array_length(e.questions),
    'todayPoints',coalesce((SELECT sum(awarded_points) FROM public.spark_study_attempts WHERE student_id=p_student AND exercise_id=e.id AND learning_day=(now() AT TIME ZONE 'Asia/Hong_Kong')::date),0),
    'todayBest', (SELECT max(correct)*100/5 FROM public.spark_study_attempts WHERE student_id=p_student AND exercise_id=e.id AND learning_day=(now() AT TIME ZONE 'Asia/Hong_Kong')::date)
  ) ORDER BY e.sort_order) FROM public.spark_study_exercises e WHERE e.active),'[]'::jsonb),
  'recent',coalesce((SELECT jsonb_agg(r ORDER BY "submittedAt" DESC,id DESC) FROM (
    SELECT id,exercise_id AS "exerciseId",exercise_profile->>'zh' AS zh,exercise_profile->>'en' AS en,exercise_profile->>'level' AS level,correct,5 AS total,
      awarded_points AS "awardedPoints",target_points AS "targetPoints",submitted_at AS "submittedAt",learning_day AS "learningDay"
    FROM public.spark_study_attempts WHERE student_id=p_student AND submitted_at IS NOT NULL ORDER BY submitted_at DESC,id DESC LIMIT 12
  ) r),'[]'::jsonb)
 );
$$;

CREATE OR REPLACE FUNCTION public.spark_study_api(p_student text,p_body jsonb) RETURNS jsonb LANGUAGE plpgsql SECURITY INVOKER SET search_path='' AS $$
DECLARE
 action text:=p_body->>'action'; ex public.spark_study_exercises%ROWTYPE; a public.spark_study_attempts%ROWTYPE;
 q jsonb; options jsonb; snapshot jsonb:='[]'::jsonb; chosen jsonb; n integer; answer_index integer;
 correct_count integer:=0; target integer; earned integer; previous integer; award integer;
 today date:=(now() AT TIME ZONE 'Asia/Hong_Kong')::date;
BEGIN
 -- The parent API authenticates p_student and holds the shared write lock.
 IF action='study_start' THEN
  SELECT * INTO ex FROM public.spark_study_exercises WHERE id=p_body->>'exerciseId' AND active;
  IF ex.id IS NULL THEN RETURN jsonb_build_object('error','INVALID_EXERCISE','__http',404); END IF;
  SELECT * INTO a FROM public.spark_study_attempts WHERE student_id=p_student AND exercise_id=ex.id AND submitted_at IS NULL;
  IF a.id IS NULL THEN
   FOR q IN SELECT value FROM jsonb_array_elements(ex.questions) LOOP
    SELECT jsonb_agg(value ORDER BY random()) INTO options FROM jsonb_array_elements(q->'options');
    SELECT ordinality::integer-1 INTO answer_index FROM jsonb_array_elements(options) WITH ORDINALITY WHERE value=q->'options'->(q->>'answer')::integer;
    snapshot:=snapshot||jsonb_build_array(q||jsonb_build_object('options',options,'answer',answer_index));
   END LOOP;
   INSERT INTO public.spark_study_attempts(id,student_id,exercise_id,exercise_profile,questions)
     VALUES(gen_random_uuid()::text,p_student,ex.id,ex.profile,snapshot) RETURNING * INTO a;
  END IF;
  RETURN jsonb_build_object('studyAttempt',a.exercise_profile||jsonb_build_object('id',a.id,'exerciseId',a.exercise_id,
   'questions',(SELECT jsonb_agg(value-'answer'-'indicator'-'explanationZh'-'explanationEn' ORDER BY ordinality) FROM jsonb_array_elements(a.questions) WITH ORDINALITY)));
 ELSIF action='study_submit' THEN
  SELECT * INTO a FROM public.spark_study_attempts WHERE id=p_body->>'attemptId' AND student_id=p_student FOR UPDATE;
  IF a.id IS NULL THEN RETURN jsonb_build_object('error','INVALID_ATTEMPT','__http',404); END IF;
  IF a.submitted_at IS NOT NULL THEN
   IF a.answers IS DISTINCT FROM p_body->'answers' THEN RETURN jsonb_build_object('error','REQUEST_CONFLICT','__http',409); END IF;
  ELSE
   IF jsonb_typeof(p_body->'answers') IS DISTINCT FROM 'array' THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
   IF jsonb_array_length(p_body->'answers')!=jsonb_array_length(a.questions) THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
   FOR n IN 0..jsonb_array_length(a.questions)-1 LOOP
    q:=a.questions->n; chosen:=p_body->'answers'->n;
    IF jsonb_typeof(chosen) IS DISTINCT FROM 'object' OR jsonb_typeof(chosen->'option') IS DISTINCT FROM 'number'
      OR jsonb_typeof(chosen->'indicator') IS DISTINCT FROM 'number' THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
    IF (chosen->>'option') !~ '^[0-3]$' OR (chosen->>'indicator') !~ '^[0-9]{1,2}$' THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
    IF (chosen->>'indicator')::integer>=jsonb_array_length(q->'parts') OR q->'parts'->>((chosen->>'indicator')::integer)='_____' THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
    IF chosen->'option'=q->'answer' AND chosen->'indicator'=q->'indicator' THEN correct_count:=correct_count+1; END IF;
   END LOOP;
   target:=CASE WHEN correct_count=5 THEN 2 WHEN correct_count>=3 THEN 1 ELSE 0 END;
   SELECT coalesce(sum(awarded_points),0) INTO earned FROM public.spark_study_attempts WHERE student_id=p_student AND learning_day=today;
   SELECT coalesce(sum(awarded_points),0) INTO previous FROM public.spark_study_attempts WHERE student_id=p_student AND exercise_id=a.exercise_id AND learning_day=today;
   award:=least(greatest(0,target-previous),greatest(0,10-earned));
   UPDATE public.spark_study_attempts SET answers=p_body->'answers',correct=correct_count,target_points=target,
    awarded_points=award,learning_day=today,submitted_at=now() WHERE id=a.id RETURNING * INTO a;
   IF award>0 THEN
    INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,note,actor)
     VALUES('study-'||a.id,p_student,award,'self_study',a.exercise_id,correct_count||'/5 · '||(a.exercise_profile->>'level')||' English · '||(a.exercise_profile->>'en'),p_student);
    UPDATE public.spark_students SET balance=balance+award WHERE id=p_student;
   END IF;
  END IF;
  RETURN jsonb_build_object('studyResult',a.exercise_profile||jsonb_build_object('id',a.id,'exerciseId',a.exercise_id,
   'questions',a.questions,'answers',a.answers,'correct',a.correct,'total',5,'percent',a.correct*100/5,
   'targetPoints',a.target_points,'awardedPoints',a.awarded_points,'learningDay',a.learning_day,'submittedAt',a.submitted_at));
 END IF;
 RETURN jsonb_build_object('error','INVALID_ACTION','__http',400);
END;
$$;
REVOKE ALL ON FUNCTION public.spark_study_summary(text),public.spark_study_api(text,jsonb) FROM PUBLIC,anon,authenticated;
GRANT EXECUTE ON FUNCTION public.spark_study_summary(text),public.spark_study_api(text,jsonb) TO service_role;
