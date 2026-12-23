package com.eweb.gus.controls
{
   import universals.gus.SoundObject;
   import universals.gus.SwfLoader;
   
   public class ControlSound
   {
      
      private static const _item:Object = {
         "enemy_1":[null,null,null,"SFX_爆炸","SFX_爆炸",null,null,null,null,null,null,null,null],
         "enemy_2":[null,null,null,"SFX_爆炸","SFX_爆炸",null,null,null,null,null,null,null,null],
         "enemy_3":[null,null,null,"SFX_爆炸","SFX_爆炸",null,null,null,null,null,null,null,null],
         "enemy_4":[null,null,null,"SFX_爆炸","SFX_爆炸",null,null,null,null,null,null,null,null],
         "enemy_5":[null,null,null,"SFX_爆炸","SFX_爆炸",null,null,null,null,null,null,null,null],
         "enemy_6":[null,null,null,"SFX_爆炸","SFX_爆炸",null,null,null,null,null,null,null,null],
         "enemy_7":[null,null,null,"SFX_爆炸","SFX_爆炸",null,null,null,null,null,null,null,null],
         "enemy_8":[null,null,null,"SFX_爆炸","SFX_爆炸",null,null,null,null,null,null,null,null],
         "commander_1":[null,null,null,"SFX_爆炸","SFX_爆炸",null,null,null,null,null,null,null,null],
         "bullet_1":[null,null,null,null,"SFX_爆炸",null,null,null,null,null,null,null,null],
         "bullet_2":[null,null,null,null,"SFX_爆炸",null,null,null,null,null,null,null,null],
         "bullet_4":[null,null,null,null,"SFX_爆炸",null,null,null,null,null,null,null,null],
         "bullet_5":[null,null,null,null,"SFX_爆炸",null,null,null,null,null,null,null,null],
         "bullet_6":[null,null,null,null,"SFX_爆炸",null,null,null,null,null,null,null,null],
         "bullet_7":[null,null,null,null,"SFX_爆炸",null,null,null,null,null,null,null,null],
         "通用":[null,null,null,null,null,null,null,null,null,null,null,null,null],
         "end":null
      };
      
      public static const ATK:Number = 0;
      
      public static const ATK_SHOOT1:Number = 1;
      
      public static const ATK_THRUST:Number = 2;
      
      public static const ATK_BLAST:Number = 3;
      
      public static const ATK_DIE:Number = 4;
       
      
      public function ControlSound()
      {
         super();
      }
      
      public static function addAttackSound(param1:String, param2:Number, param3:Boolean = false) : void
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         if(null == param1)
         {
            return;
         }
         var _loc4_:Array = _item[param1.toLocaleLowerCase()];
         if(null != _loc4_)
         {
            if(_loc4_[param2] is Array)
            {
               _loc5_ = String(_loc4_[param2][Math.floor(Math.random() * _loc4_[param2].length)]);
            }
            else
            {
               _loc5_ = String(_loc4_[param2]);
            }
         }
         if(_loc5_ != null)
         {
            if(param3)
            {
               play_music(_loc5_);
            }
            else
            {
               play_sound(_loc5_);
            }
         }
      }
      
      public static function addSound(param1:String, param2:Boolean = false, param3:Boolean = false) : void
      {
         if(param1 != null)
         {
            if(param3)
            {
               play_music(param1);
            }
            else
            {
               play_sound(param1,param2);
            }
         }
      }
      
      private static function play_sound(param1:String, param2:Boolean = false) : void
      {
         var _loc3_:Class = null;
         if(param1 != null)
         {
            if(!SoundObject.playSound(param1))
            {
               _loc3_ = SwfLoader.getViewObjectByName(param1);
               if(null != _loc3_)
               {
                  SoundObject.pushSound(param1,_loc3_);
               }
            }
         }
      }
      
      private static function play_music(param1:String) : void
      {
         var _loc2_:Class = null;
         if(param1 != null)
         {
            if(!SoundObject.playMusic(param1))
            {
               _loc2_ = SwfLoader.getViewObjectByName(param1);
               if(_loc2_ != null)
               {
                  SoundObject.pushSound(param1,_loc2_,false);
               }
               SoundObject.playMusic(param1);
            }
         }
      }
   }
}
