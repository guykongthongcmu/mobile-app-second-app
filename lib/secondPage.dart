import 'package:material_ui/material_ui.dart';
import 'ThirdPage.dart';

class SecondPage extends StatefulWidget {
  final int studentid;
  const SecondPage({super.key, required this.studentid});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Second Page'),
      ),
      body: Center(
        child: Column(
          children: [
            Text("Second Page"),
            SizedBox(height: 24),
            Text('Student: ${widget.studentid}'),
            SizedBox(height: 24),
            btntoMainPage(context),
            btntoThirdPage(context),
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

  Widget btntoThirdPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ThirdPage(num: 0, text: 'from main page', boolean: true)),
    ),
    child: Text("Go to Third Page"),
  );

  Widget btnBack(BuildContext context) => TextButton(
    onPressed: () => Navigator.pop(context),
    child: Text("Go Back"),
  );
}
