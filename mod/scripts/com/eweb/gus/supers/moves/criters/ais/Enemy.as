package com.eweb.gus.supers.moves.criters.ais
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.ControlEffect;
   import com.eweb.gus.controls.ControlLevel;
   import com.eweb.gus.controls.ControlSound;
   import com.eweb.gus.controls.Create;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.supers.moves.criters.AIControl;
   import com.eweb.gus.supers.moves.criters.Commander;
   import com.eweb.gus.supers.moves.criters.PlanControl;
   import com.eweb.gus.types.TypeAttack;
   import flash.display.MovieClip;
   import universals.gus.ControlManage;
   
   public class Enemy extends AIControl
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
      
      public static var isBoss:Boolean;
      
      public static var bossX:int;
       
      
      private var _getAlOff:Boolean;
      
      private var _getAlcount:int;
      
      private var _summonCooldown:int = 96;
      
      private var _moveSpeedOff:Boolean;
      
      private var _diveRolled:Boolean = false;
      
      private var _diving:Boolean = false;
      
      private var _diveLanded:Boolean = false;
      
      private var _xpDmgAcc:Number = 0;
      
      public function Enemy(param1:MovieClip, param2:String)
      {
         super();
         _view = param1;
         _name = param2;
         addChild(_view);
         manage.push(this);
         _enemyitem = [Allied,Commander];
         _type = "enemy";
         cacheAsBitmap = true;
         _view.cacheAsBitmap = true;
         init();
         gotoFrame("stand");
         if(_name == "Zombie_6" || _name == "Zombie_8")
         {
            _getAlOff = true;
            _moveSpeedOff = true;
            isBoss = true;
         }
         else if(_name == "Zombie_9" || _name == "Zombie_10")
         {
            _moveSpeedOff = true;
            isBoss = true;
         }
         _wait = 0;
      }
      
      override public function init() : void
      {
         super.init();
         if(_name == "Zombie_9" && Data.level >= 10)
         {
            _health.hp_total = _health.hp = 1250;
         }
         _health.experience = Level.enemyXPObject[_name];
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
         var _loc3_:String = null;
         if(myX > 650 && !ControlLevel.checkCreate)
         {
            return;
         }
         if(null != param1.attacker && param1.attacker.scaleX == -1 && param1.attacker is PlanControl)
         {
            param1.attack_hp *= 0.5;
         }
         var _loc4_:Number = _health != null ? _health.hp : 0;
         super.beBeaten(param1);
         if(_name == "Zombie_8" || _name == "Zombie_9" || _name == "Zombie_10")
         {
            var _loc5_:Number = Math.max(0,_loc4_ - Math.max(0,_health.hp));
            if(_loc5_ > 0)
            {
               _xpDmgAcc += _loc5_;
               var _loc6_:int = int(_xpDmgAcc);
               if(_loc6_ > 0)
               {
                  _xpDmgAcc -= _loc6_;
                  Data.gameInfo.xp.add(_loc6_);
               }
            }
         }
         if(_name == "Zombie_6" || _name == "Zombie_8")
         {
            if(_name == "Zombie_6")
            {
               Data.gameInfo.xp.add(_isFastTier ? _health.experience * 2 : _health.experience);
            }
            if(_health.hp <= 1000)
            {
               _view.hp.jmask.scaleX = _health.hp / 1000;
            }
            else
            {
               _view.mp.jmask.scaleX = _health.hp / _health.hp_total;
            }
         }
         if(isDead())
         {
            _loc2_ = _health.experience;
            if(_name == "Zombie_6" || _name == "Zombie_8")
            {
               _view.hp.visible = false;
            }
            if(_name != "Zombie_8" && _name != "Zombie_9" && _name != "Zombie_10")
            {
               if(isBoss)
               {
                  _loc2_ *= 10;
               }
               else
               {
                  _loc2_ *= 1;
               }
               if(_isFastTier)
               {
                  _loc2_ *= 2;
               }
               Data.gameInfo.xp.add(_loc2_);
               chuckNum("XP+" + _loc2_.toString(),3407871,8);
            }
            if(Math.random() < 1)
            {
               giveProps();
            }
            _loc3_ = null;
            if(param1.attacker is SuperObject)
            {
               _loc3_ = (param1.attacker as SuperObject).getName();
            }
            ControlLevel.setKill(_loc3_,_name);
         }
      }
      
      override protected function addSound(param1:String) : void
      {
         if(param1 == "SFX_僵尸死亡")
         {
            param1 += int(Math.random() * 4 + 1);
         }
         super.addSound(param1);
      }
      
      override protected function AIEvent() : void
      {
         if(_name == "Zombie_10" && _customSummonTick > 0 && !isDead())
         {
            _postVec.speedX = 0;
            return;
         }
         if(_moveSpeedOff && myX > 580 && !isDead())
         {
            _state.state = _state.M_WALK;
            gotoFrame("walk");
            return;
         }
         super.AIEvent();
      }

      override public function updateEvent() : void
      {
         super.updateEvent();
         if(!_pause)
         {
            if(_getAlOff)
            {
               getAlEnemy();
            }
         }
         if(_moveSpeedOff)
         {
            if(myX > 580)
            {
               _postVec.speedX = -2;
            }
            else
            {
               _moveSpeedOff = false;
               _postVec.speedX = 0;
               if(!isDead())
               {
                  standDone();
               }
            }
         }
         if(_name == "Zombie_7" && !isDead())
         {
            var allies:Array = Allied.manage.rawItem;
            var ai:int = 0;
            var ally:Allied = null;
            var nearAlly:Allied = null;
            var nearDist:Number = 9999;
            var distX:Number = 0;
            while(ai < allies.length)
            {
               ally = allies[ai] as Allied;
               if(ally != null && !ally.isDead() && !ally.isUnfind())
               {
                  distX = Math.abs(ally.myX - myX);
                  if(distX < nearDist)
                  {
                     nearDist = distX;
                     nearAlly = ally;
                  }
               }
               ai++;
            }
            if(!_diveLanded)
            {
               if(!_diving && nearAlly != null && nearDist <= 95)
               {
                  _diving = true;
               }
               if(_diving)
               {
                  _postVec.z = Math.max(0,_postVec.z - 8);
                  myZ = _postVec.z;
                  if(nearAlly != null)
                  {
                     if(Math.abs(nearAlly.myY - myY) > 4)
                     {
                        _postVec.y += nearAlly.myY > myY ? 2 : -2;
                        myY = _postVec.y;
                     }
                  }
                  if(_postVec.z <= 0)
                  {
                     _diveLanded = true;
                     _diving = false;
                     _flyAble = false;
                     _walkAble = true;
                     _state.state = _state.M_STAND;
                     if(parent != Data.cont_object && Data.cont_object != null)
                     {
                        Data.cont_object.addChild(this);
                     }
                  }
               }
            }
            if(_diveLanded && !_diveRolled && nearAlly != null && nearDist <= 35)
            {
               _diveRolled = true;
               if(Math.random() < 1 / 3)
               {
                  ai = 0;
                  while(ai < allies.length)
                  {
                     ally = allies[ai] as Allied;
                     if(ally != null && !ally.isDead() && Math.abs(ally.myX - myX) <= 45 && Math.abs(ally.myY - myY) <= 45)
                     {
                        ally.beBeaten(new TypeAttack({"attack_hp":20,"attacker":this}));
                     }
                     ai++;
                  }
                  ControlEffect.addEffect("特效_火箭筒爆炸",myX,myY,0,1);
                  ControlSound.addSound("SFX_爆炸");
                  beBeaten(new TypeAttack({"attack_hp":999999}));
               }
            }
         }
         if(_name == "Zombie_10" && !isDead() && !_pause && !_moveSpeedOff)
         {
            if(_customSummonTick > 0)
            {
               _postVec.speedX = 0;
               if(_customSummonTick == 14)
               {
                  ControlSound.addSound("SFX_机枪兵攻击4");
                  var si:int = 0;
                  var syOffsets:Array = [-18,0,18];
                  while(si < 3)
                  {
                     var sy:Number = Math.max(180,Math.min(440,myY + syOffsets[si]));
                     Create.CEnemy(["Zombie_11","Person",Math.min(640,myX + 24 + si * 12),sy,0,-1],true);
                     si++;
                  }
               }
               --_customSummonTick;
            }
            else if(_summonCooldown > 0)
            {
               --_summonCooldown;
            }
            else
            {
               _customSummonTick = 28;
               _summonCooldown = 480;
            }
         }
         if(_name == "Zombie_6" || _name == "Zombie_8" || _name == "Zombie_9" || _name == "Zombie_10")
         {
            bossX = myX;
            if(_name != "Zombie_9" && _name != "Zombie_10" && _health.hp <= 1000 && _view != null && _view.mp != null && _view.mp.jmask != null)
            {
               if(_view.mp.jmask.scaleX > 0)
               {
                  _view.mp.jmask.scaleX -= 0.02;
               }
               else
               {
                  _view.mp.jmask.scaleX = 0;
                  _view.mp.visible = false;
               }
            }
         }
      }
      
      private function getAlEnemy() : void
      {
         if(_getAlcount / 24 % 20 == 0)
         {
            ControlLevel.armySOS(Math.round(Math.random() * 18) + 1);
         }
         ++_getAlcount;
      }
      
      override public function deleteMe() : void
      {
         super.deleteMe();
         manage.splice(this);
         if(_name == "Zombie_6" || _name == "Zombie_8" || _name == "Zombie_9" || _name == "Zombie_10")
         {
            isBoss = false;
         }
      }
   }
}
