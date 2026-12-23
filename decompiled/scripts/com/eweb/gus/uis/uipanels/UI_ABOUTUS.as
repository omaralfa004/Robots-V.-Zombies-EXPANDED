package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.uis.UI;
   import flash.display.Sprite;
   
   public class UI_ABOUTUS extends UI
   {
       
      
      public function UI_ABOUTUS(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function back() : void
      {
         super.back();
         deleteMe();
      }
   }
}
