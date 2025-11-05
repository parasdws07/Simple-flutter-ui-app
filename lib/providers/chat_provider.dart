
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../models/chat_model.dart';

class ChatProvider extends ChangeNotifier {
  List<MatchModel> matchList = [];
  List<ChatModel> chatList = [];
  bool loading = true;

  
  String _query = '';

  ChatProvider() {
    
    loadFromAsset();
  }

  Future<void> loadFromAsset() async {
    try {
      loading = true;
      notifyListeners();

      final s = await rootBundle.loadString('assets/data/chats.json');
      final Map<String, dynamic> data = json.decode(s);

      matchList = (data['matches'] as List<dynamic>?)
              ?.map((e) => MatchModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [];

      chatList = (data['chats'] as List<dynamic>?)
              ?.map((e) => ChatModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [];

      
      print('Loaded ${matchList.length} matches and ${chatList.length} chats from asset.');
    } catch (e) {
      
      print('Error loading json: $e');
      matchList = [];
      chatList = [];
    } finally {
      loading = false;
      notifyListeners();
    }
  }

 
  void setQuery(String q) {
    _query = q.trim().toLowerCase();
    notifyListeners();
  }

  List<ChatModel> get filteredChats {
    if (_query.isEmpty) return chatList;
    return chatList.where((c) {
      final name = c.name.toLowerCase();
      final msg = c.lastMessage.toLowerCase();
      return name.contains(_query) || msg.contains(_query);
    }).toList();
  }
}
