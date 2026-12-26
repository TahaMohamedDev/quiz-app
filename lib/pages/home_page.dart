import 'package:first_app/models/question_item_model.dart';
import 'package:first_app/widgets/answer_item.dart';
import 'package:first_app/widgets/question_item.dart';
import 'package:first_app/widgets/total_score_part.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int questionIndex = 0, myTotalScore = 0, answerChosen = -1;
  int resultedScore = questions.length * 10;
  bool showTotalScore = false;

  @override
  Widget build(BuildContext context) {
    showTotalScore = myTotalScore == resultedScore;

    return Scaffold(
      body: SafeArea(
        child: !(showTotalScore)
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      QuestionItem(questionItem: questions[questionIndex]),
                      const SizedBox(height: 30),
                      ...List.generate(
                        questions[questionIndex].avaliableAnswers.length,
                        ((index) => AnswerItem(
                          item:
                              questions[questionIndex].avaliableAnswers[index],
                          isAnswerChosen: answerChosen == index,
                          questionSetStateCallback: () {
                            setState(() {
                              answerChosen = index;
                            });
                          },
                        )),
                      ),
                      const Spacer(),
                      SizedBox(
                        height: 60,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (questionIndex < questions.length - 1) {
                              setState(() {
                                questionIndex++;
                              });
                            }
                            setState(() {
                              myTotalScore += 10;
                              answerChosen = -1;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Next',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : TotalScorePart(
                myTotalScore: myTotalScore,
                resetQuizonPressed: () {
                  setState(() {
                    myTotalScore = 0;
                    questionIndex = 0;
                  });
                },
              ),
      ),
    );
  }
}
