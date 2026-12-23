package universals.gus
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.ByteArray;
   
   public class ArrayObject
   {
       
      
      public function ArrayObject()
      {
         super();
      }
      
      public static function isIndex(param1:Array, param2:*, ... rest) : int
      {
         var _loc5_:Array = null;
         var _loc6_:* = undefined;
         var _loc7_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc4_:int = -1;
         var _loc8_:Array = rest;
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc5_ = param1[_loc7_];
            _loc9_ = 0;
            while(_loc9_ < _loc8_.length)
            {
               if(_loc8_.length != _loc9_ + 1)
               {
                  _loc5_ = _loc5_[_loc8_[_loc9_]];
               }
               else
               {
                  _loc6_ = _loc5_[_loc8_[_loc9_]];
               }
               _loc9_++;
            }
            switch(true)
            {
               case param2 is Array:
                  if(param2.toString() == _loc6_.toString())
                  {
                     _loc4_ = _loc7_;
                  }
                  break;
               default:
                  if(param2 == _loc6_)
                  {
                     _loc4_ = _loc7_;
                  }
            }
            if(-1 != _loc4_)
            {
               break;
            }
            _loc7_++;
         }
         return _loc4_;
      }
      
      public static function getMax(param1:Array, ... rest) : Number
      {
         var _loc4_:Array = null;
         var _loc5_:* = undefined;
         var _loc6_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc3_:int = -Infinity;
         var _loc7_:Array = rest;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_];
            _loc5_ = param1[_loc6_];
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               if(_loc7_.length != _loc8_ + 1)
               {
                  _loc4_ = _loc4_[_loc7_[_loc8_]];
               }
               else
               {
                  _loc5_ = _loc4_[_loc7_[_loc8_]];
               }
               _loc8_++;
            }
            if(_loc3_ < _loc5_)
            {
               _loc3_ = _loc5_;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public static function getMin(param1:Array, ... rest) : Number
      {
         var _loc4_:Array = null;
         var _loc5_:* = undefined;
         var _loc6_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc3_:int = Infinity;
         var _loc7_:Array = rest;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_];
            _loc5_ = param1[_loc6_];
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               if(_loc7_.length != _loc8_ + 1)
               {
                  _loc4_ = _loc4_[_loc7_[_loc8_]];
               }
               else
               {
                  _loc5_ = _loc4_[_loc7_[_loc8_]];
               }
               _loc8_++;
            }
            if(_loc3_ > _loc5_)
            {
               _loc3_ = _loc5_;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public static function hourTurn(param1:Array, param2:Boolean = true) : Array
      {
         var _loc4_:Array = null;
         var _loc3_:Array = clone(param1);
         if(isHourTurn(_loc3_) != param2)
         {
            _loc4_ = clone(param1);
            _loc3_ = [];
            _loc3_.push(_loc4_.shift());
            _loc4_.reverse();
            _loc3_ = _loc3_.concat(_loc4_);
         }
         return _loc3_;
      }
      
      public static function clone(param1:Array) : Array
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(param1);
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
      
      public static function isHourTurn(param1:Array) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Number = NaN;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         _loc5_ = param1[0];
         _loc4_ = param1[1];
         _loc3_ = NumberObject.angleBy360(new Point(_loc4_[0] - _loc5_[0],_loc4_[1] - _loc5_[1]));
         _loc4_ = param1[2];
         if(NumberObject.angleBy360(new Point(_loc4_[0] - _loc5_[0],_loc4_[1] - _loc5_[1])) > _loc3_)
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      public static function isAllType(param1:Array, param2:String) : Boolean
      {
         var _loc3_:int = 0;
         while(_loc3_ < param1.lengt)
         {
            if(typeof param1[_loc3_] != param2)
            {
               return false;
            }
            _loc3_++;
         }
         return Boolean(param1.length);
      }
      
      public static function toString(param1:Array) : String
      {
         var _loc4_:Number = NaN;
         var _loc2_:* = "[";
         var _loc3_:int = 0;
         var _loc5_:* = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = param1[_loc4_];
            switch(true)
            {
               case null == _loc5_:
                  _loc2_ += "null";
                  break;
               case _loc5_ is Number:
                  _loc2_ += NumberToString(_loc5_,8);
                  break;
               case _loc5_ is String:
                  _loc2_ += "\t\"";
                  _loc2_ += _loc5_;
                  _loc2_ += "\"";
                  break;
               case _loc5_ is Array:
                  _loc2_ += toString(_loc5_);
                  break;
               case _loc5_ is Boolean:
                  _loc2_ += _loc5_.toString();
                  break;
               case _loc5_ is Rectangle:
                  _loc2_ += "\tnew Rectangle(";
                  _loc2_ = _loc2_ + _loc5_.x.toString() + ",\t";
                  _loc2_ = _loc2_ + _loc5_.y.toString() + ",\t";
                  _loc2_ = _loc2_ + _loc5_.width.toString() + ",\t";
                  _loc2_ += _loc5_.height.toString();
                  _loc2_ += ")";
                  break;
            }
            if(_loc4_ != param1.length - 1)
            {
               _loc2_ += ",";
            }
            _loc4_++;
         }
         return _loc2_ + " ]";
      }
      
      public static function NumberToString(param1:Number, param2:Number) : String
      {
         var _loc3_:String = param1.toString();
         var _loc4_:int = _loc3_.length;
         while(_loc4_ < param2)
         {
            _loc3_ = " " + _loc3_;
            _loc4_ = _loc3_.length;
         }
         return _loc3_;
      }
   }
}
