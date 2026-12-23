package com.eweb.gus.supers
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.CountTime;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import universals.gus.ControlManage;
   
   public class Gold extends SuperObject
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      public var goodName:String;
      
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
         super.deleteMe();
         manage.splice(this);
      }
   }
}
