class StudentBatchDetails {
  bool status;
  Student student;
  CurrentBatchLearning currentBatchLearning;
  List<OtherBatchLearning> otherBatchesLearning;

  StudentBatchDetails({
    required this.status,
    required this.student,
    required this.currentBatchLearning,
    required this.otherBatchesLearning,
  });

  factory StudentBatchDetails.fromJson(Map<String, dynamic> json) =>
      StudentBatchDetails(
        status: json["status"],
        student: Student.fromJson(json["student"]),
        currentBatchLearning: CurrentBatchLearning.fromJson(
          json["current_batch_learning"],
        ),
        otherBatchesLearning: List<OtherBatchLearning>.from(
          json["other_batches_learning"].map(
            (x) => OtherBatchLearning.fromJson(x),
          ),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "student": student.toJson(),
    "current_batch_learning": currentBatchLearning.toJson(),
    "other_batches_learning": List<dynamic>.from(
      otherBatchesLearning.map((x) => x.toJson()),
    ),
  };
}

class Student {
  String stdId;
  String stdName;
  String semester;

  Student({required this.stdId, required this.stdName, required this.semester});

  factory Student.fromJson(Map<String, dynamic> json) => Student(
    stdId: json["std_id"],
    stdName: json["std_name"],
    semester: json["semester"],
  );

  Map<String, dynamic> toJson() => {
    "std_id": stdId,
    "std_name": stdName,
    "semester": semester,
  };
}

class CurrentBatchLearning {
  Batch batch;
  Lesson currentLesson;
  List<Theory> theories;
  List<Syllabus> syllabus;

  CurrentBatchLearning({
    required this.batch,
    required this.currentLesson,
    required this.theories,
    required this.syllabus,
  });

