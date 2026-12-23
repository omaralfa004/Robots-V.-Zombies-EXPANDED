package com.eweb.gus.types
{
   import flash.geom.ColorTransform;
   
   public class TypeColor extends TypeSuper
   {
       
      
      public const normalColor:ColorTransform = new ColorTransform();
      
      public const fizzColor:ColorTransform = new ColorTransform(2,1,2);
      
      public const flashColor:ColorTransform = new ColorTransform(2,2,2,2);
      
      public const redColor:ColorTransform = new ColorTransform(3);
      
      public function TypeColor(param1:Object = null)
      {
         super(param1);
      }
   }
}
