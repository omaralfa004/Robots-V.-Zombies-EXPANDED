package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.uis.UI;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   
   public class UI_MISSION extends UI
   {
       
      
      public function UI_MISSION(param1:Sprite)
      {
         super(param1);
      }
      
      override public function init() : void
      {
         super.init();
         var _loc1_:Number = 1;
         while(_loc1_ <= 12)
         {
            if(!Data.medal["_" + _loc1_])
            {
               _view["medal_" + _loc1_]["mc"].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
            }
            (_view["medal_" + _loc1_] as MovieClip).stop();
            (_view["medal_" + _loc1_] as MovieClip).buttonMode = true;
            (_view["medal_" + _loc1_] as MovieClip).addEventListener(MouseEvent.MOUSE_OUT,mouseOver);
            (_view["medal_" + _loc1_] as MovieClip).addEventListener(MouseEvent.MOUSE_OVER,mouseOut);
            _loc1_++;
         }
      }
      
      protected function mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Number = 1;
         while(_loc2_ <= 12)
         {
            if(param1.currentTarget == _view["medal_" + _loc2_])
            {
               (_view["medal_" + _loc2_] as MovieClip).gotoAndStop(2);
            }
            else
            {
               (_view["medal_" + _loc2_] as MovieClip).gotoAndStop(1);
            }
            _loc2_++;
         }
      }
      
      protected function mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Number = 1;
         while(_loc2_ <= 12)
         {
            (_view["medal_" + _loc2_] as MovieClip).gotoAndStop(1);
            _loc2_++;
         }
      }
      
      override protected function back() : void
      {
         var _loc1_:Number = 1;
         while(_loc1_ <= 12)
         {
            (_view["medal_" + _loc1_] as MovieClip).removeEventListener(MouseEvent.MOUSE_OUT,mouseOver);
            (_view["medal_" + _loc1_] as MovieClip).removeEventListener(MouseEvent.MOUSE_OVER,mouseOut);
            _loc1_++;
         }
         deleteMe();
         transition();
      }
   }
}
