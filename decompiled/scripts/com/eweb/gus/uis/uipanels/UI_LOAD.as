package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.uis.UI;
   import flash.display.MovieClip;
   import universals.gus.SwfLoader;
   
   public class UI_LOAD extends UI
   {
       
      
      public function UI_LOAD(param1:MovieClip)
      {
         super(param1);
         param1.addFrameScript(param1.totalFrames - 1,stopAction);
         param1.play();
      }
      
      private function stopAction() : void
      {
         if(null != _view)
         {
            (_view as MovieClip).stop();
            start();
         }
      }
      
      override protected function start() : void
      {
         super.start();
         Config.document.addChild(new UI_START(new (SwfLoader.getViewObjectByName("ui_start"))()));
         transition();
         deleteMe();
      }
   }
}
