package com.eweb.gus.supers.moves.criters.ais
{
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.controls.Create;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.DesignInfoAttack;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.supers.moves.criters.AIControl;
   import com.eweb.gus.supers.moves.criters.ais.allied.ABuildGun;
   import com.eweb.gus.supers.moves.criters.ais.enemys.EBuild;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.types.TypeBulletInfo;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.Event;
   import flash.filters.GlowFilter;
   import flash.display.Shape;
   import flash.filters.GlowFilter;
   import flash.geom.ColorTransform;
   import universals.gus.ControlManage;
   import universals.gus.NumberObject;
   
   public class Allied extends AIControl
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
      
      public static var superChargeFrames:int = 0;
      
      public static var pendingAssassinTargets:Array = [];
      
      public static var pendingFortressTargetX:Number = -1;
      
      public static const SUICIDE_BOMBER:String = "Enemy_10";
      
      public static const SUPER_CHARGER:String = "Enemy_11";
      
      public static const ASSASSIN:String = "Enemy_12";
      
      public static const MOBILE_FORTRESS:String = "Enemy_13";
      
      public static const AXE_VANGUARD:String = "Enemy_14";
      
      public static const VEHICLE_PLATOON:String = "Enemy_15";
      
      private static const ASSASSIN_STRIKE_RANGE:Number = 18;
      
      private static const ASSASSIN_STRIKE_FRAMES:int = 14;
      
      private static const ASSASSIN_DECOY_HP:Number = 10;
      
      private static const TUNNEL_X:Number = 650;
      
      private static const FORTRESS_SCALE:Number = 0.5 * 1.5;
      
      private static const FORTRESS_STOP_X:Number = 600;
      
      private static const FORTRESS_BARRIER_OFFSET_X:Number = 45;
      
      private static const FORTRESS_BARRIER_MAX_X:Number = 625;
      
      private static const FORTRESS_BARRIER_Y:Number = 379;
      
      private static const FORTRESS_BARRIER_HP_RATIO:Number = 0.65;
      
      private var _gotoMoveOff:Boolean;
      
      private var _detonated:Boolean;
      
      private var _assassinTargets:Array;
      
      private var _strikeWait:int;
      
      private var _decoy:Boolean;
      
      private var _deployed:Boolean;
      
      private var _deployTicks:int = 0;
      
      private var _fortressBarrier:ABuildGun;
      
      private var _fortressTargetX:Number = FORTRESS_STOP_X;
      
      public static function isExperimental(param1:String) : Boolean
      {
         return param1 == SUICIDE_BOMBER || param1 == SUPER_CHARGER || param1 == ASSASSIN || param1 == MOBILE_FORTRESS || param1 == AXE_VANGUARD || param1 == VEHICLE_PLATOON;
      }
      
      public static function markAssassinTarget(param1:Enemy, param2:Boolean) : void
      {
         param1._isAssassinMarked = param2;
         param1.transform.colorTransform = param2 ? new ColorTransform(1.45,0.35,0.35,1,95,0,0,0) : new ColorTransform();
         param1.filters = param2 ? [new GlowFilter(16721960,0.95,8,8,3)] : [];
      }
      
      public static function releasePendingAssassinTargets() : void
      {
         var _loc1_:Enemy = null;
         for each(_loc1_ in pendingAssassinTargets)
         {
            markAssassinTarget(_loc1_,false);
         }
         pendingAssassinTargets = [];
      }
      
      public function Allied(param1:MovieClip, param2:String)
      {
         super();
         _view = param1;
         _name = param2;
         addChild(_view);
         manage.push(this);
         _enemyitem = [Enemy];
         _type = "allied";
         _speed *= Data.enemyInfo.getSpeedMul();
         param1.scaleX = param1.scaleY = 0.5;
         init();
         gotoFrame("stand");
         if(isExperimental(param2))
         {
            setupExperimental();
         }
      }
      
      private function setupExperimental() : void
      {
         _view.filters = [ControlSYS.unitTint(_name)];
         switch(_name)
         {
            case SUPER_CHARGER:
               _view.filters = [ControlSYS.unitTint(_name),ControlSYS.chargeGlow()];
               ControlSYS.superCharge();
               break;
            case ASSASSIN:
               _assassinTargets = pendingAssassinTargets;
               pendingAssassinTargets = [];
               break;
            case MOBILE_FORTRESS:
               _view.scaleX = _view.scaleY = FORTRESS_SCALE;
               if(pendingFortressTargetX > 0)
               {
                  _fortressTargetX = pendingFortressTargetX;
                  pendingFortressTargetX = -1;
               }
         }
      }
      
      override public function init() : void
      {
         super.init();
         _lookfar *= Data.enemyInfo.getAttackLong();
      }
      
      override protected function addUpdate() : void
      {
         manage.push_update(this);
      }
      
      override protected function removeUpdate() : void
      {
         manage.splice_update(this);
      }
      
      override public function beBeaten(param1:TypeAttack) : void
      {
         var _loc2_:Number = NaN;
         super.beBeaten(param1);
         if(isDead() && !_gotoMoveOff)
         {
            _loc2_ = Level.getEnemyPeopleByName(_name);
            Data.gameInfo.people.add(-_loc2_);
         }
         if(_name == SUICIDE_BOMBER)
         {
            suicideBomberBeaten(param1);
         }
         else if(_name == ASSASSIN && isDead())
         {
            releaseAssassinTargets();
         }
         else if(_name == VEHICLE_PLATOON && isDead() && !_deployed)
         {
            _deployed = true;
            Create.CAllied(["Enemy_1","Person",Math.max(40,myX - 34),myY,0,1,""]);
            Create.CAllied(["Enemy_1","Person",myX,myY,0,1,""]);
            Create.CAllied(["Enemy_2","Person",Math.min(640,myX + 10),Math.max(250,myY - 6),0,1,""]);
         }
      }
      
      override protected function AIEvent() : void
      {
         if(_name == ASSASSIN && !_decoy)
         {
            assassinAI();
            return;
         }
         if(_name == ASSASSIN && _decoy && !isDead())
         {
            if(assassinAerialAttack())
            {
               return;
            }
         }
         if(_name == MOBILE_FORTRESS && _deployTicks > 0 && !isDead())
         {
            --_deployTicks;
            _actionframe.label = "deploy";
            _actionframe.play = true;
            return;
         }
         if(_name == MOBILE_FORTRESS && _deployed && !_walkAble && !isDead())
         {
            if(_fortressBarrier == null || _fortressBarrier.isDead() || _fortressBarrier.parent == null)
            {
               _fortressBarrier = null;
               _walkAble = true;
            }
         }
         if(_name == MOBILE_FORTRESS && !_deployed && !isDead() && myX >= _fortressTargetX)
         {
            deployFortress();
            return;
         }
         super.AIEvent();
      }
      
      private function suicideBomberBeaten(param1:TypeAttack) : void
      {
         var _loc2_:TypeBulletInfo = null;
         var _loc3_:TypeAttack = null;
         if(_detonated || !(param1.attacker is Enemy))
         {
            return;
         }
         _detonated = true;
         _loc2_ = DesignInfoAttack.clone("Skill","skill_3");
         _loc2_.attack_enemy_item = [Enemy];
         Create.CBullet([myX + 8 * scaleX,myY,4],_loc2_);
         if(!isDead())
         {
            _loc3_ = new TypeAttack();
            _loc3_.attack_hp = _health.hp;
            beBeaten(_loc3_);
         }
      }
      
      private function assassinAI() : void
      {
         var _loc1_:Enemy = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(_decoy || isDead())
         {
            return;
         }
         pruneAssassinTargets();
         if(_assassinTargets.length == 0)
         {
            becomeDecoy();
            return;
         }
         if(_strikeWait > 0)
         {
            --_strikeWait;
            return;
         }
         _loc1_ = nearestAssassinTarget();
         _loc2_ = _loc1_.myX - myX;
         _loc3_ = _loc1_.myY - myY;
         _loc4_ = NumberObject.distanceXY(_loc2_,_loc3_);
         if(_loc2_ != 0)
         {
            scaleX = NumberObject.sign(_loc2_);
         }
         var strikeRange:Number = _loc1_.getState() == "fly" ? 95 : ASSASSIN_STRIKE_RANGE;
         if(_loc4_ <= strikeRange && _loc1_.myX <= TUNNEL_X)
         {
            assassinStrike(_loc1_);
            return;
         }
         if(_loc1_.myX > TUNNEL_X && myX >= TUNNEL_X - 20)
         {
            halt();
            return;
         }
         _postVec.speedX = _loc2_ / _loc4_ * _speed;
         _postVec.speedY = _loc3_ / _loc4_ * _speed;
         _state.state = _state.M_WALK;
         gotoFrame("walk");
      }
      
      private function pruneAssassinTargets() : void
      {
         var _loc2_:Enemy = null;
         var _loc1_:int = int(_assassinTargets.length - 1);
         while(_loc1_ >= 0)
         {
            _loc2_ = _assassinTargets[_loc1_];
            if(_loc2_.isDead() || null == _loc2_.parent)
            {
               _assassinTargets.splice(_loc1_,1);
            }
            _loc1_--;
         }
      }
      
      private function nearestAssassinTarget() : Enemy
      {
         var _loc2_:Enemy = null;
         var _loc1_:Enemy = _assassinTargets[0];
         for each(_loc2_ in _assassinTargets)
         {
            if(Math.abs(_loc2_.myX - myX) < Math.abs(_loc1_.myX - myX))
            {
               _loc1_ = _loc2_;
            }
         }
         return _loc1_;
      }
      
      private function halt() : void
      {
         _postVec.speedX = _postVec.speedY = 0;
         _state.state = _state.M_STAND;
         gotoFrame("stand");
      }
      
      private function assassinStrike(param1:Enemy) : void
      {
         var _loc2_:TypeAttack = new TypeAttack();
         _loc2_.attack_hp = param1.getHealthHP() + 1;
         _loc2_.attacker = this;
         _postVec.speedX = _postVec.speedY = 0;
         _state.state = _state.M_STAND;
         justFrame("s_attack1");
         addSound("SFX_异能兵攻击");
         if(param1.getState() == "fly")
         {
            throwShuriken(param1);
         }
         param1.beBeaten(_loc2_);
         markAssassinTarget(param1,false);
         _strikeWait = ASSASSIN_STRIKE_FRAMES;
      }

      private function assassinAerialAttack() : Boolean
      {
         var list:Array = Enemy.manage.rawItem;
         var i:int = 0;
         var foe:Enemy = null;
         var best:Enemy = null;
         var bestDist:Number = 145;
         var dx:Number = 0;
         while(i < list.length)
         {
            foe = list[i] as Enemy;
            if(foe != null && !foe.isDead() && !foe.isUnfind() && foe.getState() == "fly" && foe.myX <= TUNNEL_X)
            {
               dx = Math.abs(foe.myX - myX);
               if(dx < bestDist)
               {
                  bestDist = dx;
                  best = foe;
               }
            }
            i++;
         }
         if(best == null)
         {
            return false;
         }
         if(_strikeWait > 0)
         {
            --_strikeWait;
            _postVec.speedX = _postVec.speedY = 0;
            return true;
         }
         scaleX = NumberObject.sign(best.myX - myX) || 1;
         _postVec.speedX = _postVec.speedY = 0;
         _state.state = _state.M_STAND;
         justFrame("s_attack1");
         addSound("SFX_异能兵攻击");
         throwShuriken(best);
         var atk:TypeAttack = new TypeAttack();
         atk.attack_hp = 3 * Data.enemyInfo.getAttackMul();
         atk.attacker = this;
         best.beBeaten(atk);
         _strikeWait = 18;
         return true;
      }

      private function throwShuriken(param1:Enemy) : void
      {
         if(Data.cont_object == null || param1 == null)
         {
            return;
         }
         var sh:Shape = new Shape();
         sh.filters = [new GlowFilter(16720432,0.85,5,5,2,1)];
         var sx:Number = myX + 12 * scaleX;
         var sy:Number = myY - 26;
         var tx:Number = param1.x;
         var ty:Number = param1.y - 12;
         var dx:Number = tx - sx;
         var dy:Number = ty - sy;
         var dist:Number = Math.max(1,Math.sqrt(dx * dx + dy * dy));
         var ux:Number = dx / dist;
         var uy:Number = dy / dist;
         var px:Number = -uy;
         var py:Number = ux;
         Data.cont_object.addChild(sh);
         var step:int = 0;
         var totalSteps:int = 5;
         var onShurikenTick:Function = function(e:Event):void
         {
            ++step;
            var tHead:Number = Math.min(1,step / (totalSteps - 1));
            var tTail:Number = Math.max(0,tHead - 0.5);
            var x0:Number = sx + dx * tTail;
            var y0:Number = sy + dy * tTail;
            var x1:Number = sx + dx * tHead;
            var y1:Number = sy + dy * tHead;
            var am:Number = step < totalSteps ? 1 : 0.4;
            sh.graphics.clear();
            sh.graphics.beginFill(16720432,0.68 * am);
            sh.graphics.moveTo(x0,y0);
            sh.graphics.lineTo(x1 - ux * 4 + px * 2.5,y1 - uy * 4 + py * 2.5);
            sh.graphics.lineTo(x1,y1);
            sh.graphics.lineTo(x1 - ux * 4 - px * 2.5,y1 - uy * 4 - py * 2.5);
            sh.graphics.endFill();
            sh.graphics.lineStyle(1,16769505,0.9 * am);
            sh.graphics.beginFill(16729680,0.95 * am);
            sh.graphics.moveTo(x1 + ux * 6,y1 + uy * 6);
            sh.graphics.lineTo(x1 - ux * 2 + px * 2.2,y1 - uy * 2 + py * 2.2);
            sh.graphics.lineTo(x1 - ux * 8,y1 - uy * 8);
            sh.graphics.lineTo(x1 - ux * 2 - px * 2.2,y1 - uy * 2 - py * 2.2);
            sh.graphics.endFill();
            if(step >= totalSteps)
            {
               sh.removeEventListener(Event.ENTER_FRAME,onShurikenTick);
               if(sh.parent != null)
               {
                  sh.parent.removeChild(sh);
               }
            }
         };
         sh.addEventListener(Event.ENTER_FRAME,onShurikenTick);
      }
      
      private function becomeDecoy() : void
      {
         _decoy = true;
         _walkAble = true;
         _isUnfind = false;
         _strikeWait = 0;
         scaleX = 1;
         _postVec.speedX = _postVec.speedY = 0;
         _state.normlstate = _state.N_NORMAL;
         _state.state = _state.M_STAND;
         gotoFrame("stand");
      }
      
      private function releaseAssassinTargets() : void
      {
         var _loc1_:Enemy = null;
         for each(_loc1_ in _assassinTargets)
         {
            markAssassinTarget(_loc1_,false);
         }
         _assassinTargets = [];
      }
      
      private function deployFortress() : void
      {
         _deployed = true;
         _walkAble = false;
         _deployTicks = 18;
         standDone();
         _actionframe.label = "deploy";
         _actionframe.play = true;
         var _loc1_:ABuildGun = Create.CAllied(["BuildGun_3","BuildGun",Math.min(myX + FORTRESS_BARRIER_OFFSET_X,FORTRESS_BARRIER_MAX_X),FORTRESS_BARRIER_Y,1,1]) as ABuildGun;
         _fortressBarrier = _loc1_;
         if(null != _loc1_)
         {
            _loc1_.makeFortressBarrier(FORTRESS_BARRIER_HP_RATIO);
         }
      }
      
      override public function gotoMove() : void
      {
         super.gotoMove();
         if(_customBitmap != null)
         {
            _view.filters = [];
         }
         _gotoMoveOff = true;
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         if(_pause)
         {
         }
      }
      
      override protected function dummyFrameEvent() : void
      {
         super.dummyFrameEvent();
         if(superChargeFrames > 0 && !isDead())
         {
            super.dummyFrameEvent();
            if(null != _mc && _actionframe.play && _mc.currentFrame < _mc.totalFrames)
            {
               _mc.gotoAndPlay(_mc.currentFrame + 1);
            }
         }
      }
      
      override protected function addSound(param1:String) : void
      {
         if(param1 == "SFX_异能兵攻击")
         {
            param1 += int(Math.random() * 4 + 1);
         }
         super.addSound(param1);
      }
      
      override public function deleteMe() : void
      {
         var _loc1_:Number = NaN;
         if(_name == ASSASSIN)
         {
            releaseAssassinTargets();
         }
         super.deleteMe();
         manage.splice(this);
         if(!isDead() && !_gotoMoveOff)
         {
            _loc1_ = Level.getEnemyPeopleByName(_name);
            Data.gameInfo.people.add(-_loc1_);
         }
      }
      
      override protected function standAttack() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_name == "Enemy_5")
         {
            _loc1_ = flyAttack();
            if(_loc1_)
            {
               return _loc1_;
            }
            return super.standAttack();
         }
         return super.standAttack();
      }
      
      private function flyAttack() : Boolean
      {
         var _loc2_:Array = null;
         var _loc1_:Array = getFlyEnemy();
         if(_loc1_)
         {
            var _loc3_:int = 0;
            var _loc4_:* = _attackinfo;
            for each(_loc2_ in _loc4_)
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
                     if(Math.random() < _loc2_[3])
                     {
                        gotoFrame("c_attack1");
                     }
                     break;
                  case _loc2_[1] == "fly" && _state.isFly():
                     if(Math.random() < _loc2_[3])
                     {
                        gotoFrame(_loc2_[0]);
                     }
               }
               _attack_wait = Math.floor(Math.random() * 0.25 * _attack_wait_total);
               return true;
            }
         }
         return false;
      }
      
      private function landAttack() : Boolean
      {
         var _loc2_:Array = null;
         var _loc1_:Array = getLandEnemy();
         if(_loc1_)
         {
            var _loc3_:int = 0;
            var _loc4_:* = _attackinfo;
            for each(_loc2_ in _loc4_)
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
                     if(Math.random() < _loc2_[3] * 0.5)
                     {
                        gotoFrame(_loc2_[0]);
                     }
                     break;
                  case _loc2_[1] == "fly" && _state.isFly():
                     if(Math.random() < _loc2_[3])
                     {
                        gotoFrame(_loc2_[0]);
                     }
               }
               _attack_wait = Math.floor(Math.random() * 0.25 * _attack_wait_total);
               return true;
            }
         }
         return false;
      }
      
      override protected function findEnemyAction(param1:Number = 0, param2:Number = 0) : Array
      {
         if(myX < 10 && _name != "BuildGun_1")
         {
            return null;
         }
         var _loc3_:Array = getFlyEnemy();
         if(_name == "Enemy_5" && Boolean(_loc3_))
         {
            return _loc3_;
         }
         return super.findEnemyAction(param1,param2);
      }
   }
}
