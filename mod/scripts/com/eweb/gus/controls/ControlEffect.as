package com.eweb.gus.controls
{
   import com.eweb.gus.$EffectByPlayOver;
   import com.eweb.gus.datas.Data;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import universals.gus.SwfLoader;
   
   public class ControlEffect
   {
      
      private static const _item:Object = {
         "enemy_1":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_2":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_3":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_4":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_5":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_6":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_7":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_8":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_10":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_11":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_12":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "enemy_13":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "zombie_1":["特效_喷血","特效_喷血",null,"特效_喷血","特效_喷血",null,null,null,null,null,null,null,null],
         "zombie_2":["特效_喷血","特效_喷血",null,"特效_喷血","特效_喷血",null,null,null,null,null,null,null,null],
         "zombie_3":["特效_喷血","特效_喷血",null,"特效_喷血","特效_喷血",null,null,null,null,null,null,null,null],
         "zombie_4":["特效_喷血","特效_喷血",null,"特效_喷血","特效_喷血",null,null,null,null,null,null,null,null],
         "zombie_5":["特效_喷血","特效_喷血",null,"特效_喷血","特效_喷血",null,null,null,null,null,null,null,null],
         "zombie_6":["小刀砍金属","特效_火花",null,null,null,null,null,null,null,null,null,null,null],
         "zombie_7":["特效_喷血","特效_喷血",null,"特效_喷血","特效_喷血",null,null,null,null,null,null,null,null],
         "zombie_8":["特效_喷血","特效_喷血",null,"特效_喷血","特效_喷血",null,null,null,null,null,null,null,null],
         "zombie_9":["特效_喷血","特效_喷血",null,"特效_喷血","特效_喷血",null,null,null,null,null,null,null,null],
         "plane_1":[null,null,null,null,"特效_爆炸2",null,null,null,null,null,null,null,null],
         "bullet_1":[null,null,null,null,"特效_地雷爆炸",null,null,null,null,null,null,null,null],
         "bullet_2":[null,null,null,null,"特效_火箭筒爆炸",null,null,null,null,null,null,null,null],
         "bullet_4":[null,null,null,null,"特效_大导弹爆炸",null,null,null,null,null,null,null,null],
         "bullet_5":[null,null,null,null,"特效_大导弹爆炸",null,null,null,null,null,null,null,null],
         "bullet_6":[null,null,null,null,"特效_导弹爆炸",null,null,null,null,null,null,null,null],
         "bullet_7":[null,null,null,null,"特效_书炸",null,null,null,null,null,null,null,null],
         "bullet_9":[null,null,null,null,"特效_原子弹",null,null,null,null,null,null,null,null],
         "bullet_10":[null,null,null,null,"特效_导弹爆炸",null,null,null,null,null,null,null,null],
         "bullet_11":[null,null,null,null,"特效_大导弹爆炸",null,null,null,null,null,null,null,null],
         "end":[null,null,null,null,null,null,null,null,null,null,null,null,null]
      };
      
      public static const ATK:Number = 0;
      
      public static const ATK_SHOOT1:Number = 1;
      
      public static const ATK_THRUST:Number = 2;
      
      public static const ATK_BLAST:Number = 3;
      
      public static const ATK_DIE:Number = 4;
       
      
      public function ControlEffect()
      {
         super();
      }
      
      public static function addAttackEffect(param1:String, param2:Number, param3:Number, param4:Number, param5:Number = 0, param6:Number = 1, param7:Number = 0) : Sprite
      {
         var _loc8_:Sprite = null;
         var _loc11_:Class = null;
         var _loc12_:MovieClip = null;
         var _loc13_:$EffectByPlayOver = null;
         if(null == param1)
         {
            return null;
         }
         var _loc10_:String;
         var _loc9_:Array;
         if((_loc10_ = (_loc9_ = _item[param1.toLocaleLowerCase()]) != null ? String(_loc9_[param2]) : null) != null)
         {
            if(Data.cont_object.numChildren > 160 && (_loc10_ == "特效_火花" || _loc10_ == "小刀砍金属" || _loc10_ == "特效_喷血"))
            {
               return null;
            }
            if((_loc11_ = SwfLoader.getViewObjectByName(_loc10_)) != null)
            {
               _loc12_ = new _loc11_();
               _loc13_ = new $EffectByPlayOver(_loc12_);
               _loc12_.scaleX = param6;
               _loc12_.rotation = param7;
               _loc8_ = _loc12_;
               if((param1.toLocaleLowerCase() == "zombie_6" || param1.toLocaleLowerCase() == "enemy_13") && param2 == 1)
               {
                  _loc13_.moveTOXZY(param3 + Math.random() * 20 - 10,param4 + Math.random() * 10,param5);
               }
               else
               {
                  _loc13_.moveTOXZY(param3,param4,param5);
               }
               Data.cont_object.addChild(_loc13_);
            }
         }
         return _loc8_;
      }
      
      public static function addEffect(param1:String, param2:Number, param3:Number, param4:Number = 0, param5:Number = 1, param6:Number = 0, param7:DisplayObjectContainer = null, param8:Number = 1) : Sprite
      {
         var _loc9_:Class = null;
         var _loc10_:Sprite = null;
         var _loc11_:MovieClip = null;
         var _loc12_:$EffectByPlayOver = null;
         if(param1 != null)
         {
            if(param7 == null && Data.cont_object.numChildren > 160 && (param1 == "特效_烟尘" || param1 == "特效_火花" || param1 == "小刀砍金属" || param1 == "特效_喷血"))
            {
               return null;
            }
            _loc9_ = SwfLoader.getViewObjectByName(param1);
         }
         if(_loc9_ != null)
         {
            _loc11_ = new _loc9_();
            _loc12_ = new $EffectByPlayOver(_loc11_);
            _loc11_.scaleX = param5;
            _loc11_.rotation = param6;
            _loc11_.gotoAndPlay(param8);
            _loc10_ = _loc11_;
            _loc12_.moveTOXZY(param2,param3,param4);
            if(param7 == null)
            {
               Data.cont_object.addChild(_loc12_);
            }
            else
            {
               param7.addChild(_loc12_);
            }
         }
         return _loc10_;
      }
   }
}

