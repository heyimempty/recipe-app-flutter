import 'recipe.dart';
import 'mock_ingredients.dart';

final omeletteRecipe = Recipe(
  id: '1',
  title: 'Simple Omelette',
  description: 'A quick and easy omelette.',
  minutesToMake: 5,
  photography:
      'https://joyfoodsunshine.com/wp-content/uploads/2022/07/best-omelette-recipe-1.jpg',
  ingredients: {egg: 100, milk: 50},
  category: RecipeCategory.breakfast,
  likes: 7,
  steps: [
    "Whisk together eggs and milk in a bowl.",
    "Heat oil in a pan over medium heat.",
    "Pour in the egg mixture and swirl to coat the pan.",
    "Let cook until the bottom is set, then add fillings (optional).",
    "Fold the omelette in half and cook until desired doneness."
  ],
);

final cookiesRecipe = Recipe(
  id: '2',
  title: 'Chocolate Cookies',
  description: 'Easy cookies recipe.',
  minutesToMake: 20,
  photography:
      'https://cdn.loveandlemons.com/wp-content/uploads/2024/08/chocolate-chip-cookie-recipe.jpg',
  ingredients: {flour: 200, sugar: 150, butter: 100, chocolateChips: 100},
  category: RecipeCategory.dinner,
  likes: 9,
  steps: [
    "Preheat oven to 375°F (190°C).",
    "Cream together butter and sugar.",
    "Beat in eggs and vanilla.",
    "Combine dry ingredients and gradually add to wet ingredients.",
    "Stir in chocolate chips.",
    "Drop by rounded tablespoons onto baking sheets.",
    "Bake for 10-12 minutes."
  ],
);

final avocadoToastRecipe = Recipe(
  id: '3',
  title: 'Avocado Toast',
  description: 'Easy avocado toast.',
  minutesToMake: 5,
  photography:
      'https://www.dinneratthezoo.com/wp-content/uploads/2018/12/avocado-toast-14.jpg',
  ingredients: {bread: 50, avocado: 75, salt: 1, pepper: 1},
  category: RecipeCategory.breakfast,
  likes: 3,
  steps: [
    "Toast bread to desired crispness.",
    "Mash avocado with salt and pepper.",
    "Spread avocado on toast.",
    "Add optional toppings (red pepper flakes, everything bagel seasoning, etc.)."
  ],
);

final chickenStirFry = Recipe(
  id: '4',
  title: 'Chicken Stir-Fry',
  description: 'Quick and healthy stir-fry.',
  minutesToMake: 25,
  photography:
      'https://www.eatyourselfskinny.com/wp-content/uploads/2023/09/firecracker-chicken-stir-fry-11-scaled.jpg',
  ingredients: {
    chickenBreast: 200,
    bellPepper: 100,
    onion: 50,
    garlic: 10,
    oliveOil: 15,
    soySauce: 10
  },
  category: RecipeCategory.dinner,
  likes: 9,
  steps: [
    "Cut chicken into bite-sized pieces.",
    "Stir-fry chicken in olive oil until cooked through.",
    "Add chopped bell pepper, onion, and garlic. Cook until softened.",
    "Add soy sauce and stir-fry until sauce thickens slightly.",
    "Serve over rice or noodles."
  ],
);

final riceAndChicken = Recipe(
  id: '5',
  title: 'Rice and Chicken',
  description: 'Simple and tasty rice and chicken.',
  minutesToMake: 30,
  photography:
      'https://cookswithsoul.com/wp-content/uploads/2022/10/smothered-chicken-18-scaled.jpg',
  ingredients: {chickenBreast: 200, rice: 100, onion: 50},
  category: RecipeCategory.lunch,
  likes: 15,
  steps: [
    "Cook rice according to package directions.",
    "Cut chicken into bite-sized pieces.",
    "Sauté chopped onion in a pan until softened.",
    "Add chicken and cook until browned.",
    "Combine cooked rice and chicken. Season to taste."
  ],
);

