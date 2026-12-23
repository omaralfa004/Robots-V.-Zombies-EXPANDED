package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.controls.ControlSound;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.uis.UI;
   import flash.display.Sprite;
   import universals.gus.SwfLoader;
   
   public class UI_SELECT_LEVEL extends UI
   {
       
      
      public function UI_SELECT_LEVEL(param1:Sprite)
      {
         super(param1);
         ControlSound.addSound("SFX_开始背景",true,true);
         Config.stage.focus = null;
      }
      
      override public function init() : void
      {
         var _loc1_:Number = NaN;
         Data.sharedToData();
         super.init();
         _loc1_ = 1;
         while(_loc1_ <= Data.level_max)
         {
            if(Data.level_lock < _loc1_)
            {
               setEnable("select_" + _loc1_,false);
            }
            _loc1_++;
         }
      }
      
      override protected function select(param1:Array) : void
      {
         Data.level = param1[1];
         ControlSYS.gameClear();
         ControlSYS.gameStart();
         transition();
         deleteMe();
      }
      
      override protected function back() : void
      {
         Config.document.addChildAt(new UI_START(new (SwfLoader.getViewObjectByName(Language.language + "_ui_开始"))()),0);
         transition();
         deleteMe();
      }
      
      override public function deleteMe() : void
      {
         super.deleteMe();
      }
   }
}
