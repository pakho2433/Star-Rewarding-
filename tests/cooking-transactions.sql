BEGIN;
SELECT pg_advisory_xact_lock(8301130);
DO $$
DECLARE learner text:=repeat(md5(gen_random_uuid()::text),2); result jsonb; attempt_id text; answers jsonb; n integer; mode text; total_awarded integer:=0;
BEGIN
 INSERT INTO public.spark_identities VALUES('__cooking_fixture','{"id":"__cooking_fixture","role":"student","zh":"Test","en":"Test"}');
 INSERT INTO public.spark_students(id,zh,en,class,no,token,color) VALUES('__cooking_fixture','Test','Test','5A','99',gen_random_uuid()::text,'mint');
 INSERT INTO public.spark_sessions VALUES(learner,'__cooking_fixture',now()+interval '5 minutes');
 FOR n IN 5..10 LOOP
  IF n NOT IN (5,6,9,10) THEN CONTINUE; END IF;
  result:=public.spark_api(learner,'{"action":"study_start","exerciseId":"p5-bk5a-ch5-spell"}');
  attempt_id:=result->'studyAttempt'->>'id';
  SELECT jsonb_agg(jsonb_build_object('text',CASE WHEN ord<=n THEN q->>'answerText' ELSE 'wrong' END) ORDER BY ord) INTO answers FROM public.spark_study_attempts a,jsonb_array_elements(a.questions) WITH ORDINALITY t(q,ord) WHERE a.id=attempt_id;
  result:=public.spark_api(learner,jsonb_build_object('action','study_submit','attemptId',attempt_id,'answers',answers));
  ASSERT (result->'studyResult'->>'correct')::integer=n,'Vocabulary correct count';
  ASSERT (result->'studyResult'->>'total')::integer=10,'Vocabulary total is ten';
  ASSERT (result->'studyResult'->>'targetPoints')::integer=CASE WHEN n=10 THEN 2 WHEN n>=6 THEN 1 ELSE 0 END,'Five fails, six and nine pass, ten is full marks';
 END LOOP;
 ASSERT (SELECT balance=2 FROM public.spark_students WHERE id='__cooking_fixture'),'Repeated spelling tops up only to two points';
 FOREACH mode IN ARRAY ARRAY['match','cloze','listen'] LOOP
  result:=public.spark_api(learner,jsonb_build_object('action','study_start','exerciseId','p5-bk5a-ch5-'||mode));attempt_id:=result->'studyAttempt'->>'id';
  SELECT jsonb_agg(jsonb_build_object('text',q->>'answerText') ORDER BY ord) INTO answers FROM public.spark_study_attempts a,jsonb_array_elements(a.questions) WITH ORDINALITY t(q,ord) WHERE a.id=attempt_id;
  result:=public.spark_api(learner,jsonb_build_object('action','study_submit','attemptId',attempt_id,'answers',answers));
  ASSERT (result->'studyResult'->>'awardedPoints')::integer=2,'Each other cooking mode earns two for full marks';
 END LOOP;
 ASSERT (SELECT balance=8 FROM public.spark_students WHERE id='__cooking_fixture'),'Four cooking modes award eight points';
 result:=public.spark_api(learner,'{"action":"study_start","exerciseId":"p5-simple-present"}');attempt_id:=result->'studyAttempt'->>'id';
 SELECT jsonb_agg(jsonb_build_object('option',q->'answer','indicator',q->'indicator') ORDER BY ord) INTO answers FROM public.spark_study_attempts a,jsonb_array_elements(a.questions) WITH ORDINALITY t(q,ord) WHERE a.id=attempt_id;
 result:=public.spark_api(learner,jsonb_build_object('action','study_submit','attemptId',attempt_id,'answers',answers));
 ASSERT (result->'studyResult'->>'awardedPoints')::integer=2 AND (result->'studyResult'->>'total')::integer=5,'Tense practice retains five-question grading and fills remaining cap';
 result:=public.spark_api(learner,'{"action":"study_start","exerciseId":"p5-bk5a-ch5-match"}');attempt_id:=result->'studyAttempt'->>'id';
 SELECT jsonb_agg(jsonb_build_object('text',q->>'answerText') ORDER BY ord) INTO answers FROM public.spark_study_attempts a,jsonb_array_elements(a.questions) WITH ORDINALITY t(q,ord) WHERE a.id=attempt_id;
 result:=public.spark_api(learner,jsonb_build_object('action','study_submit','attemptId',attempt_id,'answers',answers));
 ASSERT (result->'studyResult'->>'correct')::integer=10 AND (result->'studyResult'->>'awardedPoints')::integer=0,'Vocabulary can continue without points at the daily cap';
 ASSERT (SELECT balance=10 FROM public.spark_students WHERE id='__cooking_fixture'),'Combined vocabulary and tenses cannot exceed ten points';
 ASSERT (SELECT sum(awarded_points)=10 FROM public.spark_study_attempts WHERE student_id='__cooking_fixture'),'Practice history agrees with cap';
 ASSERT (SELECT sum(delta)=10 FROM public.spark_ledger WHERE student_id='__cooking_fixture'),'Reward ledger agrees with cap';
 ASSERT (SELECT count(*)=6 FROM public.spark_ledger WHERE student_id='__cooking_fixture'),'Each positive improvement has one ledger entry';
END;
$$;
ROLLBACK;
SELECT '23 vocabulary threshold, improvement, tense compatibility and shared daily cap checks passed; all fixtures rolled back.' AS verification;
