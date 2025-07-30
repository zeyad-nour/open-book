import 'package:flutter/material.dart';
import 'package:open_book_fixed/Main-Pages/Likedpage.dart';
import 'package:open_book_fixed/Main-Pages/Login.dart';
import 'package:open_book_fixed/customwidget/data.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:open_book_fixed/login/loging.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String email = "";
  bool DarkMode = false;
  @override
  void initState() {
    super.initState();
    loadEmail();
  }

  Future<void> loadEmail() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      email = prefs.getString("user_email") ?? "No email found";
    });
  }

  Future<void> logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove("user_email");

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Loging()),
    );
  }

  List<StoryData> Books = [
    StoryData(
      Imageconver: "images/bookcaver/amrecanastory.png",
      nameStory: "Francis Bacon",
    ),
    StoryData(
      Imageconver: "images/bookcaver/burmesedays.png",
      nameStory: "Thomas Hobbes",
    ),
    StoryData(
      Imageconver: "images/bookcaver/CYRANODEBERGERAC.png",
      nameStory: "John Locke",
    ),
    StoryData(
      Imageconver: "images/bookcaver/dtlqay1p.png",
      nameStory: "George Berkeley",
    ),
    StoryData(
      Imageconver: "images/bookcaver/ffptzqb7.png",
      nameStory: "David Hume",
    ),
    StoryData(
      Imageconver: "images/bookcaver/iko3qbml.png",
      nameStory: "G.E. Moore",
    ),
    StoryData(
      Imageconver: "images/bookcaver/story2.png",
      nameStory: "Roger presrn",
    ),
    StoryData(
      Imageconver: "images/bookcaver/story3.png",
      nameStory: "Mary Midgley",
    ),
  ];
  List<StoryData> BookLiked = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        elevation: 40,
        shadowColor: DarkMode == false
            ? Colors.deepPurple
            : const Color.fromARGB(255, 255, 17, 0),
        backgroundColor: DarkMode == false ? Colors.blueGrey : Colors.black,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(height: 60),

            Card(
              color: DarkMode == false
                  ? Colors.blueGrey[400]
                  : const Color.fromARGB(255, 0, 102, 3),
              child: ListTile(
                title: Text(
                  email.length > 4
                      ? 'Hello ${email.substring(0, 8)}...'
                      : email,
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home, color: Colors.white, size: 40),
              title: Text(
                'Home',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: Icon(
                Icons.favorite_border,
                color: Colors.white,
                size: 40,
              ),
              title: Text(
                'Favorite',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 30),
            Divider(color: DarkMode == false ? Colors.black : Colors.white),
            Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: 40,
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Theam Mode",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
            ),
            Divider(color: DarkMode == false ? Colors.black : Colors.white),
            SizedBox(height: 30),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              child: SwitchListTile(
                title: Text(
                  "Dark Mode",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 28,
                  ),
                ),

                activeTrackColor: Colors.green,
                value: DarkMode,
                onChanged: (value) {
                  setState(() {
                    DarkMode = !DarkMode;
                    print(DarkMode);
                  });
                },
              ),
            ),
            SizedBox(height: 30),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.white, size: 40),
              title: Text(
                'Logout',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
              onTap: logout,
            ),
          ],
        ),
      ),
      backgroundColor: DarkMode == false ? Colors.white : Colors.black,
      appBar: AppBar(
        elevation: 20,
        shadowColor: Colors.grey,
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: Icon(Icons.sort, size: 35, color: Colors.black),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) =>
                      Likedpage(DarkMode: DarkMode, BookThatLikedit: BookLiked),
                ),
              );
            },
            icon: Icon(
              Icons.shopping_cart_checkout_outlined,
              size: 30,
              color: Colors.black,
            ),
          ),
        ],
        centerTitle: true,
        title: Container(
          width: double.infinity,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text("Open Book"),
              SizedBox(width: 6),
              Icon(Icons.menu_book_rounded, size: 40),
            ],
          ),
        ),
        backgroundColor: DarkMode == false
            ? Colors.grey[350]
            : const Color.fromARGB(255, 0, 119, 4),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 30,
            mainAxisSpacing: 30,
            childAspectRatio: 0.7,
          ),
          itemCount: Books.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {},
              child: Container(
                decoration: BoxDecoration(
                  color: DarkMode == false
                      ? Colors.white
                      : const Color.fromARGB(255, 0, 85, 3),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 6,
                      offset: Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                        child: Image.asset(
                          Books[index].Imageconver,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    Card(
                      color: DarkMode == false
                          ? Colors.grey[200]
                          : const Color.fromARGB(255, 0, 99, 3),
                      child: ListTile(
                        title: Text(
                          Books[index].nameStory,
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),

                        trailing: IconButton(
                          onPressed: () {
                            setState(() {
                              if (BookLiked.contains(Books[index])) {
                                BookLiked.remove(Books[index]);
                              } else {
                                BookLiked.add(Books[index]);
                              }
                            });
                          },
                          icon: Icon(
                            BookLiked.contains(Books[index])
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: BookLiked.contains(Books[index])
                                ? Colors.green
                                : (DarkMode ? Colors.white : Colors.grey[600]),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
