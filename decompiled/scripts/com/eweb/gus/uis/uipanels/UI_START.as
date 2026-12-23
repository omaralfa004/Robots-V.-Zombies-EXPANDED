package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.controls.ControlSound;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.uis.UI;
   import com.miniclip.advertising.components.AdvertContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import universals.gus.SwfLoader;
   
   public class UI_START extends UI
   {
       
      
      public function UI_START(param1:MovieClip)
      {
         super(param1);
         ControlSound.addSound("SFX_开始背景",true,true);
         sound(true);
      }
      
      override public function init() : void
      {
         super.init();
         if(isNaN(Data.shared.data["level_lock"]))
         {
            setEnable("next",false);
         }
         if(!Data.unLockLifeMode)
         {
            setEnable("back",false);
         }
         (_view["sound"] as MovieClip).buttonMode = true;
         var _loc1_:AdvertContainer = new AdvertContainer("g1",160,90);
         _loc1_.x = 540;
         _loc1_.y = 240;
         this.addChild(_loc1_);
      }
      
      override protected function start() : void
      {
         super.start();
         if(isNaN(Data.shared.data["level_lock"]) || Data.shared.data["level_lock"] == 1)
         {
            sureAction(true);
         }
         else
         {
            Config.document.addChild(new UI_DBOX_SURE(new (SwfLoader.getViewObjectByName(Language.language + "_ui_提示覆盖"))(),this));
         }
      }
      
      override protected function next() : void
      {
         super.next();
         Config.document.addChild(new UI_SELECT_LEVEL(new (SwfLoader.getViewObjectByName(Language.language + "_ui_关卡_选择"))()));
         transition();
         deleteMe();
      }
      
      override protected function back() : void
      {
         Data.level = 0;
         ControlSYS.gameClear();
         ControlSYS.gameStart();
         transition();
         deleteMe();
      }
      
      override protected function credits() : void
      {
         super.credits();
         Config.document.addChild(new UI_ABOUTUS(new (SwfLoader.getViewObjectByName("ui_about"))() as Sprite));
      }
      
      override public function sureAction(param1:Boolean) : void
      {
         super.sureAction(param1);
         if(param1)
         {
            Data.level_lock = 1;
            Data.level = 1;
            Data.gameDifficulty = Config.DIFFICULTY_EASY;
            ControlSYS.gameClear();
            ControlSYS.gameStart();
            transition();
            deleteMe();
         }
      }
      
      override public function deleteMe() : void
      {
         super.deleteMe();
      }
   }
}
