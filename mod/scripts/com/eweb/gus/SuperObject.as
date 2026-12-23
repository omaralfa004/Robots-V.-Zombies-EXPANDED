package com.eweb.gus
{
   import com.eweb.gus.camera.CameraBy2D;
   import com.eweb.gus.controls.ControlEffect;
   import com.eweb.gus.controls.ControlSound;
   import com.eweb.gus.controls.Create;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.DesignInfoAttribute;
   import com.eweb.gus.datas.DesignInfoFI;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.types.TypeActionFrame;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.types.TypeColor;
   import com.eweb.gus.types.TypeFI;
   import com.eweb.gus.types.TypeHealth;
   import com.eweb.gus.types.TypeProps;
   import com.eweb.gus.types.TypeState;
   import com.eweb.gus.types.TypeVec;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import universals.gus.NumberObject;
   import universals.gus.SwfLoader;
   
   public class SuperObject extends Sprite
   {
       
      
      protected var _myEnemy:SuperObject;
      
      protected var _takeEnemy:Array;
      
      protected var _walkAble:Boolean = true;
      
      protected var _flyAble:Boolean = false;
      
      protected var _moveAble:Boolean = false;
      
      public var myX:Number;
      
      public var myY:Number;
      
      public var myZ:Number;
      
      public var ID:Number;
      
      public var insmog:Boolean;
      
      protected var _view:MovieClip;
      
      protected var _name:String;
      
      protected var _type:String;
      
      protected var _filters:Array;
      
      protected var _health:TypeHealth;
      
      protected var _actionframe:TypeActionFrame;
      
      protected var _firedSingleFrames:Object = {};
      
      protected var _syncFrameHandled:Boolean = false;
      
      protected var _state:TypeState;
      
      protected var _postVec:TypeVec;
      
      protected var _FI:TypeFI;
      
      protected var _healthobject:Object;
      
      protected var _stopitem:Array;
      
      protected var _pause:Boolean;
      
      protected var _speed:Number = 2;
      
      public var speed_slow:Number = 1;
      
      protected var _enemyitem:Array;
      
      protected var _attackinfo:Array;
      
      protected var _lookfar:Number = 200;
      
      protected var _lockwidth:Number = 200;
      
      protected var _isUnfind:Boolean;
      
      protected var _fire:Number = 0;
      
      protected var _white:Number = 0;
      
      protected var _mc:MovieClip;
      
      protected var _map:Sprite;
      
      protected var _mapXoffset:Number = 0;
      
      protected var _mapYoffset:Number = 0;
      
      protected const COLOR:TypeColor = new TypeColor();
      
      protected const _break_list:Array = [];
      
      protected var _shadow:MovieClip;
      
      protected var _shadowadd:Number = 2;
      
      protected var _shadowscaleAble:Boolean = true;
      
      protected var _findState:Array;
      
      private var _MT:Boolean;
      
      protected var _attackNum:Number;
      
      protected var _attackTotoFrame:int;
      
      protected var _isMoveY:Boolean;
      
      public function SuperObject()
      {
         _takeEnemy = [];
         ID = Data.ID++;
         _actionframe = new TypeActionFrame();
         _state = new TypeState();
         _postVec = new TypeVec();
         _FI = new TypeFI();
         _stopitem = [];
         _enemyitem = [];
         _attackinfo = [];
         super();
         addUpdate();
      }
      
      public function init() : void
      {
         var fi:Object = null;
         var index:String = null;
         var at:Object = null;
         try
         {
            fi = DesignInfoFI.cloneData(_name);
            for(index in fi)
            {
               _FI[index + "_FI"] = fi[index];
            }
            at = DesignInfoAttribute.cloneData(_name);
            for(index in at)
            {
               this["_" + index] = at[index];
            }
            _health = new TypeHealth(_healthobject);
            if(_name == "Zombie_5" || _name == "Zombie_7")
            {
               if(Data.level >= 4)
               {
                  _health.hp += 3 * (Data.level - 3);
               }
            }
            if(_filters != null)
            {
               filters = [new ColorMatrixFilter(_filters)];
            }
         }
         catch(e:ReferenceError)
         {
            throw e;
         }
         addScript(_view);
      }
      
      public function getAttackNum() : Number
      {
         return _attackNum;
      }
      
      public function getAttackTotoFrame() : int
      {
         return _attackTotoFrame;
      }
      
      protected function addShadow() : void
      {
         _shadow = new (SwfLoader.getViewObjectByName("Shadow"))();
         Data.cont_object.addChild(_shadow);
      }
      
      protected function removeShadow() : void
      {
         if(null != _shadow)
         {
            if(null != _shadow.parent)
            {
               _shadow.parent.removeChild(_shadow);
            }
         }
         _shadow = null;
      }
      
      public function updateEvent() : void
      {
         flashEvent();
         if(!_pause)
         {
            dummyFrameEvent();
            stopEvent();
            deadEvent();
         }
      }
      
      protected function effectScaleEvent() : void
      {
         var _loc2_:Sprite = null;
         var _loc1_:Number = numChildren - 1;
         while(_loc1_ > 0)
         {
            _loc2_ = getChildAt(_loc1_) as Sprite;
            if(null != _loc2_)
            {
               if(_loc2_ is $EffectByPlayOver)
               {
                  _loc2_.scaleX = scaleX;
               }
            }
            _loc1_--;
         }
      }
      
      protected function deadEvent() : void
      {
         if(isDead())
         {
            alpha = Math.min(_health.deadtime / _health.DEADTIME_ALPHA,1);
            if(--_health.deadtime < 0)
            {
               deleteMe();
            }
         }
      }
      
      protected function addUpdate() : void
      {
      }
      
      protected function removeUpdate() : void
      {
      }
      
      protected function rushDeadEvent() : void
      {
      }
      
      protected function flashEvent() : void
      {
         if(_fire > 0)
         {
            --_fire;
            if(!isDead())
            {
               if(_fire % 2 == 0)
               {
                  if(_view.transform.colorTransform.toString() == COLOR.redColor.toString())
                  {
                     _view.transform.colorTransform = COLOR.normalColor;
                  }
               }
               else if(_view.transform.colorTransform.toString() == COLOR.normalColor.toString())
               {
                  _view.transform.colorTransform = COLOR.redColor;
               }
            }
         }
         else if(_white > 0)
         {
            --_white;
            if(_white % 2 == 0)
            {
               if(_view.transform.colorTransform.toString() == COLOR.flashColor.toString())
               {
                  _view.transform.colorTransform = COLOR.normalColor;
               }
            }
            else if(_view.transform.colorTransform.toString() == COLOR.normalColor.toString())
            {
               _view.transform.colorTransform = COLOR.flashColor;
            }
         }
      }
      
      public function stopAction() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_actionframe.play)
         {
            if(null != _mc)
            {
               _mc.stop();
               _stopitem.push(_mc);
            }
         }
         return _loc1_;
      }
      
      public function playAction() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:MovieClip = null;
         for each(_loc2_ in _stopitem)
         {
            _loc2_.play();
         }
         _stopitem = [];
         return _loc1_;
      }
      
      protected function gotoFrame(param1:String) : void
      {
         if(_actionframe.label != param1)
         {
            if(_actionframe.finished)
            {
               changeFrameAction(param1);
            }
         }
      }
      
      protected function readyFrame(param1:String) : void
      {
         if(_actionframe.label != param1)
         {
            if(_actionframe.ready)
            {
               changeFrameAction(param1);
            }
         }
      }
      
      protected function justReadyFrame(param1:String) : void
      {
         if(_actionframe.label != param1)
         {
            if(_actionframe.ready)
            {
               changeFrameAction(param1);
            }
         }
         else if(_actionframe.ready)
         {
            resetFrameAction();
         }
      }
      
      public function justFrame(param1:String) : void
      {
         if(_actionframe.label != param1)
         {
            changeFrameAction(param1);
         }
         else
         {
            resetFrameAction();
         }
      }
      
      protected function changeFrameAction(param1:String) : void
      {
         var where:String = param1;
         _firedSingleFrames = {};
         _syncFrameHandled = false;
         try
         {
            _actionframe.ready = false;
            _actionframe.finished = false;
            _actionframe.frameScript = _FI[where + "_FI"];
            if(_actionframe.frameScript == null)
            {
               throw new ReferenceError();
            }
         }
         catch(error:ReferenceError)
         {
            _actionframe.frameScript = null;
            _actionframe.ready = true;
            _actionframe.finished = true;
         }
         catch(error:TypeError)
         {
            _actionframe.frameScript = null;
            _actionframe.ready = true;
            _actionframe.finished = true;
         }
         if(!isHasLabel(_view,where))
         {
            if(null != _view)
            {
               _view.stop();
            }
            _actionframe.label = where;
            changeFrame();
            return;
         }
         _view.gotoAndStop(where);
         _actionframe.currentFrame = -1;
         _actionframe.play = true;
         _actionframe.label = _view.currentLabel;
         if(!_syncFrameHandled)
         {
            changeFrame();
            _syncFrameHandled = true;
         }
      }
      
      protected function resetFrameAction() : void
      {
         _firedSingleFrames = {};
         _actionframe.currentFrame = 1;
         _actionframe.play = true;
         if(null != _mc)
         {
            _mc.gotoAndPlay(1);
         }
      }
      
      protected function isHasLabel(param1:MovieClip, param2:String) : Boolean
      {
         var _loc4_:Array = null;
         var _loc5_:FrameLabel = null;
         var _loc3_:Boolean = false;
         if(null != param1)
         {
            _loc4_ = param1.currentLabels;
            for each(_loc5_ in _loc4_)
            {
               if(_loc5_.name == param2)
               {
                  _loc3_ = true;
                  break;
               }
            }
         }
         return _loc3_;
      }
      
      protected function addScript(param1:MovieClip) : void
      {
         var _loc2_:Object = null;
         var _loc3_:RegExp = null;
         var _loc4_:RegExp = null;
         var _loc5_:FrameLabel = null;
         if(param1 != null)
         {
            _loc2_ = param1.currentLabels;
            _loc3_ = /^die[1-9]{1,1}/m;
            _loc4_ = /^break[1-9]{1,1}/m;
            for each(_loc5_ in _loc2_)
            {
               if(_loc4_.test(_loc5_.name))
               {
                  _break_list.push(_loc5_.name);
               }
               param1.addFrameScript(_loc5_.frame - 1,changeFrame);
            }
         }
      }
      
      protected function changeFrame() : void
      {
         if(_view != null)
         {
            if(null == _view["map"])
            {
               if(_map != null)
               {
                  if(_map.parent != null)
                  {
                     _map.parent.removeChild(_map);
                  }
               }
            }
            if(null != _view["map"])
            {
               if(_map != _view["map"])
               {
                  if(_map != null)
                  {
                     if(_map.parent != null)
                     {
                        _map.parent.removeChild(_map);
                     }
                  }
                  _map = _view["map"];
                  _mapXoffset = _map.x;
                  _mapYoffset = _map.y;
               }
               Map2$5D.addObjectMap(_map);
            }
            if(!_syncFrameHandled || _actionframe.currentFrame <= 1)
            {
               _actionframe.currentFrame = 1;
            }
            _syncFrameHandled = true;
            if(_view["mc"] != null)
            {
               _mc = _view["mc"];
               if(null != _mc["hit"])
               {
                  _mc["hit"].visible = false;
               }
               if(!_actionframe.play)
               {
                  _mc.stop();
               }
            }
         }
      }
      
      protected function addSmog(param1:Array) : void
      {
         Create.CGoods(["烟雾","Smog",myX + param1[0],myY + param1[1],0,1,""]);
      }
      
      protected function dummyFrameEvent() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         if(_actionframe.frameScript != null)
         {
            _loc3_ = _actionframe.frameScript;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc4_];
               if(_loc2_[0] is Number)
               {
                  if(_actionframe.currentFrame < _loc2_[0] || _firedSingleFrames[_loc4_] === true)
                  {
                     _loc4_++;
                     continue;
                  }
                  _firedSingleFrames[_loc4_] = true;
               }
               else if(_loc2_[0] is Array)
               {
                  if(_loc2_[0].length == 2)
                  {
                     if(_actionframe.currentFrame < _loc2_[0][0] || _actionframe.currentFrame > _loc2_[0][1])
                     {
                        _loc4_++;
                        continue;
                     }
                  }
                  else if(_loc2_[0].length == 3)
                  {
                     if(_actionframe.currentFrame < _loc2_[0][0] || _actionframe.currentFrame > _loc2_[0][1])
                     {
                        _loc4_++;
                        continue;
                     }
                     if((_actionframe.currentFrame - _loc2_[0][0]) % _loc2_[0][2] != 0)
                     {
                        _loc4_++;
                        continue;
                     }
                  }
                  else if(_loc2_[0].length == 4)
                  {
                     if(_actionframe.currentFrame < _loc2_[0][0] || _actionframe.currentFrame > _loc2_[0][1])
                     {
                        _loc4_++;
                        continue;
                     }
                     if((_actionframe.currentFrame - _loc2_[0][0]) % _loc2_[0][2] < _loc2_[0][3])
                     {
                        _loc4_++;
                        continue;
                     }
                  }
               }
               _loc1_ = 0;
               while(_loc1_ < _loc2_[1].length)
               {
                  if(_loc2_[2] == null)
                  {
                     doFunction(_loc2_[1][_loc1_],null);
                  }
                  else
                  {
                     doFunction(_loc2_[1][_loc1_],_loc2_[2][_loc1_]);
                  }
                  if(_actionframe.frameScript != _loc3_)
                  {
                     break;
                  }
                  _loc1_++;
               }
               if(_actionframe.frameScript != _loc3_)
               {
                  break;
               }
               _loc4_++;
            }
         }
         if(_actionframe.play == true)
         {
            ++_actionframe.currentFrame;
         }
      }
      
      protected function stopEvent() : void
      {
         if(null != _mc)
         {
            if(_mc.isPlay == null || _mc.isPlay != _actionframe.play)
            {
               _mc.isPlay = _actionframe.play;
               if(_actionframe.play)
               {
                  _mc.play();
               }
               else
               {
                  _mc.stop();
               }
            }
         }
      }
      
      protected function ready() : void
      {
         _actionframe.ready = true;
      }
      
      protected function finished() : void
      {
         _actionframe.finished = true;
      }
      
      protected function playfinished() : void
      {
         if(!_actionframe.finished)
         {
            if(_mc != null)
            {
               if(_mc.totalFrames <= _actionframe.currentFrame + 1)
               {
                  _actionframe.finished = true;
               }
            }
            else if(_actionframe.currentFrame >= 12)
            {
               _actionframe.finished = true;
            }
         }
      }
      
      protected function finishedstop() : void
      {
         if(_actionframe.finished)
         {
            _actionframe.play = false;
         }
      }
      
      protected function speed(param1:Array) : void
      {
         if(!isNaN(param1[0]))
         {
            _postVec.speedX = param1[0];
         }
         if(!isNaN(param1[1]))
         {
            _postVec.speedY = param1[1];
         }
      }
      
      protected function inback() : void
      {
         Data.cont_back2.addChild(this);
      }
      
      public function slowSpeed(param1:Number) : void
      {
         _postVec.speedX *= param1;
         _postVec.speedY *= param1;
      }
      
      public function getName() : String
      {
         return _name;
      }
      
      protected function addSound(param1:String) : void
      {
         if(isInScreen())
         {
            ControlSound.addSound(param1);
         }
      }
      
      protected function addSoundJust(param1:String) : void
      {
         ControlSound.addSound(param1);
      }
      
      protected function addEffect(param1:String, param2:Number = 0, param3:Number = 0, param4:Number = 0) : void
      {
         ControlEffect.addEffect(param1,myX + param2,myY + param3,myZ + param4,scaleX,rotation);
      }
      
      protected function doFunction(param1:String, param2:*) : void
      {
         var functionName:String = param1;
         var value:* = param2;
         if(value != null)
         {
            try
            {
               this[functionName].apply(this,value);
            }
            catch(e:Error)
            {
               switch(true)
               {
                  case e is ArgumentError:
                  case e is TypeError:
                     this[functionName](value);
                     break;
                  default:
                     throw e;
               }
            }
         }
         else
         {
            this[functionName]();
         }
      }
      
      protected function stopframe() : void
      {
         _actionframe.play = false;
      }
      
      protected function isLand() : void
      {
         if(_state.isJump())
         {
            _actionframe.play = false;
         }
         else
         {
            _actionframe.play = true;
         }
      }
      
      public function getHealthHP() : Number
      {
         return _health.hp;
      }
      
      public function beBeaten(param1:TypeAttack) : void
      {
         _health.hp -= param1.attack_hp;
         if(!isNaN(param1.attack_fire))
         {
            _fire = _fire <= 0 ? param1.attack_fire : _fire;
         }
         if(!isNaN(param1.attack_white))
         {
            _white = _white <= 0 ? param1.attack_white : _white;
         }
         var _loc2_:Number = scaleX;
         if(null != param1.attacker)
         {
            NumberObject.sign(myX - param1.attacker.x);
         }
         if(_health.hp <= 0)
         {
            _view.transform.colorTransform = COLOR.normalColor;
            _health.hp = 0;
            _state.isDead = true;
            if(isInScreen(1.5))
            {
               ControlEffect.addAttackEffect(_name,ControlEffect.ATK_DIE,myX,myY - 1,myZ + height * 0.6,_loc2_);
               ControlSound.addAttackSound(_name,ControlSound.ATK_DIE);
            }
            if(param1.attack_hp < 900)
            {
               chuckeffect();
            }
         }
         if(isInScreen(1.5))
         {
            ControlSound.addAttackSound(_name,param1.attack_sound);
            ControlEffect.addAttackEffect(_name,param1.attack_effect,myX + (Math.random() * 0.1 + 0.1) * width * scaleX,myY,myZ + height * (Math.random() * 0.2 + 0.3),_loc2_);
         }
      }
      
      protected function chuckNum(param1:String, param2:Number = 0, param3:Number = 8) : void
      {
         var _loc4_:MovieClip = new MovieClip();
         var _loc5_:TextField;
         (_loc5_ = new TextField()).appendText(param1);
         _loc5_.setTextFormat(new TextFormat(null,param3,param2,true));
         _loc5_.x = -_loc5_.textWidth / 2;
         _loc5_.y = -_loc5_.textHeight;
         _loc5_.selectable = false;
         _loc5_.mouseEnabled = false;
         _loc5_.mouseWheelEnabled = false;
         _loc4_.addChild(_loc5_);
         Data.cont_object.addChild(_loc4_);
         $EffectChuck.chuckView(_loc4_,myX + Math.random() * 10 - 5,myY + 1,myZ + height / 2,Math.random() * NumberObject.random(1,-1) * 0.7,0,2,20,0);
      }
      
      protected function chuckeffect() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc1_:Number = 8;
         var _loc12_:String = "特效_闪电";
         while(_loc1_ > 0)
         {
            if(Math.random() > 0.2)
            {
               _loc2_ = myX + (Math.random() - 0.5) * 10;
               _loc3_ = myY + (Math.random() - 0.5) * 10 * 0.7;
               _loc4_ = myZ + Math.random() * height * 0.5;
               _loc10_ = Math.random() * Math.PI * 2;
               _loc11_ = Math.random() * 1 + 2;
               _loc5_ = Math.cos(_loc10_) * _loc11_;
               _loc6_ = Math.sin(_loc10_) * _loc11_ * 0.7;
               _loc7_ = Math.random() * 2 + 2;
               $EffectChuck.chuck(_name,_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_,20,60,NaN,1,_loc12_,20);
            }
            _loc1_--;
         }
      }
      
      protected function chuckland(param1:Number = 30) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc2_:String = "land";
         while(param1 > 0)
         {
            if(Math.random() > 0.1)
            {
               _loc3_ = myX + (Math.random() - 0.5) * 10;
               _loc4_ = myY + (Math.random() - 0.5) * 10 * 0.7;
               _loc5_ = myZ;
               _loc11_ = Math.atan2(_loc4_ - myY,_loc3_ - myX);
               _loc12_ = NumberObject.distanceXY(_loc3_ - myX,_loc4_ - myY);
               _loc6_ = Math.cos(_loc11_) * _loc12_ * 0.3;
               _loc7_ = Math.sin(_loc11_) * _loc12_ * 0.1;
               _loc8_ = (20 - _loc12_) * (Math.random() * 0.3 + 0.2);
               _loc13_ = Math.random() * 0.5;
               $EffectChuck.chuck(_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_,_loc8_,20,0,_loc13_);
            }
            param1--;
         }
      }
      
      public function moveXYZ(param1:Number, param2:Number, param3:Number) : void
      {
         _postVec.x = param1;
         _postVec.y = param2;
         _postVec.z = param3;
         realXYEvent();
      }
      
      protected function moveToEnemyXYZ(param1:Number = 0, param2:Number = 0, param3:Number = 0, param4:Number = Infinity) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Boolean = false;
         if(null != _myEnemy)
         {
            _loc5_ = _myEnemy.myX + param1 * scaleX;
            _loc6_ = true;
            if(Math.abs(_loc5_ - myX) > param4)
            {
               _loc5_ = NumberObject.sign(_loc5_ - myX) * param4 + myX;
               _loc6_ = false;
            }
            _postVec.x = _loc5_;
            if(!_myEnemy.isMT() && _loc6_)
            {
               _postVec.y = _myEnemy.myY + param2;
            }
            else
            {
               _postVec.y = myY + param2;
            }
            _postVec.z = _myEnemy.myZ + param3;
            realXYEvent();
         }
      }
      
      protected function realXYEvent() : void
      {
         x = myX = _postVec.x;
         y = _postVec.y - _postVec.z;
         myY = _postVec.y;
         myZ = _postVec.z;
         if(null != _map)
         {
            _map.x = myX + _mapXoffset;
            _map.y = myY + _mapYoffset;
         }
      }
      
      public function isDead() : Boolean
      {
         return _state.isDead;
      }
      
      public function isUnfind() : Boolean
      {
         return _isUnfind;
      }
      
      public function callHelp(param1:String, param2:Point) : Boolean
      {
         return false;
      }
      
      public function isInMap() : Boolean
      {
         var _loc1_:Boolean = false;
         return Map2$5D.rectangle.contains(myX,myY);
      }
      
      public function isInScreen(param1:Number = 1, param2:Number = NaN) : Boolean
      {
         if(isNaN(param2))
         {
            param2 = param1;
         }
         return CameraBy2D.isInScreen(myX,myY,param1,param2);
      }
      
      public function addProps(param1:TypeProps) : void
      {
         if(param1.money != 0)
         {
            Data.score += 1 * Data.level * Data.scoreMul;
         }
         if(param1.exp != 0)
         {
            Data.score += 5 * Data.level * Data.scoreMul;
         }
         if(param1.hp != 0)
         {
            _health.hp += param1.hp;
            if(_health.hp_total < _health.hp)
            {
               _health.hp = _health.hp_total;
            }
            Data.score += 2 * Data.level * Data.scoreMul;
         }
      }
      
      public function getState() : String
      {
         var _loc1_:String = null;
         if(null != _state)
         {
            _loc1_ = _state.state;
         }
         return _loc1_;
      }
      
      public function isMT() : Boolean
      {
         return _MT;
      }
      
      public function deleteMe() : void
      {
         if(null != parent)
         {
            parent.removeChild(this);
         }
         if(null != _map)
         {
            if(null != _map.parent)
            {
               _map.parent.removeChild(_map);
            }
         }
         _map = null;
         _takeEnemy = null;
         _myEnemy = null;
         removeUpdate();
         removeShadow();
      }
   }
}
