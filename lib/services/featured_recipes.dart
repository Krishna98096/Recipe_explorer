import '../models/category.dart';
import '../models/meal.dart';

// Photo credits (Wikimedia Commons):
// - nepali_dal_bhat.jpg, nepali_sel_roti.jpg, nepali_aloo_tama.jpg:
//   Gaurav Dhwaj Khadka, CC BY-SA 4.0
// - tomato_basil_pasta.jpg: Lasagnolo9, CC BY-SA 4.0
// - chicken_curry.jpg: Andy Li, CC0

const nepaliCuisineCategory = Category(
  id: 'nepali',
  name: 'Nepali Cuisine',
  thumbnail: 'assets/images/nepali_momo.png',
  description: 'Traditional dishes from Nepal.',
);

const _nepaliMomo = Meal(
  id: 'local-nepali-momo',
  name: 'Nepali Chicken Momo',
  thumbnail: 'assets/images/nepali_momo.png',
  category: 'Dumplings',
  area: 'Nepal',
  instructions:
      'Mix the chicken, onion, garlic, ginger, cilantro, salt, and pepper. '
      'Place a spoonful of filling in each wrapper and seal the edges. '
      'Steam the momos for 12-15 minutes, until the filling is cooked through. '
      'Serve hot with tomato achar.',
  ingredients: [
    Ingredient('Ground chicken', '450 g'),
    Ingredient('Momo wrappers', '24'),
    Ingredient('Onion, finely chopped', '1'),
    Ingredient('Garlic, minced', '2 cloves'),
    Ingredient('Fresh ginger, grated', '1 tbsp'),
    Ingredient('Fresh cilantro, chopped', '2 tbsp'),
    Ingredient('Salt and black pepper', 'to taste'),
    Ingredient('Tomato achar', 'to serve'),
  ],
);

const featuredRecipes = [
  _nepaliMomo,
  Meal(
    id: 'local-tomato-pasta',
    name: 'Tomato Basil Pasta',
    thumbnail: 'assets/images/tomato_basil_pasta.jpg',
    category: 'Pasta',
    area: 'Italian',
    instructions:
        'Cook the pasta in salted boiling water until al dente. Warm olive oil '
        'in a pan, add garlic and tomatoes, and simmer until saucy. Toss with '
        'the drained pasta, fresh basil, and parmesan. Season and serve.',
    ingredients: [
      Ingredient('Pasta', '300 g'),
      Ingredient('Ripe tomatoes, chopped', '4'),
      Ingredient('Olive oil', '2 tbsp'),
      Ingredient('Garlic, minced', '2 cloves'),
      Ingredient('Fresh basil', 'a handful'),
      Ingredient('Parmesan, grated', '30 g'),
      Ingredient('Salt and black pepper', 'to taste'),
    ],
  ),
  Meal(
    id: 'local-chicken-curry',
    name: 'Indian Chicken Curry',
    thumbnail: 'assets/images/chicken_curry.jpg',
    category: 'Chicken',
    area: 'Indian',
    instructions:
        'Saute the onion in oil until golden. Add garlic, ginger, and curry '
        'spices and cook briefly. Stir in the chicken and coat with the spices. '
        'Add tomatoes and simmer gently until the chicken is cooked through. '
        'Finish with yogurt and serve with rice.',
    ingredients: [
      Ingredient('Chicken, cubed', '600 g'),
      Ingredient('Onion, chopped', '1'),
      Ingredient('Tomatoes, chopped', '2'),
      Ingredient('Garlic, minced', '2 cloves'),
      Ingredient('Fresh ginger, grated', '1 tbsp'),
      Ingredient('Curry powder', '2 tbsp'),
      Ingredient('Plain yogurt', '100 g'),
      Ingredient('Oil', '1 tbsp'),
      Ingredient('Salt', 'to taste'),
    ],
  ),
];

/// Recipes shown in the "Nepali Cuisine" category.
const nepaliRecipes = [
  _nepaliMomo,
  Meal(
    id: 'local-nepali-dal-bhat',
    name: 'Dal Bhat Tarkari',
    thumbnail: 'assets/images/nepali_dal_bhat.jpg',
    category: 'Main Course',
    area: 'Nepal',
    instructions:
        'Rinse the lentils and boil them with turmeric and salt until soft. '
        'Heat ghee, fry cumin seeds, garlic, and a pinch of timur, then pour '
        'it over the dal. Cook the rice separately. For the tarkari, fry the '
        'potatoes and vegetables with onion, turmeric, cumin, and chili until '
        'tender. Serve the rice with dal, tarkari, and pickle on the side.',
    ingredients: [
      Ingredient('Rice', '2 cups'),
      Ingredient('Yellow or black lentils', '1 cup'),
      Ingredient('Potatoes, cubed', '2'),
      Ingredient('Mixed vegetables', '2 cups'),
      Ingredient('Onion, sliced', '1'),
      Ingredient('Garlic, minced', '3 cloves'),
      Ingredient('Turmeric', '1 tsp'),
      Ingredient('Cumin seeds', '1 tsp'),
      Ingredient('Ghee', '2 tbsp'),
      Ingredient('Salt and chili', 'to taste'),
    ],
  ),
  Meal(
    id: 'local-nepali-sel-roti',
    name: 'Sel Roti',
    thumbnail: 'assets/images/nepali_sel_roti.jpg',
    category: 'Bread',
    area: 'Nepal',
    instructions:
        'Soak the rice overnight, drain, and grind it to a thick batter. Mix '
        'in sugar, ghee, banana, and cardamom, then rest for 30 minutes. Heat '
        'oil until hot, pour the batter in a ring shape, and fry until golden '
        'on both sides. Drain on paper and serve with tea or achar.',
    ingredients: [
      Ingredient('Rice', '2 cups'),
      Ingredient('Sugar', '1/2 cup'),
      Ingredient('Ripe banana, mashed', '1'),
      Ingredient('Ghee', '2 tbsp'),
      Ingredient('Ground cardamom', '1/2 tsp'),
      Ingredient('Oil', 'for deep frying'),
    ],
  ),
  Meal(
    id: 'local-nepali-aloo-tama',
    name: 'Aloo Tama',
    thumbnail: 'assets/images/nepali_aloo_tama.jpg',
    category: 'Curry',
    area: 'Nepal',
    instructions:
        'Fry onion, garlic, and ginger in oil until soft. Add turmeric, cumin, '
        'and chili, then the tomatoes and cook down. Add the potatoes, bamboo '
        'shoots, and boiled black-eyed beans. Pour in water and simmer for '
        '20 minutes until the potatoes are tender and the curry is tangy.',
    ingredients: [
      Ingredient('Fermented bamboo shoots (tama)', '1 cup'),
      Ingredient('Potatoes, cubed', '3'),
      Ingredient('Black-eyed beans, boiled', '1 cup'),
      Ingredient('Tomatoes, chopped', '2'),
      Ingredient('Onion, chopped', '1'),
      Ingredient('Garlic and ginger paste', '1 tbsp'),
      Ingredient('Turmeric', '1 tsp'),
      Ingredient('Cumin powder', '1 tsp'),
      Ingredient('Oil', '2 tbsp'),
      Ingredient('Salt and chili', 'to taste'),
    ],
  ),
];
