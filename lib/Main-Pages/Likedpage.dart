import 'package:flutter/material.dart';
import 'package:open_book_fixed/customwidget/data.dart';

class Likedpage extends StatefulWidget {
  final bool DarkMode;
  final List<BookModel> BookThatLikedit;

  const Likedpage({
    super.key,
    required this.DarkMode,
    required this.BookThatLikedit,
  });

  @override
  State<Likedpage> createState() => _LikedpageState();
}

class _LikedpageState extends State<Likedpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.DarkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(
            Icons.arrow_back,
            color: widget.DarkMode ? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          "Open Book",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: widget.DarkMode ? Colors.white : Colors.black,
          ),
        ),
        centerTitle: true,
        elevation: 20,
        shadowColor: widget.DarkMode
            ? Colors.deepPurple.withOpacity(0.9)
            : Colors.black,
        backgroundColor: widget.DarkMode ? Colors.black : Colors.grey[350],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: widget.BookThatLikedit.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.bookmark_border,
                      size: 80,
                      color: widget.DarkMode ? Colors.green : Colors.grey,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Liked page is Empty",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 28,
                        color: widget.DarkMode
                            ? Color.fromARGB(255, 0, 146, 5)
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              )
            : GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 25,
                  crossAxisSpacing: 20,
                  childAspectRatio: 0.7,
                ),
                itemCount: widget.BookThatLikedit.length,
                itemBuilder: (context, index) {
                  final book = widget.BookThatLikedit[index];
                  return InkWell(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                        color: widget.DarkMode
                            ? Colors.white.withOpacity(0.5)
                            : Colors.white,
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
                              child: Image.network(
                                book.thumbnail,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.broken_image),
                              ),
                            ),
                          ),
                          Card(
                            margin: EdgeInsets.zero,
                            color: widget.DarkMode
                                ? Colors.deepPurple.withOpacity(0.5)
                                : Colors.grey[200],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(12),
                              ),
                            ),
                            child: ListTile(
                              title: Text(
                                book.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  color: widget.DarkMode
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                              trailing: IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.download_rounded,
                                  color: widget.DarkMode
                                      ? Colors.white
                                      : Colors.grey[600],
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
