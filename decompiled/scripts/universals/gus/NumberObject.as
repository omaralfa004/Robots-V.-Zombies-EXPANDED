package universals.gus
{
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class NumberObject
   {
       
      
      public function NumberObject()
      {
         super();
      }
      
      public static function numberToArray(param1:int, param2:int = 0) : Array
      {
         var _loc3_:Array = [];
         var _loc4_:Number = Math.floor(param1);
         var _loc5_:Number = param1 - _loc4_;
         var _loc6_:int = 0;
         while(_loc6_ < param2)
         {
            _loc3_.push(_loc4_ % 10);
            _loc4_ = int(_loc4_ / 10);
            _loc6_++;
         }
         return _loc3_;
      }
      
      public static function numberToView(param1:int, param2:int, param3:Sprite, param4:Boolean = false) : void
      {
         var _loc5_:Array = numberToArray(param1,param2);
         var _loc6_:Number = 0;
         if(null != param3)
         {
            while(_loc6_ < _loc5_.length)
            {
               if(!param3["_" + _loc6_.toString()].visible)
               {
                  param3["_" + _loc6_.toString()].visible = true;
               }
               if(param3["_" + _loc6_.toString()].currentFrame != _loc5_[_loc6_] + 1)
               {
                  param3["_" + _loc6_.toString()].gotoAndStop(_loc5_[_loc6_] + 1);
               }
               else
               {
                  param3["_" + _loc6_.toString()].stop();
               }
               _loc6_++;
            }
            if(param4)
            {
               _loc6_ = _loc5_.length - 1;
               while(_loc6_ >= 1)
               {
                  if(_loc5_[_loc6_] != 0)
                  {
                     break;
                  }
                  param3["_" + _loc6_.toString()].visible = false;
                  _loc6_--;
               }
            }
         }
      }
      
      public static function sign(param1:Number) : int
      {
         var _loc2_:int = 1;
         if(param1 < 0)
         {
            _loc2_ = -1;
         }
         return _loc2_;
      }
      
      public static function angleTo360(param1:Number, param2:Boolean = true) : Number
      {
         var _loc3_:Number = NaN;
         if(param2)
         {
            if(param1 >= 0)
            {
               _loc3_ = param1 % 360;
            }
            else
            {
               _loc3_ = 180 + param1 % 360 + 180;
            }
         }
         else if(param1 <= 0)
         {
            _loc3_ = param1 % 360;
         }
         else
         {
            _loc3_ = -180 + (-180 + param1 % 360);
         }
         return _loc3_;
      }
      
      public static function distance(param1:Point, param2:Point) : Number
      {
         var _loc3_:Number = 0;
         _loc3_ = Math.pow(param1.x - param2.x,2) + Math.pow(param1.y - param2.y,2);
         return Math.sqrt(_loc3_);
      }
      
      public static function distance_ellipse(param1:Number, param2:Number, param3:Number) : Number
      {
         var _loc4_:Number = 0;
         var _loc5_:Point;
         (_loc5_ = new Point()).x = Math.cos(angleToRadian(param1)) * param2;
         _loc5_.y = Math.sin(angleToRadian(param1)) * param3;
         return distance(new Point(0,0),_loc5_);
      }
      
      public static function pointToAngle(param1:Point) : Number
      {
         var _loc2_:Number = 0;
         return Math.atan2(param1.y,param1.x) / Math.PI * 180;
      }
      
      public static function angleToRadian(param1:Number) : Number
      {
         var _loc2_:Number = 0;
         return param1 * Math.PI / 180;
      }
      
      public static function isIn(param1:Number, param2:Number, param3:Number) : Boolean
      {
         var _loc4_:Boolean = false;
         return param1 <= param3 && param1 >= param2;
      }
      
      public static function getNumBySpeedAdd(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number;
         if((_loc5_ = (_loc5_ = param1) + param4) > param2)
         {
            _loc5_ = param2;
         }
         if(_loc5_ < param3)
         {
            _loc5_ = param3;
         }
         return _loc5_;
      }
      
      public static function angleByPoint3(param1:Point, param2:Point, param3:Point) : Number
      {
         if(Math.abs(angleBy360(new Point(param1.x - param3.x,param1.y - param3.y)) - angleBy360(new Point(param2.x - param3.x,param2.y - param3.y))) <= 180)
         {
            return Math.abs(angleBy360(new Point(param1.x - param3.x,param1.y - param3.y)) - angleBy360(new Point(param2.x - param3.x,param2.y - param3.y)));
         }
         return 360 - Math.abs(angleBy360(new Point(param1.x - param3.x,param1.y - param3.y)) - angleBy360(new Point(param2.x - param3.x,param2.y - param3.y)));
      }
      
      public static function angleBy360(param1:Point) : Number
      {
         if(Math.atan2(param1.y,param1.x) * 180 / Math.PI >= 0)
         {
            return Math.atan2(param1.y,param1.x) * 180 / Math.PI;
         }
         return 360 + Math.atan2(param1.y,param1.x) * 180 / Math.PI;
      }
      
      public static function angleBy360$2(param1:Point, param2:Point) : Number
      {
         var _loc3_:Number = 0;
         _loc3_ = Math.atan2(param2.y - param1.y,param2.x - param1.x);
         _loc3_ = _loc3_ * 180 / Math.PI;
         if(_loc3_ < 0)
         {
            _loc3_ += 360;
         }
         return _loc3_;
      }
      
      public static function distanceXY(param1:Number, param2:Number, param3:Number = NaN, param4:Number = NaN) : Number
      {
         if(!isNaN(param3) && !isNaN(param3))
         {
            if(param3 < param4)
            {
               throw new Error("最低值高于最小值");
            }
         }
         var _loc5_:Number = Math.sqrt(Math.pow(param1,2) + Math.pow(param2,2));
         if(!isNaN(param3))
         {
            if(_loc5_ > param3)
            {
               _loc5_ = param3;
            }
         }
         if(!isNaN(param4))
         {
            if(_loc5_ < param4)
            {
               _loc5_ = param4;
            }
         }
         return _loc5_;
      }
      
      public static function addNM(param1:Number, param2:Number, param3:Number = 1) : Number
      {
         var _loc4_:Number = 0;
         if(param1 + param3 < param1)
         {
            throw new Error();
         }
         while(param1 <= param2)
         {
            _loc4_ += param1;
            param1 += param3;
         }
         return _loc4_;
      }
      
      public static function getAToBTimes(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number = 1) : Number
      {
         var _loc6_:Number = 1;
         if(param3 + param5 < param3)
         {
            throw new Error();
         }
         while(Math.abs(param1 - param2) > param3)
         {
            if(param3 <= param4)
            {
               param3 += param5;
            }
            param1 += param3;
            _loc6_++;
         }
         return _loc6_;
      }
      
      public static function random(... rest) : Number
      {
         return rest[Math.floor(Math.random() * rest.length)];
      }
      
      public static function speedStep(param1:Number, param2:Number, param3:Number, param4:Number = NaN) : Number
      {
         var _loc5_:Number = 0;
         while(param3 >= 0)
         {
            _loc5_++;
            param3 -= param1;
            param1 += param2;
            if(!isNaN(param4))
            {
               if(param1 >= param4)
               {
                  param1 = param4;
               }
            }
         }
         return _loc5_;
      }
   }
}
