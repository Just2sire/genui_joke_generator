import "package:genui/genui.dart";
import "package:json_schema_builder/json_schema_builder.dart";

import "../widgets/riddle_card.dart";

final _schema = S.object(
  properties: {
    "question": S.string(description: "The question part of a riddle."),
    "answer": S.string(description: "The answer part of a riddle."),
  },
  required: ["question", "answer"],
);

final riddleCard = CatalogItem(
  name: "RiddleCard",
  dataSchema: _schema,
  widgetBuilder:
      (dataContext) {
        final json = dataContext.data as Map<String, Object?>;
        final question = json["question"]! as String;
        final answer = json["answer"]! as String;

        return RiddleCard(question: question, answer: answer);
      },
);
