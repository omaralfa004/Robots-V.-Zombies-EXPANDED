package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.uis.UI;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;

   public class UI_ABOUTUS extends UI
   {


      public function UI_ABOUTUS(param1:Sprite)
      {
         super(param1);
      }

      override public function init() : void
      {
         var _loc1_:int = 0;
         var _loc2_:DisplayObject = null;
         var _loc3_:Rectangle = null;
         var _loc4_:Rectangle = null;
         var _loc5_:TextFormat = null;
         var _loc6_:TextField = null;
         super.init();
         _loc1_ = 0;
         while(_loc1_ < _view.numChildren)
         {
            _loc2_ = _view.getChildAt(_loc1_);
            if(_loc2_ != _view["back"])
            {
               _loc3_ = _loc2_.getBounds(_view);
               if(_loc3_.height > 0 && _loc3_.height < 80 && _loc3_.width > 80 && _loc3_.width < 320)
               {
                  _loc2_.visible = false;
               }
            }
            _loc1_++;
         }
         _loc4_ = _view.getBounds(_view);
         _loc5_ = new TextFormat("_sans",18,16777215,true);
         _loc5_.align = TextFormatAlign.CENTER;
         _loc5_.leading = 6;
         _loc6_ = new TextField();
         _loc6_.defaultTextFormat = _loc5_;
         _loc6_.multiline = true;
         _loc6_.wordWrap = true;
         _loc6_.selectable = false;
         _loc6_.mouseEnabled = false;
         _loc6_.width = _loc4_.width - 40;
         _loc6_.height = 70;
         _loc6_.text = "Original game by: LeyouGames\nModded by: Omar Alfageeh";
         _loc6_.x = _loc4_.x + 20;
         _loc6_.y = _loc4_.y + (_loc4_.height - _loc6_.height) * 0.36;
         _view.addChild(_loc6_);
      }

      override protected function back() : void
      {
         super.back();
         deleteMe();
      }
   }
}
