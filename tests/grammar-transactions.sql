BEGIN;
SELECT pg_advisory_xact_lock(8301130);
DO $$
DECLARE learner text:=repeat(md5(gen_random_uuid()::text),2); result jsonb; aid text; answers jsonb; n integer; phrase text; mode text;
BEGIN
 INSERT INTO public.spark_identities VALUES('__grammar_fixture','{"id":"__grammar_fixture","role":"student","zh":"Test","en":"Test"}');
 INSERT INTO public.spark_students(id,zh,en,class,no,token,color) VALUES('__grammar_fixture','Test','Test','5A','99',gen_random_uuid()::text,'mint');
 INSERT INTO public.spark_sessions VALUES(learner,'__grammar_fixture',now()+interval '5 minutes');
 FOR n IN 5..10 LOOP
  IF n NOT IN (5,6,9,10) THEN CONTINUE; END IF;
  result:=public.spark_api(learner,'{"action":"study_start","exerciseId":"p5-bk5a-grammar-quantifiers"}');aid:=result->'studyAttempt'->>'id';
  SELECT jsonb_agg(jsonb_build_object('text',CASE WHEN ord<=n THEN q->>'answerText' ELSE 'wrong' END) ORDER BY ord) INTO answers FROM public.spark_study_attempts a,jsonb_array_elements(a.questions) WITH ORDINALITY t(q,ord) WHERE a.id=aid;
  result:=public.spark_api(learner,jsonb_build_object('action','study_submit','attemptId',aid,'answers',answers));
  ASSERT (result->'studyResult'->>'correct')::integer=n,'Grammar correct count';
  ASSERT (result->'studyResult'->>'targetPoints')::integer=CASE WHEN n=10 THEN 2 WHEN n>=6 THEN 1 ELSE 0 END,'Grammar threshold 5/6/9/10';
 END LOOP;
 ASSERT (SELECT balance=2 FROM public.spark_students WHERE id='__grammar_fixture'),'Grammar retry tops up only to two';
 FOREACH phrase IN ARRAY ARRAY['then','next','after that'] LOOP
  result:=public.spark_api(learner,'{"action":"study_start","exerciseId":"p5-bk5a-grammar-sequence"}');aid:=result->'studyAttempt'->>'id';
  SELECT jsonb_agg(jsonb_build_object('text',CASE WHEN (q->>'step')::integer IN (1,5) THEN q->>'answerText' ELSE phrase END) ORDER BY ord) INTO answers FROM public.spark_study_attempts a,jsonb_array_elements(a.questions) WITH ORDINALITY t(q,ord) WHERE a.id=aid;
  result:=public.spark_api(learner,jsonb_build_object('action','study_submit','attemptId',aid,'answers',answers));
  ASSERT (result->'studyResult'->>'correct')::integer=10,'All three middle sequence phrases accepted';
 END LOOP;
 ASSERT (SELECT balance=4 FROM public.spark_students WHERE id='__grammar_fixture'),'Sequence repeats earn only two total';
 result:=public.spark_api(learner,'{"action":"study_start","exerciseId":"p5-bk5a-grammar-sequence"}');aid:=result->'studyAttempt'->>'id';
 SELECT jsonb_agg(jsonb_build_object('text','first') ORDER BY ord) INTO answers FROM public.spark_study_attempts a,jsonb_array_elements(a.questions) WITH ORDINALITY t(q,ord) WHERE a.id=aid;
 result:=public.spark_api(learner,jsonb_build_object('action','study_submit','attemptId',aid,'answers',answers));
 ASSERT (result->'studyResult'->>'correct')::integer=2,'First is rejected for middle and final steps';
 FOREACH mode IN ARRAY ARRAY['match','spell','cloze'] LOOP
  result:=public.spark_api(learner,jsonb_build_object('action','study_start','exerciseId','p5-bk5a-ch5-'||mode));aid:=result->'studyAttempt'->>'id';
  SELECT jsonb_agg(jsonb_build_object('text',q->>'answerText') ORDER BY ord) INTO answers FROM public.spark_study_attempts a,jsonb_array_elements(a.questions) WITH ORDINALITY t(q,ord) WHERE a.id=aid;
  result:=public.spark_api(learner,jsonb_build_object('action','study_submit','attemptId',aid,'answers',answers));
  ASSERT (result->'studyResult'->>'awardedPoints')::integer=2,'Vocabulary shares grammar daily total';
 END LOOP;
 result:=public.spark_api(learner,'{"action":"study_start","exerciseId":"p5-simple-present"}');aid:=result->'studyAttempt'->>'id';
 SELECT jsonb_agg(jsonb_build_object('option',q->'answer','indicator',q->'indicator') ORDER BY ord) INTO answers FROM public.spark_study_attempts a,jsonb_array_elements(a.questions) WITH ORDINALITY t(q,ord) WHERE a.id=aid;
 result:=public.spark_api(learner,jsonb_build_object('action','study_submit','attemptId',aid,'answers',answers));
 ASSERT (result->'studyResult'->>'correct')::integer=5 AND (result->'studyResult'->>'awardedPoints')::integer=0,'Tenses still grade correctly and cannot exceed shared cap';
 ASSERT (SELECT balance=10 FROM public.spark_students WHERE id='__grammar_fixture'),'Grammar plus vocabulary and tenses capped at ten';
 ASSERT (SELECT sum(delta)=10 FROM public.spark_ledger WHERE student_id='__grammar_fixture'),'Reward ledger agrees with shared cap';
END;
$$;
ROLLBACK;
SELECT '20 grammar threshold, synonym, improvement and shared cap assertions passed; all fixtures rolled back.' AS verification;
