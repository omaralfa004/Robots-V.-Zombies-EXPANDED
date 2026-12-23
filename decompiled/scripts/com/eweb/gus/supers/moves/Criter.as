package com.eweb.gus.supers.moves
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.ControlEffect;
   import com.eweb.gus.controls.ControlStaticFunction;
   import com.eweb.gus.controls.CountTime;
   import com.eweb.gus.controls.Create;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.DesignInfoAttack;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.supers.Moves;
   import com.eweb.gus.supers.moves.criters.ais.allied.ABuild;
   import com.eweb.gus.supers.moves.criters.ais.enemys.EBuild;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.types.TypeBulletInfo;
   import flash.display.Sprite;
   import flash.geom.Point;
   import universals.gus.NumberObject;
   
   public class Criter extends Moves
   {
       
      
      protected var _attack_wait:Number = 0;
      
      protected var _attack_wait_total:Number = 50;
      
      public function Criter()
      {
         super();
      }
      
      override public function init() : void
      {
         super.init();
         _lookfar = Math.random() * _lookfar * 0.2 + _lookfar * 0.8;
         if(null != _view)
         {
            _map = _view["map"];
            if(null != _map)
            {
               _mapXoffset = _map.x;
               _mapYoffset = _map.y;
               Map2$5D.addObjectMap(_map);
            }
         }
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         if(!_pause)
         {
            normalEvent();
            clearEvent();
         }
      }
      
      protected function normalEvent() : void
      {
         if(_actionframe.finished)
         {
            if(_state.isStand())
            {
               switch(true)
               {
                  case _state.isCreep():
                     gotoFrame("creep");
                     break;
                  case _state.isSquat():
                     gotoFrame("squat");
                     break;
                  default:
                     gotoFrame("stand");
               }
            }
            if(_state.isFly())
            {
               gotoFrame("fly");
            }
         }
      }
      
      protected function clearEvent() : void
      {
         if(myX > Map2$5D.Width + 50 || myX < -50)
         {
            if(NumberObject.sign(myX) == scaleX)
            {
               deleteMe();
            }
         }
      }
      
      protected function randomshoot(param1:Number, param2:Sprite = null) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Point = null;
         var _loc5_:Array = null;
         var _loc6_:SuperObject = null;
         var _loc7_:TypeBulletInfo = DesignInfoAttack.clone(_name,_actionframe.label,param1);
         var _loc8_:Number = (Math.random() - 0.5) * 40;
         if(null == param2)
         {
            if(null != _mc)
            {
               param2 = _mc;
            }
         }
         if(null != stage)
         {
            if(null != param2)
            {
               if(null != param2["point"])
               {
                  _loc4_ = new Point(param2["point"].x,param2["point"].y);
                  _loc4_ = param2.localToGlobal(_loc4_);
                  _loc4_ = Data.cont_object.globalToLocal(_loc4_);
                  _loc5_ = findEnemyAction();
                  if(null != _loc5_)
                  {
                     _loc6_ = _loc5_[Math.floor(_loc5_.length * Math.random())];
                     _loc7_.bullet_angle = Math.atan2(_loc6_.myY - myY + _loc8_,_loc6_.myX - myX);
                     _loc7_.attack_enemy = _loc6_;
                     _loc7_.bullet_shooter = this;
                     if(Math.random() < 0.4)
                     {
                     }
                     if(Math.random() < 0.5)
                     {
                        ControlEffect.addEffect(_loc7_.shoot_effect,_loc4_.x,myY + 1,myY - _loc4_.y,scaleX);
                     }
                     if(_loc6_.getState() == "fly")
                     {
                        if(_name == "Enemy_1")
                        {
                           _loc7_.attack_hp *= 1;
                        }
                        else if(_name == "Enemy_2")
                        {
                           _loc7_.attack_hp *= 1.5;
                        }
                        else if(_name == "Enemy_3")
                        {
                           _loc7_.attack_hp *= 2;
                        }
                     }
                     _loc6_.beBeaten(ControlStaticFunction.bulletToAttack(_loc7_));
                  }
               }
            }
         }
         return _loc3_;
      }
      
      protected function shoot(param1:Number, param2:Sprite = null) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Point = null;
         var _loc5_:Array = null;
         var _loc6_:SuperObject = null;
         var _loc7_:TypeBulletInfo = DesignInfoAttack.clone(_name,_actionframe.label,param1);
         var _loc8_:Number = (Math.random() - 0.5) * 40;
         if(null == param2)
         {
            if(null != _mc)
            {
               param2 = _mc;
            }
         }
         if(null != stage)
         {
            if(null != param2)
            {
               if(null != param2["point"])
               {
                  _loc4_ = new Point(param2["point"].x,param2["point"].y);
                  _loc4_ = param2.localToGlobal(_loc4_);
                  _loc4_ = Data.cont_object.globalToLocal(_loc4_);
                  _loc5_ = findEnemyAction();
                  if(null != _loc5_)
                  {
                     _loc6_ = _loc5_[Math.floor(_loc5_.length * Math.random())];
                     _loc7_.bullet_angle = Math.atan2(_loc6_.myY - myY + _loc8_,_loc6_.myX - myX);
                     _loc7_.bullet_anglez = param2["point"].rotation * Math.PI / 180;
                     if(-1 == scaleX)
                     {
                        _loc7_.bullet_anglez = 3.14 - _loc7_.bullet_anglez;
                     }
                     _loc7_.attack_enemy = _loc6_;
                     _loc7_.bullet_shooter = this;
                     _loc7_.attack_enemy_item = _enemyitem.slice();
                     Create.CBullet([_loc4_.x,myY,myY - _loc4_.y],_loc7_);
                     ControlEffect.addEffect(_loc7_.shoot_effect,_loc4_.x,myY + 1,myY - _loc4_.y,scaleX);
                  }
                  else if(_name == "Enemy_4")
                  {
                     ControlEffect.addEffect(_loc7_.shoot_effect,_loc4_.x,myY + 1,myY - _loc4_.y,scaleX);
                  }
               }
            }
         }
         return _loc3_;
      }
      
      protected function Jshoot(param1:Number, param2:Sprite = null) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Point = null;
         var _loc5_:Array = null;
         var _loc6_:SuperObject = null;
         var _loc7_:TypeBulletInfo = DesignInfoAttack.clone(_name,_actionframe.label,param1);
         var _loc8_:Number = (Math.random() - 0.5) * 40;
         if(null == param2)
         {
            if(null != _mc)
            {
               param2 = _mc;
            }
         }
         if(null != stage)
         {
            if(null != param2)
            {
               if(null != param2["point"])
               {
                  _loc4_ = new Point(param2["point"].x,param2["point"].y);
                  _loc4_ = param2.localToGlobal(_loc4_);
                  _loc4_ = Data.cont_object.globalToLocal(_loc4_);
                  _loc5_ = findEnemyAction();
                  if(null != _loc5_)
                  {
                     _loc6_ = _loc5_[Math.floor(_loc5_.length * Math.random())];
                     _loc7_.bullet_angle = Math.atan2(_loc6_.myY - myY + _loc8_,_loc6_.myX - myX);
                     _loc7_.attack_enemy = _loc6_;
                     _loc7_.bullet_shooter = this;
                     ControlEffect.addEffect(_loc7_.shoot_effect,_loc4_.x,myY + 1,myY - _loc4_.y,scaleX);
                     _loc6_.beBeaten(ControlStaticFunction.bulletToAttack(_loc7_));
                  }
               }
            }
         }
         return _loc3_;
      }
      
      protected function JgotoFrame(param1:String) : void
      {
         _view.gotoAndStop(param1);
      }
      
      protected function lineshoot(param1:Number, param2:Sprite = null) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Point = null;
         var _loc5_:Array = null;
         var _loc6_:SuperObject = null;
         var _loc9_:Number = NaN;
         var _loc7_:TypeBulletInfo = DesignInfoAttack.clone(_name,_actionframe.label,param1);
         var _loc8_:Number = (Math.random() - 0.5) * 80;
         if(null == param2)
         {
            if(null != _mc)
            {
               param2 = _mc;
            }
         }
         if(null != stage)
         {
            if(null != param2)
            {
               if(null != param2["point"])
               {
                  _loc4_ = new Point(param2["point"].x,param2["point"].y);
                  _loc4_ = param2.localToGlobal(_loc4_);
                  _loc4_ = Data.cont_object.globalToLocal(_loc4_);
                  _loc5_ = findEnemyAction();
                  _loc9_ = Number(param2["point"].rotation);
                  if(null != _loc5_)
                  {
                     _loc6_ = _loc5_[Math.floor(_loc5_.length * Math.random())];
                     _loc7_.bullet_angle = Math.atan2(_loc6_.myY - myY + _loc8_,_loc6_.myX - myX);
                     _loc7_.attack_enemy = _loc6_;
                     _loc7_.bullet_shooter = this;
                     _loc6_.beBeaten(ControlStaticFunction.bulletToAttack(_loc7_));
                  }
                  ControlEffect.addEffect(_loc7_.shoot_effect,_loc4_.x,_loc4_.y + myZ,myZ,scaleX);
                  ControlEffect.addEffect("特效_机枪扫地",_loc4_.x + _postVec.speedX * 30,_loc4_.y + myZ + _loc8_,0,scaleX);
               }
            }
         }
         return _loc3_;
      }
      
      protected function attack(param1:Number = 1) : void
      {
         var _loc4_:SuperObject = null;
         var _loc2_:TypeAttack = DesignInfoAttack.clone(_name,_actionframe.label,param1);
         var _loc3_:Array = findEnemyAction();
         _loc2_.attacker = this;
         for each(_loc4_ in _loc3_)
         {
            _loc4_.beBeaten(_loc2_);
         }
         _loc2_.deleteMe();
      }
      
      protected function findEnemyAction(param1:Number = 0, param2:Number = 0) : Array
      {
         var _loc5_:SuperObject = null;
         var _loc3_:Array = [];
         var _loc4_:Array = ControlStaticFunction.getEnemy(_enemyitem);
         if(isInMap())
         {
            for each(_loc5_ in _loc4_)
            {
               if(!_loc5_.isDead())
               {
                  if(!_loc5_.isUnfind())
                  {
                     if(!(!(_loc5_ as EBuild) && _loc5_.myX > 650))
                     {
                        if(Math.abs(_loc5_.myX - myX) <= _lookfar + param1)
                        {
                           if(Math.abs(_loc5_.myY - myY) <= _lockwidth + param2 || _loc5_.isMT())
                           {
                              if(NumberObject.sign(_loc5_.myX - myX) == scaleX)
                              {
                                 if(_loc5_.isInMap())
                                 {
                                    if(_findState == null || _loc5_.isMT() || _findState.indexOf(_loc5_.getState()) != -1)
                                    {
                                       _loc3_.push(_loc5_);
                                       if(!(_loc5_ as EBuild) && !(_loc5_ as ABuild))
                                       {
                                          break;
                                       }
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         if(0 == _loc3_.length)
         {
            _loc3_ = null;
         }
         if(null != _loc3_)
         {
            if(scaleX == 1)
            {
               _loc3_.sortOn(["myX"],[Array.NUMERIC | Array.DESCENDING]);
            }
            else
            {
               _loc3_.sortOn(["myX"],[Array.NUMERIC]);
            }
         }
         return _loc3_;
      }
      
      protected function getFlyEnemy() : Array
      {
         var _loc1_:Array = null;
         var _loc3_:SuperObject = null;
         var _loc2_:Array = ControlStaticFunction.getEnemy(_enemyitem);
         if(isInMap())
         {
            for each(_loc3_ in _loc2_)
            {
               if(!_loc3_.isDead())
               {
                  if(!_loc3_.isUnfind())
                  {
                     if(_loc3_.getState() == "fly")
                     {
                        if(!(_loc3_ as EBuild))
                        {
                           if(Math.abs(_loc3_.myX - myX) <= _lookfar)
                           {
                              if(_loc3_.myX <= 650)
                              {
                                 if(!_loc1_)
                                 {
                                    _loc1_ = [_loc3_];
                                 }
                                 else if(_loc1_[0].myX > _loc3_.myX)
                                 {
                                    _loc1_[0] = _loc3_;
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      protected function getLandEnemy() : Array
      {
         var _loc1_:Array = null;
         var _loc3_:SuperObject = null;
         var _loc2_:Array = ControlStaticFunction.getEnemy(_enemyitem);
         if(isInMap())
         {
            for each(_loc3_ in _loc2_)
            {
               if(!_loc3_.isDead())
               {
                  if(!_loc3_.isUnfind())
                  {
                     if(_loc3_.getState() != "fly")
                     {
                        if(Math.abs(_loc3_.myX - myX) <= _lookfar)
                        {
                           if(_loc3_.myX <= 650)
                           {
                              if(!_loc1_)
                              {
                                 _loc1_ = [_loc3_];
                              }
                              else if(_loc1_[0].myX > _loc3_.myX)
                              {
                                 _loc1_[0] = _loc3_;
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      override public function beBeaten(param1:TypeAttack) : void
      {
         var label:String = null;
         var attackInfo:TypeAttack = param1;
         super.beBeaten(attackInfo);
         if(!isDead())
         {
            if(_break_list.length > 0)
            {
               if(_health.hp <= _health.hp_total - _health.hp_total / (_break_list.length + 1))
               {
                  label = String(_break_list[_break_list.length - Math.floor(_health.hp / _health.hp_total * _break_list.length + 1)]);
                  if(_actionframe.label != label)
                  {
                     justFrame(label);
                  }
               }
            }
         }
         if(isDead())
         {
            switch(true)
            {
               case _state.isCreep():
                  justFrame("c_die1");
                  break;
               case _state.isSquat():
                  justFrame("q_die1");
                  break;
               default:
                  justFrame("s_die1");
            }
            if(this.parent)
            {
               this.parent.setChildIndex(this,0);
            }
            if(_name != "BuildGun_1" && _name != "BuildGun_2" && _name != "BuildGun_3")
            {
               if(_name == "Zombie_5")
               {
                  Data.cont_object.addChildAt(this,0);
                  if(Data.pause)
                  {
                     new CountTime(10,function():*
                     {
                        if(Boolean(_view) && Boolean(_view.mc))
                        {
                           _view.mc.stop();
                        }
                     });
                  }
               }
               _state.isFly() || removeShadow();
               _state.state = _state.M_JUMP;
            }
            else
            {
               if(_name == "BuildGun_1")
               {
                  addEffect("特效_爆炸3",0,0,0);
               }
               else if(_name == "BuildGun_2")
               {
                  addEffect("特效_爆炸3",0,0,0);
               }
               deleteMe();
            }
         }
      }
      
      override public function deleteMe() : void
      {
         super.deleteMe();
      }
      
      protected function findBlockWritePost(param1:Number) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         if(Map2$5D.isWorldInfo(myX + _postVec.speedX * param1,myY + _postVec.speedY * param1,[_map]).getIsAround())
         {
            _loc3_ = myX + _postVec.speedX * param1;
            _loc4_ = myY + _postVec.speedY * param1;
            _loc5_ = 30;
            while(true)
            {
               if(Math.abs(_postVec.speedX) > Math.abs(_postVec.speedY))
               {
                  if(!Map2$5D.isWorldInfo(_loc3_,_loc4_ + _loc5_,[_map]).getIsAround())
                  {
                     _loc4_ += _loc5_;
                     break;
                  }
                  if(!Map2$5D.isWorldInfo(_loc3_,_loc4_ - _loc5_,[_map]).getIsAround())
                  {
                     _loc4_ -= _loc5_;
                     break;
                  }
               }
               else
               {
                  if(!Map2$5D.isWorldInfo(_loc3_ + _loc5_,_loc4_,[_map]).getIsAround())
                  {
                     _loc3_ += _loc5_;
                     break;
                  }
                  if(!Map2$5D.isWorldInfo(_loc3_ - _loc5_,_loc4_,[_map]).getIsAround())
                  {
                     _loc3_ -= _loc5_;
                     break;
                  }
               }
               _loc5_ += 30;
            }
            _postVec.posX = _loc3_;
            _postVec.posY = _loc4_;
            _postVec.temp = Math.atan2(_postVec.posY - myY,_postVec.posX - myX);
            _postVec.speedX = Math.cos(_postVec.temp) * _speed;
            _postVec.speedY = Math.sin(_postVec.temp) * _speed;
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      override public function moveXYZ(param1:Number, param2:Number, param3:Number) : void
      {
         super.moveXYZ(param1,param2,param3);
         shadowEvent();
      }
      
      protected function giveProps() : Props
      {
         return null;
      }
   }
}
