import 'package:flutter/material.dart';
import 'package:viggy/utils/app_colors.dart';

final List<Map<String, String>> categoryChipData = [
  {
    "label": "All",
    "url": "https://www.bitesbee.com/wp-content/uploads/2021/09/banner-3.jpg",
    "type": "all",
  },
  {
    "label": "Veg",
    "url":
        "https://images.picxy.com/cache/2020/7/12/2017a19b5445848da28207517f466e1d.jpg",
    "type": "veg",
  },
  {
    "label": "Non Veg",
    "url":
        "https://www.shutterstock.com/image-photo/chickenchicken-tandooriroasted-chickengrilled-chickengreen-chutneysaucecoriander-260nw-2495910293.jpg",
    "type": "nonVeg",
  },

  {
    "label": "Dessert",
    "url":
        "https://food.fnr.sndimg.com/content/dam/images/food/fullset/2017/2/6/0/FNK_Spicy-Sweets-Opener_s4x3.jpg.rend.hgtvcom.616.462.85.suffix/1486405382539.webp",
    "type": "dessert",
  },
];

final List<Map<String, dynamic>> filterData = [
  {'label': 'Veg', 'icon': Icon(Icons.circle, color: Colors.green)},
  {'label': 'Non Veg', 'icon': Icon(Icons.circle, color: Colors.red)},
  {'label': 'Dessert', 'icon': Icon(Icons.icecream, color: Colors.brown)},
  {'label': 'Offer items', 'icon': Icon(Icons.bolt, color: colorFFC107)},
  {
    'label': 'Items below \$20',
    'icon': Icon(Icons.attach_money, color: colorFFC107),
  },
  {
    'label': 'Protein rich',
    'icon': Icon(Icons.fitness_center, color: colorFFC107),
  },
  {'label': 'Top Rated', 'icon': Icon(Icons.star, color: colorFFC107)},
  {
    'label': 'Most Ordered',
    'icon': Icon(Icons.trending_up, color: colorFFC107),
  },
  {'label': 'Best Value', 'icon': Icon(Icons.thumb_up, color: colorFFC107)},
];

