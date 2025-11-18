import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late String currentDateTime;
    DateTime? chosenDateTime;
  late Color  changecolor;
  late String checktime;
  
  late bool checkcolor;
    late bool _isRuning;

    @override
  void initState() {
    super.initState();
    currentDateTime='';
   
    checktime='';
    _isRuning=true;
    changecolor=Colors.white;
    checkcolor=true;
    Timer.periodic(Duration(seconds: 1), (timer) {
      if(!_isRuning){
        timer.cancel();
      }
      addTime();
    },);
  }
  addTime(){
DateTime now=DateTime.now();//true flase 받아서 배경 색깔 바꾸기
        currentDateTime =("${now.year}-${now.month.toString().padLeft(2,'0')}--${now.day.toString().padLeft(2,'0')}- ${_weekdayTostring(now.weekday)} ${now.hour.toString().padLeft(2,'0')} ${now.minute.toString().padLeft(2,'0')} ${now.second.toString().padLeft(2,'0')}");
      String checktime2=("${now.hour.toString().padLeft(2,'0')}${now.minute.toString().padLeft(2,'0')}");
          if(checktime2==checktime){
         if(checkcolor==true){
          changecolor =Colors.orange;
          checkcolor=false;
         } else{
          changecolor=Colors.red;
          checkcolor=true;
         }
        }else{
          changecolor=Colors.white;
        }
          setState(() {});
}


String _weekdayTostring(int weekday){//날짜 한글로 띄우기
  String datename='';
  switch(weekday){
    case 1: datename = '월';
    case 2: datename = '화';
    case 3: datename = '수';
    case 4: datename = '목';
    case 5: datename = '금';
    case 6: datename = '토';
    case 7: datename = '일';
  }
  return datename;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: changecolor,
      appBar: AppBar(
        title: Text('data'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${currentDateTime}',
            style: TextStyle(
              fontSize: 18
            ),),
            SizedBox(
              width: 300,
              height: 200,
              child: CupertinoDatePicker(
                initialDateTime: DateTime.now(),
                use24hFormat: true,
                onDateTimeChanged: (value) {
                  chosenDateTime=value;
                  setState(() {});
                },
                
                ),
                  ),
                  Text('선택시간 : ${chosenDateTime != null ? _chosenItem(chosenDateTime!) : '시간을 입력해주세요' }')
          ],
        ),
      ),
    );
  }//build
  _chosenItem(DateTime now){
    String chosenDateTime =("${now.year}-${now.month.toString().padLeft(2,'0')}--${now.day.toString().padLeft(2,'0')}- ${_weekdayTostring(now.weekday)} ${now.hour.toString().padLeft(2,'0')} ${now.minute.toString().padLeft(2,'0')}");
    checktime=("${now.hour.toString().padLeft(2,'0')}${now.minute.toString().padLeft(2,'0')}");
    return chosenDateTime;
  }
}//class