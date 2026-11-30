-- Dedicated test database; all fixture purchases and month changes roll back.
BEGIN;
SELECT pg_advisory_xact_lock(8301130);
DO $$
DECLARE learner text:=repeat(md5(gen_random_uuid()::text),2);
 result jsonb; balance_before integer; count_before integer; current_month integer;
BEGIN
 ASSERT NOT public.spark_outfit_on_sale(12,'2026-11-30 15:59:59+00'),'November Hong Kong boundary closed';
 ASSERT public.spark_outfit_on_sale(12,'2026-11-30 16:00:00+00'),'December Hong Kong boundary opens';
 ASSERT public.spark_outfit_on_sale(12,'2026-12-31 15:59:59+00'),'Last second of December open';
 ASSERT NOT public.spark_outfit_on_sale(12,'2026-12-31 16:00:00+00'),'January Hong Kong boundary closes';
 ASSERT public.spark_outfit_on_sale(NULL,'2027-05-01 00:00:00+00'),'Regular clothes available all year';
 ASSERT NOT has_function_privilege('anon','public.spark_outfit_on_sale(integer,timestamptz)','EXECUTE'),'Anonymous cannot invoke internal helper';
 ASSERT NOT has_function_privilege('authenticated','public.spark_api(text,jsonb)','EXECUTE'),'Direct client cannot bypass API';
 INSERT INTO public.spark_sessions VALUES(learner,'student-02',now()+interval '5 minutes');
 -- A separate fixture ensures this test stays repeatable after December purchases.
 current_month:=extract(month FROM now() AT TIME ZONE 'Asia/Hong_Kong');
 INSERT INTO public.spark_outfits(id,zh,en,cost,sale_month) VALUES('__season_fixture','測試服飾','Test outfit',50,1+current_month%12);
 SELECT balance INTO balance_before FROM public.spark_students WHERE id='student-02';
 SELECT count(*) INTO count_before FROM public.spark_ledger WHERE student_id='student-02';
 result:=public.spark_api(learner,jsonb_build_object('action','avatar_buy','style','boy','outfitId','__season_fixture','requestId',gen_random_uuid()::text,'sale_month',current_month,'availableToBuy',true,'date','2026-12-01'));
 ASSERT result->>'error'='OUTFIT_NOT_IN_SEASON','Forged dates and availability cannot bypass server month';
 ASSERT (SELECT balance=balance_before FROM public.spark_students WHERE id='student-02'),'Closed sale does not deduct points';
 ASSERT (SELECT count(*)=count_before FROM public.spark_ledger WHERE student_id='student-02'),'Closed sale creates no ledger entry';
 result:=public.spark_api(learner,'{"action":"read"}');
 ASSERT (SELECT (o->>'availableToBuy')::boolean=false FROM jsonb_array_elements(result->'outfits') o WHERE o->>'id'='__season_fixture'),'API metadata disables off-season purchase';
 UPDATE public.spark_outfits SET sale_month=current_month WHERE id='__season_fixture';
 result:=public.spark_api(learner,jsonb_build_object('action','avatar_buy','style','boy','outfitId','__season_fixture','requestId',gen_random_uuid()::text));
 ASSERT NOT(result ? 'error'),'Seasonal outfit can be bought during its sale month';
 ASSERT (SELECT balance=balance_before-50 FROM public.spark_students WHERE id='student-02'),'Seasonal purchase costs 50';
 UPDATE public.spark_outfits SET sale_month=1+current_month%12 WHERE id='__season_fixture';
 result:=public.spark_api(learner,'{"action":"avatar_save","style":"girl","outfitId":"uniform"}');
 ASSERT NOT(result ? 'error'),'Can change away from seasonal outfit';
 result:=public.spark_api(learner,'{"action":"avatar_save","style":"girl","outfitId":"__season_fixture"}');
 ASSERT NOT(result ? 'error'),'Owned outfit can be worn outside sale month';
 result:=public.spark_api(learner,jsonb_build_object('action','avatar_buy','style','boy','outfitId','__season_fixture','requestId',gen_random_uuid()::text));
 ASSERT NOT(result ? 'error'),'Owned purchase retry works outside sale month';
 ASSERT (SELECT balance=balance_before-50 FROM public.spark_students WHERE id='student-02'),'Off-season re-equip and retry cannot deduct again';
END;
$$;
ROLLBACK;
SELECT '17 seasonal boundary, availability, ownership and transaction checks passed; all fixtures rolled back.' AS verification;
