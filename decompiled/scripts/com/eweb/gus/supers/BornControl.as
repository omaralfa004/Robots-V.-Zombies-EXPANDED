package com.eweb.gus.supers
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.Create;
   import com.eweb.gus.datas.DesignInfoAttack;
   import com.eweb.gus.supers.moves.criters.Commander;
   import com.eweb.gus.supers.moves.criters.ais.Allied;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.types.TypeBulletInfo;
   import flash.geom.Point;
   import universals.gus.ControlManage;
   
   public class BornControl extends SuperObject
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      public function BornControl(param1:String)
      {
         super();
         _name = "born";
         manage.push(this);
         init();
         gotoFrame(param1);
         _enemyitem = [Enemy,Allied,Commander];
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
         super.updateEvent();
         if(!_pause)
         {
            clearEvent();
         }
      }
      
      protected function clearEvent() : void
      {
         if(_actionframe.finished)
         {
            deleteMe();
         }
      }
      
      protected function areashoot(param1:Number) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Point = null;
         var _loc4_:TypeBulletInfo = DesignInfoAttack.clone(_name,_actionframe.label);
         var _loc5_:Number = (Math.random() - 0.5) * 40;
         var _loc6_:Number = -180;
         _loc3_ = new Point(myX + _loc6_ + (Math.random() - 0.5) * param1,myY + (Math.random() - 0.5) * param1 * 0.7);
         _loc4_.bullet_shooter = this;
         _loc4_.attack_enemy_item = _enemyitem.slice();
         Create.CBullet([_loc3_.x,_loc3_.y,600],_loc4_);
         return _loc2_;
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
