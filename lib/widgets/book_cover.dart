import 'package:material_ui/material_ui.dart';

import '../models/book.dart';

/// Our own generated cover art: colour block + title. We never show the
/// publisher's cover image (it is their copyright).
class BookCover extends StatelessWidget {
  const BookCover({super.key, required this.book, this.width = 110});

  final BookMeta book;
  final double width;

  @override
  Widget build(BuildContext context) {
    final height = width * 1.45;
    final small = width < 90;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(small ? 8 : 12),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [book.color, Color.lerp(book.color, Colors.black, 0.35)!],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(small ? 8 : 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: width * 0.25, height: 4, color: book.accent),
          SizedBox(height: small ? 6 : 10),
          Expanded(
            child: Text(
              book.title,
              maxLines: 5,
              overflow: TextOverflow.fade,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: small ? 11 : width / 8.5,
                height: 1.15,
              ),
            ),
          ),
          Text(
            book.author,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: small ? 8 : 11,
            ),
          ),
        ],
      ),
    );
  }
}
