package com.eweb.gus.controls
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public final class CountTime
   {
       
      
      public function CountTime(param1:Number, param2:Function, param3:Array = null)
      {
         var aTimer:Timer;
         var time:Number = param1;
         var func:Function = param2;
         var parameter:Array = param3;
         super();
         aTimer = new Timer(time,1);
         aTimer.addEventListener(TimerEvent.TIMER_COMPLETE,function(param1:TimerEvent):*
         {
            (param1.target as Timer).stop();
            (param1.target as Timer).removeEventListener(TimerEvent.TIMER_COMPLETE,arguments.callee);
            func.apply(null,parameter);
         });
         aTimer.start();
      }
   }
}
