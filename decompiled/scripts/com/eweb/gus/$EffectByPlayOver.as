package com.eweb.gus
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.getQualifiedClassName;
   import universals.gus.ArrayObject;
   
   public class $EffectByPlayOver extends Sprite
   {
      
      private static var _item:Array = [];
      
      private static const MAX:Number = 50;
      
      private static var _manage:Array = [];
       
      
      private var _view:MovieClip;
      
      private var _name:String;
      
      private var _which_manage:Array;
      
      public var myX:Number = 0;
      
      public var myY:Number = 0;
      
      public var myZ:Number = 0;
      
      public var myID:Number = 0;
      
      public var myDepth:Number = 0;
      
      public function $EffectByPlayOver(param1:MovieClip, param2:Number = 1)
      {
         super();
         _view = param1;
         if(null != _view["hit"])
         {
            _view["hit"].visible = false;
         }
         _view.gotoAndPlay(param2);
         _view.addFrameScript(_view.totalFrames - 1,overScript);
         _name = getQualifiedClassName(_view);
         addChild(_view);
         initManage();
      }
      
      public static function stop() : void
      {
         var _loc1_:$EffectByPlayOver = null;
         for each(_loc1_ in _item)
         {
            _loc1_.stopView();
         }
      }
      
      public static function play() : void
      {
         var _loc1_:$EffectByPlayOver = null;
         for each(_loc1_ in _item)
         {
            _loc1_.playView();
         }
      }
      
      public static function clear() : void
      {
         var _loc1_:$EffectByPlayOver = null;
         var _loc2_:Number = _item.length - 1;
         while(_loc2_ >= 0)
         {
            _loc1_ = _item[_loc2_];
            _loc1_.deleteMe();
            _loc2_--;
         }
      }
      
      public function initManage() : void
      {
         var _loc1_:$EffectByPlayOver = null;
         _item.push(this);
         var _loc2_:Number = ArrayObject.isIndex(_manage,_name,0);
         if(-1 == _loc2_)
         {
            _which_manage = [_name,this];
            _manage.push(_which_manage);
         }
         else
         {
            _which_manage = _manage[_loc2_];
            _which_manage.push(this);
            if(_which_manage.length > MAX + 1)
            {
               _loc1_ = _which_manage[1];
               _loc1_.deleteMe();
            }
         }
      }
      
      private function overScript() : void
      {
         if(null != _view)
         {
            _view.stop();
            deleteMe();
         }
      }
      
      public function moveTOXZY(param1:Number, param2:Number, param3:Number) : void
      {
         myX = param1;
         myY = param2;
         myZ = param3;
         x = param1;
         y = param2 - param3;
      }
      
      public function stopView() : void
      {
         _view.stop();
      }
      
      public function playView() : void
      {
         _view.play();
      }
      
      public function deleteMe() : void
      {
         if(null != _view)
         {
            removeChild(_view);
            _view.stop();
         }
         if(null != parent)
         {
            parent.removeChild(this);
         }
         _view = null;
         _item.splice(_item.indexOf(this),1);
         _which_manage.splice(_which_manage.indexOf(this),1);
      }
   }
}
