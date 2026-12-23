package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.controls.CountTime;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.uis.UI;
   import fl.motion.easing.Back;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import gs.TweenMax;
   
   public class UI_HELP extends UI
   {
       
      
      private var _point_support:Array;
      
      private var _point_attack:Array;
      
      private var _point_unlock:Array;
      
      private var _point_defense:Array;
      
      private var _point_skill:Array;
      
      private var _point_mercenary:Array;
      
      private var _point_video:Array;
      
      private var _drawShapeList:Array;
      
      private var _ctn:Sprite;
      
      private var _count:int;
      
      private const _showList:Array = ["buy_4","buy_5","select_8","select_1","select_2","select_3","select_5","select_7","select_4","select_6","buy_0","buy_1","buy_2","buy_3","buy_4","buy_5","skill_1","skill_2","skill_3","skill_4"];
      
      private const _showListDianshi:Array = ["","",["select_8","select_1","select_2","select_3","select_5","select_7","select_4","select_6"],["buy_0","buy_1","buy_2","buy_3"],["buy_4","buy_5"],["skill_1","skill_2","skill_3","skill_4"],""];
      
      private var _drawListShapeArr:Array;
      
      public function UI_HELP(param1:Sprite)
      {
         _point_support = [[[[572,58],[565,58],true],[[572,76],[565,76]]],[[[565,58],[565,68],true],[[565,76],[565,68]]],[[[565,68],[550,68],true]],[[[550,68],[550,276],true]],[[[550,276],[435,276],true]],[[[435,276],[420,276],true],[[435,276],[435,191]]],[[[420,276],[385,276],true],[[420,276],[420,413]]],[[[385,276],[347,276],true],[[385,276],[385,251]]],[[[347,276],[347,371],true]]];
         _point_attack = [[[[572,91],[565,91],true],[[572,110],[565,110]]],[[[565,91],[565,101],true],[[565,110],[565,101]]],[[[565,101],[550,101],true]],[[[550,101],[550,276],true]],[[[550,276],[246,276],true]],[[[246,276],[246,531],true]],[[[246,531],[436,531],true]],[[[436,531],[436,564],true]],[[[436,564],[47,564],true]],[[[47,564],[47,531],true]],[[[47,531],[246,531],true]]];
         _point_unlock = [[[[572,124],[565,124],true],[[572,142],[565,142]]],[[[565,124],[565,134],true],[[565,142],[565,134]]],[[[565,134],[550,134],true]],[[[550,134],[550,276],true]],[[[550,276],[240,276],true]],[[[240,276],[215,276],true],[[240,276],[240,400]]],[[[215,276],[133,276],true]],[[[133,276],[92,276],true],[[133,276],[133,164]]],[[[92,276],[92,381],true]]];
         _point_defense = [[[[572,157],[565,157],true],[[572,175],[565,175]]],[[[565,157],[565,167],true],[[565,175],[565,167]]],[[[565,167],[550,167],true]],[[[550,167],[550,276],true]],[[[550,276],[155,276],true]],[[[155,276],[72,276],true],[[155,276],[155,332]]]];
         _point_skill = [[[[572,191],[565,191],true],[[572,209],[565,209]]],[[[565,191],[565,201],true],[[565,209],[565,201]]],[[[565,201],[550,201],true]],[[[550,201],[550,271],true]],[[[550,271],[317,271],true]],[[[317,271],[211,271],true],[[317,271],[317,493]]],[[[211,271],[211,87],true]]];
         _point_mercenary = [[[[572,224],[565,224],true],[[572,242],[565,242]]],[[[565,224],[565,234],true],[[565,242],[565,234]]],[[[565,234],[550,234],true]],[[[550,234],[550,535],true]],[[[550,535],[710,535],true]],[[[710,535],[710,564],true]],[[[710,564],[447,564],true]],[[[447,564],[447,535],true]],[[[447,535],[550,535],true]]];
         _point_video = [[[[572,256],[565,256],true],[[572,274],[565,274]]],[[[565,256],[565,266],true],[[565,274],[565,266]]],[[[565,266],[550,266],true]],[[[550,266],[550,375],true]],[[[550,375],[494,375],true]]];
         _drawListShapeArr = [];
         super(param1);
         Data.pause = true;
      }
      
      public static function checkRadian(param1:Array, param2:Array) : Number
      {
         var _loc3_:Number = param2[0] - param1[0];
         var _loc4_:Number = param2[1] - param1[1];
         return Math.atan2(_loc4_,_loc3_);
      }
      
      override public function init() : void
      {
         var i:int;
         super.init();
         this.y = -270;
         i = 1;
         while(i <= 7)
         {
            _view["btn_" + i].stop();
            _view["btn_" + i].addEventListener(MouseEvent.CLICK,btnClick);
            _view["btn_" + i].buttonMode = true;
            i++;
         }
         _view["backBtn"].addEventListener(MouseEvent.CLICK,backMouse);
         TweenMax.to(this,0.5,{
            "bezier":[{
               "x":0,
               "y":0
            }],
            "onComplete":function():*
            {
               new CountTime(10,function():*
               {
                  _view["btn_7"].gotoAndStop(2);
                  _ctn = new Sprite();
                  _view.addChild(_ctn);
                  _drawShapeList = [];
                  drawLin("video");
                  addEventListener(Event.ENTER_FRAME,updateFrame);
                  TweenMax.to(_ctn,0,{"glowFilter":{
                     "color":6737151,
                     "alpha":1,
                     "blurX":5,
                     "blurY":5,
                     "strength":3
                  }});
                  _count = 1;
                  _view["dianshi"].x = 566;
                  _view["dianshi"].y = 95;
                  _view["video"].gotoAndPlay(1);
                  _view["video"].x = 35;
                  _view["video"].y = -385;
                  TweenMax.to(_view["video"],0.5,{"bezier":[{
                     "x":35,
                     "y":30
                  }]});
                  TweenMax.to(_view["backBtn"],0.5,{"bezier":[{
                     "x":468,
                     "y":45
                  }]});
               });
            }
         });
      }
      
      public function updateFrame(param1:Event) : void
      {
         var _loc3_:DisplayObject = null;
         updateDraw();
         updateDraw();
         updateDraw();
         updateDraw();
         var _loc2_:Array = stage.getObjectsUnderPoint(new Point(mouseX,mouseY));
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_)
            {
               if(_loc3_.parent)
               {
                  checkName(_loc3_.parent.name);
                  if(_loc3_.parent.parent)
                  {
                     checkName(_loc3_.parent.parent.name);
                     if(_loc3_.parent.parent.parent)
                     {
                        checkName(_loc3_.parent.parent.parent.name);
                     }
                  }
               }
            }
            _loc4_++;
         }
         if(_view["dianshi"])
         {
            if(_view["dianshi"]["mc"])
            {
               _view["dianshi"]["mc"].stop();
            }
         }
      }
      
      private function checkName(param1:String) : void
      {
         if(_showList.indexOf(param1) != -1)
         {
            if(_showListDianshi[_count] is Array)
            {
               if(_view["dianshi"])
               {
                  if(_view["dianshi"]["mc"])
                  {
                     _view["dianshi"]["mc"].gotoAndStop(_showListDianshi[_count].indexOf(param1) + 1);
                  }
               }
            }
         }
      }
      
      private function updateDraw() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(_drawShapeList.length)
         {
            _loc1_ = _drawShapeList[0];
            if(_loc1_.length)
            {
               _loc2_ = int(_loc1_.length - 1);
               while(_loc2_ >= 0)
               {
                  if(_loc1_[_loc2_].length)
                  {
                     _loc3_ = _loc1_[_loc2_];
                     if(_loc3_[0] is Shape)
                     {
                        _ctn.addChild(_loc3_[0]);
                     }
                     else
                     {
                        _drawListShapeArr.push(_drawShapeList.shift());
                     }
                     _loc3_.shift();
                  }
                  else
                  {
                     _loc1_.splice(_loc2_,1);
                  }
                  _loc2_--;
               }
            }
            else
            {
               _drawShapeList.shift();
            }
         }
         if(_drawListShapeArr.length)
         {
            _loc5_ = int(_drawListShapeArr.length - 1);
            while(_loc5_ >= 0)
            {
               _loc6_ = int((_loc4_ = _drawListShapeArr[_loc5_]).length - 1);
               while(_loc6_ >= 0)
               {
                  if(_loc4_[_loc6_].length)
                  {
                     if(_loc4_[_loc6_][0] is Shape)
                     {
                        _ctn.addChild(_loc4_[_loc6_][0]);
                     }
                     _loc4_[_loc6_].shift();
                  }
                  else
                  {
                     _loc4_.splice(_loc6_,1);
                  }
                  _loc6_--;
               }
               if(!_loc4_.length)
               {
                  _drawListShapeArr.splice(_loc5_,1);
               }
               _loc5_--;
            }
         }
      }
      
      private function drawLin(param1:String) : void
      {
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc2_:Array = this["_point_" + param1];
         var _loc3_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            _loc4_ = [];
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc7_ = drawFunction(_loc3_[_loc6_][0],_loc3_[_loc6_][1]);
               if(_loc3_[_loc6_].length == 3)
               {
                  _loc7_.push(true);
               }
               _loc4_.push(_loc7_);
               _loc6_++;
            }
            _drawShapeList.push(_loc4_);
            _loc5_++;
         }
      }
      
      private function drawFunction(param1:Array, param2:Array) : Array
      {
         var _loc8_:Array = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc3_:Array = [];
         var _loc4_:Number = Math.sqrt((param2[0] - param1[0]) * (param2[0] - param1[0]) + (param2[1] - param1[1]) * (param2[1] - param1[1]));
         var _loc5_:Number = 0;
         var _loc6_:Number = 10;
         var _loc7_:Number = checkRadian(param1,param2);
         while(true)
         {
            _loc10_++;
            if(_loc10_ >= 50)
            {
               break;
            }
            _loc11_ = param1[0] + Math.cos(_loc7_) * _loc5_;
            _loc12_ = param1[1] + Math.sin(_loc7_) * _loc5_;
            if(!_loc8_)
            {
               _loc8_ = [_loc11_,_loc12_];
            }
            else if(!_loc9_)
            {
               _loc9_ = [_loc11_,_loc12_];
               _loc3_.push(drawFunction2(_loc8_,_loc9_));
               _loc8_ = _loc9_;
               _loc9_ = null;
            }
            if(_loc5_ == _loc4_)
            {
               return _loc3_;
            }
            if((_loc5_ += _loc6_) > _loc4_)
            {
               _loc5_ = _loc4_;
            }
         }
         throw new Error("while循环异常跳出");
      }
      
      private function drawFunction2(param1:Array, param2:Array) : Shape
      {
         var _loc3_:Shape = new Shape();
         _loc3_.graphics.lineStyle(1,6737151);
         _loc3_.graphics.moveTo(param1[0],param1[1]);
         _loc3_.graphics.lineTo(param2[0],param2[1]);
         _loc3_.graphics.endFill();
         return _loc3_;
      }
      
      private function btnClick(param1:MouseEvent) : void
      {
         var _loc3_:DisplayObject = null;
         if((param1.currentTarget as MovieClip).currentFrame == 2)
         {
            return;
         }
         var _loc2_:int = 1;
         while(_loc2_ <= 7)
         {
            if(param1.currentTarget == _view["btn_" + _loc2_])
            {
               _view["btn_" + _loc2_].gotoAndStop(2);
               _count = _loc2_;
            }
            else
            {
               _view["btn_" + _loc2_].gotoAndStop(1);
            }
            _loc2_++;
         }
         var _loc4_:int = _ctn.numChildren - 1;
         while(_loc4_ >= 0)
         {
            _loc3_ = _ctn.getChildAt(_loc4_);
            _loc3_.parent.removeChild(_loc3_);
            _loc4_--;
         }
         _drawListShapeArr = [];
         _drawShapeList = [];
         _view["video"].visible = false;
         _view["video"].x = 35;
         _view["video"].y = -385;
         switch(param1.currentTarget)
         {
            case _view["btn_1"]:
               drawLin("support");
               _view["dianshi"].x = 566;
               _view["dianshi"].y = 95;
               _view["dianshi"].gotoAndStop(1);
               TweenMax.to(_view["dianshi"],0.5,{
                  "bezier":[{
                     "x":566,
                     "y":297
                  }],
                  "ease":Back.easeOut
               });
               break;
            case _view["btn_2"]:
               drawLin("attack");
               _view["dianshi"].x = 566;
               _view["dianshi"].y = 95;
               _view["dianshi"].gotoAndStop(2);
               TweenMax.to(_view["dianshi"],0.5,{
                  "bezier":[{
                     "x":566,
                     "y":297
                  }],
                  "ease":Back.easeOut
               });
               break;
            case _view["btn_3"]:
               drawLin("unlock");
               _view["dianshi"].x = 566;
               _view["dianshi"].y = 95;
               _view["dianshi"].gotoAndStop(3);
               TweenMax.to(_view["dianshi"],0.5,{
                  "bezier":[{
                     "x":566,
                     "y":297
                  }],
                  "ease":Back.easeOut
               });
               break;
            case _view["btn_4"]:
               drawLin("defense");
               _view["dianshi"].x = 566;
               _view["dianshi"].y = 95;
               _view["dianshi"].gotoAndStop(4);
               TweenMax.to(_view["dianshi"],0.5,{
                  "bezier":[{
                     "x":566,
                     "y":297
                  }],
                  "ease":Back.easeOut
               });
               break;
            case _view["btn_5"]:
               drawLin("skill");
               _view["dianshi"].x = 566;
               _view["dianshi"].y = 95;
               _view["dianshi"].gotoAndStop(5);
               TweenMax.to(_view["dianshi"],0.5,{
                  "bezier":[{
                     "x":566,
                     "y":297
                  }],
                  "ease":Back.easeOut
               });
               break;
            case _view["btn_6"]:
               drawLin("mercenary");
               _view["dianshi"].x = 566;
               _view["dianshi"].y = 95;
               _view["dianshi"].gotoAndStop(6);
               TweenMax.to(_view["dianshi"],0.5,{
                  "bezier":[{
                     "x":566,
                     "y":297
                  }],
                  "ease":Back.easeOut
               });
               break;
            case _view["btn_7"]:
               drawLin("video");
               _view["dianshi"].x = 566;
               _view["dianshi"].y = 95;
               _view["video"].gotoAndPlay(1);
               _view["video"].visible = true;
               _view["video"].x = 35;
               _view["video"].y = -385;
               TweenMax.to(_view["video"],0.5,{"bezier":[{
                  "x":35,
                  "y":30
               }]});
         }
      }
      
      private function backMouse(param1:MouseEvent) : void
      {
         var i:int;
         var display:DisplayObject = null;
         var evt:MouseEvent = param1;
         var j:int = _ctn.numChildren - 1;
         while(j >= 0)
         {
            display = _ctn.getChildAt(j);
            display.parent.removeChild(display);
            j--;
         }
         _drawListShapeArr = [];
         _drawShapeList = [];
         i = 1;
         while(i <= 6)
         {
            _view["btn_" + i].removeEventListener(MouseEvent.CLICK,btnClick);
            i++;
         }
         _view["backBtn"].removeEventListener(MouseEvent.CLICK,backMouse);
         removeEventListener(Event.ENTER_FRAME,updateFrame);
         TweenMax.to(_view["dianshi"],0.5,{
            "bezier":[{
               "x":566,
               "y":96
            }],
            "onComplete":function():*
            {
               TweenMax.to(_view,0.5,{"bezier":[{
                  "x":0,
                  "y":-270
               }]});
            }
         });
         new CountTime(1000,function():*
         {
            deleteMe();
            Data.pause = false;
         });
      }
      
      override protected function back() : void
      {
         transition();
         if(UI_PAUSE.value == null)
         {
            Data.pause = false;
         }
         deleteMe();
      }
   }
}
