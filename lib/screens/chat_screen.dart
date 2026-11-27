import 'dart:async';
import 'dart:io' as io;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:photo_view/photo_view.dart';
import 'public_profile_screen.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../models/story_teaser.dart';
import '../screens/teaser_detail_screen.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:google_fonts/google_fonts.dart';
import '../services/notification_service.dart';

String getChatId(String user1, String user2) {
  List<String> ids = [user1, user2];
  ids.sort();
  return ids.join("_");
}

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _messagesBadgeCount = 0;
  int _requestsBadgeCount = 0;
  int _matchesBadgeCount = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _updateBadgeCount(int index, int newCount) {
    int currentCount = 0;
    if (index == 0) {
      currentCount = _messagesBadgeCount;
    } else if (index == 1) {
      currentCount = _requestsBadgeCount;
    } else if (index == 2) {
      currentCount = _matchesBadgeCount;
    }

    if (currentCount == newCount) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          if (index == 0) {
            _messagesBadgeCount = newCount;
          } else if (index == 1) {
            _requestsBadgeCount = newCount;
          } else if (index == 2) {
            _matchesBadgeCount = newCount;
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            l10n.messages,
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.w800,
              fontSize: 22,
              letterSpacing: -0.4,
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white.withValues(alpha: 0.06)
                    : Colors.black.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(16),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white60
                    : Colors.black54,
                labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13),
                unselectedLabelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w500, fontSize: 13),
                tabs: [
                  Tab(
                    child: Badge(
                      label: Text('$_messagesBadgeCount', style: GoogleFonts.outfit(fontSize: 10)),
                      isLabelVisible: _messagesBadgeCount > 0,
                      child: Text(l10n.messages),
                    ),
                  ),
                  Tab(
                    child: Badge(
                      label: Text('$_requestsBadgeCount', style: GoogleFonts.outfit(fontSize: 10)),
                      isLabelVisible: _requestsBadgeCount > 0,
                      child: Text(l10n.requests),
                    ),
                  ),
                  Tab(
                    child: Badge(
                      label: Text('$_matchesBadgeCount', style: GoogleFonts.outfit(fontSize: 10)),
                      isLabelVisible: _matchesBadgeCount > 0,
                      child: Text(l10n.matches),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.orange,
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: const Icon(Icons.person_search_rounded, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NewMessageSearchScreen(),
              ),
            );
          },
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            _MessagesTab(
              onUnreadCountChanged: (val) => _updateBadgeCount(0, val),
            ),
            _RequestsTab(
              onUnreadCountChanged: (val) => _updateBadgeCount(1, val),
            ),
            _MatchesTab(
              onUnreadCountChanged: (val) => _updateBadgeCount(2, val),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessagesTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  const _MessagesTab({required this.onUnreadCountChanged});

  @override
  State<_MessagesTab> createState() => _MessagesTabState();
}

class _MessagesTabState extends State<_MessagesTab> {
  final Map<String, int> _unreadCounts = {};

  @override
  Widget build(BuildContext context) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    final l10n = AppLocalizations.of(context)!;

    if (currentUserId == null) {
        final l10n = AppLocalizations.of(context)!;
      return Center(
        child: Text(l10n.loginRequired, style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('chats')
          .where('participants', arrayContains: currentUserId)
          .orderBy('lastMessageTimestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: SizedBox.shrink());
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            final l10n = AppLocalizations.of(context)!;
          widget.onUnreadCountChanged(0);
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.chat_bubble_outline,
                    size: 80, color: Colors.grey[300]),
                const SizedBox(height: 10),
                Text(l10n.noMessagesYet,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          );
        }

        final chatDocs = snapshot.data!.docs;
        final currentChatIds = chatDocs.map((d) => d.id).toSet();
        _unreadCounts.removeWhere((k, v) => !currentChatIds.contains(k));

        return ListView.builder(
          itemCount: chatDocs.length,
          itemBuilder: (context, index) {
            final chatData = chatDocs[index].data() as Map<String, dynamic>;
            final List<dynamic> participants = chatData['participants'] ?? [];
            String otherUserId = "";
            for (var id in participants) {
              if (id != currentUserId) {
                otherUserId = id;
                break;
              }
            }
            if (otherUserId.isEmpty) otherUserId = currentUserId;

            return StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(otherUserId)
                  .snapshots(),
              builder: (context, userSnap) {
                if (!userSnap.hasData || !userSnap.data!.exists) {
                  return const SizedBox.shrink();
                }
                final userData = userSnap.data!.data() as Map<String, dynamic>;
                final displayName = userData['name'] ?? l10n.userColumn;
                final displayImg =
                    userData['profilePic'] ?? "https://picsum.photos/150";
                final Timestamp? lastSeen = userData['lastSeen'] as Timestamp?;
                final bool isOnline = lastSeen != null &&
                    DateTime.now().difference(lastSeen.toDate()).inMinutes < 10;

                return FutureBuilder<bool>(
                  future: _isMutualFollow(currentUserId, otherUserId),
                  builder: (context, followSnap) {
                    if (followSnap.connectionState == ConnectionState.waiting) {
                      return const SizedBox.shrink();
                    }

                    if (followSnap.data == true) {
                      return StreamBuilder<int>(
                          stream: _getUnreadCount(
                              chatDocs[index].id, currentUserId),
                          builder: (context, unreadSnap) {
                            if (unreadSnap.hasData) {
                              final unreadCount = unreadSnap.data!;
                              if (_unreadCounts[chatDocs[index].id] !=
                                  unreadCount) {
                                _unreadCounts[chatDocs[index].id] = unreadCount;
                                int total = _unreadCounts.values
                                    .fold(0, (acc, c) => acc + c);
                                widget.onUnreadCountChanged(total);
                              }

                              return ListTile(
                                leading: CircleAvatar(
                                  backgroundImage: NetworkImage(displayImg),
                                ),
                                title: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        displayName,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (isOnline)
                                      Container(
                                        margin: const EdgeInsets.only(right: 6),
                                        width: 10,
                                        height: 10,
                                        decoration: const BoxDecoration(
                                            color: Colors.green,
                                            shape: BoxShape.circle),
                                      ),
                                    if (lastSeen != null)
                                      Text(
                                        timeago.format(lastSeen.toDate()),
                                        style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.grey[500],
                                            fontWeight: FontWeight.normal),
                                      ),
                                  ],
                                ),
                                subtitle: Text(
                                  chatData['lastMessage'] ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: Colors.grey[600],
                                      fontWeight: FontWeight.normal),
                                ),
                                trailing: unreadCount > 0
                                    ? CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Colors.red,
                                        child: Text(
                                          '$unreadCount',
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12),
                                        ),
                                      )
                                    : null,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ChatDetailScreen(
                                        chatId: chatDocs[index].id,
                                        otherUserId: otherUserId,
                                        otherUserName: displayName,
                                        otherUserImg: displayImg,
                                      ),
                                    ),
                                  );
                                },
                              );
                            }
                            return const SizedBox.shrink();
                          });
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  Future<bool> _isMutualFollow(String currentUserId, String otherUserId) async {
    final followingDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('following')
        .doc(otherUserId)
        .get();

    final followersDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('followers')
        .doc(otherUserId)
        .get();

    return followingDoc.exists && followersDoc.exists;
  }

  Stream<int> _getUnreadCount(String chatId, String currentUserId) {
    return FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .where('isRead', isEqualTo: false)
        .where('senderId', isNotEqualTo: currentUserId)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }
}

