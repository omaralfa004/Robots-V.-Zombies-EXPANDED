package com.eweb.gus.supers
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.Create;
   import com.eweb.gus.datas.DesignInfoAttack;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.supers.moves.criters.ais.allied.JLaser;
   import com.eweb.gus.types.TypeBulletInfo;
   import flash.display.MovieClip;
   import universals.gus.ControlManage;
   
   public class Skill extends SuperObject
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      public function Skill()
      {
         super();
         _view = new MovieClip();
         _name = "Skill";
         manage.push(this);
         manage.push_update(this);
         init();
      }
      
      private function skill_1() : void
      {
         Create.CAllied(["BuildGun_3","BuildGun",325,380 - 1,1,1]);
      }
      
      private function skill_2() : void
      {
         Create.CPlane(["Plane_1","Plane",-200 + Math.random() * 50,300 + (Math.random() - 0.5) * 10,200,1]);
      }
      
      private function skill_3() : void
      {
         var _loc1_:TypeBulletInfo = DesignInfoAttack.clone(_name,_actionframe.label);
         _loc1_.attack_enemy_item = [Enemy];
         Create.CBullet([Math.random() * (Map2$5D.Width - 120) + 100,(Math.random() - 0.5) * 150 + 300,800],_loc1_);
      }
      
      private function skill_4() : void
      {
         new JLaser();
      }
      
      public function setSkill(param1:Number) : void
      {
         justFrame("skill_" + param1);
      }
      
      public function isFinished() : Boolean
      {
         return _actionframe.finished;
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
