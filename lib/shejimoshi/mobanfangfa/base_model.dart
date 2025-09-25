import 'dart:math';

import 'package:flutter/cupertino.dart';

/// 模板方法模式
/// 例子： 比如有多个查询接口 数据格式不同(如xml json)
/// 并且他们的计算方法 过滤方法都不同 但是都会执行这个计算方法
/// 那我们就要定义一个统一的模版方法 来一起统一执行这些方法 子类去override 实现单个方法
class Student{
  Student({this.name, this.age, this.sex, this.weight, this.bmi, this.height});

  final String? name;
  final double? height;
  final int? age;
  final String? sex;
  final double? weight;
  double? bmi;

}


abstract class StudentsBmiCalculator{
  const StudentsBmiCalculator();

  List<Student> calculateListAndFilterStudents(){
    List<Student> students = fetchStudents();
    students = doStudentsFilter(students);
    calculateStudentsBmi(students);
    return students;
  }



  List<Student> doStudentsFilter(List<Student> students){
    return students;
  }


  void calculateStudentsBmi(List<Student> students){
     for(var student in students){
       final double weight = student.weight ?? 0;
       final double height = student.height ?? 0;
       student.bmi = _calculateBmi(weight, height);
     }
  }

  double _calculateBmi(double height, double weight){
    return weight / pow(height, 2);
  }

  @protected
  List<Student> fetchStudents();
}