class _RequestsTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  const _RequestsTab({required this.onUnreadCountChanged});

  @override
  State<_RequestsTab> createState() => _RequestsTabState();
}

class _RequestsTabState extends State<_RequestsTab> {
  final Map<String, int> _unreadCounts = {};

  @override
  Widget build(BuildContext context) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    final l10n = AppLocalizations.of(context)!;

    if (currentUserId == null) {
        final l10n = AppLocalizations.of(context)!;
      return Center(
        child: Text(l10n.loginRequired, style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('chats')
          .where('participants', arrayContains: currentUserId)
          .orderBy('lastMessageTimestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: SizedBox.shrink());
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            final l10n = AppLocalizations.of(context)!;
          widget.onUnreadCountChanged(0);
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.mark_email_unread_outlined,
                    size: 80, color: Colors.grey[300]),
                const SizedBox(height: 10),
                Text(l10n.noRequests,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          );
        }

        final chatDocs = snapshot.data!.docs;
        final currentChatIds = chatDocs.map((d) => d.id).toSet();
        _unreadCounts.removeWhere((k, v) => !currentChatIds.contains(k));

        return ListView.builder(
          itemCount: chatDocs.length,
          itemBuilder: (context, index) {
            final chatData = chatDocs[index].data() as Map<String, dynamic>;
            final List<dynamic> participants = chatData['participants'] ?? [];
            String otherUserId = "";
            for (var id in participants) {
              if (id != currentUserId) {
                otherUserId = id;
                break;
              }
            }
            if (otherUserId.isEmpty) otherUserId = currentUserId;

            return StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(otherUserId)
                  .snapshots(),
              builder: (context, userSnap) {
                if (!userSnap.hasData || !userSnap.data!.exists) {
                  return const SizedBox.shrink();
                }
                final userData = userSnap.data!.data() as Map<String, dynamic>;
                final displayName = userData['name'] ?? l10n.userColumn;
                final displayImg =
                    userData['profilePic'] ?? "https://picsum.photos/150";

                return FutureBuilder<bool>(
                  future: _isRequest(currentUserId, otherUserId),
                  builder: (context, requestSnap) {
                    if (requestSnap.connectionState ==
                        ConnectionState.waiting) {
                      return const SizedBox.shrink();
                    }

                    if (requestSnap.data == true) {
                      return StreamBuilder<int>(
                          stream: _getUnreadCount(
                              chatDocs[index].id, currentUserId),
                          builder: (context, unreadSnap) {
                            if (unreadSnap.hasData) {
                              final unreadCount = unreadSnap.data!;
                              if (_unreadCounts[chatDocs[index].id] !=
                                  unreadCount) {
                                _unreadCounts[chatDocs[index].id] = unreadCount;
                                int total = _unreadCounts.values
                                    .fold(0, (acc, c) => acc + c);
                                widget.onUnreadCountChanged(total);
                              }
                              return ListTile(
                                leading: CircleAvatar(
                                  backgroundImage: NetworkImage(displayImg),
                                ),
                                title: Text(
                                  displayName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text(
                                  chatData['lastMessage'] ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: Colors.grey[600],
                                      fontWeight: FontWeight.normal),
                                ),
                                trailing: unreadCount > 0
                                    ? CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Colors.red,
                                        child: Text(
                                          '$unreadCount',
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12),
                                        ),
                                      )
                                    : null,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ChatDetailScreen(
                                        chatId: chatDocs[index].id,
                                        otherUserId: otherUserId,
                                        otherUserName: displayName,
                                        otherUserImg: displayImg,
                                      ),
                                    ),
                                  );
                                },
                              );
                            }
                            return const SizedBox.shrink();
                          });
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  Future<bool> _isRequest(String currentUserId, String otherUserId) async {
    final followingDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('following')
        .doc(otherUserId)
        .get();

    final followersDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('followers')
        .doc(otherUserId)
        .get();

    return !followingDoc.exists && followersDoc.exists;
  }

  Stream<int> _getUnreadCount(String chatId, String currentUserId) {
    return FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .where('isRead', isEqualTo: false)
        .where('senderId', isNotEqualTo: currentUserId)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }
}

class _MatchesTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  const _MatchesTab({required this.onUnreadCountChanged});

  @override
  State<_MatchesTab> createState() => _MatchesTabState();
}

class _MatchesTabState extends State<_MatchesTab> {
  final Map<String, int> _unreadCounts = {};

  @override
  Widget build(BuildContext context) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    final l10n = AppLocalizations.of(context)!;

    if (currentUserId == null) {
        final l10n = AppLocalizations.of(context)!;
      return Center(
        child: Text(l10n.loginRequired, style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('chats')
          .where('participants', arrayContains: currentUserId)
          .where('isMatch', isEqualTo: true)
          .orderBy('lastMessageTimestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: SizedBox.shrink());
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            final l10n = AppLocalizations.of(context)!;
          widget.onUnreadCountChanged(0);
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, size: 80, color: Colors.grey[300]),
                const SizedBox(height: 10),
                Text(l10n.noMatchesYet,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          );
        }

        final chatDocs = snapshot.data!.docs;
        final currentChatIds = chatDocs.map((d) => d.id).toSet();
        _unreadCounts.removeWhere((k, v) => !currentChatIds.contains(k));

        return ListView.builder(
          itemCount: chatDocs.length,
          itemBuilder: (context, index) {
            final chatData = chatDocs[index].data() as Map<String, dynamic>;
            final List<dynamic> participants = chatData['participants'] ?? [];
            String otherUserId = "";
            for (var id in participants) {
              if (id != currentUserId) {
                otherUserId = id;
                break;
              }
            }
            if (otherUserId.isEmpty) otherUserId = currentUserId;

            return StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(otherUserId)
                  .snapshots(),
              builder: (context, userSnap) {
                if (!userSnap.hasData || !userSnap.data!.exists) {
                  return const SizedBox.shrink();
                }
                final userData = userSnap.data!.data() as Map<String, dynamic>;
                final displayName = userData['name'] ?? l10n.userColumn;
                final displayImg =
                    userData['profilePic'] ?? "https://picsum.photos/150";

                return StreamBuilder<int>(
                    stream: _getUnreadCount(chatDocs[index].id, currentUserId),
                    builder: (context, unreadSnap) {
                      if (unreadSnap.hasData) {
                        final unreadCount = unreadSnap.data!;
                        if (_unreadCounts[chatDocs[index].id] != unreadCount) {
                          _unreadCounts[chatDocs[index].id] = unreadCount;
                          int total =
                              _unreadCounts.values.fold(0, (acc, c) => acc + c);
                          widget.onUnreadCountChanged(total);
                        }
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(displayImg),
                          ),
                          title: Text(
                            displayName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            chatData['lastMessage'] ?? "",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: Colors.grey[600],
                                fontWeight: FontWeight.normal),
                          ),
                          trailing: unreadCount > 0
                              ? CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Colors.red,
                                  child: Text(
                                    '$unreadCount',
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 12),
                                  ),
                                )
                              : null,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChatDetailScreen(
                                  chatId: chatDocs[index].id,
                                  otherUserId: otherUserId,
                                  otherUserName: displayName,
                                  otherUserImg: displayImg,
                                ),
                              ),
                            );
                          },
                        );
                      }
                      return const SizedBox.shrink();
                    });
              },
            );
          },
        );
      },
    );
  }

  Stream<int> _getUnreadCount(String chatId, String currentUserId) {
    return FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .where('isRead', isEqualTo: false)
        .where('senderId', isNotEqualTo: currentUserId)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }
}

