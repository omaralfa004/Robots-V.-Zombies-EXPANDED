package com.eweb.gus
{
   import flash.display.Sprite;
   import universals.gus.ArrayObject;
   import universals.gus.NumberObject;
   
   public class $EffectShake
   {
      
      public static var _shake:Array = [];
       
      
      public function $EffectShake()
      {
         super();
      }
      
      public static function update() : void
      {
         var _loc1_:Number = NaN;
         _loc1_ = _shake.length - 1;
         while(_loc1_ >= 0)
         {
            shake(_loc1_);
            _loc1_--;
         }
      }
      
      public static function addShake(param1:Sprite, param2:Number, param3:Number, param4:Number, param5:Number = NaN, param6:Boolean = false) : void
      {
         var _loc7_:Number = NaN;
         if(null != param1)
         {
            _loc7_ = ArrayObject.isIndex(_shake,param1,0);
            if(-1 == _loc7_)
            {
               _shake.push([param1,[param2,param3,param4,param5]]);
            }
            else if(param6)
            {
               _shake[_loc7_].push([param2,param3,param4,param5]);
            }
            else if(_shake[_loc7_][1][0] + _shake[_loc7_][1][1] <= param2 + param3)
            {
               _shake[_loc7_][1] = [param2,param3,param4,param5];
            }
         }
      }
      
      private static function removeIndex(param1:Number) : void
      {
         _shake[param1].splice(1,1);
         _shake[param1][0].x = _shake[param1][0].y = 0;
         if(_shake[param1].length <= 1)
         {
            _shake.splice(param1,1);
         }
      }
      
      private static function shake(param1:Number) : void
      {
         var _loc5_:Boolean = false;
         var _loc2_:Array = _shake[param1];
         var _loc3_:Sprite = _loc2_[0];
         var _loc4_:Array = _loc2_[1];
         if(!isNaN(_loc4_[2]) && _loc4_[2] > 0)
         {
            if(_loc3_.x != 0)
            {
               _loc3_.x = 0;
            }
            else
            {
               _loc3_.x = NumberObject.random(1,-1) * _loc4_[0];
            }
            --_loc4_[2];
            _loc5_ = true;
         }
         if(!isNaN(_loc4_[3]) && _loc4_[3] > 0)
         {
            if(_loc3_.y != 0)
            {
               _loc3_.y = 0;
            }
            else
            {
               _loc3_.y = NumberObject.random(1,-1) * _loc4_[1];
            }
            --_loc4_[3];
            _loc5_ = true;
         }
         if(!_loc5_)
         {
            removeIndex(param1);
         }
      }
      
      public static function deleteMe() : void
      {
         var _loc1_:Number = NaN;
         _loc1_ = _shake.length - 1;
         while(_loc1_ >= 0)
         {
            _shake[_loc1_].splice(2);
            removeIndex(_loc1_);
            _loc1_--;
         }
      }
   }
}
