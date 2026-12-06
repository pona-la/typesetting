#import "sp.typ": sp
#import "exercises.typ": exercise_titles

#let solutions() = context {
  let lang = text.lang
  let exercises = yaml("../" + lang + "/exercises.yaml")

  for chapter_key in exercises.keys() {
    let chapter = exercises.at(chapter_key)

    [
      == #chapter.at("chapter_name")

      #for (exercise_num, exercise) in (
        chapter.at("exercises").enumerate(start: 1)
      ) {
        // Maybe simplify this with the numbering function
        let exercise_title = (
          str(exercise_num) + ". " + exercise_titles.at(exercise.type)
        )

        let columns = 2
        if exercise.type == "vocab" { columns = 4 }
        let tasks = exercise.at("tasks")
        let items_per_column = calc.ceil(tasks.len() / columns)
        [
          === #exercise_title

          #set par(leading: 0.65em)
          #set text(size: 0.9em)
          #block(breakable: false)[
            #grid(columns: columns
                * (1fr,), column-gutter: 1.25em, ..for column in range(
                columns,
              ) {
                let start = calc.min(column * items_per_column, tasks.len())
                let end = calc.min(start + items_per_column, tasks.len())
                (
                  stack(dir: ttb, spacing: 0.65em, ..for (num, task) in tasks
                    .slice(start, end)
                    .enumerate(start: start + 1) {
                    let answer = task.at("l2")
                    if exercise.type == "vocab" {
                      ([#num. #sp(answer) #answer],)
                    } else {
                      ([#num. #answer],)
                    }
                  }),
                )
              })
          ]


        ]
      }
    ]
  }
}

= solutions
#solutions()