class NewMessageSearchScreen extends StatefulWidget {
  final String? imageToSend;
  const NewMessageSearchScreen({super.key, this.imageToSend});

  @override
  State<NewMessageSearchScreen> createState() => _NewMessageSearchScreenState();
}

class _NewMessageSearchScreenState extends State<NewMessageSearchScreen> {
  String _searchQuery = "";
  final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          onChanged: (value) => setState(() => _searchQuery = value),
          decoration: InputDecoration(
            hintText: l10n.searchUser,
            border: InputBorder.none,
          ),
          autofocus: true,
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final allUsers = snapshot.data!.docs;
          final filteredUsers = allUsers.where((doc) {
            if (doc.id == currentUserId) return false;
            final data = doc.data() as Map<String, dynamic>;
            final name = (data['name'] ?? "").toString().toLowerCase();
            final username = (data['username'] ?? "").toString().toLowerCase();
            final query = _searchQuery.toLowerCase();
            if (query.isEmpty) return true;
            return name.contains(query) || username.contains(query);
          }).toList();

          if (filteredUsers.isEmpty) {
              final l10n = AppLocalizations.of(context)!;
            return Center(child: Text(l10n.userNotFound));
          }

          return ListView.builder(
            itemCount: filteredUsers.length,
            itemBuilder: (context, index) {
              final userData =
                  filteredUsers[index].data() as Map<String, dynamic>;
              final otherUserId = filteredUsers[index].id;
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    userData["profilePic"] ?? "https://picsum.photos/150",
                  ),
                ),
                title: Text(
                  userData["name"] ?? l10n.unknown,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(userData["username"] ?? ""),
                trailing: Icon(
                  widget.imageToSend != null ? Icons.send : Icons.message,
                  color: Colors.orange,
                ),
                onTap: () {
                  final String chatId = getChatId(currentUserId, otherUserId);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatDetailScreen(
                        chatId: chatId,
                        otherUserName: userData["name"] ?? l10n.userColumn,
                        otherUserImg: userData["profilePic"] ??
                            "https://picsum.photos/150",
                        otherUserId: otherUserId,
                        initialImage: widget.imageToSend,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class ChatDetailScreen extends StatefulWidget {
  final String chatId;
  final String otherUserId;
  final String otherUserName;
  final String otherUserImg;
  final String? initialImage;

  const ChatDetailScreen({
    super.key,
    required this.chatId,
    required this.otherUserId,
    required this.otherUserName,
    required this.otherUserImg,
    this.initialImage,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _picker = ImagePicker();

  bool _isUploading = false;
  bool _isBlocked = false;
  bool _isLoadingBlockStatus = true;

  Timer? _typingTimer;
  Map<String, dynamic>? _replyMessage;
  bool _isEditing = false;
  String? _editingMessageId;

  int _messageLimit = 20;
  final int _messageIncrement = 20;
  bool _isLoadingMore = false;

  bool _isSelectionMode = false;
  final List<String> _selectedMessages = [];

  @override
  void initState() {
    super.initState();
    _checkBlockStatus();
    _scrollController.addListener(_scrollListener);

    if (widget.initialImage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _sendImageMessageFromUrl(widget.initialImage!);
      });
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _typingTimer?.cancel();
    _setTypingStatus(false);
    super.dispose();
  }

  void _onTextChanged(String text) {
    if (_typingTimer?.isActive ?? false) _typingTimer!.cancel();
    _setTypingStatus(true);
    _typingTimer = Timer(const Duration(milliseconds: 1500), () {
      _setTypingStatus(false);
    });
  }

  Future<void> _setTypingStatus(bool isTyping) async {
    final chatRef =
        FirebaseFirestore.instance.collection('chats').doc(widget.chatId);
    if (isTyping) {
      await chatRef.update({
        'typingUsers': FieldValue.arrayUnion([currentUserId])
      });
    } else {
      await chatRef.update({
        'typingUsers': FieldValue.arrayRemove([currentUserId])
      });
    }
  }

  void _deleteMessage(String messageId) async {
    final l10n = AppLocalizations.of(context)!;
    await FirebaseFirestore.instance
        .collection('chats')
        .doc(widget.chatId)
        .collection('messages')
        .doc(messageId)
        .update({
      'isDeleted': true,
      'content': l10n.messageDeleted,
      'type': 'text',
    });
  }

  void _startEditing(String messageId, String currentContent) {
    setState(() {
      _isEditing = true;
      _editingMessageId = messageId;
      _messageController.text = currentContent;
      _replyMessage = null;
    });
  }

  Future<void> _submitEdit() async {
    if (_editingMessageId == null) return;

    await FirebaseFirestore.instance
        .collection('chats')
        .doc(widget.chatId)
        .collection('messages')
        .doc(_editingMessageId)
        .update({
      'content': _messageController.text.trim(),
      'isEdited': true,
    });

    setState(() {
      _isEditing = false;
      _editingMessageId = null;
      _messageController.clear();
    });
  }

  void _replyToMessage(Map<String, dynamic> message, String messageId) {
    setState(() {
      _replyMessage = {...message, 'id': messageId};
      _isEditing = false;
    });
  }

  void _cancelReplyOrEdit() {
    setState(() {
      _replyMessage = null;
      _isEditing = false;
      _editingMessageId = null;
      _messageController.clear();
    });
  }

  Future<void> _toggleReaction(
      String messageId, List<dynamic> currentReactions) async {
    final docRef = FirebaseFirestore.instance
        .collection('chats')
        .doc(widget.chatId)
        .collection('messages')
        .doc(messageId);

    if (currentReactions.contains(currentUserId)) {
      await docRef.update({
        'reactions': FieldValue.arrayRemove([currentUserId])
      });
    } else {
      await docRef.update({
        'reactions': FieldValue.arrayUnion([currentUserId])
      });
    }
  }

  Future<void> _checkBlockStatus() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('blocked_users')
          .doc(widget.otherUserId)
          .get();
      if (mounted) {
        setState(() {
          _isBlocked = doc.exists;
          _isLoadingBlockStatus = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoadingBlockStatus = false);
    }
  }

  Future<void> _toggleBlockUser() async {
    final l10n = AppLocalizations.of(context)!;
    final userRef =
        FirebaseFirestore.instance.collection('users').doc(currentUserId);
    setState(() => _isBlocked = !_isBlocked);
    try {
      if (_isBlocked) {
          final l10n = AppLocalizations.of(context)!;
        await userRef.collection('blocked_users').doc(widget.otherUserId).set({
          'blockedAt': FieldValue.serverTimestamp(),
          'userId': widget.otherUserId,
          'userName': widget.otherUserName,
        });
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.userBlocked)));
        }
      } else {
        await userRef
            .collection('blocked_users')
            .doc(widget.otherUserId)
            .delete();
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.userUnblocked)));
        }
      }
    } catch (e) {
      setState(() => _isBlocked = !_isBlocked);
    }
  }

  void _showReportDialog() {
    final l10n = AppLocalizations.of(context)!;
    final reportController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.reportUser),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.reportReasonDesc),
            TextField(
                controller: reportController,
                decoration: InputDecoration(hintText: l10n.reason)),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              if (reportController.text.isNotEmpty) {
                  final l10n = AppLocalizations.of(context)!;
                await FirebaseFirestore.instance.collection('reports').add({
                  'reporterId': currentUserId,
                  'reportedUserId': widget.otherUserId,
                  'reason': reportController.text,
                  'timestamp': FieldValue.serverTimestamp(),
                  'type': 'user_report'
                });
                if (mounted) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(l10n.reportSent)));
                }
              }
            },
            child: Text(l10n.send),
          ),
        ],
      ),
    );
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      _loadMoreMessages();
    }
  }

  void _loadMoreMessages() {
    if (_isLoadingMore) return;
    setState(() {
      _isLoadingMore = true;
      _messageLimit += _messageIncrement;
    });
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => _isLoadingMore = false);
    });
  }

  Future<void> _sendMessageLogic(String content, String type) async {
    if (_isBlocked) return;

    if (_isEditing) {
      await _submitEdit();
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    final chatRef =
        FirebaseFirestore.instance.collection('chats').doc(widget.chatId);

    final myDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .get();
    if (!myDoc.exists) return;

    final String myName = myDoc.data()?['name'] ?? l10n.userColumn;
    final String? myImg = myDoc.data()?['profilePic'];

    final Map<String, dynamic> messageData = {
      'senderId': currentUserId,
      'content': content,
      'type': type,
      'timestamp': FieldValue.serverTimestamp(),
      'isRead': false,
      'isDeleted': false,
      'isEdited': false,
      'reactions': [],
    };

    if (_replyMessage != null) {
      messageData['replyTo'] = {
        'id': _replyMessage!['id'],
        'content': _replyMessage!['content'],
        'senderId': _replyMessage!['senderId'],
        'type': _replyMessage!['type']
      };
    }

    await chatRef.set({
      'lastMessage': type == 'image'
          ? l10n.photoMessage
          : (type == 'teaser' ? 'Codys paylaştı' : content),
      'lastMessageTimestamp': FieldValue.serverTimestamp(),
      'lastSenderId': currentUserId,
      'participants':
          FieldValue.arrayUnion([currentUserId, widget.otherUserId]),
      'typingUsers': FieldValue.arrayRemove([currentUserId])
    }, SetOptions(merge: true));

    await chatRef.collection('messages').add(messageData);

    NotificationService.sendInAppNotification(
      targetUserId: widget.otherUserId,
      title: myName,
      body: type == 'image'
          ? l10n.photoMessage
          : (type == 'teaser' ? 'Sana bir Codys gönderdi.' : content),
      type: 'chat',
      senderName: myName,
      senderImg: myImg,
      relatedId: widget.chatId,
    );

    setState(() {
      _replyMessage = null;
    });
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;
    final messageText = _messageController.text.trim();
    if (!_isEditing) _messageController.clear();
    await _sendMessageLogic(messageText, 'text');
  }

  void _sendImageMessageFromUrl(String url) async {
    await _sendMessageLogic(url, 'image');
  }

  Future<void> _pickAndSendImage() async {
    if (_isBlocked) return;
    try {
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.gallery, maxWidth: 800);
      if (pickedFile != null) {
        setState(() => _isUploading = true);
        String fileName =
            "chat_images/${widget.chatId}/${DateTime.now().millisecondsSinceEpoch}.jpg";
        final ref = FirebaseStorage.instance.ref().child(fileName);
        
        if (kIsWeb) {
          final bytes = await pickedFile.readAsBytes();
          await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
        } else {
          await ref.putFile(io.File(pickedFile.path));
        }
        String downloadUrl = await ref.getDownloadURL();
        await _sendMessageLogic(downloadUrl, 'image');
        setState(() => _isUploading = false);
      }
    } catch (e) {
      setState(() => _isUploading = false);
    }
  }

  void _openFullScreenImage(String imageUrl) {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => Scaffold(
                  backgroundColor: Colors.black,
                  appBar: AppBar(
                      backgroundColor: Colors.black,
                      iconTheme: const IconThemeData(color: Colors.white)),
                  body: Center(
                      child: PhotoView(imageProvider: NetworkImage(imageUrl))),
                )));
  }

  void _toggleSelection(String messageId) {
    setState(() {
      if (_selectedMessages.contains(messageId)) {
        _selectedMessages.remove(messageId);
      } else {
        _selectedMessages.add(messageId);
      }
      if (_selectedMessages.isEmpty) {
        _isSelectionMode = false;
      }
    });
  }

  void _deleteSelectedMessages() async {
    final l10n = AppLocalizations.of(context)!;
    final batch = FirebaseFirestore.instance.batch();
    for (var messageId in _selectedMessages) {
      final docRef = FirebaseFirestore.instance
          .collection('chats')
          .doc(widget.chatId)
          .collection('messages')
          .doc(messageId);
      batch.update(docRef, {
        'isDeleted': true,
        'content': l10n.messageDeleted,
        'type': 'text',
      });
    }
    await batch.commit();
    setState(() {
      _isSelectionMode = false;
      _selectedMessages.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: _isSelectionMode
          ? AppBar(
              title: Text('${_selectedMessages.length} ${l10n.selected}'),
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  setState(() {
                    _isSelectionMode = false;
                    _selectedMessages.clear();
                  });
                },
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: _deleteSelectedMessages,
                ),
              ],
            )
          : AppBar(
              titleSpacing: 0,
              title: StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(widget.otherUserId)
                    .snapshots(),
                builder: (context, snapshot) {
                  String name = widget.otherUserName;
                  String img = widget.otherUserImg;
                  bool isOnline = false;
                  if (snapshot.hasData && snapshot.data!.exists) {
                    final data = snapshot.data!.data() as Map<String, dynamic>;
                    name = data['name'] ?? name;
                    img = data['profilePic'] ?? img;
                    final Timestamp? lastSeen = data['lastSeen'] as Timestamp?;
                    if (lastSeen != null) {
                      isOnline = DateTime.now()
                              .difference(lastSeen.toDate())
                              .inMinutes <
                          10;
                    }
                  }
                  return GestureDetector(
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (c) => PublicProfileScreen(
                                userId: widget.otherUserId))),
                    child: Row(
                      children: [
                        CircleAvatar(
                            backgroundImage: NetworkImage(img), radius: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(name,
                                      style: const TextStyle(fontSize: 16)),
                                  if (isOnline)
                                    Container(
                                      margin: const EdgeInsets.only(left: 6),
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                          color: Colors.green,
                                          shape: BoxShape.circle),
                                    ),
                                ],
                              ),
                              StreamBuilder<DocumentSnapshot>(
                                stream: FirebaseFirestore.instance
                                    .collection('chats')
                                    .doc(widget.chatId)
                                    .snapshots(),
                                builder: (context, chatSnap) {
                                  if (chatSnap.hasData &&
                                      chatSnap.data!.exists) {
                                    final data = chatSnap.data!.data()
                                        as Map<String, dynamic>;
                                    final typingUsers = List<String>.from(
                                        data['typingUsers'] ?? []);
                                    if (typingUsers
                                        .contains(widget.otherUserId)) {
                                      return Text(l10n.typingStatus,
                                          style: const TextStyle(
                                              fontSize: 12,
                                              color: Colors.green));
                                    }
                                  }
                                  return const SizedBox.shrink();
                                },
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.more_vert),
                  onPressed: () {
                    showModalBottomSheet(
                        context: context,
                        builder: (ctx) => Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.flag),
                                  title: Text(l10n.reportUser),
                                  onTap: () {
                                    Navigator.pop(ctx);
                                    _showReportDialog();
                                  },
                                ),
                                ListTile(
                                  leading: Icon(
                                      _isBlocked
                                          ? Icons.lock_open
                                          : Icons.block,
                                      color: Colors.red),
                                  title: Text(_isBlocked
                                      ? l10n.unblockUser
                                      : l10n.blockUser),
                                  onTap: () {
                                    Navigator.pop(ctx);
                                    _toggleBlockUser();
                                  },
                                )
                              ],
                            ));
                  },
                ),
              ],
            ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('chats')
                  .doc(widget.chatId)
                  .collection('messages')
                  .orderBy('timestamp', descending: true)
                  .limit(_messageLimit)
                  .snapshots(),
              builder: (context, snapshot) {
                final l10n = AppLocalizations.of(context)!;
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final messages = snapshot.data!.docs;
                if (messages.isEmpty) {
                    final l10n = AppLocalizations.of(context)!;
                  return Center(child: Text(l10n.noChatHistory));
                }

                return ListView.builder(
                  controller: _scrollController,
                  reverse: true,
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msgDoc = messages[index];
                    final msgData = msgDoc.data() as Map<String, dynamic>;
                    final isMe = msgData['senderId'] == currentUserId;

                    if (!isMe && (msgData['isRead'] == false)) {
                      FirebaseFirestore.instance
                          .collection('chats')
                          .doc(widget.chatId)
                          .collection('messages')
                          .doc(msgDoc.id)
                          .update({'isRead': true});
                    }

                    return _buildMessageBubble(msgDoc.id, msgData, isMe);
                  },
                );
              },
            ),
          ),
          if (_isUploading) const LinearProgressIndicator(),
          _isLoadingBlockStatus
              ? const SizedBox.shrink()
              : _isBlocked
                  ? const SizedBox.shrink()
                  : _buildMessageInput(l10n),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(
      String messageId, Map<String, dynamic> data, bool isMe) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDeleted = data['isDeleted'] ?? false;
    final bool isEdited = data['isEdited'] ?? false;
    final bool isRead = data['isRead'] ?? false;
    final Map<String, dynamic>? replyTo = data['replyTo'];
    final List<dynamic> reactions = data['reactions'] ?? [];
    final int likeCount = reactions.length;
    final bool isSelected = _selectedMessages.contains(messageId);

    String content = data['content']?.toString() ?? "";
    String type = data['type'] ?? 'text';

    return Dismissible(
      key: Key(messageId),
      direction: DismissDirection.startToEnd,
      confirmDismiss: (direction) async {
        if (!isDeleted) _replyToMessage(data, messageId);
        return false;
      },
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        child: const Icon(Icons.reply, color: Colors.orange),
      ),
      child: GestureDetector(
        onTap: () {
          if (_isSelectionMode) {
            _toggleSelection(messageId);
          }
        },
        onDoubleTap: () {
          if (!isDeleted) _toggleReaction(messageId, reactions);
        },
        onLongPress: () {
          if (isDeleted) return;
          if (_isSelectionMode) {
            _toggleSelection(messageId);
          } else {
            _showMessageOptions(messageId, content, isMe);
          }
        },
        child: Align(
          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.blue.withValues(alpha: 0.5)
                  : isMe
                      ? ((type == 'image' || type == 'teaser')
                          ? Colors.transparent
                          : Colors.orange)
                      : Colors.grey[200],
              borderRadius: BorderRadius.circular(16).copyWith(
                bottomRight: isMe ? const Radius.circular(0) : null,
                bottomLeft: !isMe ? const Radius.circular(0) : null,
              ),
              border: isDeleted ? Border.all(color: Colors.grey) : null,
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: (type == 'image' || type == 'teaser')
                      ? EdgeInsets.zero
                      : const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (replyTo != null)
                        Container(
                          margin: const EdgeInsets.only(bottom: 5),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(8),
                              border: Border(
                                  left: BorderSide(
                                      color:
                                          isMe ? Colors.white : Colors.orange,
                                      width: 3))),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  replyTo['senderId'] == currentUserId
                                      ? l10n.you
                                      : widget.otherUserName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10)),
                              Text(
                                  replyTo['type'] == 'image'
                                      ? l10n.photoMessage
                                      : replyTo['content'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 10)),
                            ],
                          ),
                        ),
                      if (isDeleted)
                        Text("🚫 ${l10n.messageDeleted}",
                            style: const TextStyle(
                                fontStyle: FontStyle.italic,
                                color: Colors.grey))
                      else if (type == 'image')
                        _buildImageThumbnail(content)
                      else if (type == 'teaser')
                        _buildTeaserCard(data)
                      else
                        Text(content,
                            style: TextStyle(
                                color: isMe ? Colors.white : Colors.black87,
                                fontSize: 16)),
                      const SizedBox(height: 5),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (isEdited && !isDeleted)
                            Text(l10n.messageEdited,
                                style: TextStyle(
                                    fontSize: 10,
                                    color: isMe
                                        ? Colors.white70
                                        : Colors.black54)),
                          const SizedBox(width: 5),
                          if (isMe && !isDeleted)
                            Icon(Icons.done_all,
                                size: 16,
                                color:
                                    isRead ? Colors.blue[100] : Colors.white60),
                        ],
                      ),
                    ],
                  ),
                ),
                if (likeCount > 0)
                  Positioned(
                    bottom: -10,
                    right: isMe ? null : -10,
                    left: isMe ? -10 : null,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(blurRadius: 2, color: Colors.black12)
                          ]),
                      child: Row(
                        children: [
                          const Icon(Icons.favorite,
                              size: 14, color: Colors.red),
                          if (likeCount > 1)
                            Text(" $likeCount",
                                style: const TextStyle(fontSize: 10))
                        ],
                      ),
                    ),
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showMessageOptions(String messageId, String content, bool isMe) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
        context: context,
        builder: (ctx) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: Text(l10n.select),
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() {
                    _isSelectionMode = true;
                    _selectedMessages.add(messageId);
                  });
                },
              ),
              ListTile(
                leading: const Icon(Icons.copy),
                title: Text(l10n.copy),
                onTap: () {
                  Clipboard.setData(ClipboardData(text: content));
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.metinKopyalandi)),
                  );
                },
              ),
              if (isMe) ...[
                ListTile(
                  leading: const Icon(Icons.edit),
                  title: Text(l10n.editMessage),
                  onTap: () {
                    Navigator.pop(ctx);
                    _startEditing(messageId, content);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.delete, color: Colors.red),
                  title: Text(l10n.deleteMessage,
                      style: const TextStyle(color: Colors.red)),
                  onTap: () {
                    Navigator.pop(ctx);
                    _deleteMessage(messageId);
                  },
                ),
              ],
              if (!isMe)
                ListTile(
                  leading: const Icon(Icons.reply),
                  title: Text(l10n.replyMessage),
                  onTap: () {
                    Navigator.pop(ctx);
                    _replyToMessage({
                      'content': content,
                      'type': 'text',
                      'senderId': widget.otherUserId
                    }, messageId);
                  },
                ),
            ],
          );
        });
  }

  Widget _buildImageThumbnail(String imageUrl) {
    return GestureDetector(
      onTap: () => _openFullScreenImage(imageUrl),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          imageUrl,
          height: 200,
          width: 200,
          fit: BoxFit.cover,
          loadingBuilder: (c, child, loading) => loading == null
              ? child
              : Container(height: 200, width: 200, color: Colors.grey[300]),
          errorBuilder: (c, e, s) => const Icon(Icons.broken_image, size: 50),
        ),
      ),
    );
  }

  Widget _buildTeaserCard(Map<String, dynamic> data) {
    final String teaserId = data['teaserId'] ?? '';
    if (teaserId.isEmpty) {
      return Text(data['content'] ?? 'Gönderi',
          style: const TextStyle(fontStyle: FontStyle.italic));
    }

    return GestureDetector(
      onTap: () async {
        try {
          final doc = await FirebaseFirestore.instance
              .collection('story_teasers')
              .doc(teaserId)
              .get();
          if (doc.exists && mounted) {
            final teaser = StoryTeaser.fromFirestore(doc);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => TeaserDetailScreen(
                  initialTeasers: [teaser],
                  initialIndex: 0,
                ),
              ),
            );
          }
        } catch (e) {
          debugPrint("Failed to load teaser: $e");
        }
      },
      child: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance
            .collection('story_teasers')
            .doc(teaserId)
            .get(),
        builder: (context, snapshot) {
          final l10n = AppLocalizations.of(context)!;
          if (!snapshot.hasData) {
            return const SizedBox(
                height: 100,
                width: 200,
                child: Center(
                    child: CircularProgressIndicator(color: Colors.orange)));
          }

          final teaserData = snapshot.data!.data() as Map<String, dynamic>?;
          if (teaserData == null) {
            return Text(data['content'] ?? 'Gönderi bulunamadı',
                style: const TextStyle(fontStyle: FontStyle.italic));
          }

          final String text = teaserData['teaserText'] ?? '';
          final String imageUrl = teaserData['backgroundImageUrl'] ?? '';
          final String author = teaserData['authorName'] ?? 'Anonim';

          List<Color> colors = [Colors.black87, Colors.grey.shade900];
          if (teaserData['gradientColors'] != null) {
            colors = (teaserData['gradientColors'] as List).map((c) {
              final buffer = StringBuffer();
              if (c.length == 6 || c.length == 7) buffer.write('ff');
              buffer.write(c.replaceFirst('#', ''));
              return Color(int.parse(buffer.toString(), radix: 16));
            }).toList();
            if (colors.length == 1) colors.add(colors.first);
          }

          return Container(
            width: 240,
            height: 320,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2))
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (imageUrl.isNotEmpty)
                    Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) => Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                              colors: colors,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight),
                        ),
                      ),
                    )
                  else
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: colors,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight),
                      ),
                    ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.0),
                          Colors.black.withValues(alpha: 0.4),
                          Colors.black.withValues(alpha: 0.8)
                        ],
                        stops: const [0.0, 0.6, 1.0],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        text,
                        textAlign: TextAlign.center,
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            "@$author",
                            style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(12)),
                          child: Text(l10n.codyTitle, style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold)),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMessageInput(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        if (_replyMessage != null || _isEditing)
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.grey[200],
            child: Row(
              children: [
                Icon(_isEditing ? Icons.edit : Icons.reply,
                    color: Colors.orange),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          _isEditing
                              ? l10n.editMessage
                              : "${l10n.replyMessage}: ${_replyMessage!['senderId'] == currentUserId ? l10n.you : widget.otherUserName}",
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                          _isEditing
                              ? ""
                              : (_replyMessage!['type'] == 'image'
                                  ? l10n.photoMessage
                                  : _replyMessage!['content']),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: _cancelReplyOrEdit)
              ],
            ),
          ),
        SafeArea(
          child: Container(
            padding: const EdgeInsets.all(8),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                    onPressed: _isUploading ? null : _pickAndSendImage,
                    icon: const Icon(Icons.image, color: Colors.grey)),
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    onChanged: _onTextChanged,
                    decoration: InputDecoration(
                        hintText: l10n.writeMessage, border: InputBorder.none),
                    minLines: 1,
                    maxLines: 3,
                  ),
                ),
                IconButton(
                    onPressed: _sendMessage,
                    icon: Icon(_isEditing ? Icons.check : Icons.send,
                        color: Colors.orange)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
