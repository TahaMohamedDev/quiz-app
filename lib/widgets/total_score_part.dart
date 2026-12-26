import 'package:material_ui/material_ui.dart';

class TotalScorePart extends StatelessWidget {
  final int myTotalScore;
  final VoidCallback resetQuizonPressed;

  const TotalScorePart({super.key , required this.myTotalScore , required this.resetQuizonPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Congratoulations',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'your total score is $myTotalScore',
                    style: const TextStyle(fontSize: 22),
                  ),
                  const SizedBox(height: 20,),
                  ElevatedButton(
                    onPressed: resetQuizonPressed,
                    child:const Text('Reset Quiz'),
                  ),
                ],
              ),
            );
  }
}