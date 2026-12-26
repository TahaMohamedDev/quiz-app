import 'package:first_app/models/answer_item_model.dart';

class QuestionModel {
  final String title;
  final List<AnswerItemModel> avaliableAnswers;

  const QuestionModel({required this.title ,required this.avaliableAnswers});
}

List<QuestionModel> questions = [
  QuestionModel(title: 'Answer me vector , Did you do this ?!!' ,avaliableAnswers:[
      AnswerItemModel(title: 'Yes', onPressed: () {}),
      AnswerItemModel(title: 'No', onPressed: () {}),
      AnswerItemModel(title: 'There is a greater plan', onPressed: () {}),

  ],),
  QuestionModel(title: 'What time can you do this shit ?' , avaliableAnswers: [
      AnswerItemModel(title: 'Two hours', onPressed: () {}),
      AnswerItemModel(title: 'Almost half an hour', onPressed: () {}),
      AnswerItemModel(title: 'I can do this all day', onPressed: () {}),

  ],),
  QuestionModel(title: 'What did you promis her ?' , avaliableAnswers: [
      AnswerItemModel(title: 'Nothing', onPressed: () {}),
      AnswerItemModel(title: 'I did not remember', onPressed: () {}),
      AnswerItemModel(title: 'I promised her i will comeback', onPressed: () {}),

  ],),
  QuestionModel(title: 'How many eggs we should put in a sponge cake ?' , avaliableAnswers: [
      AnswerItemModel(title: '2', onPressed: () {}),
      AnswerItemModel(title: '3', onPressed: () {}),
      AnswerItemModel(title: '4', onPressed: () {}),

  ],),
];