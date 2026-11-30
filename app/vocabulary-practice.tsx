import { useEffect, useRef, useState } from "react";
import {
  ArrowLeft,
  ArrowRight,
  BookOpen,
  Camera,
  Check,
  ChefHat,
  Headphones,
  Pencil,
  RotateCcw,
  Star,
  Volume2,
} from "lucide-react";
import type { StudyResponse } from "./self-study";
import "./vocabulary.css";
type Lang = "zh" | "en";
export type VocabularyQuestion = {
  photo: number;
  audioIndex: number;
  hintLength: number;
  prompt: string;
  answerText?: string;
  transcript?: string;
  explanationZh?: string;
  explanationEn?: string;
};
export type VocabularyAttempt = {
  id: string;
  exerciseId: string;
  zh: string;
  en: string;
  level: string;
  family: "vocabulary";
  format: string;
  unit: string;
  questions: VocabularyQuestion[];
  wordBank?: string[];
};
export type VocabularyResult = VocabularyAttempt & {
  answers: { text: string }[];
  correct: number;
  total: number;
  percent: number;
  targetPoints: number;
  awardedPoints: number;
  learningDay: string;
  submittedAt: string;
};
type ExerciseInfo = {
  id: string;
  zh: string;
  en: string;
  format?: string;
  descriptionZh: string;
  descriptionEn: string;
  todayPoints: number;
  questionCount: number;
};
const photos = [
  ["鍋內的雞蛋和沸騰的水", "Eggs in a pot of bubbling water"],
  ["平底鍋內的雞蛋和油", "An egg in a frying pan with oil"],
  ["蒸盤上的魚及水蒸氣", "A fish above water on a steaming rack"],
  ["砧板上的紅蘿蔔小塊", "A carrot cut into small pieces on a board"],
  ["薄薄的青瓜圓片", "Thin round cucumber pieces on a board"],
  ["薯仔、削皮器及薯皮", "A potato, a peeler and curls of skin"],
  ["拂蛋器和蛋液", "Eggs being stirred quickly with a whisk"],
  ["碗內的麵粉、奶和木匙", "Flour and milk combined with a wooden spoon"],
  ["水由水壺流入杯內", "Water flowing from a jug into a glass"],
  ["香草由手指間散落湯面", "Small amounts of herbs scattered over soup"],
];
export function CookingPhoto({
  index,
  label,
  lang = "en",
}: {
  index: number;
  label?: string;
  lang?: Lang;
}) {
  return (
    <div
      role="img"
      aria-label={
        label ?? photos[index]?.[lang === "zh" ? 0 : 1] ?? "Cooking photo"
      }
      className="cooking-photo"
      data-photo={index}
      style={{
        backgroundImage: `url("${import.meta.env.BASE_URL}cooking/photos.png")`,
        backgroundPosition: `${((index % 4) * 100) / 3}% ${Math.floor(index / 4) * 50}%`,
      }}
    />
  );
}
function SentenceAudio({ index, lang }: { index: number; lang: Lang }) {
  const player = useRef<HTMLAudioElement>(null);
  const [slow, setSlow] = useState(false),
    [error, setError] = useState(false);
  const t = (zh: string, en: string) => (lang === "zh" ? zh : en);
  return (
    <div className="cooking-audio">
      <span className="cooking-audio-icon">
        <Headphones size={31} />
      </span>
      <h4>{t("聽一聽這個句子", "Listen to the sentence")}</h4>
      <audio
        ref={player}
        key={index}
        controls
        preload="none"
        src={`${import.meta.env.BASE_URL}cooking/sentence-${String(index + 1).padStart(2, "0")}.wav`}
        aria-label={t("英語句子錄音", "English sentence recording")}
        onLoadedMetadata={() => {
          if (player.current) player.current.playbackRate = slow ? 0.75 : 1;
        }}
        onError={() => setError(true)}
      />
      <div>
        <button
          type="button"
          className="button secondary"
          onClick={() => {
            if (player.current) {
              player.current.currentTime = 0;
              player.current.playbackRate = slow ? 0.75 : 1;
              void player.current.play().catch(() => setError(true));
            }
          }}
        >
          <Volume2 size={16} />
          {t("播放／重播", "Play / Replay")}
        </button>
        <button
          type="button"
          className="button secondary"
          aria-pressed={slow}
          onClick={() => {
            setSlow(!slow);
            if (player.current) player.current.playbackRate = !slow ? 0.75 : 1;
          }}
        >
          {slow ? t("慢速 0.75×", "Slow 0.75×") : t("正常 1×", "Normal 1×")}
        </button>
      </div>
      {error && (
        <p role="alert">
          {t(
            "錄音暫時未能播放，請檢查網絡後重試。",
            "Audio could not play. Check your connection and try again.",
          )}
        </p>
      )}
    </div>
  );
}
export function VocabularyUnit({
  exercises,
  lang,
  busy,
  onStart,
}: {
  exercises: ExerciseInfo[];
  lang: Lang;
  busy: boolean;
  onStart: (id: string) => void;
}) {
  if (!exercises.length) return null;
  const t = (zh: string, en: string) => (lang === "zh" ? zh : en);
  const icons: Record<string, typeof BookOpen> = {
    match: BookOpen,
    spell: Camera,
    cloze: Pencil,
    listen: Headphones,
  };
  return (
    <section className="cooking-unit" aria-labelledby="cooking-unit-title">
      <div className="cooking-unit-heading">
        <div>
          <span className="study-eyebrow">P5 · BK 5A · CHAPTER 5</span>
          <h3 id="cooking-unit-title">
            <ChefHat size={30} />
            {t("Cooking Lab 烹飪詞彙小廚房", "Cooking Lab")}
          </h3>
          <p>
            {t(
              "10 個 cooking verbs，4 種方式，學會再用。",
              "10 cooking verbs. Four ways to learn and use them.",
            )}
          </p>
        </div>
        <span className="cooking-sticker">
          VOCAB
          <br />
          KITCHEN ✦
        </span>
      </div>
      <div className="cooking-unit-photos" aria-hidden="true">
        {[0, 1, 4].map((i) => (
          <CookingPhoto key={i} index={i} />
        ))}
      </div>
      <div className="cooking-mode-grid">
        {exercises.map((e, i) => {
          const Icon = icons[e.format ?? "match"] ?? BookOpen;
          return (
            <article className={"cooking-mode mode-" + i} key={e.id}>
              <div className="cooking-mode-top">
                <span>
                  <Icon size={22} />
                </span>
                <small>
                  {e.questionCount} {t("題", "questions")}
                </small>
              </div>
              <h4>{lang === "zh" ? e.zh : e.en}</h4>
              <p>{lang === "zh" ? e.descriptionZh : e.descriptionEn}</p>
              <div className="cooking-mode-bottom">
                <span>
                  <Star size={14} />
                  {e.todayPoints}/2 {t("今日", "today")}
                </span>
                <button
                  className="button"
                  disabled={busy}
                  onClick={() => onStart(e.id)}
                >
                  {t("開始", "Start")}
                  <ArrowRight size={16} />
                </button>
              </div>
            </article>
          );
        })}
      </div>
    </section>
  );
}
export default function VocabularyPractice({
  initialAttempt,
  lang,
  busy,
  dailyPoints,
  action,
  onBack,
}: {
  initialAttempt: VocabularyAttempt;
  lang: Lang;
  busy: boolean;
  dailyPoints: number;
  action: (body: Record<string, unknown>) => Promise<StudyResponse | null>;
  onBack: () => void;
}) {
  const t = (zh: string, en: string) => (lang === "zh" ? zh : en);
  const [attempt, setAttempt] = useState(initialAttempt),
    [answers, setAnswers] = useState(() =>
      initialAttempt.questions.map(() => ""),
    ),
    [index, setIndex] = useState(0),
    [selected, setSelected] = useState(""),
    [result, setResult] = useState<VocabularyResult | null>(null),
    [loading, setLoading] = useState(false),
    [notice, setNotice] = useState("");
  const pending = useRef(false),
    submission = useRef<Record<string, unknown> | null>(null);
  const heading = useRef<HTMLHeadingElement>(null);
  useEffect(() => {
    heading.current?.scrollIntoView({ block: "start" });
    heading.current?.focus({ preventScroll: true });
  }, [initialAttempt.id]);
  const locked = busy || loading,
    frozen = locked || !!submission.current,
    matching = attempt.format === "match",
    listening = attempt.format === "listen",
    answered = answers.filter((v) => v.trim()).length;
  const current = attempt.questions[index];
  const focus = () =>
    requestAnimationFrame(() => {
      heading.current?.scrollIntoView({ block: "center" });
      heading.current?.focus({ preventScroll: true });
    });
  function change(i: number, value: string) {
    if (frozen) return;
    setAnswers((prev) => prev.map((v, j) => (j === i ? value : v)));
    setNotice("");
  }
  function match(i: number) {
    if (frozen) return;
    if (!selected) {
      setNotice(
        t(
          "請先選擇一個單字，再點相片。",
          "Choose a word first, then tap a photo.",
        ),
      );
      return;
    }
    setAnswers((prev) =>
      prev.map((v, j) => (j === i ? selected : v === selected ? "" : v)),
    );
    setSelected("");
  }
  async function submit() {
    if (pending.current || answered !== attempt.questions.length) return;
    pending.current = true;
    setLoading(true);
    setNotice("");
    submission.current ??= {
      action: "study_submit",
      attemptId: attempt.id,
      answers: answers.map((text) => ({ text })),
    };
    try {
      const r = await action(submission.current);
      if (r?.studyResult?.family === "vocabulary") {
        setResult(r.studyResult);
        submission.current = null;
        focus();
      } else
        setNotice(
          t(
            "未收到結果，請再次取得結果。這不會重複加分。",
            "No result yet. Retrieve it again; points will not be added twice.",
          ),
        );
    } finally {
      pending.current = false;
      setLoading(false);
    }
  }
  async function retry() {
    if (pending.current) return;
    pending.current = true;
    setLoading(true);
    try {
      const r = await action({
        action: "study_start",
        exerciseId: attempt.exerciseId,
      });
      if (r?.studyAttempt?.family === "vocabulary") {
        setAttempt(r.studyAttempt);
        setAnswers(r.studyAttempt.questions.map(() => ""));
        setIndex(0);
        setSelected("");
        setResult(null);
        setNotice("");
        submission.current = null;
        focus();
      }
    } finally {
      pending.current = false;
      setLoading(false);
    }
  }
  const rules = (
    <p className="cooking-rules">
      {t(
        "10 題中答對 0–5 題：0 分 · 6–9 題：1 分 · 10 題全對：2 分。同一練習每日最多 2 分，重做只補進步差額；與時態練習共用每日 10 分上限。",
        "0–5 of 10 correct: 0 points · 6–9: 1 point · all 10: 2 points. Each exercise earns up to 2 daily; retries only top up improvement. Vocabulary and tenses share the daily 10-point cap.",
      )}
    </p>
  );
  return (
    <section className="cooking-practice">
      <div className="cooking-practice-heading">
        <button
          className="study-back"
          disabled={locked || !!submission.current}
          onClick={onBack}
        >
          <ArrowLeft size={16} />
          {t("返回練習小徑", "Back to exercises")}
        </button>
        <span className="study-badge">P5 · {attempt.unit}</span>
      </div>
      <div className="cooking-practice-title">
        <div>
          <span className="study-eyebrow">COOKING LAB</span>
          <h2 ref={heading} tabIndex={-1}>
            {lang === "zh" ? attempt.zh : attempt.en}
          </h2>
        </div>
        <span className="cooking-daily">
          <Star size={17} />
          {dailyPoints}/10 {t("今日", "today")}
        </span>
      </div>
      {result ? (
        <>
          <div className="panel cooking-result" role="status">
            <span>✦</span>
            <div>
              <h3>
                {result.correct === result.total
                  ? t(
                      "全對！你是詞彙小廚神。",
                      "Perfect! You are a vocabulary chef.",
                    )
                  : result.percent >= 60
                    ? t(
                        "合格了，繼續向滿分前進！",
                        "Passed! Keep growing towards full marks.",
                      )
                    : t(
                        "每次練習，都是進步的開始。",
                        "Every try is a step forward.",
                      )}
              </h3>
              <p>
                {result.correct}/{result.total} · {result.percent}%
              </p>
            </div>
            <strong>
              +{result.awardedPoints}
              <small>{t("本次積分", "points earned")}</small>
            </strong>
          </div>
          <p className="study-result-note">
            {result.targetPoints === 0
              ? t(
                  "未達 60%，本次不加分。看看圖片及解說，再挑戰一次。",
                  "Below 60%, so no points this time. Review the pictures and try again.",
                )
              : result.awardedPoints < result.targetPoints
                ? t(
                    "已按今日進步差額及每日剩餘額度計分。",
                    "Points reflect today’s improvement and remaining daily allowance.",
                  )
                : t(
                    "積分已儲存，亦可在積分紀錄查看。",
                    "Points are saved in your account and points history.",
                  )}
          </p>
          <div className="cooking-review">
            {result.questions.map((q, i) => {
              const right =
                result.answers[i].text.trim().toLowerCase() === q.answerText;
              return (
                <article
                  className={
                    "panel cooking-review-card " +
                    (right ? "correct" : "incorrect")
                  }
                  key={i}
                >
                  <CookingPhoto
                    index={q.photo}
                    lang={lang}
                    label={q.answerText}
                  />
                  <div>
                    <small>
                      {i + 1}.{" "}
                      {right
                        ? t("答對", "Correct")
                        : t("再試一次", "Try again")}
                    </small>
                    <h4>{q.answerText}</h4>
                    <p>
                      {t("你的答案：", "Your answer: ")}
                      <strong>{result.answers[i].text}</strong>
                    </p>
                    {attempt.format === "listen" && (
                      <p className="cooking-transcript">{q.transcript}</p>
                    )}
                    {q.prompt && (
                      <p>{q.prompt.replace("_____", q.answerText ?? "")}</p>
                    )}
                    <p>{lang === "zh" ? q.explanationZh : q.explanationEn}</p>
                  </div>
                </article>
              );
            })}
          </div>
          <button
            className="button primary"
            disabled={locked}
            onClick={() => void retry()}
          >
            <RotateCcw size={17} />
            {t("再練習一次", "Practise again")}
          </button>
          {rules}
        </>
      ) : (
        <>
          <div className="cooking-progress" role="status">
            {t(
              `已完成 ${answered} / ${attempt.questions.length} 題`,
              `${answered} / ${attempt.questions.length} completed`,
            )}
          </div>
          {matching ? (
            <>
              <p className="cooking-instruction">
                {t(
                  "先點一個單字，再點相片配對。可重新選擇；同一單字只會用一次。",
                  "Choose a word, then tap its photo. Change a match at any time; each word is used once.",
                )}
              </p>
              <div
                className="cooking-word-bank"
                role="group"
                aria-label={t("配對單字", "Words to match")}
              >
                {attempt.wordBank?.map((w) => (
                  <button
                    disabled={frozen}
                    aria-pressed={selected === w}
                    className={
                      (selected === w ? "selected " : "") +
                      (answers.includes(w) ? "used" : "")
                    }
                    key={w}
                    onClick={() => setSelected(w)}
                  >
                    {answers.includes(w) && <Check size={14} />} {w}
                  </button>
                ))}
              </div>
              <p className="cooking-match-selection" aria-live="polite">
                {selected
                  ? t(
                      `已選「${selected}」，請點相片。`,
                      `Selected “${selected}”. Tap a photo.`,
                    )
                  : t(
                      "選擇上方單字，開始配對。",
                      "Choose a word above to begin.",
                    )}
              </p>
              <div className="cooking-match-grid">
                {attempt.questions.map((q, i) => (
                  <button
                    key={i}
                    className={
                      "cooking-match-card " + (answers[i] ? "matched" : "")
                    }
                    disabled={frozen}
                    onClick={() => match(i)}
                    aria-label={t(
                      `相片 ${i + 1}，${answers[i] || "未配對"}`,
                      `Photo ${i + 1}, ${answers[i] || "not matched"}`,
                    )}
                  >
                    <CookingPhoto index={q.photo} lang={lang} />
                    <span>
                      <small>{String(i + 1).padStart(2, "0")}</small>
                      <strong>
                        {answers[i] ||
                          t("配對到這張相片", "Match to this photo")}
                      </strong>
                    </span>
                  </button>
                ))}
              </div>
            </>
          ) : (
            <>
              <div
                className="study-question-dots"
                role="group"
                aria-label={t("跳到題目", "Go to question")}
              >
                {attempt.questions.map((_, i) => (
                  <button
                    key={i}
                    disabled={locked}
                    aria-label={t(`第 ${i + 1} 題`, `Question ${i + 1}`)}
                    aria-current={i === index ? "step" : undefined}
                    className={
                      (i === index ? "current " : "") +
                      (answers[i].trim() ? "done" : "")
                    }
                    onClick={() => setIndex(i)}
                  >
                    {answers[i].trim() ? <Check size={15} /> : i + 1}
                  </button>
                ))}
              </div>
              <div className="panel cooking-question">
                <div className="cooking-question-media">
                  {listening ? (
                    <SentenceAudio
                      key={current.audioIndex}
                      index={current.audioIndex}
                      lang={lang}
                    />
                  ) : (
                    <CookingPhoto index={current.photo} lang={lang} />
                  )}
                </div>
                <div className="cooking-question-answer">
                  <small>
                    {t(`第 ${index + 1} 題`, `Question ${index + 1}`)} / 10
                  </small>
                  <h3>
                    {listening
                      ? t(
                          "聽到哪個 cooking verb？",
                          "Which cooking verb did you hear?",
                        )
                      : attempt.format === "spell"
                        ? t("看圖，拼出單字。", "Look and spell the word.")
                        : t(
                            "讀句子，填入單字。",
                            "Read and complete the sentence.",
                          )}
                  </h3>
                  {current.prompt && (
                    <p className="cooking-cloze-sentence">{current.prompt}</p>
                  )}
                  <label htmlFor="cooking-answer">
                    {t("輸入 cooking verb", "Type the cooking verb")}
                  </label>
                  <input
                    id="cooking-answer"
                    value={answers[index]}
                    disabled={frozen}
                    onChange={(e) => change(index, e.target.value)}
                    maxLength={40}
                    spellCheck={false}
                    autoComplete="off"
                    autoCapitalize="none"
                    autoCorrect="off"
                    placeholder={
                      attempt.format === "spell"
                        ? "_ ".repeat(current.hintLength).trim()
                        : t("在這裡輸入", "Type here")
                    }
                    aria-describedby="cooking-answer-hint"
                  />
                  <p id="cooking-answer-hint">
                    {attempt.format === "spell"
                      ? t(
                          `${current.hintLength} 個英文字母`,
                          `${current.hintLength} letters`,
                        )
                      : t(
                          "大小寫皆可。交卷後查看解說。",
                          "Upper or lower case is fine. Feedback appears after submission.",
                        )}
                  </p>
                  {attempt.format === "cloze" && (
                    <div
                      className="cooking-word-bank compact"
                      role="group"
                      aria-label={t("單字提示", "Word hints")}
                    >
                      {attempt.wordBank?.map((w) => (
                        <button
                          key={w}
                          disabled={frozen}
                          onClick={() => change(index, w)}
                        >
                          {w}
                        </button>
                      ))}
                    </div>
                  )}
                </div>
              </div>
            </>
          )}
          <div className="cooking-actions">
            {!matching && (
              <button
                className="button secondary"
                disabled={locked || index === 0}
                onClick={() => setIndex((i) => i - 1)}
              >
                <ArrowLeft size={16} />
                {t("上一題", "Previous")}
              </button>
            )}
            {!matching && index < attempt.questions.length - 1 ? (
              <button
                className="button primary"
                disabled={locked}
                onClick={() => setIndex((i) => i + 1)}
              >
                {t("下一題", "Next")}
                <ArrowRight size={16} />
              </button>
            ) : (
              <button
                className="button primary"
                disabled={locked || answered !== attempt.questions.length}
                onClick={() => void submit()}
              >
                {loading
                  ? t("正在核算…", "Checking…")
                  : submission.current
                    ? t("再次取得結果", "Retrieve result again")
                    : t("交卷並查看結果", "Submit & see results")}
              </button>
            )}
          </div>
          {answered !== attempt.questions.length && (
            <p className="study-form-note">
              {t(
                "請完成全部 10 題後交卷。",
                "Complete all 10 questions before submitting.",
              )}
            </p>
          )}
          {notice && (
            <p role="alert" className="study-form-note">
              {notice}
            </p>
          )}
          {rules}
        </>
      )}
    </section>
  );
}
