package com.eweb.gus.uis
{
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.uis.uipanels.UI_HELP;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import universals.gus.SwfLoader;
   
   public class JShowLevelEffect
   {
      
      public static var jshowLevelEffect:JShowLevelEffect;
       
      
      private var _model:MovieClip;
      
      public function JShowLevelEffect()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         var _loc1_:Class = SwfLoader.getViewObjectByName("特效_等待");
         _model = new _loc1_();
         Config.document.addChild(_model);
         _model["mission"].output.gotoAndStop(Level.displayLevel());
         _model.addFrameScript(_model.totalFrames - 1,stopFrame);
         _model.play();
         jshowLevelEffect = this;
      }
      
      private function stopFrame() : void
      {
         _model.stop();
         if(Data.cont_ui)
         {
            _model.parent.removeChild(_model);
            Data.cont_ui.addChild(_model);
            if(Data.level == 1 && !Data.isHelp)
            {
               Data.pause = true;
               Config.document.addChild(new UI_HELP(new (SwfLoader.getViewObjectByName(Language.language + "_ui_帮助页面"))()));
               Data.isHelp = 1;
               Data.dataToShade();
            }
         }
      }
      
      public function deleteMe() : void
      {
         if(_model)
         {
            _model.stop();
            if(_model.parent)
            {
               _model.parent.removeChild(_model);
            }
            _model = null;
         }
         jshowLevelEffect = null;
      }
   }
}
