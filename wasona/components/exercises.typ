#import "sp.typ": sp

// For different types of exercises
// Todo add sentence
#let exercise_titles = ("vocab": "Vocab", "revise": "Review")
#let exercise_prompts = (
  "vocab": "Which of these means...",
  "revise": "Translate the phrases and sentences",
)

// Render end-of-chapter exercises
#let exercises(id) = context {
  let lang = text.lang
  let exercise_data = yaml("../" + lang + "/exercises.yaml")
    .at(id)
    .at("exercises")

  for (n, exercise) in exercise_data.enumerate(start: 1) {
    // perhaps replace this with a numbering function?
    let exercise_title = str(n) + ". " + exercise_titles.at(exercise.type)
    let exercise_prompt = exercise_prompts.at(exercise.type)

    [
      #set par(spacing: 0.8em)
      == #exercise_title
      *#exercise_prompt*

      #if exercise.type == "vocab" {
        for (q, task) in exercise.tasks.enumerate(start: 1) {
          // Show the multiple choices in alphabetical order
          let answers = task.junkChips
          answers.push(task.l2)
          answers = answers.sorted()

          [#block(breakable: false)[
            #numbering("1.", q) *#task.l1*\
            #grid(columns: (1fr, 1fr, 1fr, 1fr), column-gutter: 10pt, ..answers
                .enumerate(start: 1)
                .map(((i, answer)) => [
                  #sp(answer) #answer
                ]))
          ]]
        }
      } else {
        for (q, task) in exercise.tasks.enumerate(start: 1) {
          [
            #numbering("1.", q) #task.l1 #box(
              stroke: (
                bottom: (
                  paint: luma(70),
                  thickness: 1pt,
                  dash: "dotted",
                  // dash: "loosely-dotted",
                  // cap: "round",
                ),
              ),
              width: 1fr,
            )\
          ]
        }
      }

    ]
  }
}
