package com.eweb.gus.types
{
   public class TypeHealth extends TypeSuper
   {
       
      
      public var hp:Number = 5;
      
      public var hp_total:Number = -1;
      
      public var deadtime:Number = 120;
      
      public var experience:Number = 1;
      
      public const DEADTIME_ALPHA:Number = 60;
      
      public function TypeHealth(param1:Object = null)
      {
         super(param1);
         if(hp_total < hp)
         {
            hp_total = hp;
         }
      }
   }
}
