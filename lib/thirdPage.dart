import 'package:material_ui/material_ui.dart';
import 'SecondPage.dart';

class ThirdPage extends StatefulWidget {
  final int num;
  final String text;
  final bool boolean;
  const ThirdPage({super.key, required this.num, required this.text, required this.boolean});

  @override
  State<ThirdPage> createState() => _ThirdPageState();
}

class _ThirdPageState extends State<ThirdPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Third Page'),
      ),
      body: Center(
        child: Column(
          children: [
            Text("Third Page"),
            SizedBox(height: 24),
            Text('num: ${widget.num}\ntext: ${widget.text}\nboolean: ${widget.boolean}'),
            SizedBox(height: 24),
            btntoMainPage(context),
            btntoSecondPage(context),
            btnBack(context),
          ],
        ),
      ),
    );
  }

  Widget btntoMainPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
    child: Text("Go to Main Page"),
  );

  Widget btntoSecondPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SecondPage(studentid: 11111)),
    ),
    child: Text("Go to Second Page"),
  );

  Widget btnBack(BuildContext context) => TextButton(
    onPressed: () => Navigator.pop(context),
    child: Text("Go Back"),
  );
}
