import '../models/dish.dart';

const String kUserName = 'Дмитрий Феськов';
const String kUserInitials = 'ДФ';
const String kUserEmail = 'dmitry.feskov@mail.ru';
const List<String> kCities = ['Челябинск', 'Екатеринбург', 'Магнитогорск'];

const Map<String, String> kCategoryTitles = {
  'all': 'Популярные позиции',
  'rolls': 'Роллы',
  'wok': 'Вок и лапша',
  'soups': 'Горячие супы',
};

const List<Dish> kDishes = [
  Dish(
    id: 'philadelphia',
    category: 'rolls',
    name: 'Филадельфия Классик',
    price: 490,
    rating: 4.9,
    reviewsCount: 142,
    time: '25–35 мин',
    weight: '260 г · 8 шт',
    image: 'assets/images/philadelphia.png',
    description:
        'Охлаждённый атлантический лосось, нежный сливочный сыр, свежий огурец и спелый авокадо. Подаётся с соевым соусом, маринованным имбирём и васаби.',
    reviews: [
      DishReview(
        author: 'Анна К.',
        date: '18.12.2026',
        rating: 5,
        text: 'Лосось свежий и нарезан щедро, рис не разваливается. Заказываю уже третий раз!',
      ),
      DishReview(
        author: 'Максим П.',
        date: '11.12.2026',
        rating: 5,
        text: 'Привезли за 28 минут, роллы аккуратные и очень вкусные.',
      ),
    ],
  ),
  Dish(
    id: 'dragon',
    category: 'rolls',
    name: 'Дракон с угрём',
    price: 540,
    rating: 4.8,
    reviewsCount: 98,
    time: '30–40 мин',
    weight: '270 г · 8 шт',
    image: 'assets/images/dragon.png',
    description:
        'Тёплый ролл с копчёным угрём, слайсами авокадо, сливочным сыром, обжаренным кунжутом и фирменным соусом унаги.',
    reviews: [
      DishReview(
        author: 'Ирина С.',
        date: '15.12.2026',
        rating: 5,
        text: 'Отличное сочетание угря и авокадо, соус унаги добавлен в меру.',
      ),
      DishReview(
        author: 'Денис В.',
        date: '04.12.2026',
        rating: 4,
        text: 'Очень сытный ролл, понравился кунжут и мягкий сыр.',
      ),
    ],
  ),
  Dish(
    id: 'udon',
    category: 'wok',
    name: 'Удон с курицей терияки',
    price: 390,
    rating: 4.8,
    reviewsCount: 164,
    time: '20–30 мин',
    weight: '340 г',
    image: 'assets/images/udon.png',
    description:
        'Пшеничная лапша удон, обжаренная на сильном огне с филе курицы в соусе терияки, болгарским перцем, морковью, брокколи и зелёным луком.',
    reviews: [
      DishReview(
        author: 'Егор Н.',
        date: '20.12.2026',
        rating: 5,
        text: 'Приехал горячим, много курицы и хрустящих овощей.',
      ),
      DishReview(
        author: 'Ольга М.',
        date: '09.12.2026',
        rating: 5,
        text: 'Идеальный баланс сладости соуса и остроты. Рекомендую!',
      ),
    ],
  ),
  Dish(
    id: 'soba',
    category: 'wok',
    name: 'Соба с креветками',
    price: 460,
    rating: 4.7,
    reviewsCount: 83,
    time: '25–35 мин',
    weight: '320 г',
    image: 'assets/images/soba.png',
    description:
        'Гречневая лапша соба с тигровыми креветками, стручковым горошком, сладким перцем и чесночно-устричным соусом.',
    reviews: [
      DishReview(
        author: 'Мария Т.',
        date: '17.12.2026',
        rating: 5,
        text: 'Креветки крупные и сочные, лапша не пересушена.',
      ),
      DishReview(
        author: 'Артём Г.',
        date: '02.12.2026',
        rating: 4,
        text: 'Лёгкое и вкусное блюдо на ужин.',
      ),
    ],
  ),
  Dish(
    id: 'tomyum',
    category: 'soups',
    name: 'Том Ям с креветками',
    price: 480,
    rating: 4.9,
    reviewsCount: 127,
    time: '25–35 мин',
    weight: '420 мл',
    image: 'assets/images/tomyum.png',
    description:
        'Классический тайский кисло-острый суп на насыщенном бульоне с тигровыми креветками, грибами, черри, лемонграссом, кинзой и долькой лайма.',
    reviews: [
      DishReview(
        author: 'Виктория Л.',
        date: '19.12.2026',
        rating: 5,
        text: 'Настоящий вкус Таиланда, приятная остринка и много креветок.',
      ),
      DishReview(
        author: 'Никита Д.',
        date: '10.12.2026',
        rating: 5,
        text: 'Суп пришёл кипятком в герметичном контейнере, всё супер.',
      ),
    ],
  ),
  Dish(
    id: 'ramen',
    category: 'soups',
    name: 'Рамен с говядиной',
    price: 430,
    rating: 4.8,
    reviewsCount: 112,
    time: '25–35 мин',
    weight: '450 мл',
    image: 'assets/images/ramen.png',
    description:
        'Ароматный наваристый бульон с упругой лапшой рамен, томлёной говядиной, маринованным яйцом, нори, кунжутом и зелёным луком.',
    reviews: [
      DishReview(
        author: 'Сергей Р.',
        date: '16.12.2026',
        rating: 5,
        text: 'Большая порция, мясо мягкое, бульон очень насыщенный.',
      ),
      DishReview(
        author: 'Ксения Ф.',
        date: '07.12.2026',
        rating: 5,
        text: 'Лучший рамен в районе, беру регулярно.',
      ),
    ],
  ),
];

const List<AddonItem> kAddons = [
  AddonItem(
    id: 'addon-spicy',
    name: 'Соус спайси',
    subtitle: 'Острый кремовый соус, 40 г',
    price: 60,
    shortLetter: 'С',
  ),
  AddonItem(
    id: 'addon-ginger',
    name: 'Имбирь и васаби',
    subtitle: 'Дополнительный набор, 50 г',
    price: 55,
    shortLetter: 'И',
  ),
  AddonItem(
    id: 'addon-mors',
    name: 'Морс облепиховый',
    subtitle: 'Натуральный напиток, 300 мл',
    price: 150,
    shortLetter: 'М',
  ),
  AddonItem(
    id: 'addon-yuzu',
    name: 'Лимонад юдзу-мята',
    subtitle: 'Освежающий цитрусовый, 330 мл',
    price: 190,
    shortLetter: 'Л',
  ),
];

final List<OrderRecord> kInitialOrders = [
  const OrderRecord(
    id: 'TB-1042',
    date: '14.12.2026, 19:24',
    status: 'Доставлен',
    city: 'Челябинск',
    items: [
      OrderLine(name: 'Филадельфия Классик', qty: 1, price: 490),
      OrderLine(name: 'Морс облепиховый', qty: 1, price: 150),
    ],
    total: 640,
  ),
];
