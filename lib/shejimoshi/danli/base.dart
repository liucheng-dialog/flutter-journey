
import 'package:flutter/cupertino.dart';

/// 单例模式
base class ExampleStateBase {
   @protected
   late String initialText;

   @protected
   late String stateText;
   String get currentText => stateText;

   void setStateText(String s){
     stateText = s;
   }

   void reset(){
     stateText = initialText;
   }
}


final class ExampleStateByDefinition extends ExampleStateBase{
    static ExampleStateByDefinition? _instance;
    static ExampleStateByDefinition? get I => _instance;

    ExampleStateByDefinition._internal(){
      initialText = 'initialText';
      stateText = initialText;
    }

    static ExampleStateByDefinition getState(){
      return _instance ??= ExampleStateByDefinition._internal();
    }
}

final class ExampleState extends ExampleStateBase{

  // factory ExampleState  get I => ExampleState.;
}





