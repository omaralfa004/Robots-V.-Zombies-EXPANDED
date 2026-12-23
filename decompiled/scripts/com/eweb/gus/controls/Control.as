package com.eweb.gus.controls
{
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   
   public class Control
   {
       
      
      public var key_W_pressed:Boolean = false;
      
      public var key_S_pressed:Boolean = false;
      
      public var key_A_pressed:Boolean = false;
      
      public var key_D_pressed:Boolean = false;
      
      public var key_Q_pressed:Boolean = false;
      
      public var key_E_pressed:Boolean = false;
      
      public var key_MOUSE_wheel:Number = 0;
      
      public var key_MOUSE_down:Boolean = false;
      
      private var player_array:Array;
      
      private var key_buffer:Number = 8;
      
      private var _noControlTime:Number = 90;
      
      public function Control()
      {
         player_array = [0,0];
         super();
         Config.stage.addEventListener(KeyboardEvent.KEY_DOWN,downHD);
         Config.stage.addEventListener(KeyboardEvent.KEY_UP,upHD);
         Config.stage.addEventListener(Event.ENTER_FRAME,enter_frameHD);
         Config.stage.addEventListener(MouseEvent.MOUSE_WHEEL,mouse_wheelHD);
         Config.stage.addEventListener(MouseEvent.MOUSE_DOWN,mouse_downHD);
         Config.stage.addEventListener(MouseEvent.MOUSE_UP,mouse_upHD);
         Config.stage.addEventListener(Event.DEACTIVATE,resumeHD);
         Config.stage.focus = null;
      }
      
      private function resumeHD(param1:*) : void
      {
         key_MOUSE_wheel = 0;
         key_A_pressed = false;
         key_D_pressed = false;
         key_S_pressed = false;
         key_W_pressed = false;
         key_MOUSE_down = false;
      }
      
      private function clear_controler_key() : void
      {
         key_MOUSE_wheel = 0;
         key_A_pressed = false;
         key_D_pressed = false;
         key_S_pressed = false;
         key_W_pressed = false;
         key_MOUSE_down = false;
      }
      
      private function resume_controler_key() : void
      {
         key_MOUSE_wheel = 0;
         key_A_pressed = false;
         key_S_pressed = false;
         key_D_pressed = false;
         key_W_pressed = false;
         key_MOUSE_down = false;
      }
      
      private function downHD(param1:KeyboardEvent) : void
      {
         var _loc2_:Number = param1.keyCode;
         if(_loc2_ == Keyboard.ESCAPE || _loc2_ == Config.key_P_code)
         {
            UI_INFO.value.pauseAction();
         }
         if(_loc2_ >= 49 && _loc2_ <= 56)
         {
         }
         if(_loc2_ == Keyboard.SPACE)
         {
         }
         if(_loc2_ == Data.key_S_code)
         {
            push_key("S");
            key_S_pressed = true;
         }
         if(_loc2_ == Data.key_W_code)
         {
            push_key("W");
            key_W_pressed = true;
         }
         if(_loc2_ == Data.key_A_code)
         {
            push_key("A");
            key_A_pressed = true;
         }
         if(_loc2_ == Data.key_D_code)
         {
            push_key("D");
            key_D_pressed = true;
         }
      }
      
      private function upHD(param1:KeyboardEvent) : void
      {
         var _loc2_:Number = param1.keyCode;
         if(_loc2_ == Data.key_S_code)
         {
            key_S_pressed = false;
         }
         if(_loc2_ == Data.key_W_code)
         {
            key_W_pressed = false;
         }
         if(_loc2_ == Data.key_A_code)
         {
            key_A_pressed = false;
         }
         if(_loc2_ == Data.key_D_code)
         {
            key_D_pressed = false;
         }
      }
      
      private function enter_frameHD(param1:Event) : void
      {
         --_noControlTime;
         if(key_buffer > 0)
         {
            --key_buffer;
            if(key_buffer == 0)
            {
               player_array = [0,0];
            }
         }
      }
      
      private function push_key(param1:String) : void
      {
         _noControlTime = 90;
         if(!this["key_" + param1 + "_pressed"])
         {
            player_array.push(param1);
            player_array.shift();
            key_buffer = 8;
         }
      }
      
      private function mouse_wheelHD(param1:MouseEvent) : void
      {
         key_MOUSE_wheel = param1.delta;
      }
      
      private function mouse_downHD(param1:MouseEvent) : void
      {
         key_MOUSE_down = true;
      }
      
      private function mouse_upHD(param1:MouseEvent) : void
      {
         key_MOUSE_down = false;
      }
      
      public function setControler(param1:*) : void
      {
      }
      
      public function getControler() : *
      {
      }
      
      public function deleteMe() : void
      {
         Config.stage.removeEventListener(KeyboardEvent.KEY_DOWN,downHD);
         Config.stage.removeEventListener(KeyboardEvent.KEY_UP,upHD);
         Config.stage.removeEventListener(Event.ENTER_FRAME,enter_frameHD);
         Config.stage.removeEventListener(MouseEvent.MOUSE_WHEEL,mouse_wheelHD);
         Config.stage.removeEventListener(MouseEvent.MOUSE_DOWN,mouse_downHD);
         Config.stage.removeEventListener(MouseEvent.MOUSE_UP,mouse_upHD);
         Config.stage.removeEventListener(Event.DEACTIVATE,resumeHD);
      }
   }
}
