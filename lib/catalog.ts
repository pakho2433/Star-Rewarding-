export const identities = [
  { id: "teacher-01", zh: "劉悅琪老師", en: "劉悅琪老師", role: "teacher" },
  {
    id: "student-01",
    zh: "林子晴",
    en: "Chloe Lam",
    role: "student",
    class: "5A",
    no: "01",
    token: "ss-a7f28c01",
    color: "mint",
    initial: 120,
  },
  {
    id: "student-02",
    zh: "陳浩然",
    en: "Ethan Chan",
    role: "student",
    class: "5A",
    no: "02",
    token: "ss-b93d1602",
    color: "lavender",
    initial: 85,
  },
  {
    id: "student-03",
    zh: "黃樂瑤",
    en: "Sophie Wong",
    role: "student",
    class: "5B",
    no: "03",
    token: "ss-c4e85a03",
    color: "peach",
    initial: 65,
  },
];
export const categories = [
  { id: "academic", zh: "學科", en: "Academic" },
  { id: "behavior", zh: "行為", en: "Behavior" },
  { id: "activity", zh: "活動", en: "Activities" },
];
export const reasons = [
  {
    id: "participation",
    category: "academic",
    sign: 1,
    zh: "積極參與",
    en: "Good participation",
  },
  {
    id: "outstanding",
    category: "academic",
    sign: 1,
    zh: "學業表現優異",
    en: "Outstanding academic",
  },
  {
    id: "improvement",
    category: "academic",
    sign: 1,
    zh: "進步顯著",
    en: "Great improvement",
  },
  {
    id: "homework",
    category: "academic",
    sign: 1,
    zh: "準時交功課",
    en: "Homework on time",
  },
  {
    id: "helpful",
    category: "behavior",
    sign: 1,
    zh: "樂於助人",
    en: "Helpful",
  },
  {
    id: "kindness",
    category: "behavior",
    sign: 1,
    zh: "友善待人",
    en: "Kindness",
  },
  {
    id: "responsibility",
    category: "behavior",
    sign: 1,
    zh: "盡責自律",
    en: "Responsibility",
  },
  { id: "eca", category: "activity", sign: 1, zh: "課外活動參與", en: "ECA" },
  {
    id: "performance",
    category: "activity",
    sign: 1,
    zh: "活動表現出色",
    en: "Good performance",
  },
  { id: "award", category: "activity", sign: 1, zh: "獲獎", en: "Award" },
  {
    id: "late-homework",
    category: "academic",
    sign: -1,
    zh: "遲交功課",
    en: "Late homework",
  },
  {
    id: "missing-homework",
    category: "academic",
    sign: -1,
    zh: "欠交功課",
    en: "Missing homework",
  },
  {
    id: "unprepared",
    category: "academic",
    sign: -1,
    zh: "未有準備課堂用品",
    en: "Unprepared for class",
  },
  {
    id: "disruptive",
    category: "behavior",
    sign: -1,
    zh: "影響課堂秩序",
    en: "Disruptive behavior",
  },
  {
    id: "unkind",
    category: "behavior",
    sign: -1,
    zh: "不友善行為",
    en: "Unkind behavior",
  },
  {
    id: "late",
    category: "behavior",
    sign: -1,
    zh: "遲到",
    en: "Late arrival",
  },
  {
    id: "absence",
    category: "activity",
    sign: -1,
    zh: "活動無故缺席",
    en: "Unexcused absence",
  },
  {
    id: "rules",
    category: "activity",
    sign: -1,
    zh: "未遵守活動規則",
    en: "Activity rule violation",
  },
];
export const gifts = [
  {
    id: "pencil",
    zh: "星星文具組",
    en: "Star stationery set",
    descZh: "為每一天的學習加點色彩",
    descEn: "A little color for every school day",
    cost: 30,
    stock: 20,
    icon: "pencil",
    color: "mint",
  },
  {
    id: "notebook",
    zh: "夢想筆記本",
    en: "Dream notebook",
    descZh: "寫下你的下一個大夢想",
    descEn: "Room for your next big idea",
    cost: 60,
    stock: 12,
    icon: "book",
    color: "lavender",
  },
  {
    id: "bottle",
    zh: "探索家水樽",
    en: "Explorer bottle",
    descZh: "帶著好奇心，繼續出發",
    descEn: "Stay curious. Stay hydrated.",
    cost: 100,
    stock: 8,
    icon: "bottle",
    color: "peach",
  },
  {
    id: "trophy",
    zh: "閃耀之星徽章",
    en: "Shining star badge",
    descZh: "每一份努力，都值得紀念",
    descEn: "A keepsake for your hard work",
    cost: 150,
    stock: 5,
    icon: "star",
    color: "yellow",
  },
];
export function pickupSlots(now = new Date()) {
  const local = new Date(now.getTime() + 8 * 3600000);
  const day = local.toISOString().slice(0, 10);
  const slots: string[] = [];
  for (let n = 1; n <= 21; n++) {
    const d = new Date(day + "T00:00:00+08:00");
    d.setUTCDate(d.getUTCDate() + n);
    const hk = new Date(d.getTime() + 8 * 3600000);
    if ([0, 6].includes(hk.getUTCDay())) continue;
    const date = hk.toISOString().slice(0, 10);
    for (const time of ["12:30", "15:30", "16:00"])
      slots.push(date + "T" + time + ":00+08:00");
  }
  return slots;
}
