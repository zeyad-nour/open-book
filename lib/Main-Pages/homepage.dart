import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:open_book_fixed/Main-Pages/BookReadpage.dart';
import 'package:open_book_fixed/Main-Pages/Likedpage.dart';
import 'package:open_book_fixed/Main-Pages/Login.dart';
import 'package:open_book_fixed/customwidget/data.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String email = "";
  List<BookModel> Books = [];
  List<BookModel> likedBooks = [];
  final BookService bookService = BookService();
  bool DarkMode = false;
  @override
  void initState() {
    super.initState();
    loadEmail();
    loadBooks();
  }

  Future<void> loadEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      email = prefs.getString('email') ?? "";
    });
  }

  Future<void> loadBooks() async {
    Books = await bookService.fetchBooks("flutter");
    setState(() {});
  }

  void toggleLike(BookModel book) {
    setState(() {
      if (likedBooks.contains(book)) {
        likedBooks.remove(book);
      } else {
        likedBooks.add(book);
      }
    });
  }

  Future<void> _launchPreviewLink(String url, BuildContext context) async {
    if (!url.startsWith("https://")) {
      url = url.replaceFirst("http://", "https://");
    }
    final Uri uri = Uri.parse(url);
    print('Trying to launch: $uri');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Could not launch book preview")),
      );
    }
  }

  bool isLiked(BookModel book) => likedBooks.contains(book);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DarkMode == false ? Colors.white : Colors.black,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: DarkMode == false ? Colors.white : Colors.black,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Open",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: DarkMode == false
                    ? Colors.deepPurple.withOpacity(1)
                    : Colors.deepPurple.withOpacity(1),
              ),
            ),
            Icon(
              Icons.menu_book_rounded,
              color: DarkMode == false ? Colors.black : Colors.white,
              size: 40,
            ),
            Text(
              "Book",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: DarkMode == false ? Colors.black : Colors.white,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      Likedpage(DarkMode: true, BookThatLikedit: likedBooks),
                ),
              );
            },
            icon: Icon(
              Icons.favorite_border,

              color: DarkMode == false
                  ? Colors.black
                  : const Color.fromARGB(255, 255, 255, 255).withOpacity(0.9),
              size: 35,
            ),
          ),
        ],
        shadowColor: Colors.deepPurple.withOpacity(0.5),
        elevation: 13,
      ),
      drawer: Drawer(
        width: 200,
        backgroundColor: DarkMode == false ? Colors.white : Colors.black,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text("Welcome"),
              accountEmail: Text(email),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 42),
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.home,
                size: 30,
                color: DarkMode == false ? Colors.black : Colors.white,
              ),
              title: Text(
                "Home",
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: DarkMode == false ? Colors.black : Colors.white,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              leading: Icon(
                Icons.account_balance_sharp,
                size: 30,
                color: DarkMode == false ? Colors.black : Colors.white,
              ),
              title: Text(
                "Account",
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: DarkMode == false ? Colors.black : Colors.white,
                ),
              ),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => Likedpage(
                      DarkMode: DarkMode,
                      BookThatLikedit: likedBooks,
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(
                Icons.search,
                size: 30,
                color: DarkMode == false ? Colors.black : Colors.white,
              ),
              title: Text(
                "Search",
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: DarkMode == false ? Colors.black : Colors.white,
                ),
              ),
              onTap: () {
                // Navigator.of(context).pop();
                print("Search");
              },
            ),
            ListTile(
              leading: Icon(
                Icons.logout_outlined,
                size: 30,
                color: DarkMode == false ? Colors.black : Colors.white,
              ),
              title: Text(
                "LogOut",
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: DarkMode == false ? Colors.black : Colors.white,
                ),
              ),
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => Loging()),
                  (route) => false,
                );
              },
            ),
            SwitchListTile(
              value: DarkMode,
              onChanged: (val) {
                setState(() {
                  DarkMode = !DarkMode;
                });
              },
              title: Text(
                "Dark Mode",
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: DarkMode == false ? Colors.black : Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Books.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2 / 3,
              ),
              itemCount: Books.length,
              itemBuilder: (context, index) {
                final book = Books[index];
                return GestureDetector(
                  onTap: () => _launchPreviewLink(book.previewLink, context),
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: DarkMode == false
                        ? Colors.white
                        : Colors.deepPurple.withOpacity(0.5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Image.network(
                              book.thumbnail,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  book.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: DarkMode == false
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.favorite,
                                  color: isLiked(book)
                                      ? Colors.red
                                      : Colors.grey,
                                ),
                                onPressed: () => toggleLike(book),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
