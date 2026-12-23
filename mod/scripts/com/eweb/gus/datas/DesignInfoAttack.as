package com.eweb.gus.datas
{
   import com.eweb.gus.controls.ControlSound;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.types.TypeBulletInfo;
   
   public class DesignInfoAttack
   {
       
      
      public function DesignInfoAttack()
      {
         super();
      }
      
      private static function born(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "skill2":
               _loc3_.attack_hp = 0;
               _loc3_.shoot_effect = null;
               _loc3_.bullet_view_name = "Bullet_3";
               _loc3_.move_type = 4;
               break;
            case param1 == "skill3":
            case param1 == "skill4":
               _loc3_.shoot_effect = null;
               _loc3_.attack_hp = 30 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 50;
               _loc3_.attack_shakeX = 3;
               _loc3_.attack_shakeY = 1;
               _loc3_.attack_shaketime = 5;
               _loc3_.bullet_view_name = "Bullet_6";
               _loc3_.move_type = 4;
         }
         return _loc3_;
      }
      
      private static function enemy_1(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "c_attack1":
               _loc3_.attack_hp = 50 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_type = ControlSound.ATK_SHOOT1;
            case param1 == "q_attack1":
            case param1 == "s_attack1":
               _loc3_.attack_hp = (Level.hasAddedContent() ? 0.525 : 0.5) * Data.enemyInfo.getAttackMul();
               _loc3_.attack_type = ControlSound.ATK_SHOOT1;
               break;
            case param1 == "throw1":
               _loc3_.shoot_effect = null;
               _loc3_.attack_hp = 8 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 20;
               _loc3_.attack_shakeX = 3;
               _loc3_.attack_shakeY = 1;
               _loc3_.attack_shaketime = 5;
               _loc3_.bullet_view_name = "Bullet_1";
               _loc3_.move_type = 3;
         }
         return _loc3_;
      }
      
      private static function enemy_2(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "c_attack1":
            case param1 == "q_attack1":
            case param1 == "s_attack1":
               _loc3_.attack_hp = (Level.hasAddedContent() ? 1.2 : 1) * Data.enemyInfo.getAttackMul();
               _loc3_.attack_type = ControlSound.ATK_SHOOT1;
               break;
            case param1 == "throw1":
               _loc3_.shoot_effect = null;
               _loc3_.attack_hp = 8 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 20;
               _loc3_.attack_shakeX = 3;
               _loc3_.attack_shakeY = 1;
               _loc3_.attack_shaketime = 5;
               _loc3_.bullet_view_name = "Bullet_1";
               _loc3_.move_type = 3;
         }
         return _loc3_;
      }
      
      private static function enemy_3(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "c_attack1":
            case param1 == "q_attack1":
            case param1 == "s_attack1":
               _loc3_.attack_hp = (Level.hasAddedContent() ? 1.2 : 1) * Data.enemyInfo.getAttackMul();
               _loc3_.attack_type = ControlSound.ATK_SHOOT1;
               break;
            case param1 == "throw1":
               _loc3_.shoot_effect = null;
               _loc3_.attack_hp = 8 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 20;
               _loc3_.attack_shakeX = 3;
               _loc3_.attack_shakeY = 1;
               _loc3_.attack_shaketime = 5;
               _loc3_.bullet_view_name = "Bullet_1";
               _loc3_.move_type = 3;
         }
         return _loc3_;
      }
      
      private static function enemy_4(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "c_attack1":
               _loc3_.attack_hp = 3 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 50;
               _loc3_.attack_shakeX = 2;
               _loc3_.attack_shakeY = 1;
               _loc3_.attack_shaketime = 2;
               _loc3_.bullet_view_name = "Bullet_2";
               _loc3_.attack_effect = "特效_烟尘";
               _loc3_.move_type = 10;
               break;
            case param1 == "s_attack1":
               _loc3_.attack_hp = (Level.hasAddedContent() ? 1.1 : 1) * Data.enemyInfo.getAttackMul();
               _loc3_.attack_type = ControlSound.ATK_SHOOT1;
         }
         return _loc3_;
      }
      
      private static function enemy_5(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "c_attack1":
            case param1 == "q_attack1":
            case param1 == "s_attack1":
               _loc3_.attack_hp = 100 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 50;
               _loc3_.attack_shakeX = 3;
               _loc3_.attack_shakeY = 1;
               _loc3_.attack_shaketime = 5;
               _loc3_.bullet_view_name = "Bullet_2";
               _loc3_.move_type = 9;
         }
         return _loc3_;
      }
      
      private static function enemy_6(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "q_attack1" && param2 == 2:
            case param1 == "s_attack1":
               _loc3_.attack_hp = 3 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_type = ControlSound.ATK_SHOOT1;
               break;
            case param1 == "q_attack1" && param2 == 1:
               _loc3_.attack_hp = 50 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 50;
               _loc3_.attack_shakeX = 6;
               _loc3_.attack_shakeY = 3;
               _loc3_.attack_shaketime = 6;
               _loc3_.bullet_view_name = "Bullet_5";
               _loc3_.move_type = 2;
         }
         return _loc3_;
      }
      
      private static function enemy_7(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "s_attack1":
            case param1 == "q_attack1":
               _loc3_.attack_hp = (Level.hasAddedContent() ? 6 : 4) * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 60;
               _loc3_.attack_shakeX = 5;
               _loc3_.attack_shakeY = 2.5;
               _loc3_.attack_shaketime = 6;
               _loc3_.bullet_view_name = "Bullet_4";
               _loc3_.move_type = 5;
         }
         return _loc3_;
      }
      
      private static function enemy_8(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         switch(true)
         {
            case param1 == "s_attack1":
            case param1 == "q_attack1":
               _loc3_.attack_hp = 0.5 * 0.35 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_sound = 0;
               _loc3_.attack_effect = 0;
         }
         return _loc3_;
      }
      
      private static function enemy_10(param1:String, param2:Number) : TypeAttack
      {
         return enemy_8(param1,param2);
      }
      
      private static function enemy_11(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         _loc3_.attack_hp = 6 * Data.enemyInfo.getAttackMul();
         _loc3_.attack_type = ControlSound.ATK_SHOOT1;
         return _loc3_;
      }
      
      private static function enemy_12(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = enemy_8(param1,param2);
         _loc3_.attack_hp *= 2;
         return _loc3_;
      }
      
      private static function enemy_13(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         _loc3_.attack_hp = 0.4 * Data.enemyInfo.getAttackMul();
         _loc3_.attack_type = ControlSound.ATK_SHOOT1;
         return _loc3_;
      }
      
      private static function enemy_14(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         _loc3_.attack_hp = 8 * Data.enemyInfo.getAttackMul();
         _loc3_.attack_sound = 0;
         _loc3_.attack_effect = 0;
         return _loc3_;
      }
      
      private static function enemy_15(param1:String, param2:Number) : TypeBulletInfo
      {
         if(param2 == 2)
         {
            return enemy_1("s_attack1",param2);
         }
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         _loc3_.attack_hp = 4.6875 * Data.enemyInfo.getAttackMul();
         _loc3_.attack_type = ControlSound.ATK_SHOOT1;
         return _loc3_;
      }
      
      private static function zombie_1(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = 1 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_sound = 0;
               _loc3_.attack_effect = 0;
         }
         return _loc3_;
      }
      
      private static function zombie_2(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = 1 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_sound = 0;
               _loc3_.attack_effect = 0;
         }
         return _loc3_;
      }
      
      private static function zombie_3(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = (Level.hasAddedContent() ? 1.5 : 1) * Data.enemyInfo.getAttackMul();
               _loc3_.attack_sound = 0;
               _loc3_.attack_effect = 0;
         }
         return _loc3_;
      }
      
      private static function zombie_4(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = 8 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_sound = 0;
               _loc3_.attack_effect = 0;
         }
         return _loc3_;
      }
      
      private static function zombie_5(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = 30 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 30;
               _loc3_.attack_shakeX = 6;
               _loc3_.attack_shakeY = 3;
               _loc3_.attack_shaketime = 6;
               _loc3_.bullet_view_name = "Bullet_7";
               _loc3_.move_type = 7;
               _loc3_.shoot_effect = null;
         }
         return _loc3_;
      }
      
      private static function zombie_7(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = (Level.hasAddedContent() ? 1.5 : 1) * Data.enemyInfo.getAttackMul();
               _loc3_.attack_sound = 0;
               _loc3_.attack_effect = 0;
         }
         return _loc3_;
      }
      
      private static function zombie_8(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = 22 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_shake = 4;
               _loc3_.attack_sound = 0;
               _loc3_.attack_effect = 0;
         }
         return _loc3_;
      }
      
      private static function zombie_9(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = 14.4 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_sound = 0;
               _loc3_.attack_effect = 0;
         }
         return _loc3_;
      }
      
      private static function zombie_10(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = 18 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_shake = 2;
               _loc3_.attack_sound = 0;
               _loc3_.attack_effect = 0;
         }
         return _loc3_;
      }
      
      private static function zombie_11(param1:String, param2:Number) : TypeAttack
      {
         var _loc3_:TypeAttack = new TypeAttack();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = 4 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_sound = 0;
               _loc3_.attack_effect = 0;
         }
         return _loc3_;
      }
      
      private static function zombie_6(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = 30 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 30;
               _loc3_.attack_shakeX = 6;
               _loc3_.attack_shakeY = 3;
               _loc3_.attack_shaketime = 6;
               _loc3_.bullet_view_name = "Bullet_11";
               _loc3_.move_type = 5;
               break;
            case param1 == "s_attack2":
               _loc3_.attack_hp = 15 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 60;
               _loc3_.attack_shakeX = 3;
               _loc3_.attack_shakeY = 1;
               _loc3_.attack_shaketime = 5;
               _loc3_.bullet_view_name = "Bullet_10";
               _loc3_.move_type = 2;
               break;
            case param1 == "s_attack3":
               _loc3_.attack_hp = 3 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_type = ControlSound.ATK_SHOOT1;
         }
         return _loc3_;
      }
      
      private static function buildgun_1(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "stand":
            case param1 == "break1":
            case param1 == "s_attack1":
               _loc3_.attack_hp = 1 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_type = ControlSound.ATK_SHOOT1;
               break;
            case param1 == "s_attack2":
               _loc3_.shoot_effect = null;
               _loc3_.attack_hp = 2 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 30;
               _loc3_.attack_shakeX = 2;
               _loc3_.attack_shakeY = 1;
               _loc3_.attack_shaketime = 5;
               _loc3_.bullet_view_name = "Bullet_6";
               _loc3_.move_type = 5;
         }
         return _loc3_;
      }
      
      private static function buildgun_2(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "s_attack1":
               _loc3_.attack_hp = 0.4 * Data.enemyInfo.getAttackMul();
               _loc3_.bullet_view_name = "Bullet_8";
               _loc3_.shoot_effect = null;
               _loc3_.bullet_speed = 3;
               _loc3_.attack_fire = 5;
               _loc3_.move_type = 2;
         }
         return _loc3_;
      }
      
      private static function buildgun_3(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "stand":
            case param1 == "break1":
            case param1 == "s_attack1":
               _loc3_.attack_hp = 0.9 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_type = ControlSound.ATK_SHOOT1;
         }
         return _loc3_;
      }
      
      private static function plane_1(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "fly":
               _loc3_.attack_hp = 10 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 20;
               _loc3_.attack_shakeX = 1;
               _loc3_.attack_shakeY = 0;
               _loc3_.attack_shaketime = 5;
               _loc3_.bullet_view_name = "Bullet_2";
               _loc3_.move_type = 7;
         }
         return _loc3_;
      }
      
      private static function skill(param1:String, param2:Number) : TypeBulletInfo
      {
         var _loc3_:TypeBulletInfo = new TypeBulletInfo();
         switch(true)
         {
            case param1 == "skill_3":
               _loc3_.attack_hp = 55 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 20;
               _loc3_.attack_shakeX = 1;
               _loc3_.attack_shakeY = 0;
               _loc3_.attack_shaketime = 5;
               _loc3_.bullet_view_name = "Bullet_5";
               _loc3_.move_type = 7;
               break;
            case param1 == "skill_4":
               _loc3_.attack_hp = 100 * Data.enemyInfo.getAttackMul();
               _loc3_.attack_area_radius = 100;
               _loc3_.attack_shakeX = 1;
               _loc3_.attack_shakeY = 0;
               _loc3_.attack_shaketime = 5;
               _loc3_.bullet_view_name = "Bullet_9";
               _loc3_.move_type = 7;
         }
         return _loc3_;
      }
      
      public static function clone(param1:String, param2:String, param3:Number = 1) : *
      {
         return DesignInfoAttack[param1.toLowerCase()](param2,param3);
      }
   }
}
