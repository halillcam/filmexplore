import 'package:filmexplore/demos/demo_service/dio_api.dart';
import 'package:filmexplore/models/movie.dart';
import 'package:flutter/material.dart';

class DemoView extends StatefulWidget {
  const DemoView({super.key});

  @override
  State<DemoView> createState() => _DemoViewState();
}

class _DemoViewState extends State<DemoView> {
  bool _isLoading = false;
  List<Movie>? _items;
  late final IDioApi _dioApi;

  @override
  void initState() {
    super.initState();
    _dioApi = DioApiService();
    getItems();
  }

  Future<void> getItems() async {
    changeLoading();
    _items = await _dioApi.getItems();
    changeLoading();
  }

  void changeLoading() {
    setState(() {
      _isLoading = !_isLoading;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: _items == null
          ? Placeholder()
          : ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemCount: _items?.length ?? 0,
              itemBuilder: (context, index) {
                return _ModelCard(movie: _items?[index]);
              },
            ),
    );
  }
}

class _ModelCard extends StatelessWidget {
  const _ModelCard({required Movie? movie}) : _movie = movie;

  final Movie? _movie;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 20),
      child: ListTile(
        title: Text(_movie?.title ?? ''),
      ),
    );
  }
}
