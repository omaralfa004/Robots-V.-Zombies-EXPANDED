package com.eweb.gus.types
{
   import com.eweb.gus.datas.Config;
   import universals.gus.ControlTime;
   import universals.gus.NumberLimit;
   
   public class TypeInfo extends TypeSuper
   {
       
      
      public var money:NumberLimit;
      
      public var addMoney:Number;
      
      public var addMoneyTime:Number;
      
      public var xp:NumberLimit;
      
      public var people:NumberLimit;
      
      public var gameTime:ControlTime;
      
      public var gameDie:Object;
      
      public function TypeInfo(param1:Object = null)
      {
         money = new NumberLimit();
         xp = new NumberLimit();
         people = new NumberLimit();
         gameTime = new ControlTime(Config.frameRate);
         gameDie = {};
         super(param1);
      }
   }
}
