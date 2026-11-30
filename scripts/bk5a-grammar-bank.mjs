// Private seed/reference data. Never import this file into the browser bundle.
const quantities = [
  [
    "There are only three beans on the plate. There are _____ beans.",
    "🫘 🫘 🫘",
    "Only three · 少量",
    "a few",
    "beans 是可數名詞複數，only three 表示少量，用 a few。",
    "Beans are countable. Only three is a small number, so use a few.",
  ],
  [
    "There is only a small spoonful of milk in the cup. There is _____ milk.",
    "🥄 🥛",
    "One small spoonful · 少量",
    "a little",
    "milk 是不可數名詞，一小匙是少量，用 a little。",
    "Milk is uncountable. A small spoonful is a small amount, so use a little.",
  ],
  [
    "The bowl is full of beans. There are _____ beans, enough for twenty people.",
    "🫘 🫘 🫘 🫘 🫘 🫘 🫘 🫘",
    "A full bowl for twenty people · 大量",
    "a lot of",
    "beans 是可數名詞，但題目描述大量，用 a lot of。",
    "A full bowl for twenty people is a large number of beans. Use a lot of.",
  ],
  [
    "We have three full bottles of milk, enough for the whole class. We have _____ milk.",
    "🥛 🥛 🥛",
    "Three full bottles for the class · 大量",
    "a lot of",
    "milk 是不可數名詞，大量亦可用 a lot of。",
    "Three full bottles for a class is a large amount of milk. A lot of works with uncountable nouns too.",
  ],
  [
    "I need only two eggs for this cake. I need _____ eggs.",
    "🥚 🥚",
    "Only two · 少量",
    "a few",
    "eggs 是可數名詞複數，兩隻是少量，用 a few。",
    "Eggs are countable. Only two is a small number, so use a few.",
  ],
  [
    "Add just half a teaspoon of salt. Add _____ salt.",
    "🥄 🧂",
    "Half a teaspoon · 少量",
    "a little",
    "salt 是不可數名詞，半茶匙是少量，用 a little。",
    "Salt is uncountable. Half a teaspoon is a small amount, so use a little.",
  ],
  [
    "We made fifty sandwiches for the party. We made _____ sandwiches.",
    "🥪 🥪 🥪 🥪 🥪 🥪",
    "Fifty sandwiches · 大量",
    "a lot of",
    "五十份三文治是大量，用 a lot of。",
    "Fifty sandwiches is a large number, so use a lot of.",
  ],
  [
    "Put just three apple slices on top. Put _____ apple slices on top.",
    "🍎 🍎 🍎",
    "Only three slices · 少量",
    "a few",
    "apple slices 是可數名詞複數，三片是少量，用 a few。",
    "Apple slices are countable. Just three is a small number, so use a few.",
  ],
  [
    "Pour only one teaspoon of oil into the pan. Pour _____ oil into the pan.",
    "🥄 🫗",
    "Only one teaspoon · 少量",
    "a little",
    "oil 是不可數名詞，一茶匙是少量，用 a little。",
    "Oil is uncountable. Only one teaspoon is a small amount, so use a little.",
  ],
  [
    "The huge pot is full of soup, enough for thirty people. There is _____ soup.",
    "🍲 🍲 🍲",
    "A huge pot for thirty people · 大量",
    "a lot of",
    "soup 是不可數名詞，足夠三十人喝是大量，用 a lot of。",
    "A huge pot for thirty people is a large amount of soup. Use a lot of.",
  ],
];
const recipes = [
  {
    title: "Make a fruit salad",
    zh: "製作水果沙律",
    icon: "🥗",
    steps: [
      "wash the fruit.",
      "peel the banana.",
      "slice the banana and apples.",
      "mix the fruit in a bowl.",
      "serve the fruit salad.",
    ],
  },
  {
    title: "Make a cheese sandwich",
    zh: "製作芝士三文治",
    icon: "🥪",
    steps: [
      "put two slices of bread on a plate.",
      "spread a little butter on the bread.",
      "put a slice of cheese on one slice of bread.",
      "put the other slice of bread on top.",
      "cut the sandwich in half and serve it.",
    ],
  },
];
const sequenceWords = ["First", "Then", "Next", "After that", "Finally"];
export const grammarExercises = [
  {
    id: "p5-bk5a-grammar-quantifiers",
    zh: "Set 1：數量詞",
    en: "Set 1: Quantifiers",
    kind: "grammar",
    family: "grammar",
    format: "quantifiers",
    level: "P5",
    unit: "BK 5A · Grammar",
    sortOrder: 14,
    descriptionZh: "看數量提示，選擇 a few、a little 或 a lot of。",
    descriptionEn: "Use quantity clues to choose a few, a little or a lot of.",
    questions: quantities.map(
      ([prompt, visual, cue, answerText, explanationZh, explanationEn]) => ({
        prompt,
        visual,
        cue,
        options: ["a few", "a little", "a lot of"],
        answerText,
        explanationZh,
        explanationEn,
      }),
    ),
  },
  {
    id: "p5-bk5a-grammar-sequence",
    zh: "Set 2：步驟連接詞",
    en: "Set 2: Adverbs of sequence",
    kind: "grammar",
    family: "grammar",
    format: "sequence",
    level: "P5",
    unit: "BK 5A · Grammar",
    sortOrder: 15,
    descriptionZh:
      "跟著兩份食譜，練習 First、Then、Next、After that、Finally。",
    descriptionEn:
      "Follow two recipes with First, Then, Next, After that and Finally.",
    questions: recipes.flatMap((recipe) =>
      recipe.steps.map((step, i) => ({
        prompt: "_____, " + step,
        visual: recipe.icon,
        recipeTitle: recipe.title,
        recipeTitleZh: recipe.zh,
        steps: recipe.steps,
        step: i + 1,
        options: sequenceWords,
        answerText: (i === 0
          ? "First"
          : i === 4
            ? "Finally"
            : sequenceWords[i]
        ).toLowerCase(),
        acceptedAnswers:
          i === 0
            ? ["first"]
            : i === 4
              ? ["finally"]
              : ["then", "next", "after that"],
        explanationZh:
          i === 0
            ? "這是第一個步驟，用 First。"
            : i === 4
              ? "這是最後一個步驟，用 Finally。"
              : "這是中間步驟，Then、Next、After that 均可，意思是「接著」。不需要每個詞只用一次。",
        explanationEn:
          i === 0
            ? "This is the first step. Use First."
            : i === 4
              ? "This is the last step. Use Finally."
              : "Then, Next and After that can all introduce a following middle step. Each can be used more than once.",
      })),
    ),
  },
];
