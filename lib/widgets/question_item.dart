import 'package:first_app/models/question_item_model.dart';
import 'package:material_ui/material_ui.dart';

class QuestionItem extends StatelessWidget {
  final QuestionModel questionItem;

  const QuestionItem({super.key, required this.questionItem});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            questionItem.title,
            style: Theme.of(context).textTheme.headlineMedium!
                .copyWith(color: Colors.black87),
          ),
          const SizedBox(height: 12),
          Text(
            'Answer and get points',
            style: Theme.of(context).textTheme.titleLarge!
                .copyWith(color: Colors.black26),
          ),
        ],
      ),
    );
  }
}
