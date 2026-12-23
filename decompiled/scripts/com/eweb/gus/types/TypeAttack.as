package com.eweb.gus.types
{
   import flash.display.Sprite;
   
   public class TypeAttack extends TypeSuper
   {
       
      
      public var attacker:Sprite;
      
      public var attack_hp:Number = 1;
      
      public var attack_doing:String;
      
      public var attack_shake:Number = 0;
      
      public var attack_effect:Number = NaN;
      
      public var attack_sound:Number = NaN;
      
      public var attack_angle:Number = 0;
      
      public var attack_fire:Number;
      
      public var attack_white:Number;
      
      public function TypeAttack(param1:Object = null)
      {
         super(param1);
      }
   }
}
