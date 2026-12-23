package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.uis.UI;
   import flash.display.Sprite;
   import universals.gus.SwfLoader;
   
   public class UI_PAUSE extends UI
   {
      
      public static var value:UI_PAUSE;
       
      
      private var _controler:UI;
      
      public function UI_PAUSE(param1:Sprite, param2:UI)
      {
         if(null != value)
         {
            value.deleteMe();
         }
         value = this;
         _controler = param2;
         super(param1);
      }
      
      override protected function resume() : void
      {
         _controler.pauseAction();
         deleteMe();
      }
      
      override protected function quit() : void
      {
         Data.pause = true;
         Config.document.addChild(new UI_DBOX_SURE(new (SwfLoader.getViewObjectByName(Language.language + "_ui_提示退出"))(),this));
      }
      
      override public function sureAction(param1:Boolean) : void
      {
         Data.pause = false;
         if(param1)
         {
            ControlSYS.gameClear();
            Config.document.addChildAt(new UI_START(new (SwfLoader.getViewObjectByName(Language.language + "_ui_开始"))()),0);
            transition();
            deleteMe();
         }
      }
      
      override public function deleteMe() : void
      {
         _controler = null;
         super.deleteMe();
      }
   }
}