final List<Map<String, dynamic>> restaurantData = [
  // ---------------- VEG ITEMS ----------------
  {
    "id": 101,
    "label": "Margherita Pizza",
    "url":
        "https://safrescobaldistatic.blob.core.windows.net/media/2022/11/PIZZA-MARGHERITA.jpg",
    "time": "20",
    "rating": "4.6",
    "like": "3.2k",
    "owner": "Pizza Hut",
    "description":
        "Classic Italian pizza topped with fresh tomatoes, mozzarella cheese, and basil.",
    "price": "18",
    "deliveryType": "Bike Delivery",
    "chefName": "Luca Romano",
    "chefId": "ID:100245",
    "chefImage":
        "https://img.freepik.com/free-photo/chef-cooking-kitchen_23-2151208266.jpg",
    "item": "veg",
    "isProtienRich": false,
  },
  {
    "id": 102,
    "label": "Paneer Butter Masala",
    "url":
        "https://aartimadan.com/wp-content/uploads/2023/11/Paneer-Butter-Masala-Restaurant-Style.jpg",
    "time": "25",
    "rating": "4.8",
    "like": "4.1k",
    "owner": "Punjabi Dhaba",
    "description":
        "Rich and creamy tomato-based curry cooked with soft paneer cubes.",
    "price": "22",
    "deliveryType": "Bike Delivery",
    "chefName": "Aman Singh",
    "chefId": "ID:200341",
    "chefImage":
        "https://img.freepik.com/free-photo/indian-chef-kitchen_23-2148988832.jpg",
    "item": "veg",
    "isProtienRich": false,
  },

  // ---------------- NON-VEG ITEMS ----------------
  {
    "id": 103,
    "label": "Taco",
    "url":
        "https://cookingwithcocktailrings.com/wp-content/uploads/2021/11/Birria-Tacos-114.jpg",
    "time": "25",
    "rating": "4.7",
    "like": "2.7k",
    "owner": "Taco Bell",
    "description":
        "Taco Bell is a popular American fast-food chain known for Mexican-inspired dishes like tacos, burritos, and quesadillas.",
    "price": "25",
    "deliveryType": "Bike Delivery",
    "chefName": "Mitchel Santar",
    "chefId": "ID:3255632",
    "chefImage":
        "https://images.stockcake.com/public/e/c/9/ec99397d-f907-4b71-b645-479318f7c71e_large/chef-serving-food-stockcake.jpg",
    "item": "nonVeg",
    "isProtienRich": false,
  },
  {
    "id": 104,
    "label": "Margherita",
    "url":
        "https://mojo.generalmills.com/api/public/content/vPrSTRj-cUuMy7kUJXu7Ow_webp_base.webp?v=a415b01b&t=191ddcab8d1c415fa10fa00a14351227",
    "time": "20",
    "rating": "4.5",
    "like": "3.1k",
    "owner": "By McDonald's",
    "description":
        "McDonald's is a global fast-food chain famous for burgers, fries, and quick service meals.",
    "price": "20",
    "deliveryType": "Door Delivery",
    "chefName": "John Carter",
    "chefId": "ID:7845210",
    "chefImage":
        "https://c8.alamy.com/comp/JER40K/handsome-chef-presenting-meal-JER40K.jpg",
    "item": "nonVeg",
    "isProtienRich": false,
  },
  {
    "id": 105,
    "label": "Chicken Burger",
    "url":
        "https://media.istockphoto.com/id/521207406/photo/southern-country-fried-chicken-sandwich.jpg?s=612x612&w=0&k=20&c=XfttLSxEO2YAjop4Gy0CIb1L5N_OK1tTKxmkiPr3QD8=",
    "time": "30",
    "rating": "4.4",
    "like": "1.9k",
    "owner": "By Burger King",
    "description":
        "Burger King is known for flame-grilled burgers and customizable fast-food options.",
    "price": "30",
    "deliveryType": "Bike Delivery",
    "chefName": "Alex Morgan",
    "chefId": "ID:9982341",
    "chefImage":
        "https://images.rawpixel.com/image_png_800/cHJpdmF0ZS9sci9pbWFnZXMvd2Vic2l0ZS8yMDIzLTEyL3Jhd3BpeGVsX29mZmljZV80NV9oYWxmX2JvZHlfcG9ydHJhaXRfcGhvdG9fb2ZfYV9kYXJrX3NraW5uZWRfbV83MmYyMjE4Ny1lNWM0LTRhNTItYjk0My1lZjMwNjRjODExOGFfMS5wbmc.png",
    "item": "nonVeg",
    "isProtienRich": true,
  },
  {
    "id": 106,
    "label": "Beef Sandwich",
    "url":
        "https://www.seriouseats.com/thmb/UGgv2xeTZOMtT4MQ6BwSqgobWz0=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/homemade-italian-beef-sandwich-HERO-a2bb2df7804d47d5bc77be3f348c3932.JPG",
    "time": "15",
    "rating": "4.3",
    "like": "1.4k",
    "owner": "By Subway",
    "description":
        "Subway specializes in fresh, customizable sandwiches and healthy meal options.",
    "price": "15",
    "deliveryType": "Store Pickup",
    "chefName": "Sarah Wilson",
    "chefId": "ID:5623490",
    "chefImage":
        "https://kickchef.com/wp-content/uploads/slider/cache/7230dfe28628772860b697e07a27b5ba/03-1.png",
    "item": "nonVeg",
    "isProtienRich": true,
  },
  {
    "id": 108,
    "label": "Quattro Stagioni",
    "url":
        "https://assets.tmecosys.cn/image/upload/t_web_rdp_recipe_584x480_1_5x/img/recipe/ras/Assets/A7B9D1B2-20CE-4D60-B18D-77D8E09F847A/Derivates/349C6F0F-E5E5-4327-9892-930DE2D8E89F.jpg",
    "time": "35",
    "rating": "4.6",
    "like": "2.2k",
    "owner": "By Pizza Hut",
    "description":
        "Pizza Hut offers a wide range of pizzas, pastas, and sides with rich flavors.",
    "price": "35",
    "deliveryType": "Bike Delivery",
    "chefName": "Daniel Brooks",
    "chefId": "ID:8821904",
    "chefImage":
        "https://img.freepik.com/free-photo/chef-cooking-kitchen-while-wearing-professional-attire_23-2151208266.jpg?semt=ais_hybrid&w=740&q=80",
    "item": "nonVeg",
    "isProtienRich": false,
  },
  {
    "id": 109,
    "label": "Neapolitan Pizza",
    "url":
        "https://www.seriouseats.com/thmb/xiXNRtRcipa1zSjmKO4iGdM0b24=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/__opt__aboutcom__coeus__resources__content_migration__serious_eats__seriouseats.com__images__2017__04__20170411-pizza-oven-testing-roccbox-best-c7f2acbecbb047c0b3b74e1835a77f03.jpg",
    "time": "22",
    "rating": "4.8",
    "like": "4.0k",
    "owner": "By Domino's",
    "description":
        "Domino's Pizza is famous for fast delivery, fresh pizzas, and a variety of crust options.",
    "price": "22",
    "deliveryType": "Door Delivery",
    "chefName": "Michael Scott",
    "chefId": "ID:1102456",
    "chefImage":
        "https://images.rawpixel.com/image_png_800/cHJpdmF0ZS9sci9pbWFnZXMvd2Vic2l0ZS8yMDIzLTEyL3Jhd3BpeGVsX29mZmljZV80NV9oYWxmX2JvZHlfcG9ydHJhaXRfcGhvdG9fb2ZfYV9kYXJrX3NraW5uZWRfbV83MmYyMjE4Ny1lNWM0LTRhNTItYjk0My1lZjMwNjRjODExOGFfMS5wbmc.png",
    "item": "nonVeg",
    "isProtienRich": false,
  },

  // ---------------- DESSERT ITEMS ----------------
  {
    "id": 110,
    "label": "Chocolate Lava Cake",
    "url": "https://images.unsplash.com/photo-1606313564200-e75d5e30476c",
    "time": "15",
    "rating": "4.9",
    "like": "5.4k",
    "owner": "Domino's",
    "description": "Warm chocolate cake with a gooey molten chocolate center.",
    "price": "12",
    "deliveryType": "Store Pickup",
    "chefName": "Sophia Brown",
    "chefId": "ID:500781",
    "chefImage":
        "https://kickchef.com/wp-content/uploads/slider/cache/7230dfe28628772860b697e07a27b5ba/03-1.png",

    ""
            "item":
        "dessert",
    "isProtienRich": false,
  },
  {
    "id": 111,
    "label": "Vanilla Ice Cream",
    "url": "https://static.toiimg.com/thumb/63971154.cms?width=573&height=430",
    "time": "10",
    "rating": "4.4",
    "like": "2.1k",
    "owner": "Creamy Scoops",
    "description":
        "Classic vanilla ice cream made with rich milk and real vanilla beans.",
    "price": "8",
    "deliveryType": "Store Pickup",
    "chefName": "Emily Watson",
    "chefId": "ID:600458",
    "chefImage":
        "https://img.freepik.com/free-photo/female-chef-kitchen_23-2151208355.jpg",
    "item": "dessert",
    "isProtienRich": false,
  },
];

final List<String> headerImages = [
  "https://cdn.grabon.in/gograbon/images/web-images/uploads/1618575517942/food-coupons.jpg",
  "https://img.freepik.com/premium-vector/delicious-burger-food-menu-social-media-banner-design-instagram-post-template-design_1070571-461.jpg?semt=ais_hybrid&w=740&q=80",
  "https://cdn6.singleinterface.com/files/enterprise/coverphoto/34404/KFC-Micro-Cover-1-15-09-25-12-16-24.png",
];
