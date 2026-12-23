package com.eweb.gus.uis
{
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.uis.uipanels.UI_LEVEL_COMPLETE;
   import com.eweb.gus.uis.uipanels.UI_LEVEL_LOSE;
   import com.eweb.gus.uis.uipanels.UI_LEVEL_WIN;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import universals.gus.SwfLoader;
   
   public class UIPASS extends Sprite
   {
       
      
      private var _frame:Number = 0;
      
      private var _frame_total:Number = 0;
      
      private var _bitmap:Bitmap;
      
      private var _bitmapdata:BitmapData;
      
      private var _pass_state:String;
      
      public function UIPASS(param1:String, param2:Number = 60, param3:Number = 760, param4:Number = 570)
      {
         super();
         _pass_state = param1;
         _frame_total = _frame = param2;
         _bitmapdata = new BitmapData(param3,param4);
         _bitmap = new Bitmap(_bitmapdata);
         _bitmapdata.noise(Math.random() * 100,0,255,1 | 2 | 4,true);
         addChild(_bitmap);
         addEventListener(Event.ENTER_FRAME,enter_frameHD);
         alpha = 0;
      }
      
      private function enter_frameHD(param1:Event) : void
      {
         if(_frame >= _frame_total * 0.5)
         {
            alpha = (1 - _frame / _frame_total) * 2;
         }
         else
         {
            alpha = _frame / (_frame_total * 0.5);
         }
         if(_frame == Math.floor(_frame_total / 2))
         {
            passAction();
         }
         --_frame;
         _bitmapdata.noise(Math.random() * 100,0,255,1 | 2 | 4,true);
         if(_frame < 0)
         {
            deleteMe();
         }
      }
      
      protected function passAction() : void
      {
         var _loc1_:UI = null;
         ControlSYS.gameClear();
         switch(_pass_state)
         {
            case "win":
               _loc1_ = new UI_LEVEL_WIN(new (SwfLoader.getViewObjectByName(Language.language + "_ui_关卡_通关"))());
               break;
            case "complete":
               _loc1_ = new UI_LEVEL_COMPLETE(new (SwfLoader.getViewObjectByName(Language.language + "_ui_关卡_通关"))());
               break;
            case "lose":
               _loc1_ = new UI_LEVEL_LOSE(new (SwfLoader.getViewObjectByName(Language.language + "_ui_关卡_失败"))());
         }
         Config.document.addChildAt(_loc1_,0);
      }
      
      public function deleteMe() : void
      {
         removeEventListener(Event.ENTER_FRAME,enter_frameHD);
         if(parent)
         {
            parent.removeChild(this);
         }
         if(_bitmap)
         {
            if(_bitmap.parent)
            {
               _bitmap.parent.removeChild(_bitmap);
            }
         }
         _bitmapdata.dispose();
         _bitmap = null;
         _bitmapdata = null;
      }
   }
}
