Table teachers {
  id integer [pk]
  name text
  subject text
  phone text
}

Table students {
  id integer [pk]
  name text
  phone text
  city text
  joined_on text
}

Table batches {
  id integer [pk]
  name text
  course text
  teacher_id integer
  fee integer
  seats integer
  starts_on text
}

Table enrollments {
  student_id integer [pk]
  batch_id integer [pk]
  enrolled_on text
}

Table payments {
  id integer [pk]
  student_id integer
  batch_id integer
  amount integer
  paid_on text
  mode text
}

Table marks {
  student_id integer [pk]
  batch_id integer [pk]
  test text [pk]
  score integer
}

Ref: batches.teacher_id > teachers.id
Ref: enrollments.student_id > students.id
Ref: enrollments.batch_id > batches.id
Ref: payments.student_id > students.id
Ref: payments.batch_id > batches.id
Ref: marks.student_id > students.id
Ref: marks.batch_id > batches.id

Ref: "batches"."seats" ?<>? "students"."city"