  factory CurrentBatchLearning.fromJson(Map<String, dynamic> json) =>
      CurrentBatchLearning(
        batch: Batch.fromJson(json["batch"]),
        currentLesson: Lesson.fromJson(json["current_lesson"]),
        theories: List<Theory>.from(
          json["theories"].map((x) => Theory.fromJson(x)),
        ),
        syllabus: List<Syllabus>.from(
          json["syllabus"].map((x) => Syllabus.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "batch": batch.toJson(),
    "current_lesson": currentLesson.toJson(),
    "theories": List<dynamic>.from(theories.map((x) => x.toJson())),
    "syllabus": List<dynamic>.from(syllabus.map((x) => x.toJson())),
  };
}

class Batch {
  int id;
  String status;
  String branchId;
  String courseId;
  String sem;
  String batchCode;
  String batchName;
  String startingDate;
  String endingDate;
  String totalFees;
  String intake;
  String theoryWeekday;
  String theoryStartTime;
  String theoryEndTime;
  String createdAt;
  String updatedAt;

  Batch({
    required this.id,
    required this.status,
    required this.branchId,
    required this.courseId,
    required this.sem,
    required this.batchCode,
    required this.batchName,
    required this.startingDate,
    required this.endingDate,
    required this.totalFees,
    required this.intake,
    required this.theoryWeekday,
    required this.theoryStartTime,
    required this.theoryEndTime,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Batch.fromJson(Map<String, dynamic> json) => Batch(
    id: json["id"],
    status: json["status"],
    branchId: json["branch_id"],
    courseId: json["course_id"],
    sem: json["sem"],
    batchCode: json["batch_code"],
    batchName: json["batch_name"],
    startingDate: json["starting_date"],
    endingDate: json["ending_date"],
    totalFees: json["total_fees"],
    intake: json["intake"],
    theoryWeekday: json["theory_weekday"],
    theoryStartTime: json["theory_start_time"],
    theoryEndTime: json["theory_end_time"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "status": status,
    "branch_id": branchId,
    "course_id": courseId,
    "sem": sem,
    "batch_code": batchCode,
    "batch_name": batchName,
    "starting_date": startingDate,
    "ending_date": endingDate,
    "total_fees": totalFees,
    "intake": intake,
    "theory_weekday": theoryWeekday,
    "theory_start_time": theoryStartTime,
    "theory_end_time": theoryEndTime,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}

class Lesson {
  int id;
  String courseId;
  String theoryNo;
  String lessonTitle;
  String lessonNo;
  String status;
  String createdAt;
  String updatedAt;
  bool? isCurrent;

  Lesson({
    required this.id,
    required this.courseId,
    required this.theoryNo,
    required this.lessonTitle,
    required this.lessonNo,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.isCurrent,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
    id: json["id"],
    courseId: json["course_id"] ?? "",
    theoryNo: json["theory_no"] ?? "",
    lessonTitle: json["lesson_title"],
    lessonNo: json["lesson_no"] ?? "",
    status: json["status"] ?? "",
    createdAt: json["created_at"] ?? "",
    updatedAt: json["updated_at"] ?? "",
    isCurrent: json["is_current"] ?? false,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "course_id": courseId,
    "theory_no": theoryNo,
    "lesson_title": lessonTitle,
    "lesson_no": lessonNo,
    "status": status,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "is_current": isCurrent,
  };
}

class Theory {
  int theoryNo;
  int lessonCount;
  List<Lesson> lessons;

  Theory({
    required this.theoryNo,
    required this.lessonCount,
    required this.lessons,
  });

  factory Theory.fromJson(Map<String, dynamic> json) => Theory(
    theoryNo: json["theory_no"],
    lessonCount: json["lesson_count"],
    lessons: List<Lesson>.from(json["lessons"].map((x) => Lesson.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "theory_no": theoryNo,
    "lesson_count": lessonCount,
    "lessons": List<dynamic>.from(lessons.map((x) => x.toJson())),
  };
}

class Syllabus {
  int id;
  String courseId;
  String title;
  String description;
  String status;
  String createdAt;
  String updatedAt;

  Syllabus({
    required this.id,
    required this.courseId,
    required this.title,
    required this.description,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Syllabus.fromJson(Map<String, dynamic> json) => Syllabus(
    id: json["id"],
    courseId: json["course_id"],
    title: json["title"],
    description: json["description"],
    status: json["status"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "course_id": courseId,
    "title": title,
    "description": description,
    "status": status,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}

class OtherBatchLearning {
  int id;
  String status;
  String branchId;
  String courseId;
  String sem;
  String batchCode;
  String batchName;
  String startingDate;
  String endingDate;
  String totalFees;
  String intake;
  String theoryWeekday;
  String theoryStartTime;
  String theoryEndTime;
  String createdAt;
  String updatedAt;

  OtherBatchLearning({
    required this.id,
    required this.status,
    required this.branchId,
    required this.courseId,
    required this.sem,
    required this.batchCode,
    required this.batchName,
    required this.startingDate,
    required this.endingDate,
    required this.totalFees,
    required this.intake,
    required this.theoryWeekday,
    required this.theoryStartTime,
    required this.theoryEndTime,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OtherBatchLearning.fromJson(Map<String, dynamic> json) =>
      OtherBatchLearning(
        id: json["id"],
        status: json["status"],
        branchId: json["branch_id"],
        courseId: json["course_id"],
        sem: json["sem"],
        batchCode: json["batch_code"],
        batchName: json["batch_name"],
        startingDate: json["starting_date"],
        endingDate: json["ending_date"],
        totalFees: json["total_fees"],
        intake: json["intake"],
        theoryWeekday: json["theory_weekday"],
        theoryStartTime: json["theory_start_time"],
        theoryEndTime: json["theory_end_time"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "status": status,
    "branch_id": branchId,
    "course_id": courseId,
    "sem": sem,
    "batch_code": batchCode,
    "batch_name": batchName,
    "starting_date": startingDate,
    "ending_date": endingDate,
    "total_fees": totalFees,
    "intake": intake,
    "theory_weekday": theoryWeekday,
    "theory_start_time": theoryStartTime,
    "theory_end_time": theoryEndTime,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}
