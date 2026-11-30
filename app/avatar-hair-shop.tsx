import { Check, Scissors, Sparkles } from "lucide-react";
import SchoolAvatar from "./school-avatar";
export type Hairstyle = {
  id: string;
  zh: string;
  en: string;
  style: string;
  cost: number;
};
type Props = {
  styles: Hairstyle[];
  owned: string[];
  style: string;
  hair: string;
  color: string;
  lang: "zh" | "en";
  busy: boolean;
  canSave: boolean;
  onSelect: (h: Hairstyle) => void;
  onColor: (v: string) => void;
  onSave: () => void;
};
const palette = [
  ["#423238", "深棕", "Dark brown"],
  ["#171a25", "黑色", "Black"],
  ["#9b563b", "栗色", "Chestnut"],
  ["#e7bc63", "金色", "Gold"],
  ["#e96b9c", "粉紅", "Pink"],
  ["#a486df", "紫色", "Purple"],
  ["#4a98d4", "藍色", "Blue"],
  ["#4cab8b", "綠色", "Green"],
  ["#dc5568", "紅色", "Red"],
  ["#d6dce5", "銀色", "Silver"],
];
export default function AvatarHairShop({
  styles,
  owned,
  style,
  hair,
  color,
  lang,
  busy,
  canSave,
  onSelect,
  onColor,
  onSave,
}: Props) {
  const t = (zh: string, en: string) => (lang === "zh" ? zh : en);
  const eligible = styles.filter((h) => h.style === "any" || h.style === style);
  const validColor = /^#[0-9a-f]{6}$/i.test(color);
  const card = (h: Hairstyle) => {
    const unlocked = h.cost === 0 || owned.includes(h.id);
    return (
      <button
        key={h.id}
        className={"outfit-card hair-card " + (hair === h.id ? "selected" : "")}
        aria-pressed={hair === h.id}
        disabled={busy}
        onClick={() => onSelect(h)}
      >
        <SchoolAvatar
          portrait
          profile={{
            avatar_style: style,
            avatar_outfit: "uniform",
            avatar_hair: h.id,
            avatar_hair_color: color,
          }}
          label={t(h.zh, h.en)}
        />
        <strong>{t(h.zh, h.en)}</strong>
        <span>
          {h.cost === 0 ? (
            t("免費", "Free")
          ) : unlocked ? (
            <>
              <Check size={12} />
              {t("已解鎖", "Unlocked")}
            </>
          ) : (
            <>
              <Sparkles size={12} />
              {h.cost} {t("分 · 解鎖", "points · Unlock")}
            </>
          )}
        </span>
      </button>
    );
  };
  return (
    <section
      className="wardrobe-section hair-studio"
      aria-labelledby="hair-studio-title"
    >
      <div className="section-heading">
        <div>
          <span className="hair-eyebrow">A LITTLE COLOUR, A LITTLE YOU</span>
          <h2 id="hair-studio-title">
            <Scissors size={21} />
            {t("我的髮型工作室", "My hair studio")}
          </h2>
          <p>
            {t(
              "隨心換髮色，讓你的造型更有個性。",
              "Pick a hairstyle. Make it yours with any colour.",
            )}
          </p>
        </div>
        <span className="pill behavior">{t("換色免費", "FREE COLOUR")}</span>
      </div>
      <div className="hair-colour-panel">
        <label htmlFor="hair-colour-picker">
          {t("任意選擇髮色", "Choose any hair colour")}
        </label>
        <div
          className="hair-palette"
          role="group"
          aria-label={t("髮色色板", "Hair colour palette")}
        >
          {palette.map(([value, zh, en]) => (
            <button
              key={value}
              type="button"
              disabled={busy}
              className={
                "hair-swatch " +
                (color.toLowerCase() === value ? "selected" : "")
              }
              style={{ backgroundColor: value }}
              aria-label={t(zh, en)}
              aria-pressed={color.toLowerCase() === value}
              onClick={() => onColor(value)}
            />
          ))}
        </div>
        <div className="hair-custom-colour">
          <input
            id="hair-colour-picker"
            type="color"
            value={validColor ? color : "#423238"}
            disabled={busy}
            onChange={(e) => onColor(e.target.value)}
            aria-label={t("自訂髮色", "Custom hair colour")}
          />
          <label htmlFor="hair-colour-hex">HEX</label>
          <input
            id="hair-colour-hex"
            type="text"
            value={color}
            maxLength={7}
            spellCheck={false}
            autoComplete="off"
            disabled={busy}
            onChange={(e) => onColor(e.target.value)}
            aria-label={t("髮色色碼", "Hair colour hex code")}
          />
          <button
            className="button secondary"
            disabled={busy || !canSave}
            onClick={onSave}
          >
            <Check size={16} />
            {t("儲存我的造型", "Save my avatar")}
          </button>
        </div>
        {!validColor && (
          <p className="form-error" role="status">
            {t(
              "請輸入 # 加 6 位色碼，例如 #a486df。",
              "Enter # followed by 6 hex digits, such as #a486df.",
            )}
          </p>
        )}
        <small>
          {t(
            "免費任意換色；選好後按「儲存我的造型」。",
            "Recolour for free. Select “Save my avatar” when ready.",
          )}
        </small>
      </div>
      <h3 className="hair-group-title">
        {t("免費髮型", "Free hairstyles")} <span>FREE</span>
      </h3>
      <div className="hair-grid">
        {eligible.filter((h) => h.cost === 0).map(card)}
      </div>
      <h3 className="hair-group-title">
        {t("用 10 分，解鎖新髮型", "A new hairstyle for 10 points")}{" "}
        <span>{t("永久擁有", "YOURS TO KEEP")}</span>
      </h3>
      <p className="hair-shop-note">
        {t(
          "每款只需購買一次，之後換用和換色都免費。",
          "Pay once per style. Wear and recolour it for free forever.",
        )}
      </p>
      <div className="hair-grid">
        {eligible.filter((h) => h.cost > 0).map(card)}
      </div>
    </section>
  );
}
