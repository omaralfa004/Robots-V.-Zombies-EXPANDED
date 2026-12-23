package com.eweb.gus.supers.moves
{
   import com.eweb.gus.$EffectChuck;
   import com.eweb.gus.$EffectShake;
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.ControlEffect;
   import com.eweb.gus.controls.ControlSound;
   import com.eweb.gus.controls.ControlStaticFunction;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.supers.Moves;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.supers.moves.criters.ais.enemys.EBuild;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.types.TypeBulletInfo;
   import fl.motion.easing.Cubic;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import gs.TweenMax;
   import universals.gus.ControlManage;
   import universals.gus.NumberObject;
   
   public class Bullet extends Moves
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      private var _info:TypeBulletInfo;
      
      private var _once:Boolean;
      
      private var _jEnemy:Enemy;
      
      public function Bullet(param1:MovieClip, param2:String, param3:TypeBulletInfo)
      {
         super();
         manage.push(this);
         _view = param1;
         addChild(param1);
         _name = param2;
         _info = param3;
         _state.state = _state.M_FLY;
         init();
         _speed = 5;
         gotoFrame("stand");
      }
      
      override protected function addUpdate() : void
      {
         manage.push_update(this);
      }
      
      override protected function removeUpdate() : void
      {
         manage.splice_update(this);
      }
      
      override public function updateEvent() : void
      {
         if(_info.move_type != 9)
         {
            super.updateEvent();
         }
         if(!_pause)
         {
            findspeedEvent();
         }
      }
      
      protected function findspeedEvent() : void
      {
         if(null != _info)
         {
            this["speedType" + _info.move_type.toString()]();
         }
      }
      
      protected function attackArea() : void
      {
         var _loc1_:Array = null;
         var _loc2_:SuperObject = null;
         var _loc3_:Number = NaN;
         if(null != _info)
         {
            _loc1_ = ControlStaticFunction.getEnemy(_info.attack_enemy_item);
            _loc3_ = 0;
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc3_];
               if(_loc2_ != null)
               {
                  if(!_loc2_.isDead())
                  {
                     if(_loc2_.getState() != "fly")
                     {
                        if(NumberObject.distanceXY(_loc2_.myX - myX,_loc2_.myY - myY) < _info.attack_area_radius)
                        {
                           _loc2_.beBeaten(ControlStaticFunction.bulletToAttack(_info));
                        }
                     }
                  }
               }
               _loc3_++;
            }
            if(!isNaN(_info.attack_shaketime))
            {
               $EffectShake.addShake(Data.cont,_info.attack_shakeX,_info.attack_shakeY,_info.attack_shaketime);
               Data.cont_back2.addChild($EffectChuck.chuck("black_land",myX,myY,myZ,0,0,0,300,0));
               chuckland();
            }
         }
      }
      
      private function speedType1() : void
      {
         var _loc1_:Number = NaN;
         if(null != _view)
         {
            if(_view.width == 0)
            {
               _view.graphics.clear();
               _view.graphics.lineStyle(Math.random() * 0.5 + 0.5,16776149);
               _view.graphics.moveTo(0,0);
               _loc1_ = 0;
               while(_loc1_ < 500)
               {
                  if(Math.round(Math.random()))
                  {
                     _view.graphics.lineTo(Math.cos(_info.bullet_angle) * _loc1_,Math.sin(_info.bullet_angle) * _loc1_);
                  }
                  else
                  {
                     _view.graphics.moveTo(Math.cos(_info.bullet_angle) * _loc1_,Math.sin(_info.bullet_angle) * _loc1_);
                  }
                  _loc1_ += 10;
               }
            }
         }
      }
      
      private function speedType2() : void
      {
         var _loc1_:Number = NaN;
         rotation = Math.atan2(_postVec.speedY,_postVec.speedX) * 180 / Math.PI;
         if(_postVec.posX == 0 && _postVec.posY == 0)
         {
            findPost();
            _postVec.posX += (Math.random() - 0.5) * 20;
            _postVec.posY += (Math.random() - 0.5) * 14;
            _loc1_ = Math.atan2(_postVec.posY - myY,_postVec.posX - myX);
            _postVec.speedX = Math.cos(_loc1_) * _info.bullet_speed;
            _postVec.speedY = Math.sin(_loc1_) * _info.bullet_speed;
            _postVec.speedZ = -myZ / (NumberObject.distanceXY(_postVec.posX - myX,_postVec.posY - myY) / _info.bullet_speed);
         }
         if(Map2$5D.isWorldInfo(myX,myY).height >= myZ)
         {
            ControlEffect.addAttackEffect(_name,ControlEffect.ATK_DIE,myX,myY,myZ,1,0);
            ControlSound.addAttackSound(_name,ControlSound.ATK_DIE);
            attackArea();
            justFrame("die1");
            if(_actionframe.finished)
            {
               deleteMe();
            }
         }
      }
      
      private function speedType3() : void
      {
         rotation += 30;
         if(_state.isFly())
         {
            jumpAction(null,5);
            findPost();
            _postVec.speedX = (_postVec.posX - myX) / (20 + NumberObject.speedStep(5,0.5,myZ,20));
            _postVec.speedY = (_postVec.posY - myY) / (20 + NumberObject.speedStep(5,0.5,myZ,20));
         }
         if(_state.isStand())
         {
            ControlEffect.addAttackEffect(_name,ControlEffect.ATK_DIE,myX,myY,myZ,1,0);
            ControlSound.addAttackSound(_name,ControlSound.ATK_DIE);
            attackArea();
            justFrame("die1");
            if(_actionframe.finished)
            {
               deleteMe();
            }
         }
      }
      
      private function speedType4() : void
      {
         rotation = Math.atan2(-_postVec.speedZ,_postVec.speedX) * 180 / Math.PI;
         if(_state.isFly())
         {
            jumpAction(null,-5);
            _postVec.speedX = _speed * (Math.random() * 0.5 + 0.6) * NumberObject.sign(_postVec.speedX);
         }
         if(_state.isStand())
         {
            ControlEffect.addAttackEffect(_name,ControlEffect.ATK_DIE,myX,myY,myZ,1,0);
            ControlSound.addAttackSound(_name,ControlSound.ATK_DIE);
            attackArea();
            justFrame("die1");
            if(_actionframe.finished)
            {
               deleteMe();
            }
         }
      }
      
      private function speedType5() : void
      {
         rotation = Math.atan2(_postVec.speedY - _postVec.speedZ,_postVec.speedX) * 180 / Math.PI;
         if(_state.isFly())
         {
            jumpAction(null,5);
            findPost();
            _postVec.speedX = (_postVec.posX - myX) / (20 + NumberObject.speedStep(5,0.5,myZ,20));
            _postVec.speedY = (_postVec.posY - myY) / (20 + NumberObject.speedStep(5,0.5,myZ,20));
         }
         if(_state.isStand())
         {
            ControlEffect.addAttackEffect(_name,ControlEffect.ATK_DIE,myX,myY,myZ,1,0);
            ControlSound.addAttackSound(_name,ControlSound.ATK_DIE);
            attackArea();
            justFrame("die1");
            if(_actionframe.finished)
            {
               deleteMe();
            }
         }
      }
      
      private function speedType6() : void
      {
         rotation = Math.atan2(_postVec.speedY - _postVec.speedZ,_postVec.speedX) * 180 / Math.PI;
         if(null != _info)
         {
            findPost();
            _postVec.speedZ = -Math.sin(_info.bullet_anglez) * _info.bullet_speed;
            _postVec.speedX = Math.cos(_info.bullet_anglez) * _info.bullet_speed;
         }
      }
      
      private function speedType7() : void
      {
         var _loc1_:Sprite = null;
         if(null != _info)
         {
            if(!_once)
            {
               _once = true;
               jumpAction("stand",0);
            }
            if(_state.isStand())
            {
               if(_name == "Bullet_9")
               {
                  _loc1_ = ControlEffect.addAttackEffect(_name,ControlEffect.ATK_DIE,myX,myY,myZ,1,0);
                  Data.cont_object.parent.parent.addChild(_loc1_.parent);
               }
               else
               {
                  ControlEffect.addAttackEffect(_name,ControlEffect.ATK_DIE,myX,myY,myZ,1,0);
               }
               ControlSound.addAttackSound(_name,ControlSound.ATK_DIE);
               attackArea();
               justFrame("die1");
               if(_actionframe.finished)
               {
                  deleteMe();
               }
            }
            if(rotation < 90)
            {
               rotation += 5;
            }
         }
      }
      
      private function speedType8() : void
      {
         var _loc1_:Number = NaN;
         rotation = Math.atan2(_postVec.speedY,_postVec.speedX) * 180 / Math.PI;
         if(_postVec.posX == 0 && _postVec.posY == 0)
         {
            findPost();
            _state.state = _state.M_FLY;
            _postVec.posX += (Math.random() - 0.5) * 20;
            _postVec.posY += (Math.random() - 0.5) * 14;
            _loc1_ = Math.atan2(_postVec.posY - myY,_postVec.posX - myX);
            _postVec.speedX = Math.cos(_loc1_) * _info.bullet_speed;
            _postVec.speedY = Math.sin(_loc1_) * _info.bullet_speed;
         }
         if(Map2$5D.isWorldInfo(myX,myY).height >= myZ)
         {
            ControlEffect.addAttackEffect(_name,ControlEffect.ATK_DIE,myX,myY,myZ,1,0);
            ControlSound.addAttackSound(_name,ControlSound.ATK_DIE);
            attackArea();
            gotoFrame("die1");
            if(_actionframe.finished)
            {
               deleteMe();
            }
         }
      }
      
      private function speedType9() : void
      {
         var _loc1_:Number = NaN;
         if(!_jEnemy)
         {
            _jEnemy = getEnemys();
            if(_jEnemy)
            {
               _loc1_ = (_jEnemy.myX - myX) * 0.7;
               if(_jEnemy as EBuild)
               {
                  TweenMax.to(this,0,{
                     "bezierThrough":[{
                        "x":_jEnemy.myX,
                        "y":_jEnemy.myZ + 300
                     }],
                     "orientToBezier":true,
                     "ease":Cubic.easeIn,
                     "onUpdate":jUpdaye,
                     "onComplete":oncompl
                  });
               }
               else if(_jEnemy.getState() == "fly")
               {
                  TweenMax.to(this,1,{
                     "bezierThrough":[{
                        "x":myX + (_loc1_ < 10 ? 10 : _loc1_),
                        "y":myY - 50
                     },{
                        "x":_jEnemy.myX,
                        "y":_jEnemy.myZ
                     }],
                     "orientToBezier":true,
                     "ease":Cubic.easeIn,
                     "onUpdate":jUpdaye,
                     "onComplete":oncompl
                  });
               }
               else
               {
                  _loc1_ = (_jEnemy.myX - myX) * 0.3;
                  TweenMax.to(this,0.5,{
                     "bezierThrough":[{
                        "x":myX + (_loc1_ < 2 ? 2 : _loc1_),
                        "y":myY - 30
                     },{
                        "x":_jEnemy.myX,
                        "y":_jEnemy.myZ + _jEnemy.myY
                     }],
                     "orientToBezier":true,
                     "ease":Cubic.easeIn,
                     "onUpdate":jUpdaye,
                     "onComplete":oncompl
                  });
               }
            }
            else
            {
               deleteMe();
            }
         }
      }
      
      private function speedType10() : void
      {
         var _loc1_:Number = NaN;
         if(!_jEnemy)
         {
            _jEnemy = getEnemys();
            if(_jEnemy)
            {
               _loc1_ = (_jEnemy.myX - myX) * 0.7;
               TweenMax.to(this,0.25,{
                  "bezierThrough":[{
                     "x":_jEnemy.myX + (Math.random() * 50 * Math.random() < 0.5 ? 1 : -1),
                     "y":_jEnemy.myZ + (Math.random() * 50 * Math.random() < 0.5 ? 1 : -1)
                  }],
                  "orientToBezier":true,
                  "ease":Cubic.easeIn,
                  "onUpdate":jUpdaye,
                  "onComplete":oncompl
               });
            }
            else
            {
               deleteMe();
            }
         }
      }
      
      private function jUpdaye() : void
      {
         if(!parent)
         {
            return;
         }
         myX = myY = myZ = 0;
         if(Math.random() < 0.5)
         {
            ControlEffect.addEffect("特效_烟尘",x,y,0,1,rotation);
         }
      }
      
      private function oncompl() : void
      {
         var _loc1_:TypeBulletInfo = null;
         var _loc2_:TypeAttack = null;
         if(!parent)
         {
            return;
         }
         if(_jEnemy.getState() != "fly" && _name == "bullet_2")
         {
            ControlEffect.addAttackEffect("bullet_1",ControlEffect.ATK_DIE,this.x,this.y,0,1,0);
         }
         else
         {
            ControlEffect.addAttackEffect(_name,ControlEffect.ATK_DIE,this.x,this.y,0,1,0);
         }
         ControlSound.addAttackSound(_name,ControlSound.ATK_DIE);
         $EffectShake.addShake(Data.cont,5,5,5);
         if(_jEnemy)
         {
            _loc1_ = new TypeBulletInfo();
            _loc1_.shoot_effect = null;
            if(_jEnemy.getState() != "fly")
            {
               _loc1_.attack_hp = _info.attack_hp * 0.05;
               _loc1_.attack_area_radius = 5;
               _loc1_.attack_shakeX = 1;
               _loc1_.attack_shaketime = 2;
            }
            else
            {
               _loc1_.attack_hp = _info.attack_hp;
               _loc1_.attack_area_radius = 20;
               _loc1_.attack_shakeX = 3;
               _loc1_.attack_shaketime = 5;
            }
            _loc1_.attack_shakeY = 1;
            _loc1_.bullet_view_name = "Bullet_1";
            _loc1_.move_type = 3;
            _loc2_ = ControlStaticFunction.bulletToAttack(_loc1_);
            _loc2_.attack_white = 10;
            if(!_jEnemy.isDead())
            {
               _jEnemy.beBeaten(_loc2_);
            }
            deleteMe();
            addSound("SFX_空中击中" + int(Math.random() * 3 + 1));
         }
      }
      
      private function getEnemys() : Enemy
      {
         return _info.attack_enemy as Enemy;
      }
      
      protected function findPost() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_info != null)
         {
            if(_info.attack_enemy != null)
            {
               if(_postVec.posX == 0 && _postVec.posY == 0 && _postVec.posZ == 0)
               {
                  _postVec.posX = _info.attack_enemy.x + (Math.random() - 0.5) * _info.bullet_excursion;
                  _postVec.posY = _info.attack_enemy.y + (Math.random() - 0.5) * _info.bullet_excursion * 0.7;
               }
            }
         }
         return _loc1_;
      }
      
      private function moveToEnemy(param1:Number) : void
      {
         if(null != _info)
         {
            if(null != _info.attack_enemy)
            {
               moveXYZ(_info.attack_enemy["myX"] + param1,_info.attack_enemy["myY"] + Math.random() * param1 * NumberObject.random(0.5,-0.5),myZ);
            }
         }
      }
      
      private function changeMoveType(param1:Number) : void
      {
         if(null != _info)
         {
            _info.move_type = param1;
         }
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
                     throw §§pop().§§slot[1];
               }
            }
         }
         else
         {
            this[functionName]();
         }
      }
      
      override public function deleteMe() : void
      {
         super.deleteMe();
         manage.splice(this);
      }
   }
}
