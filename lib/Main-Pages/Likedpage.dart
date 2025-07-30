import 'package:flutter/material.dart';
import 'package:open_book_fixed/customwidget/data.dart';

class Likedpage extends StatefulWidget {
  final bool DarkMode;
  final List<StoryData> BookThatLikedit;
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
      backgroundColor: widget.DarkMode == false ? Colors.white : Colors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(
            Icons.arrow_back,
            color: widget.DarkMode == false ? Colors.black : Colors.white,
          ),
        ),
        title: Text(
          "Open Book",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: widget.DarkMode == false ? Colors.black : Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 20,
        shadowColor: widget.DarkMode == false ? Colors.black : Colors.green,
        backgroundColor: widget.DarkMode == false
            ? Colors.grey[350]
            : Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: widget.BookThatLikedit.isEmpty
            ? Center(
                child: Column(
                  children: [
                    SizedBox(height: 300),
                    Text(
                      "Liked page is Empty ",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 35,
                        color: widget.DarkMode == false
                            ? Colors.grey
                            : const Color.fromARGB(255, 0, 146, 5),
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
                ),

                itemCount: widget.BookThatLikedit.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                        color: widget.DarkMode == false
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
                                "${widget.BookThatLikedit[index].Imageconver}",
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ),
                          Card(
                            color: widget.DarkMode == false
                                ? Colors.grey[200]
                                : const Color.fromARGB(255, 0, 99, 3),
                            child: ListTile(
                              title: Text(
                                "${widget.BookThatLikedit[index].nameStory}",
                                style: TextStyle(fontWeight: FontWeight.w900),
                              ),

                              trailing: IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.download_rounded,
                                  color: widget.DarkMode == false
                                      ? Colors.grey[600]
                                      : Colors.white,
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
