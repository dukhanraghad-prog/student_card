import 'package:flutter/material.dart';

void main() {
  runApp(const StudentCardApp());
}

class Student {
 final String name;
 final String id;
 final int age;
 final String major;
 final int year;
 final List<Map<String,dynamic>> courses;
  const Student({
 required this.name,
 required this.id,
 required this.age,
 required this.major,
 required this.year,
 required this.courses,
}
 );

  double get gpa{
    if (courses.isEmpty) return 0.0;
    double total =0;
    for(var course in courses){
      total += (course['grade'] as double);
    }
    return total /courses.length;
  }



  String get academicStatus{
    if (gpa >= 90){
      return 'Excellent';
    }
    else if(gpa >=80 ){
      return 'Good';
    }
    else if(gpa >=60 ){
      return 'Average';
    }
    else
      {return 'Poor';}
  }

  Color get statusColor{
    switch (academicStatus){
      case 'Excellent' :
        return Color(0xFF06D6A0);
        case 'Good' :
        return Color(0xFF00B4D8);
        case 'Average' :
        return Color(0xFFffB703);
        default :
        return Colors.red;

    }

   }
/* Color get courseColor{

     for(var course in courses)
     {
       if(course['grade'] >= 90){
         return  Color(0xFF06D6A0);
       }
       else if(course['grade'] >= 80){
         return Color(0xFF00B4D8);
       }
       else if(course['grade'] >= 70){
         return Color(0xFFffB703);
       }
       else {return  Colors.red;}

     }
     return Colors.grey;
 }
*/

  Color  courseColor ( double grade) {
    if (grade >= 90) {
      return const Color(0xFF06D6A0);
    } else if (grade >= 80) {
      return const Color(0xFF00B4D8);
    } else if (grade >= 70) {
      return const Color(0xFFFFB703);
    } else {
      return Colors.red;
    }
  }
 String get yearLabel{

    switch(year){
      case 1:
        return 'السنة الأولى';
      case 2:
        return 'السنة الثانية';
      case 3:
        return 'السنة الثالثة';
      case 4:
        return 'السنة الرابعة';
      default:
        return 'Unknown Year';
    }
  }
  bool get isHonorRoll {
    return student.gpa >= 85.0;
  }

}

final student =Student(name: 'أحمد محمد الراشد',
    id: '2021-CS-0042',
    age: 21,
    major: 'هندسة البرمجيات',
    year: 3,
    courses: [
      {'name':'Flutter Development' , 'grade' : 92.5, 'hours':3},
      {'name':'Data Structures' , 'grade' : 87.0, 'hours':3},
      {'name':'Algorithms' , 'grade' : 78.5, 'hours':3},
      {'name':'Database Systems' , 'grade' : 91.0, 'hours':3},
      {'name':'Software Engineering' , 'grade' : 85.5, 'hours':3},
      {'name':'Computer Networks' , 'grade' : 76.0, 'hours':3},
    ]);



class StudentCardApp extends StatelessWidget {
  const StudentCardApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Card',
      home: StudentCardScreen(),

    );
  }
}

class StudentCardScreen extends StatelessWidget {
  const StudentCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE1DBFF),


      appBar: AppBar(
        title: Text('بطاقة الطالب الذكية'),
        centerTitle: true,
        foregroundColor:Color(0xFFF0F2FF) ,
        backgroundColor: Color(0xFF6C63FF),
      ),
      body:SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start ,
          children: [
            builtProfileCard(),
            const SizedBox(height: 16,),
            buildStatusRow(),
            const SizedBox(height: 16,),
            buildCoursesCard(),
            const SizedBox(height: 16,),
            if(student.isHonorRoll) buildHonorBadge(),

          ],
        ),
      ) ,

    );
  }

