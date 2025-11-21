import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:mysocial/api_services/post_api.dart';
import 'package:mysocial/models/post.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PostViewModel extends ChangeNotifier {
  bool isLoading = false;
  bool isOffline = false;
  bool isRefreshing = false;
  bool isError = false;
  String? errorMessage;
  List<Post> postList = [];
  final PostApi postapi = PostApi();
  
  // Connectivity listener
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  PostViewModel() {
    fetchPost();
    _listenToConnectivityChanges();
  }

  // Listen to connectivity changes in real-time
  void _listenToConnectivityChanges() {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
      (List<ConnectivityResult> result) {
        bool wasOffline = isOffline;
        bool isNowOffline = result.contains(ConnectivityResult.none);
        
        print('Connectivity changed: $result');
        
        // If we just came back online, fetch fresh data
        if (wasOffline && !isNowOffline) {
          print('Back online! Fetching fresh data...');
          isOffline = false;
          fetchPost(); // Automatically fetch when back online
        }
        // If we just went offline
        else if (!wasOffline && isNowOffline) {
          print('Went offline!');
          isOffline = true;
          notifyListeners();
        }
      },
    );
  }

  Future<void> fetchPost() async {
    isLoading = true;
    isError = false;
    errorMessage = null;
    notifyListeners();

    final connectivityResult = await Connectivity().checkConnectivity();

    // Check if offline
    bool isNoConnection = connectivityResult.contains(ConnectivityResult.none);

    if (isNoConnection) {
      isOffline = true;
      await loadCachedPosts();
      if (postList.isEmpty) {
        isError = true;
        errorMessage = "No internet & no cached data";
      }
      isLoading = false;
      notifyListeners();
      return;
    }

    isOffline = false;

    try {
      final data = await postapi.getPost('posts');
      postList = data.map((item) => Post.fromJson(item)).toList();
      await savePostsToCache();
      isError = false;
      errorMessage = null;
    } catch (e) {
      isError = true;
      errorMessage = 'Failed to Load posts: $e';
      // Try to load cached data on error
      await loadCachedPosts();
      print('Error: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> savePostsToCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> cachedList =
          postList.map((item) => jsonEncode(item.toJson())).toList();
      await prefs.setStringList('cachedPosts', cachedList);
      print('Saved ${cachedList.length} posts to cache');
    } catch (e) {
      print('Error saving to cache: $e');
    }
  }

  Future<void> loadCachedPosts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String>? cachedList = prefs.getStringList('cachedPosts');
      if (cachedList != null && cachedList.isNotEmpty) {
        postList = cachedList
            .map((item) => Post.fromJson(jsonDecode(item)))
            .toList();
        print('Loaded ${postList.length} posts from cache');
      } else {
        print('No cached posts found');
      }
    } catch (e) {
      print(' Error loading from cache: $e');
    }
  }

  Future<void> refershPosts() async {
    isRefreshing = true;
    isError = false;
    errorMessage = null;
    notifyListeners();

    final connectivityResult = await Connectivity().checkConnectivity();

    // Check if offline
    bool isNoConnection = connectivityResult.contains(ConnectivityResult.none);

    if (isNoConnection) {
      isOffline = true;
      errorMessage = 'No internet to refresh';
      isRefreshing = false;
      isError = true;
      notifyListeners();
      return;
    }

    isOffline = false;

    try {
      final data = await postapi.getPost('posts');
      postList = data.map((item) => Post.fromJson(item)).toList();
      await savePostsToCache();
      isError = false;
      errorMessage = null;
    } catch (e) {
      isError = true;
      errorMessage = 'Refresh failed: $e';
      print('Error: $e');
    } finally {
      isRefreshing = false;
      notifyListeners();
    }
  }

  // Clean up subscription when ViewModel is disposed
  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }
}