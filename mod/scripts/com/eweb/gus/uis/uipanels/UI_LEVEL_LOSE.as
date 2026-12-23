package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.controls.ControlLevel;
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.uis.UI;
   import com.miniclip.MiniclipGameManager;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import gs.TweenMax;
   import universals.gus.SwfLoader;
   
   public class UI_LEVEL_LOSE extends UI
   {
       
      
      public function UI_LEVEL_LOSE(param1:Sprite)
      {
         super(param1);
         Data.dataToShade();
         if(Data.level == 0)
         {
            ControlLevel.setMedal(false,true);
         }
         Data.scoreLevelData["_" + Data.level.toString()] = Data.score;
         sethighscore();
         Data.sharedToData();
         init();
      }
      
      override public function init() : void
      {
         super.init();
         if(null != _view["submit"])
         {
            _view["submit"].visible = false;
            _view["submit"].mouseEnabled = false;
         }
         if(null != _view["menu"] && null != _view["next"])
         {
            var nextBounds:Rectangle = _view["next"].getBounds(_view);
            var menuBounds:Rectangle = _view["menu"].getBounds(_view);
            _view["menu"].x += Math.round(nextBounds.x + nextBounds.width * 0.5 - (menuBounds.x + menuBounds.width * 0.5));
         }
      }
      
      override protected function menu() : void
      {
         super.menu();
         UI_SELECT_LEVEL.openWinterOnInit = Level.isWinter();
         Config.document.addChild(new UI_SELECT_LEVEL(new (SwfLoader.getViewObjectByName(Language.language + "_ui_关卡_选择"))()));
         transition();
         deleteMe();
      }
      
      override protected function next() : void
      {
         ControlSYS.gameClear();
         ControlSYS.gameStart();
         transition();
         deleteMe();
      }
      
      override protected function submit() : void
      {
         super.submit();
         var _loc1_:int = 0;
         var _loc2_:int = int(Data.jLevelScoreList.length - 1);
         while(_loc2_ >= 0)
         {
            _loc1_ += Data.jLevelScoreList[_loc2_];
            _loc2_--;
         }
         MiniclipGameManager.services.saveHighscore(_loc1_);
         (_view["submit"] as SimpleButton).mouseEnabled = false;
         (_view["submit"] as SimpleButton).enabled = false;
         TweenMax.to(_view["submit"],0,{"colorMatrixFilter":{"saturation":0}});
      }
      
      override protected function back() : void
      {
         super.back();
      }
   }
}
