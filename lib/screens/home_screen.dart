import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chat_provider.dart';
import '../widgets/match_tile.dart';
import '../widgets/chat_tile.dart';
import 'chat_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<ChatProvider>(context);
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    final textScale = MediaQuery.of(context).textScaleFactor;

    return Scaffold(
      backgroundColor: Colors.white,
      body: prov.loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.045),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      

                      ///  Header
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Text(
                      //       'Chats',
                      //       style: TextStyle(
                      //         fontSize: 26 * textScale,
                      //         fontWeight: FontWeight.bold,
                      //         letterSpacing: 0.3,
                      //       ),
                      //     ),
                      //     const Icon(Icons.more_horiz, size: 26),
                      //   ],
                      // ),

                      SizedBox(height: height * 0.025),

                      ///  Matches Label
                      Text(
                        'MATCHES',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade600,
                          letterSpacing: 1.2,
                          fontSize: 9 * textScale,
                        ),
                      ),
                      SizedBox(height: height * 0.012),

                      // Matches Horizontal List
                      SizedBox(
                        height: height * 0.17,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.only(right: width * 0.02),
                          itemCount: prov.matchList.length,
                          separatorBuilder: (_, __) =>
                              SizedBox(width: width * 0.04),
                          itemBuilder: (context, idx) {
                            final m = prov.matchList[idx];
                            return MatchTile(m: m);
                          },
                        ),
                      ),

                      SizedBox(height: height * 0.010),

                      // Search Bar
                        Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.03,
                          vertical: height * 0.005,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                          Expanded(
                            child: TextField(
                            controller: _searchController,
                            onChanged: (v) => prov.setQuery(v),
                            textAlign: TextAlign.left,
                            textAlignVertical: TextAlignVertical.center,
                            decoration: const InputDecoration(
                              hintText: 'Search',
                              hintStyle: TextStyle(color: Colors.grey),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                            ),
                          ),
                          if (_searchController.text.isNotEmpty)
                            GestureDetector(
                            onTap: () {
                              prov.setQuery('');
                              _searchController.clear();
                              FocusScope.of(context).unfocus();
                            },
                            child: const Padding(
                              padding: EdgeInsets.only(right: 8.0),
                              child: Icon(Icons.clear, size: 18),
                            ),
                            ),
                          const Icon(Icons.search, color: Colors.grey),
                          ],
                        ),
                        ),

                      SizedBox(height: height * 0.03),

                      // Chats Label
                      Text(
                        'CHAT',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade600,
                          letterSpacing: 1.2,
                          fontSize: 9 * textScale,
                        ),
                      ),
                      SizedBox(height: height * 0.01),

                      // Chats List
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: prov.filteredChats.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, idx) {
                          final chat = prov.filteredChats[idx];
                          return ChatTile(
                            chat: chat,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ChatDetailScreen(chat: chat),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey.shade500,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
        ],
      ),
    );
  }
}
