class BatchLearning {
  final bool status;
  final Student student;
  final CurrentBatchLearning currentBatchLearning;
  final List<OtherBatchLearning> otherBatchesLearning;

  BatchLearning({
    required this.status,
    required this.student,
    required this.currentBatchLearning,
    required this.otherBatchesLearning,
  });

  factory BatchLearning.fromJson(Map<String, dynamic> json) {
    return BatchLearning(
      status: json['status'],
      student: Student.fromJson(json['student']),
      currentBatchLearning: CurrentBatchLearning.fromJson(
        json['current_batch_learning'],
      ),
      otherBatchesLearning: (json['other_batches_learning'] as List)
          .map((e) => OtherBatchLearning.fromJson(e))
          .toList(),
    );
  }
}

class Student {
  final int id;
  final String name;
  final String semester;

  Student({required this.id, required this.name, required this.semester});

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'],
      semester: json['semester'],
    );
  }
}

class CurrentBatchLearning {
  final Batch batch;
  final Course course;
  final int totalLessons;
  final Lesson? currentLesson;
  final List<Theory> theories;
  final List<Syllabus> syllabus;

  CurrentBatchLearning({
    required this.batch,
    required this.course,
    required this.totalLessons,
    this.currentLesson,
    required this.theories,
    required this.syllabus,
  });

  factory CurrentBatchLearning.fromJson(Map<String, dynamic> json) {
    return CurrentBatchLearning(
      batch: Batch.fromJson(json['batch']),
      course: Course.fromJson(json['course']),
      totalLessons: json['total_lessons'],
      currentLesson: json['current_lesson'] != null
          ? Lesson.fromJson(json['current_lesson'])
          : null,
      theories: (json['theories'] as List)
          .map((e) => Theory.fromJson(e))
          .toList(),
      syllabus: (json['syllabus'] as List)
          .map((e) => Syllabus.fromJson(e))
          .toList(),
    );
  }
}

class OtherBatchLearning {
  final Batch batch;
  final Course course;
  final int totalLessons;
  final Lesson? currentLesson;
  final List<Syllabus> syllabus;

  OtherBatchLearning({
    required this.batch,
    required this.course,
    required this.totalLessons,
    this.currentLesson,
    required this.syllabus,
  });

  factory OtherBatchLearning.fromJson(Map<String, dynamic> json) {
    return OtherBatchLearning(
      batch: Batch.fromJson(json['batch']),
      course: Course.fromJson(json['course']),
      totalLessons: json['total_lessons'],
      currentLesson: json['current_lesson'] != null
          ? Lesson.fromJson(json['current_lesson'])
          : null,
      syllabus: (json['syllabus'] as List)
          .map((e) => Syllabus.fromJson(e))
          .toList(),
    );
  }
}

class Batch {
  final int id;
  final String batchname;
  final String startDate;
  final String endDate;
  final String startTime;
  final String endTime;
  final String weekday;
  final String intake;
  final dynamic teacher;

  Batch({
    required this.id,
    required this.batchname,
    required this.startDate,
    required this.endDate,
    required this.startTime,
    required this.endTime,
    required this.weekday,
    required this.intake,
    this.teacher,
  });

  factory Batch.fromJson(Map<String, dynamic> json) {
    return Batch(
      id: json['id'],
      batchname: json['batch_name'],
      startDate: json['start_date'] ?? "",
      endDate: json['end_date'] ?? "",
      startTime: json['start_time'] ?? "",
      endTime: json['end_time'] ?? "",
      weekday: json['weekday'] ?? "",

      intake: json['intake'] ?? "",
      teacher: json['teacher'] ?? "Edutech faculty",
    );
  }
}

class Course {
  final String? title;
  final String? thumbnail;

  Course({this.title, this.thumbnail});

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(title: json['title'], thumbnail: json['thumbnail']);
  }
}

class Theory {
  final int theoryNo;
  final int lessonCount;
  final List<Lesson> lessons;

  Theory({
    required this.theoryNo,
    required this.lessonCount,
    required this.lessons,
  });

  factory Theory.fromJson(Map<String, dynamic> json) {
    return Theory(
      theoryNo: json['theory_no'] ?? "",
      lessonCount: json['lesson_count'] ?? "",
      lessons: (json['lessons'] as List)
          .map((e) => Lesson.fromJson(e))
          .toList(),
    );
  }
}

class Lesson {
  final int id;
  final String? courseId;
  final String? theoryNo;
  final String lessonTitle;
  final String lessonNo;
  final bool? isCurrent;
  final String? status;

  Lesson({
    required this.id,
    this.courseId,
    this.theoryNo,
    required this.lessonTitle,
    required this.lessonNo,
    this.isCurrent,
    this.status,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] ?? "",
      courseId: json['course_id'] ?? "",
      theoryNo: json['theory_no'] ?? "",
      lessonTitle: json['lesson_title'] ?? "",
      lessonNo: json['lesson_no'] ?? "",
      isCurrent: json['is_current'],
      status: json['status'] ?? "",
    );
  }
}

class Syllabus {
  final int id;
  final String title;
  final String description;

  Syllabus({required this.id, required this.title, required this.description});

  factory Syllabus.fromJson(Map<String, dynamic> json) {
    return Syllabus(
      id: json['id'],
      title: json['title'] ?? "",
      description: json['description'] ?? "",
    );
  }
}
