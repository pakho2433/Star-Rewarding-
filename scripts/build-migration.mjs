import { readFile, writeFile } from "node:fs/promises";
import { identities, gifts, reasons } from "../lib/catalog.ts";
const literal = (v) => "'" + String(v).replaceAll("'", "''") + "'";
let sql = await readFile("supabase/schema.sql", "utf8");
sql +=
  "\nINSERT INTO public.spark_identities(id,profile) VALUES " +
  identities
    .map((i) => `(${literal(i.id)},${literal(JSON.stringify(i))}::jsonb)`)
    .join(",") +
  ";\n";
sql +=
  "INSERT INTO public.spark_students(id,zh,en,class,no,token,color,balance) VALUES " +
  identities
    .filter((i) => i.role === "student")
    .map(
      (i) =>
        `(${[i.id, i.zh, i.en, i.class, i.no, i.token, i.color].map(literal).join(",")},${i.initial})`,
    )
    .join(",") +
  ";\n";
sql +=
  "INSERT INTO public.spark_gifts(id,profile,cost,stock,active,sort_order,friend_cost) VALUES " +
  gifts
    .map(
      (g, i) =>
        `(${literal(g.id)},${literal(JSON.stringify(g))}::jsonb,${g.cost},${g.stock === null ? "NULL" : g.stock},true,${i + 1},${g.friendCost ?? 0})`,
    )
    .join(",") +
  ";\n";
sql +=
  "INSERT INTO public.spark_reasons(id,category,sign) VALUES " +
  reasons
    .map((r) => `(${literal(r.id)},${literal(r.category)},${r.sign})`)
    .join(",") +
  ";\n";
sql +=
  "INSERT INTO public.spark_ledger(id,student_id,delta,category,reason,note,actor,created_at) VALUES " +
  identities
    .filter((i) => i.role === "student")
    .map(
      (i) =>
        `(${literal("seed-" + i.id)},${literal(i.id)},${i.initial},'system','welcome','','system','2026-11-30T00:00:00Z')`,
    )
    .join(",") +
  ";\n";
const path = process.argv[2];
if (!path) throw Error("Pass the CLI-generated migration filename");
await writeFile(path, sql);
