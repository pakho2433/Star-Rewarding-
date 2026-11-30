export const identities = [
  { id: "teacher-01", zh: "劉悅琪老師", en: "劉悅琪老師", role: "teacher" },
  {
    id: "student-01",
    zh: "林子晴",
    en: "Chloe Lam",
    role: "student",
    class: "7A",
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
    class: "7A",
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
    class: "7A",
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
export type GiftDefinition = {
  id: string;
  zh: string;
  en: string;
  descZh: string;
  descEn: string;
  cost: number;
  stock: number | null;
  icon: string;
  color: string;
  active?: boolean;
  sortOrder?: number;
  friendCost?: number;
};
export const gifts: GiftDefinition[] = [
  {
    id: "seaweed",
    zh: "紫菜1包",
    en: "Seaweed snack · 1 pack",
    descZh: "一包小小獎勵，為努力打打氣",
    descEn: "A little pack to celebrate your effort",
    cost: 10,
    stock: null,
    icon: "seaweed",
    color: "mint",
  },
  {
    id: "snack-pack",
    zh: "小包零食",
    en: "Small snack pack",
    descZh: "把小小進步，換成一份小點心",
    descEn: "A small treat for a little milestone",
    cost: 30,
    stock: null,
    icon: "snack",
    color: "yellow",
  },
  {
    id: "juice",
    zh: "果汁",
    en: "Juice",
    descZh: "一份清新獎勵，繼續向前",
    descEn: "A refreshing reward to keep you going",
    cost: 50,
    stock: null,
    icon: "juice",
    color: "peach",
  },
  {
    id: "pretty-notebook",
    zh: "精美筆記簿",
    en: "Lovely notebook",
    descZh: "寫下靈感，收藏每一點進步",
    descEn: "A place for ideas and little achievements",
    cost: 100,
    stock: null,
    icon: "book",
    color: "lavender",
  },
  {
    id: "dumpling-blind-box",
    zh: "小籠包盲盒",
    en: "Dumpling blind box",
    descZh: "一份可愛驚喜，等待你來揭曉",
    descEn: "A cute surprise waiting to be discovered",
    cost: 100,
    stock: null,
    icon: "blind-box",
    color: "yellow",
  },
  {
    id: "capybara-squishy",
    zh: "水豚捏捏",
    en: "Capybara squishy",
    descZh: "軟萌小夥伴，陪你放鬆一下",
    descEn: "A soft little friend for a relaxing moment",
    cost: 100,
    stock: null,
    icon: "capybara",
    color: "peach",
  },
  {
    id: "iphone-ruler",
    zh: "iPhone間尺",
    en: "iPhone ruler",
    descZh: "為學習添一件有趣小文具",
    descEn: "A fun addition to your pencil case",
    cost: 50,
    stock: null,
    icon: "ruler",
    color: "mint",
  },
  {
    id: "ballpoint-pen",
    zh: "原子筆",
    en: "Ballpoint pen",
    descZh: "用一筆一畫，記錄你的成長",
    descEn: "Write the next chapter of your progress",
    cost: 50,
    stock: null,
    icon: "pen",
    color: "lavender",
  },
  {
    id: "teacher-snack",
    zh: "老師請食小食",
    en: "A snack treat from your teacher",
    descZh: "用努力換一次老師請客的小食時光",
    descEn: "Enjoy a snack treat from your teacher",
    cost: 200,
    stock: null,
    icon: "snack",
    color: "yellow",
  },
  {
    id: "teacher-photo",
    zh: "與老師合照一張",
    en: "A photo with your teacher",
    descZh: "和老師留下一張開心的合照",
    descEn: "Capture a happy moment with your teacher",
    cost: 200,
    stock: null,
    icon: "camera",
    color: "lavender",
  },
  {
    id: "teacher-lunch",
    zh: "老師請你食lunch",
    en: "Lunch with your teacher",
    descZh: "自己一人 400 分；加 150 分可帶多 1 位朋友",
    descEn: "400 points for you; add 150 points to bring one friend",
    cost: 400,
    stock: null,
    icon: "lunch",
    color: "peach",
    friendCost: 150,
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
