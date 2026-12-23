package com.eweb.gus.supers.moves.criters.ais.enemys
{
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.types.TypeAttack;
   import flash.display.MovieClip;
   
   public class EBuildGun extends Enemy
   {
       
      
      public function EBuildGun(param1:MovieClip, param2:String)
      {
         super(param1,param2);
         _walkAble = false;
         _lookfar = 600;
         _lockwidth = 600;
         param1.scaleX = param1.scaleY = 1;
         removeShadow();
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
      }
      
      override public function beBeaten(param1:TypeAttack) : void
      {
         super.beBeaten(param1);
         if(isDead())
         {
         }
         if(isDead())
         {
         }
      }
   }
}
