INSERT INTO public.spark_study_exercises(id,profile,questions,sort_order) VALUES
('p5-bk5a-grammar-quantifiers','{"id":"p5-bk5a-grammar-quantifiers","zh":"Set 1：數量詞","en":"Set 1: Quantifiers","kind":"grammar","family":"grammar","format":"quantifiers","level":"P5","unit":"BK 5A · Grammar","descriptionZh":"看數量提示，選擇 a few、a little 或 a lot of。","descriptionEn":"Use quantity clues to choose a few, a little or a lot of."}'::jsonb,'[{"prompt":"There are only three beans on the plate. There are _____ beans.","visual":"🫘 🫘 🫘","cue":"Only three · 少量","options":["a few","a little","a lot of"],"answerText":"a few","explanationZh":"beans 是可數名詞複數，only three 表示少量，用 a few。","explanationEn":"Beans are countable. Only three is a small number, so use a few."},{"prompt":"There is only a small spoonful of milk in the cup. There is _____ milk.","visual":"🥄 🥛","cue":"One small spoonful · 少量","options":["a few","a little","a lot of"],"answerText":"a little","explanationZh":"milk 是不可數名詞，一小匙是少量，用 a little。","explanationEn":"Milk is uncountable. A small spoonful is a small amount, so use a little."},{"prompt":"The bowl is full of beans. There are _____ beans, enough for twenty people.","visual":"🫘 🫘 🫘 🫘 🫘 🫘 🫘 🫘","cue":"A full bowl for twenty people · 大量","options":["a few","a little","a lot of"],"answerText":"a lot of","explanationZh":"beans 是可數名詞，但題目描述大量，用 a lot of。","explanationEn":"A full bowl for twenty people is a large number of beans. Use a lot of."},{"prompt":"We have three full bottles of milk, enough for the whole class. We have _____ milk.","visual":"🥛 🥛 🥛","cue":"Three full bottles for the class · 大量","options":["a few","a little","a lot of"],"answerText":"a lot of","explanationZh":"milk 是不可數名詞，大量亦可用 a lot of。","explanationEn":"Three full bottles for a class is a large amount of milk. A lot of works with uncountable nouns too."},{"prompt":"I need only two eggs for this cake. I need _____ eggs.","visual":"🥚 🥚","cue":"Only two · 少量","options":["a few","a little","a lot of"],"answerText":"a few","explanationZh":"eggs 是可數名詞複數，兩隻是少量，用 a few。","explanationEn":"Eggs are countable. Only two is a small number, so use a few."},{"prompt":"Add just half a teaspoon of salt. Add _____ salt.","visual":"🥄 🧂","cue":"Half a teaspoon · 少量","options":["a few","a little","a lot of"],"answerText":"a little","explanationZh":"salt 是不可數名詞，半茶匙是少量，用 a little。","explanationEn":"Salt is uncountable. Half a teaspoon is a small amount, so use a little."},{"prompt":"We made fifty sandwiches for the party. We made _____ sandwiches.","visual":"🥪 🥪 🥪 🥪 🥪 🥪","cue":"Fifty sandwiches · 大量","options":["a few","a little","a lot of"],"answerText":"a lot of","explanationZh":"五十份三文治是大量，用 a lot of。","explanationEn":"Fifty sandwiches is a large number, so use a lot of."},{"prompt":"Put just three apple slices on top. Put _____ apple slices on top.","visual":"🍎 🍎 🍎","cue":"Only three slices · 少量","options":["a few","a little","a lot of"],"answerText":"a few","explanationZh":"apple slices 是可數名詞複數，三片是少量，用 a few。","explanationEn":"Apple slices are countable. Just three is a small number, so use a few."},{"prompt":"Pour only one teaspoon of oil into the pan. Pour _____ oil into the pan.","visual":"🥄 🫗","cue":"Only one teaspoon · 少量","options":["a few","a little","a lot of"],"answerText":"a little","explanationZh":"oil 是不可數名詞，一茶匙是少量，用 a little。","explanationEn":"Oil is uncountable. Only one teaspoon is a small amount, so use a little."},{"prompt":"The huge pot is full of soup, enough for thirty people. There is _____ soup.","visual":"🍲 🍲 🍲","cue":"A huge pot for thirty people · 大量","options":["a few","a little","a lot of"],"answerText":"a lot of","explanationZh":"soup 是不可數名詞，足夠三十人喝是大量，用 a lot of。","explanationEn":"A huge pot for thirty people is a large amount of soup. Use a lot of."}]'::jsonb,14),
('p5-bk5a-grammar-sequence','{"id":"p5-bk5a-grammar-sequence","zh":"Set 2：步驟連接詞","en":"Set 2: Adverbs of sequence","kind":"grammar","family":"grammar","format":"sequence","level":"P5","unit":"BK 5A · Grammar","descriptionZh":"跟著兩份食譜，練習 First、Then、Next、After that、Finally。","descriptionEn":"Follow two recipes with First, Then, Next, After that and Finally."}'::jsonb,'[{"prompt":"_____, wash the fruit.","visual":"🥗","recipeTitle":"Make a fruit salad","recipeTitleZh":"製作水果沙律","steps":["wash the fruit.","peel the banana.","slice the banana and apples.","mix the fruit in a bowl.","serve the fruit salad."],"step":1,"options":["First","Then","Next","After that","Finally"],"answerText":"first","acceptedAnswers":["first"],"explanationZh":"這是第一個步驟，用 First。","explanationEn":"This is the first step. Use First."},{"prompt":"_____, peel the banana.","visual":"🥗","recipeTitle":"Make a fruit salad","recipeTitleZh":"製作水果沙律","steps":["wash the fruit.","peel the banana.","slice the banana and apples.","mix the fruit in a bowl.","serve the fruit salad."],"step":2,"options":["First","Then","Next","After that","Finally"],"answerText":"then","acceptedAnswers":["then","next","after that"],"explanationZh":"這是中間步驟，Then、Next、After that 均可，意思是「接著」。不需要每個詞只用一次。","explanationEn":"Then, Next and After that can all introduce a following middle step. Each can be used more than once."},{"prompt":"_____, slice the banana and apples.","visual":"🥗","recipeTitle":"Make a fruit salad","recipeTitleZh":"製作水果沙律","steps":["wash the fruit.","peel the banana.","slice the banana and apples.","mix the fruit in a bowl.","serve the fruit salad."],"step":3,"options":["First","Then","Next","After that","Finally"],"answerText":"next","acceptedAnswers":["then","next","after that"],"explanationZh":"這是中間步驟，Then、Next、After that 均可，意思是「接著」。不需要每個詞只用一次。","explanationEn":"Then, Next and After that can all introduce a following middle step. Each can be used more than once."},{"prompt":"_____, mix the fruit in a bowl.","visual":"🥗","recipeTitle":"Make a fruit salad","recipeTitleZh":"製作水果沙律","steps":["wash the fruit.","peel the banana.","slice the banana and apples.","mix the fruit in a bowl.","serve the fruit salad."],"step":4,"options":["First","Then","Next","After that","Finally"],"answerText":"after that","acceptedAnswers":["then","next","after that"],"explanationZh":"這是中間步驟，Then、Next、After that 均可，意思是「接著」。不需要每個詞只用一次。","explanationEn":"Then, Next and After that can all introduce a following middle step. Each can be used more than once."},{"prompt":"_____, serve the fruit salad.","visual":"🥗","recipeTitle":"Make a fruit salad","recipeTitleZh":"製作水果沙律","steps":["wash the fruit.","peel the banana.","slice the banana and apples.","mix the fruit in a bowl.","serve the fruit salad."],"step":5,"options":["First","Then","Next","After that","Finally"],"answerText":"finally","acceptedAnswers":["finally"],"explanationZh":"這是最後一個步驟，用 Finally。","explanationEn":"This is the last step. Use Finally."},{"prompt":"_____, put two slices of bread on a plate.","visual":"🥪","recipeTitle":"Make a cheese sandwich","recipeTitleZh":"製作芝士三文治","steps":["put two slices of bread on a plate.","spread a little butter on the bread.","put a slice of cheese on one slice of bread.","put the other slice of bread on top.","cut the sandwich in half and serve it."],"step":1,"options":["First","Then","Next","After that","Finally"],"answerText":"first","acceptedAnswers":["first"],"explanationZh":"這是第一個步驟，用 First。","explanationEn":"This is the first step. Use First."},{"prompt":"_____, spread a little butter on the bread.","visual":"🥪","recipeTitle":"Make a cheese sandwich","recipeTitleZh":"製作芝士三文治","steps":["put two slices of bread on a plate.","spread a little butter on the bread.","put a slice of cheese on one slice of bread.","put the other slice of bread on top.","cut the sandwich in half and serve it."],"step":2,"options":["First","Then","Next","After that","Finally"],"answerText":"then","acceptedAnswers":["then","next","after that"],"explanationZh":"這是中間步驟，Then、Next、After that 均可，意思是「接著」。不需要每個詞只用一次。","explanationEn":"Then, Next and After that can all introduce a following middle step. Each can be used more than once."},{"prompt":"_____, put a slice of cheese on one slice of bread.","visual":"🥪","recipeTitle":"Make a cheese sandwich","recipeTitleZh":"製作芝士三文治","steps":["put two slices of bread on a plate.","spread a little butter on the bread.","put a slice of cheese on one slice of bread.","put the other slice of bread on top.","cut the sandwich in half and serve it."],"step":3,"options":["First","Then","Next","After that","Finally"],"answerText":"next","acceptedAnswers":["then","next","after that"],"explanationZh":"這是中間步驟，Then、Next、After that 均可，意思是「接著」。不需要每個詞只用一次。","explanationEn":"Then, Next and After that can all introduce a following middle step. Each can be used more than once."},{"prompt":"_____, put the other slice of bread on top.","visual":"🥪","recipeTitle":"Make a cheese sandwich","recipeTitleZh":"製作芝士三文治","steps":["put two slices of bread on a plate.","spread a little butter on the bread.","put a slice of cheese on one slice of bread.","put the other slice of bread on top.","cut the sandwich in half and serve it."],"step":4,"options":["First","Then","Next","After that","Finally"],"answerText":"after that","acceptedAnswers":["then","next","after that"],"explanationZh":"這是中間步驟，Then、Next、After that 均可，意思是「接著」。不需要每個詞只用一次。","explanationEn":"Then, Next and After that can all introduce a following middle step. Each can be used more than once."},{"prompt":"_____, cut the sandwich in half and serve it.","visual":"🥪","recipeTitle":"Make a cheese sandwich","recipeTitleZh":"製作芝士三文治","steps":["put two slices of bread on a plate.","spread a little butter on the bread.","put a slice of cheese on one slice of bread.","put the other slice of bread on top.","cut the sandwich in half and serve it."],"step":5,"options":["First","Then","Next","After that","Finally"],"answerText":"finally","acceptedAnswers":["finally"],"explanationZh":"這是最後一個步驟，用 Finally。","explanationEn":"This is the last step. Use Finally."}]'::jsonb,15);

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
   IF ex.profile->>'family'='grammar' THEN
    snapshot:=ex.questions; -- Preserve the numbered recipe order.
   ELSIF ex.profile->>'family'='vocabulary' THEN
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
   'questions',(SELECT jsonb_agg(value-'answer'-'indicator'-'acceptedAnswers'-'answerText'-'transcript'-'explanationZh'-'explanationEn' ORDER BY ordinality) FROM jsonb_array_elements(a.questions) WITH ORDINALITY))||CASE WHEN a.exercise_profile->>'format' IN ('match','cloze') THEN jsonb_build_object('wordBank',(SELECT jsonb_agg(qv->'answerText' ORDER BY qv->>'answerText') FROM jsonb_array_elements(a.questions) qv)) ELSE '{}'::jsonb END);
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
    IF a.exercise_profile->>'family' IN ('vocabulary','grammar') THEN
     IF jsonb_typeof(chosen) IS DISTINCT FROM 'object' OR jsonb_typeof(chosen->'text') IS DISTINCT FROM 'string' THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
     response_text:=lower(btrim(chosen->>'text'));
     IF char_length(response_text)=0 OR char_length(response_text)>40 THEN RETURN jsonb_build_object('error','INCOMPLETE_EXERCISE','__http',400); END IF;
     IF response_text=q->>'answerText' OR (a.exercise_profile->>'family'='grammar' AND (q->'acceptedAnswers') ? response_text) THEN correct_count:=correct_count+1; END IF;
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
