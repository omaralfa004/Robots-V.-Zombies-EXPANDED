package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.uis.UI;
   import flash.display.Sprite;
   
   public class UI_DBOX_SURE extends UI
   {
       
      
      private var _conter:UI;
      
      public function UI_DBOX_SURE(param1:Sprite, param2:UI)
      {
         super(param1);
         _conter = param2;
         _conter.mouseEnabled = false;
         _conter.mouseChildren = false;
      }
      
      override protected function yes() : void
      {
         super.yes();
         _conter.sureAction(true);
         _conter.mouseEnabled = true;
         _conter.mouseChildren = true;
         _conter = null;
         deleteMe();
      }
      
      override protected function no() : void
      {
         super.no();
         _conter.mouseEnabled = true;
         _conter.mouseChildren = true;
         _conter = null;
         deleteMe();
      }
   }
}
