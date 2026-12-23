package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.controls.ControlSound;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.supers.moves.Criter;
   import com.eweb.gus.uis.UI;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import universals.gus.SwfLoader;
   
   public class UI_START extends UI
   {
       
      
      public function UI_START(param1:MovieClip)
      {
         super(param1);
         Criter.preloadAll();
         ControlSound.addSound("SFX_开始背景",true,true);
         sound(true);
      }
      
      override public function init() : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:DisplayObject = null;
         var _loc5_:Rectangle = null;
         super.init();
         Data.sharedToData();
         if(isNaN(Data.shared.data["level_lock"]) && !Level.isWinterDebugUnlocked())
         {
            setEnable("next",false);
         }
         if(!Data.unLockLifeMode)
         {
            setEnable("back",false);
         }
         (_view["sound"] as MovieClip).buttonMode = true;
         for each(_loc2_ in ["miniLogo","link_moregames","highscores"])
         {
            if(null != _view[_loc2_])
            {
               _view[_loc2_].visible = false;
               if("mouseEnabled" in _view[_loc2_])
               {
                  _view[_loc2_].mouseEnabled = false;
               }
            }
         }
         _loc3_ = 0;
         while(_loc3_ < _view.numChildren)
         {
            _loc4_ = _view.getChildAt(_loc3_);
            _loc5_ = _loc4_.getBounds(_view);
            // Hide the unnamed top-left Miniclip Award Game badge
            if(_loc5_.left < 120 && _loc5_.top < 120 && _loc5_.width > 40 && _loc5_.width < 150 && _loc5_.height > 40 && _loc5_.height < 150)
            {
               _loc4_.visible = false;
            }
            _loc3_++;
         }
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
         UI_SELECT_LEVEL.openWinterOnInit = false;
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
            Data.level_lock = 12;
            Data.shared.data["level_lock"] = 12;
            Data.shared.flush();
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
