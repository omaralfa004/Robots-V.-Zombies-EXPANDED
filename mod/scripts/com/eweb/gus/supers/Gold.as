package com.eweb.gus.supers
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.CountTime;
   import com.eweb.gus.datas.Level;
   import flash.display.Bitmap;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import universals.gus.ControlManage;
   
   public class Gold extends SuperObject
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      public var goodName:String;
      
      private var _winterBm:Bitmap;
      
      public function Gold(param1:MovieClip, param2:String)
      {
         super();
         manage.push(this);
         _view = param1;
         _name = param2;
         addChild(_view);
         buttonMode = true;
         mouseEnabled = true;
         mouseChildren = true;
         addEventListener(MouseEvent.CLICK,clickHD);
         _view.play();
         _view.addFrameScript(_view.totalFrames - 1,JstopFrame);
         if(Level.isWinter() && _name == "Gold_1")
         {
            initWinterGoldView();
         }
      }
      
      private function initWinterGoldView() : void
      {
         _view.alpha = 0;
         _winterBm = new Bitmap();
         _winterBm.smoothing = false;
         _winterBm.x = -49;
         _winterBm.y = -93;
         addChild(_winterBm);
         var ldr:Loader = new Loader();
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(ldr.content is Bitmap && _winterBm != null)
            {
               _winterBm.bitmapData = (ldr.content as Bitmap).bitmapData;
            }
         });
         ldr.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
         {
         });
         ldr.load(new URLRequest("sprites/buildings_winter/gold_1.png?v=4"));
      }
      
      private function JstopFrame() : void
      {
         var temP_val:Number;
         _view.stop();
         temP_val = Math.round(Math.random() * 2000);
         new CountTime(temP_val,function():*
         {
            if(_view)
            {
               _view.play();
            }
         });
      }
      
      private function clickHD(param1:MouseEvent) : void
      {
      }
      
      override public function stopAction() : Boolean
      {
         if(_name == "Goods_6")
         {
            return false;
         }
         if(Boolean(_view["mc"]) && Boolean(_view["mc"]["mc"]))
         {
            _view["mc"]["mc"].stop();
            _stopitem.push(_view["mc"]["mc"]);
         }
         else if(_view["mc"])
         {
            super.stopAction();
         }
         return false;
      }
      
      override public function playAction() : Boolean
      {
         if(_name == "Goods_6")
         {
            if(Boolean(_view["mc"]) && Boolean(_view["mc"]["mc"]))
            {
               _view["mc"]["mc"].play();
            }
            return false;
         }
         if(Boolean(_view["mc"]) && Boolean(_view["mc"]["mc"]))
         {
            _view["mc"]["mc"].play();
         }
         else if(_view["mc"])
         {
            super.playAction();
         }
         return false;
      }
      
      override public function deleteMe() : void
      {
         removeEventListener(MouseEvent.CLICK,clickHD);
         _winterBm = null;
         super.deleteMe();
         manage.splice(this);
      }
   }
}
