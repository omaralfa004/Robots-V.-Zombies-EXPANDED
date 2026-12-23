package com.eweb.gus.uis
{
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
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
         var titleTf:TextField = _model.info.textName as TextField;
         titleTf.htmlText = "<b>" + param1[0] + "</b>";
         fitTitle(titleTf);
         var tf:TextField = _model.info.textValue as TextField;
         tf.htmlText = param1[1];
         fitDescription(tf);
         _model.mouseChildren = false;
         _model.mouseEnabled = false;
         _model.buttonMode = false;
         UI_INFO.value.addChild(_model);
         _model.x = 600;
         _model.y = 385;
         _model.stop();
      }
      
      private function fitTitle(param1:TextField) : void
      {
         var nl:int = 0;
         var fmt:TextFormat = null;
         var sz:Number = NaN;
         if(null == param1 || param1.text == null || param1.text == "")
         {
            return;
         }
         nl = param1.text.indexOf("\r");
         if(nl == -1)
         {
            nl = param1.text.indexOf("\n");
         }
         if(nl <= 0)
         {
            return;
         }
         fmt = param1.getTextFormat(0,nl);
         sz = fmt != null && fmt.size != null ? Number(fmt.size) : 16;
         while(sz > 9 && (param1.numLines > 2 || param1.maxScrollV > 1))
         {
            sz -= 1;
            fmt.size = sz;
            param1.setTextFormat(fmt,0,nl);
         }
      }

      private function fitDescription(param1:TextField) : void
      {
         if(null == param1 || param1.text == null || param1.text == "")
         {
            return;
         }
         var fmt:TextFormat = param1.getTextFormat();
         var sz:Number = fmt != null && fmt.size != null ? Number(fmt.size) : 12;
         while(sz > 8 && (param1.textHeight > param1.height - 4 || param1.maxScrollV > 1))
         {
            sz -= 1;
            fmt.size = sz;
            param1.setTextFormat(fmt);
         }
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