Widget builtProfileCard(){
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF560795)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,),

      ),
      child: Column(
        children: [
          Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                  color: Colors.white10.withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white,width: 2)
              ),
              child:Icon(Icons.person, color: Colors.white ,size: 40,)
          ),

          const SizedBox(height: 16,),
          Text(student.name,style: TextStyle(fontSize: 22,color: Colors.white ),),
          const SizedBox(height: 16,),
          Text(student.id,style: TextStyle(fontSize: 16,color: Colors.white.withOpacity(0.5) ),),
          const SizedBox(height: 16,),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14,vertical: 6),
              decoration: BoxDecoration(
                  color: Colors.white10.withOpacity(0.1),

                  borderRadius: BorderRadius.circular(20),
              ),
              child: Text(' ${student.major} - ${student.yearLabel} '
                ,style: TextStyle(fontSize: 15,color: Colors.white.withOpacity(0.7) ),)),
          const SizedBox(height: 16,),
          Text(student.gpa.toStringAsFixed(1)
            ,style: TextStyle(fontSize: 50 ,fontWeight: FontWeight.w600,color: student.statusColor ),),
          const SizedBox(height: 16,),
          Text(student.academicStatus
            ,style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600,color: student.statusColor ),)

        ],
      ),
    );
  }

Widget  buildStatusRow(){
    return Row(

      children: [
        StatCard(
          label: 'العمر',
          value: '${student.age}',
          icon: Icons.cake,
          color: Color(0xFF00B4D8),
        ),
        SizedBox(width: 16,),
        StatCard(
          label: 'المواد',
          value: '${student.courses.length}',
          icon: Icons.book,
          color: Color(0xFF06D6A0),
        ),
        SizedBox(width: 16,),
        StatCard(
          label: 'الساعات',
          value: '${student.courses.fold(0, (sum,course) => sum+ (course['hours'] as int ))}',
          icon: Icons.schedule,
          color: Color(0xFFffB703),
        ),
      ],
    );


}
Widget  buildCoursesCard(){
    return Container(

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.2),blurRadius: 8)
          ]
      ),
child: Column(

  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Container(
      padding:EdgeInsets.only(top: 15 , left: 15),
      child: Text("المواد الدراسية" ,style: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold ,fontSize:18,),),
    ),
    SizedBox(height:16 ,),
    StatCourse(coursesList:student.courses),

  ],
),


    );


}
Widget buildHonorBadge(){
    return Container(
      height: 70,
      alignment: Alignment.center,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color:Color(0xFFffB703),width: 2 ),
          color:Color(0xFFFFF1CD),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.2),blurRadius: 8)
          ]
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SizedBox(width: 16,),
          Icon(Icons.star,color:Color(0xFFffB703) ,size: 30,),

          Text("طالب متفوق - مرتبة الشرف" ,style: TextStyle(
            color: Color(0xFF946900).withOpacity(0.9),
            fontWeight: FontWeight.bold ,fontSize:22,),),
          Icon(Icons.star,color:Color(0xFFffB703) ,size: 30,),
          SizedBox(width: 16,),
        ],
      ), );
}

}

 class StatCard extends StatelessWidget {
   final String label;
   final String value;
   final IconData icon;
   final Color color;
  const StatCard({super.key,
  required this.label,
  required this.value,
  required this.icon,
  required this.color,

  });

  @override
  Widget build(BuildContext context) {
    return  Expanded(
      child: Container(
        //width: 100,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: Colors.white,
      border: Border.all(color: Colors.white10,width: 2),
            borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.2),blurRadius: 8)
          ]
        ),
        child: Column(
          children: [
            Icon(icon , size: 28 ,color: color,),
            const SizedBox(height: 8,),
            Text(value , style: TextStyle(color: color, fontWeight: FontWeight.bold,fontSize: 20),),
            const SizedBox(height: 4,),
            Text(label, style: TextStyle(color: Colors.black.withOpacity(0.5), fontWeight: FontWeight.bold,fontSize: 12),)
          ],
        ),
      ),
    );
  }
}

class StatCourse extends StatelessWidget {
  final List<Map<String, dynamic>> coursesList;

  const StatCourse( {super.key,
    required this.coursesList,

  });

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: coursesList.length,
      itemBuilder: (context,i) {

        return Container(

          child: ListTile(
            title : Text("${coursesList[i]['name']}" , style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold ,)),
            subtitle: Text(" ساعات${coursesList[i]['hours']} " ,style: TextStyle(color: Colors.black.withOpacity(0.5)),),
            trailing: Container(
                width: 45,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color:student.courseColor(coursesList[i]['grade']),width: 2 ),
                    color: student.courseColor(coursesList[i]['grade']).withOpacity(0.2)
                ),

                child:
                Text("${coursesList[i]['grade']}" ,style: TextStyle(color: student.courseColor(coursesList[i]['grade'])
                    ,fontSize: 17)

                  ,) ),

          ),

        );
      },

    );
  }
}
