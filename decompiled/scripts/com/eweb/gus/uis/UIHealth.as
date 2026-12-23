package com.eweb.gus.uis
{
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   
   public class UIHealth extends Sprite
   {
       
      
      private var _RECINIT:Rectangle;
      
      private var _view:Sprite;
      
      private var _hp1:Sprite;
      
      private var _hp2:Sprite;
      
      public function UIHealth(param1:Sprite)
      {
         super();
         _view = param1;
         _hp1 = _view["hp1"];
         _hp2 = _view["hp2"];
         _RECINIT = _view.getRect(_view);
         addChild(_view);
      }
      
      public function setHP(param1:Number) : void
      {
         if(null != _hp1)
         {
            if(!isNaN(param1))
            {
               _hp1.x = -(_hp1.width - param1 * _hp1.width);
            }
         }
      }
      
      public function getHP() : Number
      {
         var _loc1_:Number = NaN;
         if(null)
         {
            _loc1_ = (_hp1.x + _hp1.width) / _hp1.width;
         }
         return _loc1_;
      }
      
      public function deleteMe() : void
      {
         if(null != parent)
         {
            parent.removeChild(this);
         }
      }
   }
}
