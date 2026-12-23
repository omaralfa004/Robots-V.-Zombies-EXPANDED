package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.controls.ControlLevel;
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.controls.CountTime;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.uis.UI;
   import flash.display.GradientType;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import gs.TweenLite;
   import universals.gus.NumberObject;
   import universals.gus.SwfLoader;
   
   public class UI_LEVEL_COMPLETE extends UI
   {
       
      
      private const ZOMBIE_SCORE:Array = [2,3,5,8,10,100];
      
      private const TIME_BASIC:int = 10000;
      
      private const TIME_DOT:int = 600;
      
      private const TIME_SCORE:int = 200;
      
      private var _moveTime:Boolean = true;
      
      private var _moveZombie:Boolean;
      
      private var _movetotal:Boolean;
      
      private var _scoreValueList:Array;
      
      public function UI_LEVEL_COMPLETE(param1:Sprite)
      {
         var temp_value:Number;
         var view:Sprite = param1;
         super(view);
         if(Data.level == Data.level_max)
         {
            new CountTime(1000,function():*
            {
               ControlLevel.setMedal(true,false);
               Data.unLockLifeMode = true;
            });
         }
         Data.dataToShade();
         Data.scoreLevelData["_" + Data.level.toString()] = Data.score;
         sethighscore(false);
         Data.level_lock = Math.max(Level.getInfoNextLevel(Data.level),Data.level_lock);
         temp_value = jscoreValue()[0] + jscoreValue()[1];
         if(Data.jLevelScoreList[Data.level - 1] < temp_value)
         {
            Data.jLevelScoreList[Data.level - 1] = temp_value;
         }
         Data.dataToShade(true);
         init();
      }
      
      public function jscoreValue() : Array
      {
         var _loc3_:Number = NaN;
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc4_:Number = Data.gameInfo.gameTime.getMinute() * 60 + Data.gameInfo.gameTime.getSecond();
         _loc1_ = TIME_BASIC;
         var _loc5_:int = TIME_SCORE;
         if(_loc4_ > TIME_DOT)
         {
            _loc5_ = 20;
         }
         _loc1_ += (TIME_DOT - _loc4_) * _loc5_;
         _loc3_ = 1;
         while(_loc3_ <= 6)
         {
            if(Data.kill_level["Zombie_" + _loc3_] != null)
            {
               _loc2_ += Data.kill_level["Zombie_" + _loc3_] * ZOMBIE_SCORE[_loc3_ - 1];
            }
            _loc3_++;
         }
         return [_loc1_,_loc2_];
      }
      
      override public function init() : void
      {
         var _loc1_:Number = NaN;
         super.init();
         _totalScoreTxt = _view["totalscore"];
         _levelScoreTxt = _view["levelscore"];
         _totalScore = Math.max(Data.score_total - Data.score,0);
         _addScore = Math.floor(Data.score_total / 100);
         _addScore = Math.max(_addScore,20);
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            if(_view["num_" + _loc1_] != null)
            {
               if(Data.kill_level["Zombie_" + _loc1_] == null)
               {
                  NumberObject.numberToView(0,3,_view["num_" + _loc1_]);
               }
               else
               {
                  NumberObject.numberToView(Data.kill_level["Zombie_" + _loc1_],3,_view["num_" + _loc1_]);
               }
            }
            _loc1_++;
         }
         NumberObject.numberToView(Level.displayLevel(),2,_view["num_level"]);
         NumberObject.numberToView(Data.gameInfo.gameTime.getMinute(),2,_view["num_m"]);
         NumberObject.numberToView(Data.gameInfo.gameTime.getSecond(),2,_view["num_s"]);
         addScoreEvent();
         NumberObject.numberToView(0,6,_view["bord_1"]["score_1"],true);
         NumberObject.numberToView(0,6,_view["bord_1"]["score_2"],true);
         NumberObject.numberToView(0,6,_view["bord_1"]["score_3"],true);
         NumberObject.numberToView(0,2,_view["bord_2"]["num_m"]);
         NumberObject.numberToView(0,2,_view["bord_2"]["num_s"]);
         NumberObject.numberToView(0,3,_view["bord_3"]["num_1"]);
         NumberObject.numberToView(0,3,_view["bord_3"]["num_2"]);
         NumberObject.numberToView(0,3,_view["bord_3"]["num_3"]);
         NumberObject.numberToView(0,3,_view["bord_3"]["num_4"]);
         NumberObject.numberToView(0,3,_view["bord_3"]["num_5"]);
         NumberObject.numberToView(0,3,_view["bord_3"]["num_6"]);
         if(null != _view["next"])
         {
            var nextRect:Rectangle = _view["next"].getBounds(_view);
            _view["next"].visible = false;
            _view["next"].mouseEnabled = false;
            var pw:Number = Math.max(180,Math.round(nextRect.width));
            var ph:Number = Math.max(36,Math.round(nextRect.height));
            _mainMenuBtn = new SimpleButton();
            _mainMenuBtn.name = "main_menu_btn";
            _mainMenuBtn.useHandCursor = true;
            _mainMenuBtn.upState = drawPillState(pw,ph,"MAIN MENU",0);
            _mainMenuBtn.overState = drawPillState(pw,ph,"MAIN MENU",1);
            _mainMenuBtn.downState = drawPillState(pw,ph,"MAIN MENU",2);
            _mainMenuBtn.hitTestState = _mainMenuBtn.upState;
            _mainMenuBtn.x = Math.round(nextRect.x);
            _mainMenuBtn.y = Math.round(nextRect.y);
            _mainMenuBtn.addEventListener(MouseEvent.CLICK,onMainMenuClick);
            addChild(_mainMenuBtn);
         }
      }
      
      private var _mainMenuBtn:SimpleButton;
      
      private function onMainMenuClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         next();
      }
      
      private function drawPillState(param1:Number, param2:Number, param3:String, param4:int) : Sprite
      {
         var s:Sprite = new Sprite();
         var r:Number = Math.round(param2 * 0.44);
         var mx:Matrix = new Matrix();
         mx.createGradientBox(param1,param2,Math.PI * 0.5);
         var colors:Array = param4 == 2 ? [10594480,8226701,11515575,14476005,15923450] : (param4 == 1 ? [16777215,15856888,13686490,10463404,15528179] : [16777215,15199214,12699850,9410206,14476005]);
         s.graphics.lineStyle(1.5,1448222,1);
         s.graphics.beginGradientFill(GradientType.LINEAR,colors,[1,1,1,1,1],[0,64,126,144,255],mx);
         s.graphics.drawRoundRect(0.75,0.75,param1 - 1.5,param2 - 1.5,r * 2,r * 2);
         s.graphics.endFill();
         s.graphics.lineStyle(1,param4 == 1 ? 12708607 : 15923450,param4 == 2 ? 0.28 : 0.72);
         s.graphics.drawRoundRect(2,2,param1 - 4,param2 - 4,Math.max(4,r * 2 - 2),Math.max(4,r * 2 - 2));
         var filters:Array = [new DropShadowFilter(3,90,0,0.75,6,6,1.2)];
         if(param4 == 1)
         {
            filters.push(new GlowFilter(3461008,0.45,10,10,1.6,1));
         }
         s.filters = filters;
         var tf:TextField = new TextField();
         var fmt:TextFormat = new TextFormat("Arial",14,0x000000,true,null,null,null,null,TextFormatAlign.CENTER);
         fmt.letterSpacing = 0.5;
         tf.defaultTextFormat = fmt;
         tf.autoSize = TextFieldAutoSize.LEFT;
         tf.selectable = false;
         tf.mouseEnabled = false;
         tf.text = param3;
         tf.x = Math.round(param1 * 0.5 - tf.width * 0.5) + (param4 == 2 ? 1 : 0);
         tf.y = Math.round(param2 * 0.5 - tf.height * 0.5) + (param4 == 2 ? 1 : 0);
         tf.filters = [new DropShadowFilter(1,90,16777215,0.48,0,1,1)];
         s.addChild(tf);
         return s;
      }
      
      override protected function scoreEvent(param1:Event) : void
      {
         if(_moveTime)
         {
            move_1();
         }
         else if(_moveZombie)
         {
            move_2();
         }
         else if(_movetotal)
         {
            move_3();
         }
      }
      
      private function move_1() : void
      {
         var _loc1_:Array = null;
         if(_view["bord_1"].x != 100)
         {
            _view["bord_1"].x += (100 - _view["bord_1"].x) * 0.3;
            _view["bord_2"].x += (320 - _view["bord_2"].x) * 0.3;
         }
         else if(Math.abs(100 - _view["bord_1"].x) < 5)
         {
            _view["bord_1"].x = 100;
            _view["bord_2"].x = 320;
            _loc1_ = jscoreValue();
            _scoreValueList = [0,Data.gameInfo.gameTime.getMinute() * 60 + Data.gameInfo.gameTime.getSecond()];
            TweenLite.to(_scoreValueList,2,{
               "endArray":[_loc1_[0],0],
               "onUpdate":jupdate,
               "onComplete":jcomplet
            });
            _moveTime = false;
            Data.jScore += (_loc1_[0] - Data.jScore) * 0.3;
         }
      }
      
      private function move_2() : void
      {
         if(_view["bord_2"].x != 100)
         {
            _view["bord_2"].x += (100 - _view["bord_2"].x) * 0.3;
         }
         else if(Math.abs(100 - _view["bord_2"].x) < 5)
         {
            _view["bord_2"].x = 100;
            if(_view["bord_3"].x != 320)
            {
               _view["bord_3"].x += (320 - _view["bord_3"].x) * 0.3;
               if(Math.abs(320 - _view["bord_3"].x) < 5)
               {
                  _view["bord_3"].x = 320;
                  _scoreValueList = [0,Data.kill_level.Zombie_1 == null ? 0 : Data.kill_level.Zombie_1,Data.kill_level.Zombie_2 == null ? 0 : Data.kill_level.Zombie_2,Data.kill_level.Zombie_3 == null ? 0 : Data.kill_level.Zombie_3,Data.kill_level.Zombie_4 == null ? 0 : Data.kill_level.Zombie_4,Data.kill_level.Zombie_5 == null ? 0 : Data.kill_level.Zombie_5,Data.kill_level.Zombie_6 == null ? 0 : Data.kill_level.Zombie_6];
                  TweenLite.to(_scoreValueList,2,{
                     "endArray":[jscoreValue()[1],0,0,0,0,0,0],
                     "onUpdate":jupdate2,
                     "onComplete":jcomplet2
                  });
                  _moveZombie = false;
               }
            }
         }
      }
      
      private function move_3() : void
      {
         if(Math.abs(210 - _view["bord_1"].x) > 5)
         {
            _view["bord_1"].x += (210 - _view["bord_1"].x) * 0.3;
            _view["bord_3"].x += (100 - _view["bord_3"].x) * 0.3;
         }
         else
         {
            _view["bord_1"].x = 210;
            _view["bord_3"].x = 100;
            _scoreValueList = [0];
            TweenLite.to(_scoreValueList,2,{
               "endArray":[jscoreValue()[0] + jscoreValue()[1]],
               "onUpdate":jupdate3,
               "onComplete":jcomplet3
            });
            _movetotal = false;
         }
      }
      
      private function jupdate(param1:Object = null) : void
      {
         var _loc2_:int = int(_scoreValueList[0]);
         NumberObject.numberToView(_loc2_,6,_view["bord_1"]["score_1"],true);
         var _loc3_:int = int(_scoreValueList[1] / 60);
         var _loc4_:int = int(_scoreValueList[1] % 60);
         NumberObject.numberToView(_loc3_,2,_view["bord_2"]["num_m"]);
         NumberObject.numberToView(_loc4_,2,_view["bord_2"]["num_s"]);
      }
      
      private function jupdate2(param1:Object = null) : void
      {
         NumberObject.numberToView(_scoreValueList[0],6,_view["bord_1"]["score_2"],true);
         NumberObject.numberToView(_scoreValueList[1],3,_view["bord_3"]["num_1"]);
         NumberObject.numberToView(_scoreValueList[2],3,_view["bord_3"]["num_2"]);
         NumberObject.numberToView(_scoreValueList[3],3,_view["bord_3"]["num_3"]);
         NumberObject.numberToView(_scoreValueList[4],3,_view["bord_3"]["num_4"]);
         NumberObject.numberToView(_scoreValueList[5],3,_view["bord_3"]["num_5"]);
         NumberObject.numberToView(_scoreValueList[6],3,_view["bord_3"]["num_6"]);
      }
      
      private function jupdate3(param1:Object = null) : void
      {
         NumberObject.numberToView(_scoreValueList[0],6,_view["bord_1"]["score_3"],true);
      }
      
      private function jcomplet() : void
      {
         _moveZombie = true;
      }
      
      private function jcomplet2() : void
      {
         _movetotal = true;
      }
      
      private function jcomplet3() : void
      {
         _movetotal = false;
      }
      
      override protected function menu() : void
      {
         super.menu();
         UI_SELECT_LEVEL.openWinterOnInit = Level.isWinter();
         Config.document.addChild(new UI_SELECT_LEVEL(new (SwfLoader.getViewObjectByName(Language.language + "_ui_关卡_选择"))()));
         transition();
         deleteMe();
      }
      
      override protected function next() : void
      {
         ControlSYS.gameClear();
         Config.document.addChildAt(new UI_START(new (SwfLoader.getViewObjectByName(Language.language + "_ui_开始"))()),0);
         transition();
         deleteMe();
      }
      
      override protected function back() : void
      {
         super.back();
      }
   }
}
