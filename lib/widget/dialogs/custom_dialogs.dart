import 'package:lagan_mobprog/constant.dart';
import 'package:material_ui/material_ui.dart';

void customDialog(
  BuildContext context, {
  required String title,
  required String content,
}) {
  AlertDialog alertDialog = AlertDialog(
    title: Text(title),
    content: Text(content),
    actions: <Widget>[
      ElevatedButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: fbDarkPrimary,
          foregroundColor: Colors.white,
        ),
        child: const Text('Okay'),
      ),
    ],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alertDialog;
    },
  );
}
