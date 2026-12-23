package com.eweb.gus.types
{
   import flash.display.Sprite;
   
   public class TypeBulletInfo extends TypeSuper
   {
       
      
      public var move_type:Number = 1;
      
      public var bullet_view_name:String;
      
      public var bullet_angle:Number = 0;
      
      public var bullet_anglez:Number = 0;
      
      public var bullet_shooter:Sprite;
      
      public var bullet_speed:Number = 20;
      
      public var bullet_excursion:Number = 0;
      
      public var shoot_sound:String;
      
      public var shoot_effect:String = "枪口火光A";
      
      public var attack_sound:String;
      
      public var attack_effect:String;
      
      public var attack_done:String;
      
      public var attack_type:Number;
      
      public var attack_hp:Number = 1;
      
      public var attack_area_radius:Number = 20;
      
      public var attack_shakeX:Number;
      
      public var attack_shakeY:Number;
      
      public var attack_shaketime:Number;
      
      public var attack_cross:Boolean;
      
      public var attack_enemy:Sprite;
      
      public var attack_enemy_item:Array;
      
      public var attack_fire:Number;
      
      public function TypeBulletInfo(param1:Object = null)
      {
         attack_enemy_item = [];
         super(param1);
      }
   }
}
