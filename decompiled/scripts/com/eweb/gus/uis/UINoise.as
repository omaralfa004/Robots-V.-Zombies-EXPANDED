package com.eweb.gus.uis
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class UINoise extends Sprite
   {
       
      
      private var _frame:Number = 0;
      
      private var _bitmap:Bitmap;
      
      private var _bitmapdata:BitmapData;
      
      public function UINoise(param1:Number = 3, param2:Number = 760, param3:Number = 570)
      {
         super();
         _frame = param1;
         _bitmapdata = new BitmapData(param2,param3);
         _bitmap = new Bitmap(_bitmapdata);
         _bitmapdata.noise(Math.random() * 100,0,255,1 | 2 | 4,true);
         addChild(_bitmap);
         addEventListener(Event.ENTER_FRAME,enter_frameHD);
      }
      
      private function enter_frameHD(param1:Event) : void
      {
         --_frame;
         _bitmapdata.noise(Math.random() * 100,0,255,1 | 2 | 4,true);
         if(_frame < 0)
         {
            deleteMe();
         }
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
