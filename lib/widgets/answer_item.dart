import 'package:first_app/models/answer_item_model.dart';
import 'package:material_ui/material_ui.dart';

class AnswerItem extends StatelessWidget {

  final AnswerItemModel item;
  final VoidCallback questionSetStateCallback;
  final bool isAnswerChosen;

  const AnswerItem({super.key, required this.item , required this.questionSetStateCallback , required this.isAnswerChosen});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(vertical: 8),
      child: SizedBox(
        width: 500,
        height: 60,
        child: InkWell(
          onTap: () {
            item.onPressed();
            questionSetStateCallback();
          },
          child: DecoratedBox(decoration: BoxDecoration(
            border: Border.all(
              color: Colors.black12,
            ),
            color: isAnswerChosen? Colors.green : Colors.white ,
            borderRadius: BorderRadius.circular(8)
          ),
          
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(Icons.add,
                size: 30,
                color: isAnswerChosen? Colors.white:Colors.black,),
                const SizedBox(width: 16,),
                Text(item.title , style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: isAnswerChosen ? Colors.white : Colors.black,
                ),),
              ],
            ),
          ),
          ),
        ),
      ),
    );
  }
}
