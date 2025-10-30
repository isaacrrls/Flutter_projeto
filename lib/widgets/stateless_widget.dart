import 'package:flutter/material.dart';
import 'package:primeiro_projeto_flutter/widgets/stateful_widget.dart';

class MeuStatelessWidget extends StatefulWidget {
  const MeuStatelessWidget({super.key});

  @override
  State<MeuStatelessWidget> createState() => _MeuStatelessWidgetState();
}

class _MeuStatelessWidgetState extends State<MeuStatelessWidget> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Count: $count ",
              style: TextStyle(fontSize: 24, color: Colors.blue),
            ),
          ],
        ),
        SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            count++;
          },
          child: Text("Clique Aqui!"),
        ),
        MeuStateFulWidget(
          callback: () {
            setState(() {
              count++;
            });
          },
        ),
      ],
    );
  }
}
