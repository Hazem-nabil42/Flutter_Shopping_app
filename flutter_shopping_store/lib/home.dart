import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'login.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final List<String> featuredImages = [
      "https://picsum.photos/id/1015/400/250",
      "https://picsum.photos/id/1016/400/250",
      "https://picsum.photos/id/1018/400/250",
    ];

    final List<Map<String, String>> products = [
      {
        "title": "Laptop",
        "image": "https://picsum.photos/id/100/200/200",
        "price": "20 USD",
      },
      {
        "title": "Headphones",
        "image": "https://picsum.photos/id/200/200/200",
        "price": "30 USD",
      },
      {
        "title": "Keyboard",
        "image": "https://picsum.photos/id/300/200/200",
        "price": "40 USD",
      },
      {
        "title": "Mouse",
        "image": "https://picsum.photos/id/400/200/200",
        "price": "50 USD",
      },
    ];

    final List<Map<String, dynamic>> offers = [
      {
        "title": "50% Off Electronics",
        "subtitle": "Limited time offer on all tech gadgets",
        "tag": "50% OFF",
        "color": Colors.purple,
      },
      {
        "title": "Free Shipping Weekend",
        "subtitle": "No delivery charges on orders above \$50",
        "tag": "FREE SHIP",
        "color": Colors.pink,
      },
      {
        "title": "Buy 2 Get 1 Free",
        "subtitle": "On selected accessories and peripherals",
        "tag": "B2G1",
        "color": Colors.deepPurple,
      },
      {
        "title": "Student Discount",
        "subtitle": "Extra 20% off with valid student ID",
        "tag": "20% OFF",
        "color": Colors.teal,
      },
      {
        "title": "Bundle Deals",
        "subtitle": "Save more when you buy complete setups",
        "tag": "BUNDLE",
        "color": Colors.indigo,
      },
    ];

    const colorizeColors = [
      Colors.white,
      Colors.blue,
      Colors.yellow,
      Colors.red,
    ];

    const colorizeTextStyle = TextStyle(fontSize: 30.0, fontFamily: 'Horizon');

    changelang() {
      if (context.locale == (Locale('en', 'US'))) {
        context.setLocale(Locale('ar', 'EG'));
      } else if (context.locale == (Locale('ar', 'EG'))) {
        context.setLocale(Locale('en', 'US'));
      }
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: SizedBox(
          width: 300.0,
          child: AnimatedTextKit(
            animatedTexts: [
              ColorizeAnimatedText(
                'Hazem Nabil',
                textStyle: colorizeTextStyle,
                colors: colorizeColors,
              ),
              ColorizeAnimatedText(
                'Shopping app',
                textStyle: colorizeTextStyle,
                colors: colorizeColors,
              ),
              ColorizeAnimatedText(
                'Sprints',
                textStyle: colorizeTextStyle,
                colors: colorizeColors,
              ),
            ],
            isRepeatingAnimation: true,
            onTap: () {
              print("Tap Event");
            },
          ),
        ),
        //centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.translate, color: Colors.white),
            onPressed: () {
              changelang();
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_bag, color: Colors.white),
            onPressed: () {
              debugPrint("Notifications tapped");
            },
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'settings') {
                debugPrint("selected settings");
              } else if (value == 'logout') {
                debugPrint("Redirecting to login page");
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: "settings", child: Text("Settings")),
              const PopupMenuItem(value: "logout", child: Text("Logout")),
            ],
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurpleAccent),
              child: Text(
                tr("hello_message"),
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section: Featured Products
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                tr("featured-products"),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            // PageView / Carousel
            SizedBox(
              height: 200,
              child: PageView.builder(
                itemCount: featuredImages.length,
                controller: PageController(viewportFraction: 0.9),
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        image: NetworkImage(featuredImages[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Section: Shop Our Collection
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                tr("shop-our-collection"),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            // GridView (Products)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: GridView.builder(
                shrinkWrap: true, // important for inside scroll
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 items per row
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Image.network(
                              product["image"]!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            product["title"]!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          product["price"]!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.deepPurple,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.add_shopping_cart,
                            color: Colors.deepPurpleAccent,
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                duration: Duration(milliseconds: 2000),
                                action: SnackBarAction(
                                  label: "ok",
                                  onPressed: () {
                                    debugPrint("Action bar closed");
                                  },
                                ),
                                content: Text(
                                  "${product["title"]} added to the cart",
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                tr("hot-offers"),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            // List view builder
            ListView.builder(
              shrinkWrap: true, // 👈 make it only as tall as its content
              physics:
                  const NeverScrollableScrollPhysics(), // 👈 prevent conflict with SingleChildScrollView
              padding: const EdgeInsets.all(12),
              itemCount: offers.length,
              itemBuilder: (context, index) {
                final offer = offers[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  elevation: 3,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    title: Text(
                      offer["title"],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Text(
                        offer["subtitle"],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: offer["color"],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        offer["tag"],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ), // End of Column children
      ), // End of SingleChildScrollView
    ); // End of Scaffold
  }
}
