
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mysocial/view_models/post_view_model.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<PostViewModel>(
      create: (BuildContext context) => PostViewModel(),
      child: Consumer<PostViewModel>(
        builder: (context, postmodelview, child) {
          final data = postmodelview.postList;

          return SafeArea(
            child: Scaffold(
              appBar: AppBar(
                leading: BackButton(),
                title: Text(
                  'Posts',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Icon(Icons.search, color: Colors.black, size: 20),
                  ),
                ],
              ),
              body: Column(
                children: [
                  // Offline banner at the top
                  if (postmodelview.isOffline && data.isNotEmpty)
                    Container(
                      width: double.infinity,
                      color: Colors.amber,
                      padding: EdgeInsets.all(8),
                      child: Text(
                        "You are offline, showing cached data.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black),
                      ),
                    ),

                  // Main content
                  Expanded(
                    child: _buildBody(postmodelview, data),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(PostViewModel postmodelview, List data) {
    // Show loading indicator on first load
    if (postmodelview.isLoading && data.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    // Show error + retry when no data available
    if (postmodelview.isError && data.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 8),
            Text(
              postmodelview.errorMessage ?? "Something went wrong",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                postmodelview.fetchPost();
              },
              child: Text("Retry"),
            ),
          ],
        ),
      );
    }

    // Show empty state
    if (data.isEmpty) {
      return RefreshIndicator(
        onRefresh: () => postmodelview.fetchPost(),
        child: ListView(
          physics: AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: 100),
            Center(
              child: Column(
                children: [
                  Icon(Icons.inbox, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text("No posts available"),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // Show posts list (works both online and offline)
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: RefreshIndicator(
        onRefresh: () => postmodelview.fetchPost(),
        child: ListView.builder(
          itemCount: data.length,
          physics: const AlwaysScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final postInfo = data[index];
            return Card(
              margin: EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: const Color.fromARGB(255, 228, 225, 225),
                  width: 0.5,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                title: Text(
                  postInfo.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  postInfo.body,
                  style: TextStyle(fontSize: 14),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}