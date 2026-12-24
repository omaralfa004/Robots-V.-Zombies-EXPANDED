package com.eweb.gus.supers.moves.criters
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.controls.ControlStaticFunction;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.map.MapInfo;
   import com.eweb.gus.supers.moves.Criter;
   import com.eweb.gus.supers.moves.criters.ais.Allied;
   import com.eweb.gus.supers.moves.criters.ais.enemys.EBuild;
   import flash.geom.Point;
   import gs.TweenMax;
   import universals.gus.NumberObject;
   
   public class AIControl extends Criter
   {
       
      
      protected var _wait:Number = 0;
      
      protected var _wait_total:Number = 50;
      
      protected var _throwAble:Boolean = true;
      
      protected var _quickFire:Number = 0;
      
      protected var _callJust:Boolean = false;
      
      public var isHelp:int = 0;
      
      private var _JmovespeedY:Number;
      
      private var _isSpeedY:Boolean;
      
      private var _jMovePoint:Point;
      
      private var _waveValue:Number;
      
      public function AIControl()
      {
         super();
         addShadow();
         _attack_wait = Math.floor(Math.random() * _attack_wait_total);
         _wait = Math.floor(_wait_total * Math.random());
         _JmovespeedY = Math.random() * 0.1;
         if(_JmovespeedY < 0.02)
         {
            _JmovespeedY = 0.02;
         }
         _waveValue = Math.random() * 10 * (Math.random() < 0.5 ? 1 : -1);
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         if(!_pause)
         {
            AIEvent();
         }
      }
      
      protected function quickFireEvent() : void
      {
         if(!isDead())
         {
            if(_quickFire > 0)
            {
               --_quickFire;
               if(null != _view)
               {
                  if(_quickFire % 2 == 0)
                  {
                     _view.transform.colorTransform = COLOR.normalColor;
                  }
                  else
                  {
                     _view.transform.colorTransform = COLOR.fizzColor;
                  }
               }
               if(_attack_wait < _attack_wait_total)
               {
                  _attack_wait = _attack_wait_total;
               }
               if(_wait < _wait_total)
               {
               }
            }
         }
      }
      
      protected function AIEvent() : void
      {
         if(_actionframe.finished)
         {
            switch(true)
            {
               case standAI():
               case walkAI():
               case runAI():
               case flyAI():
            }
         }
      }
      
      protected function standAI() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_state.isStand())
         {
            if(!standAttack())
            {
               if((_name == "Enemy_6" || _name == "Enemy_15") && standDone())
               {
                  return _loc1_;
               }
               if(null == findEnemyAction())
               {
                  if(++_wait >= _wait_total)
                  {
                     if(!jumpDone())
                     {
                        if(resumeStandDone())
                        {
                           if(Math.round(Math.random()))
                           {
                              walkDone() || flyDone();
                           }
                           else
                           {
                              flyDone() || walkDone();
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      protected function walkAI() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_state.isWalk())
         {
            _loc1_ = true;
            findBlockWritePost(10);
            findBlockWritePost(200);
            overPost();
            myMoveY();
            if(!_callJust)
            {
               if(isInMap())
               {
                  if(null != findEnemyAction() || Boolean(_postVec.blocktypeX))
                  {
                     if(Math.random() <= 0.5)
                     {
                        standDone();
                        return _loc1_;
                     }
                  }
               }
            }
            if(_moveAble)
            {
               if(Math.random() <= 0.03)
               {
                  if(moveAction())
                  {
                     gotoFrame("move");
                     _state.state = "stand";
                     _postVec.speedX = 0;
                     _postVec.speedY = 0;
                     _postVec.speedZ = 0;
                  }
               }
            }
            if(myY < 270 || myY > 330)
            {
               speed([NaN,NaN]);
            }
         }
         return _loc1_;
      }
      
      public function gotoMove() : void
      {
         walkDone();
         flyDone();
         if(this is Criter && !(this is Allied))
         {
            (this as Criter).setFastTier(true);
         }
         TweenMax.to(_view,0,{"colorMatrixFilter":{"hue":280}});
      }
      
      private static var _frontTick:int = -1;
      
      private static var _frontAlly:SuperObject = null;
      
      private static var _frontEnemy:SuperObject = null;

      private static function getFrontmost(param1:Array, param2:Boolean) : SuperObject
      {
         if(_frontTick != ControlSYS.tickCount)
         {
            _frontTick = ControlSYS.tickCount;
            _frontAlly = null;
            _frontEnemy = null;
         }
         var cached:SuperObject = param2 ? _frontAlly : _frontEnemy;
         if(cached != null)
         {
            return cached;
         }
         var best:SuperObject = param1.length > 0 ? (param1[0] as SuperObject) : null;
         var i:int = 0;
         var len:int = int(param1.length);
         var cur:SuperObject = null;
         var nm:String = null;
         while(i < len)
         {
            cur = param1[i] as SuperObject;
            if(cur != null && !cur.isDead() && !cur.isUnfind())
            {
               nm = cur.getName();
               if(nm != null && (nm.indexOf("Enemy") != -1 || nm.indexOf("Zombie") != -1))
               {
                  if(best == null || (param2 ? best.myX < cur.myX : best.myX > cur.myX))
                  {
                     best = cur;
                  }
               }
            }
            i++;
         }
         if(param2)
         {
            _frontAlly = best;
         }
         else
         {
            _frontEnemy = best;
         }
         return best;
      }

      private function myMoveY() : void
      {
         if(!_isMoveY)
         {
            return;
         }
         var _loc1_:Array = ControlStaticFunction.getEnemyRef(_enemyitem);
         if(_loc1_.length == 0)
         {
            return;
         }
         var _loc2_:SuperObject = getFrontmost(_loc1_,_loc1_[0] is Allied);
         var minY:Number = Level.isWinter() ? 270 : 264;
         var maxY:Number = Level.isWinter() ? 328 : 334;
         if(!_loc2_ || Math.abs(_loc2_.myX - myX) > 150)
         {
            jMoveRanmdY();
         }
         else
         {
            if(!_jMovePoint)
            {
               _jMovePoint = new Point(0,myY);
            }
            var targetY:Number = Math.max(minY,Math.min(maxY,_loc2_.myY + _waveValue));
            speed([NaN,(targetY - myY) * _JmovespeedY]);
         }
         if(myY <= minY && _postVec.speedY < 0 || myY >= maxY && _postVec.speedY > 0)
         {
            speed([NaN,0]);
         }
      }
      
      private function jMoveRanmdY() : void
      {
         if(!_jMovePoint)
         {
            return;
         }
         if(myY != _jMovePoint.y)
         {
            speed([NaN,(_jMovePoint.y - myY) * _JmovespeedY]);
         }
      }
      
      private function moveAction() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Array = null;
         if(_myEnemy == null)
         {
            _loc2_ = findEnemyAction(200,0);
            if(null != _loc2_)
            {
               _loc1_ = true;
               _myEnemy = _loc2_[0];
            }
         }
         else if(!_myEnemy.isDead())
         {
            _loc1_ = true;
         }
         else
         {
            _myEnemy = null;
         }
         return _loc1_;
      }
      
      protected function runAI() : Boolean
      {
         return false;
      }
      
      protected function flyAI() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:SuperObject = null;
         var _loc3_:Array = null;
         if(_state.isFly())
         {
            _loc1_ = true;
            findFlySpeedAction();
            if(standAttack())
            {
               _postVec.speedX = 0;
               _postVec.speedY = 0;
               _postVec.speedZ = 0;
            }
         }
         return _loc1_;
      }
      
      protected function findFlySpeedAction() : Boolean
      {
         var _loc1_:Boolean = true;
         if(NumberObject.distanceXY(_postVec.posY - myY,_postVec.posX - myX) > _speed)
         {
            _postVec.temp = Math.atan2(_postVec.posY - myY,_postVec.posX - myX);
            _postVec.speedX = Math.cos(_postVec.temp) * _speed * speed_slow;
            _postVec.speedY = Math.sin(_postVec.temp) * _speed * speed_slow;
         }
         else
         {
            _postVec.speedX = 0;
            _postVec.speedY = 0;
            _loc1_ = false;
         }
         if(Math.abs(_postVec.posZ - myZ) < _speed)
         {
            _postVec.speedZ = 0;
         }
         else
         {
            _postVec.speedZ = _speed;
         }
         return _loc1_;
      }
      
      protected function standAttack() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         if(isInMap())
         {
            _loc3_ = findEnemyAction();
            if(null != _loc3_)
            {
               var _loc4_:Boolean = false;
               var _loc5_:SuperObject = null;
               for each(_loc5_ in _loc3_)
               {
                  if(_loc5_.getState() == "fly")
                  {
                     _loc4_ = true;
                     break;
                  }
               }
               if(_name != "Enemy_5" && _findState && _findState.indexOf("fly") != -1 && (_loc3_[0].getState() == "fly" || (_name == "Enemy_4" && _loc4_)))
               {
                  if(Boolean(_loc3_[0] as EBuild) && _name == "Enemy_4" && !_loc4_)
                  {
                     gotoFrame("s_attack1");
                  }
                  else
                  {
                     gotoFrame("c_attack1");
                  }
                  _attack_wait = Math.floor(Math.random() * 0.25 * _attack_wait_total);
                  _loc1_ = true;
               }
               else
               {
                  for each(_loc2_ in _attackinfo)
                  {
                     switch(true)
                     {
                        case _loc2_[1] == "creep" && _state.isCreep():
                           if(Math.random() < _loc2_[3])
                           {
                              gotoFrame(_loc2_[0]);
                           }
                           break;
                        case _loc2_[1] == "squat" && _state.isSquat():
                           if(Math.random() < _loc2_[3])
                           {
                              gotoFrame(_loc2_[0]);
                           }
                           break;
                        case _loc2_[1] == "stand" && _state.isStand() && !_state.isSquat() && !_state.isCreep():
                           if(_loc2_[3])
                           {
                              gotoFrame(_loc2_[0]);
                           }
                           break;
                        case _loc2_[1] == "fly" && _state.isFly():
                           if(Math.random() < _loc2_[3])
                           {
                              gotoFrame(_loc2_[0]);
                           }
                           break;
                     }
                     _attack_wait = Math.floor(Math.random() * 0.25 * _attack_wait_total);
                     _loc1_ = true;
                  }
                  if(Data.enemyInfo.py_throwAble1)
                  {
                     if(isHasLabel(_view,"throw1"))
                     {
                        if(_throwAble)
                        {
                           if(Math.random() < 0.2)
                           {
                              gotoFrame("throw1");
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      protected function walkDone(param1:Boolean = false) : Boolean
      {
         var _loc2_:Boolean = false;
         if(_walkAble)
         {
            _loc2_ = true;
            if(Math.abs(_postVec.posX) == Map2$5D.Width * 1.5 || _postVec.posX == 0 || param1)
            {
               _postVec.posX = scaleX * Map2$5D.Width * 1.5;
               _postVec.posY = myY;
            }
            _postVec.temp = Math.atan2(_postVec.posY - myY,_postVec.posX - myX);
            _postVec.speedX = Math.cos(_postVec.temp) * _speed * speed_slow;
            _postVec.speedY = Math.sin(_postVec.temp) * _speed * speed_slow;
            _state.normlstate = _state.N_NORMAL;
            _state.state = _state.M_WALK;
            gotoFrame("walk");
         }
         return _loc2_;
      }
      
      protected function flyDone(param1:Boolean = false) : Boolean
      {
         var _loc2_:Boolean = false;
         if(_flyAble)
         {
            _loc2_ = true;
            gotoFrame("fly");
            _postVec.posX = scaleX * Map2$5D.Width * 1.5;
            _postVec.posY = myY;
            _postVec.posZ = 150;
            _postVec.temp = Math.atan2(_postVec.posY - myY,_postVec.posX - myX);
            _postVec.speedX = Math.cos(_postVec.temp) * _speed * speed_slow;
            _postVec.speedY = Math.sin(_postVec.temp) * _speed * speed_slow;
            _postVec.speedZ = (_postVec.posZ - myZ) / 100;
            _state.normlstate = _state.N_NORMAL;
            _state.state = _state.M_FLY;
         }
         return _loc2_;
      }
      
      protected function standDone() : Boolean
      {
         var _loc1_:Boolean = false;
         switch(true)
         {
            case !isHasLabel(_view,"stand") && isHasLabel(_view,"squat"):
               _state.normlstate = _state.N_SQUAT;
               gotoFrame("squat_ready");
               break;
            case _postVec.blocktypeX == 2 || Math.random() < 0.3 || !isHasLabel(_view,"creep"):
               _state.normlstate = _state.N_NORMAL;
               gotoFrame("stand");
               break;
            case isHasLabel(_view,"creep"):
               _state.normlstate = _state.N_CREEP;
               gotoFrame("creep_ready");
         }
         _postVec.speedX = _postVec.speedY = 0;
         _state.state = _state.M_STAND;
         _wait = _wait_total;
         if(_callJust)
         {
            _callJust = false;
            _wait = 0;
         }
         return _loc1_;
      }
      
      protected function resumeStandDone() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_state.isSquat())
         {
            gotoFrame("squat_resume");
            _state.normlstate = _state.N_NORMAL;
         }
         if(_state.isCreep())
         {
            gotoFrame("creep_resume");
            _state.normlstate = _state.N_NORMAL;
         }
         if(_actionframe.finished)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      protected function jumpDone() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:MapInfo = Map2$5D.isWorldInfo(myX + _speed * scaleX,myY);
         if(_loc2_.height > myZ)
         {
            _loc1_ = true;
            _postVec.speedX = _speed * scaleX * 0.5 * speed_slow;
            findBlockWritePost(10);
            _state.normlstate = _state.N_NORMAL;
            jumpAction("jumpblock",5);
         }
         return _loc1_;
      }
      
      protected function runDone() : Boolean
      {
         return false;
      }
      
      protected function overPost() : void
      {
         if(NumberObject.distanceXY(myX - _postVec.posX,myY - _postVec.posY) <= NumberObject.distanceXY(_postVec.speedX,_postVec.speedY))
         {
            if(_callJust)
            {
               standDone();
            }
            else
            {
               walkDone(true);
            }
         }
      }
      
      protected function attackAction() : Boolean
      {
         return false;
      }
      
      protected function findSpeed() : Boolean
      {
         return false;
      }
      
      override protected function doFunction(param1:String, param2:*) : void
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
      
      public function setAble(param1:String) : void
      {
         if(null != param1)
         {
         }
      }
   }
}
