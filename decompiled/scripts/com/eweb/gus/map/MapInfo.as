package com.eweb.gus.map
{
   import flash.display.Sprite;
   
   public class MapInfo
   {
       
      
      private const LAND_HEIGHT:Array = [0,13,20,9999];
      
      public var isAtLand:Boolean = false;
      
      public var type:String = null;
      
      public var color:Number = 0;
      
      public var isMottle:Boolean = false;
      
      public var objmap:Sprite = null;
      
      public var height:Number = 0;
      
      public const LAND:String = "land";
      
      public const WEATER:String = "weater";
      
      public const AROUND:String = "around";
      
      private const _00:String = "land";
      
      private const _01:String = "weater";
      
      private const _02:String = "around";
      
      public function MapInfo()
      {
         super();
      }
      
      public function set typeByNumber(param1:Number) : void
      {
         var number:Number = param1;
         try
         {
            type = this["_" + toString(number).substr(0,2)];
            height = Number(toString(number).substr(2));
            if(LAND_HEIGHT.indexOf(height) == -1)
            {
               height = 0;
            }
         }
         catch(e:Error)
         {
            type = LAND;
            isMottle = true;
         }
      }
      
      public function getIsWeater() : Boolean
      {
         return type == WEATER;
      }
      
      public function getIsLand() : Boolean
      {
         return type == LAND;
      }
      
      public function getIsAround() : Boolean
      {
         return type == AROUND;
      }
      
      private function toString(param1:Number, param2:int = 16, param3:int = 6) : String
      {
         var _loc4_:String = param1.toString(param2);
         while(_loc4_.length < param3)
         {
            _loc4_ = "0" + _loc4_;
         }
         return _loc4_;
      }
   }
}