final honeyOats = Recipe(
  id: '6',
  title: 'Honey Oats',
  description: 'Healthy and sweet breakfast.',
  minutesToMake: 10,
  photography:
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsIbay2HrkquFDpssJCrNnac5aS0-Dhjl49g&s',
  ingredients: {oats: 50, milk: 100, honey: 20, cinnamon: 1, banana: 75},
  category: RecipeCategory.breakfast,
  likes: 2,
  steps: [
    "Combine oats and milk in a saucepan.",
    "Bring to a boil, then reduce heat and simmer for 5-7 minutes, or until thickened.",
    "Stir in honey and cinnamon.",
    "Top with sliced banana."
  ],
);

final applePieOats = Recipe(
  id: '7',
  title: 'Apple Pie Oats asdsadsaasd',
  description: 'Healthy and sweet breakfast with a twist.',
  minutesToMake: 15,
  photography:
      'https://www.erinliveswhole.com/wp-content/uploads/2019/09/apple-pie-baked-oatmeal-3.jpg',
  ingredients: {oats: 50, milk: 100, cinnamon: 1, apple: 100},
  category: RecipeCategory.breakfast,
  likes: 5,
  steps: [
    "Cook oats with milk as directed.",
    "Dice the apple.",
    "Once the oats are cooked, stir in diced apple and cinnamon.",
    "Cook for a few more minutes until apple is softened."
  ],
);

final tomatoPasta = Recipe(
  id: '8',
  title: 'Tomato Pasta',
  description: 'Simple and tasty tomato pasta.',
  minutesToMake: 20,
  photography:
      'https://www.lastingredient.com/wp-content/uploads/2021/09/burst-tomato-pasta-recipe4.jpg',
  ingredients: {
    pasta: 100,
    tomato: 150,
    onion: 50,
    garlic: 5,
    oliveOil: 10,
    salt: 1,
    pepper: 1
  },
  category: RecipeCategory.lunch,
  likes: 30,
  steps: [
    "Cook pasta according to package directions.",
    "Sauté chopped onion and garlic in olive oil.",
    "Add chopped tomatoes and cook until softened.",
    "Season with salt and pepper.",
    "Combine sauce and pasta."
  ],
);

final hamAndCheeseOmelette = Recipe(
  id: '9',
  title: 'Ham Omelette',
  description: 'Tasty omelette with ham and cheese.',
  minutesToMake: 10,
  photography:
      'https://130262136.cdn6.editmysite.com/uploads/1/3/0/2/130262136/s823448212316016033_p98_i1_w1280.jpeg',
  ingredients: {egg: 100, milk: 50, ham: 50, cheese: 30},
  category: RecipeCategory.breakfast,
  likes: 31,
  steps: [
    "Whisk eggs and milk.",
    "Cook ham in a pan.",
    "Pour egg mixture into the pan.",
    "Sprinkle with cheese and fold the omelette over the ham.",
    "Cook until cheese is melted and omelette is cooked through."
  ],
);

final potatoAndSpinach = Recipe(
  id: '10',
  title: 'Potato and Spinach',
  description: 'Healthy and tasty potato and spinach.',
  minutesToMake: 25,
  photography:
      'https://juliascuisine.com/wp-content/uploads/2021/11/POTATO-AND-SPINACH-GRATIN-IMAGE.jpg',
  ingredients: {potato: 200, spinach: 100, onion: 50, garlic: 5},
  category: RecipeCategory.dinner,
  likes: 13,
  steps: [
    "Peel and chop potatoes into bite-sized pieces.",
    "Boil potatoes until tender.",
    "Sauté chopped onion and garlic in a pan.",
    "Add spinach and cook until wilted.",
    "Combine potatoes and spinach mixture. Season to taste.",
  ],
);

List<Recipe> mockRecipes = [
  omeletteRecipe,
  cookiesRecipe,
  avocadoToastRecipe,
  chickenStirFry,
  riceAndChicken,
  honeyOats,
  applePieOats,
  tomatoPasta,
  hamAndCheeseOmelette,
  potatoAndSpinach
];
