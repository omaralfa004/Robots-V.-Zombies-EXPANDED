package com.eweb.gus.uis
{
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import universals.gus.SwfLoader;
   
   public class JGameInfo
   {
       
      
      private var _model:MovieClip;
      
      public function JGameInfo(param1:Array, param2:Point)
      {
         super();
         init(param1,param2);
      }
      
      private function init(param1:Array, param2:Point) : void
      {
         _model = new (SwfLoader.getViewObjectByName("信息框"))();
         _model.info.textName.htmlText = "<b>" + param1[0] + "</b>";
         _model.info.textValue.htmlText = param1[1];
         _model.mouseChildren = false;
         _model.mouseEnabled = false;
         _model.buttonMode = false;
         UI_INFO.value.addChild(_model);
         _model.x = 600;
         _model.y = 385;
         _model.stop();
      }
      
      public function nextFrame() : void
      {
         if(_model.currentFrame <= 15)
         {
            _model.nextFrame();
         }
      }
      
      public function deleteMe() : void
      {
         deleteMeMe();
      }
      
      private function deleteMeMe() : void
      {
         _model.stop();
         if(Boolean(_model) && Boolean(_model.parent))
         {
            _model.parent.removeChild(_model);
         }
         _model = null;
      }
   }
}
