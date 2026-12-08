
import 'package:material_ui/material_ui.dart';

class RecipeInstructions extends StatelessWidget {
  const RecipeInstructions({
    required this.instructions,
    super.key,
  });

  final List<String> instructions;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        instructions.length,
        (index) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: const Color(0xFFFFE3D5),
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Color(0xFFAA3C15),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  instructions[index],
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
