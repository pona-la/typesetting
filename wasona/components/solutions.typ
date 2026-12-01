#import "sp.typ": sp
#import "exercises.typ": exercise_titles

#let solutions() = {
  let exercises = yaml("../en/exercises.yaml")

  for chapter_key in exercises.keys() {
    let chapter = exercises.at(chapter_key)

    [
      == #chapter.at("chapter_name")

      #for (exercise_num, exercise) in chapter.at("exercises").enumerate(start: 1) {
        // Maybe simplify this with the numbering function
        let exercise_title = str(exercise_num) + ". " + exercise_titles.at(exercise.type)

        let columns = 2
        if exercise.type == "vocab" { columns = 4 }
        [
          === #exercise_title

          #set par(leading: 0.65em)
          #grid(columns: columns * (1fr,), gutter: 0.65em, ..for (num, task) in exercise
              .at("tasks")
              .enumerate(start: 1) {
              let answer = task.at("l2")
              if exercise.type == "vocab" {
                ([#num. #sp(answer) #answer],)
              } else {
                ([#num. #answer],)
              }
            })


        ]
      }
    ]
  }
}
