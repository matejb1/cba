import 'package:cba/view-model/HomeViewModel.dart';
import 'package:cba/util/Helper.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({required this.title});

  final String title;

  @override
  State<StatefulWidget> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  GridView gridView = GridView.count(crossAxisCount: 3);
  TextEditingController nameTFcontroller = TextEditingController();
  TextEditingController urlTFcontroller = TextEditingController();

  HomeViewModel homeViewModel = HomeViewModel();

  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    await homeViewModel.fetchWidgets();
    homeViewModel.setUIcomponents(nameTFcontroller, urlTFcontroller);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Bookmarker app'),
          backgroundColor: const Color.fromARGB(255, 0, 102, 255)),
      body: ValueListenableBuilder(
          valueListenable: homeViewModel.gridNotifier,
          builder: (context, value, child) => GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: calculateGridColumns(context)),
              itemCount: value.length,
              itemBuilder: (BuildContext context, int index) => value[index])),
      floatingActionButton: _addPlusLinkBtn(),
    );
  }

  Widget _addPlusLinkBtn() {
    return FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => _addLinkDialogForm(context),
        );
      },
      child: const Icon(Icons.add),
    );
  }

  AlertDialog _addLinkDialogForm(BuildContext context) {
    return AlertDialog(
      title: const Text('Add link'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Enter name',
            ),
            controller: nameTFcontroller,
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
          ),
          TextField(
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Enter url',
            ),
            controller: urlTFcontroller,
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
          ),
          MaterialButton(
            color: Theme.of(context).colorScheme.primary,
            onPressed: () async {
              homeViewModel.uploadImage();
            },
            child: const Text(
              'Browse',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(4.0),
          ),
          MaterialButton(
            color: Theme.of(context).colorScheme.primary,
            onPressed: () async {
              homeViewModel.onPressSaveItemCleanupComponets();
            },
            child: const Text(
              'Done',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
          ValueListenableBuilder(
              valueListenable: homeViewModel.statusNotifier,
              builder: (context, value, child) => value),
        ],
      ),
    );
  }
}
