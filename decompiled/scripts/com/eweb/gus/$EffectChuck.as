package com.eweb.gus
{
   import com.eweb.gus.controls.ControlEffect;
   import com.eweb.gus.datas.Data;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import universals.gus.SwfLoader;
   
   public class $EffectChuck
   {
      
      private static var _item:Array = [];
      
      private static const enemy_1:String = "碎屑_敌人步兵";
      
      private static const enemy_2:String = "碎屑_敌人步兵";
      
      private static const enemy_3:String = "碎屑_敌人步兵";
      
      private static const enemy_4:String = "碎屑_敌人步兵";
      
      private static const enemy_5:String = "碎屑_敌人步兵";
      
      private static const enemy_6:String = "碎屑_敌人步兵";
      
      private static const enemy_7:String = "碎屑_敌人步兵";
      
      private static const enemy_8:String = "碎屑_敌人步兵";
      
      private static const land:String = "碎屑_小沙子";
      
      private static const black_land:String = "弹坑";
      
      private static const title:String = "提示_横条";
       
      
      public function $EffectChuck()
      {
         super();
      }
      
      public static function chuck(param1:String, param2:Number, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0, param7:Number = 5, param8:Number = 14, param9:Number = 60, param10:Number = NaN, param11:Number = 1, param12:String = null, param13:Number = 3, param14:Boolean = false) : Sprite
      {
         var viewname:String = null;
         var view:MovieClip = null;
         var index:Number = NaN;
         var name:String = param1;
         var sx:Number = param2;
         var sy:Number = param3;
         var sz:Number = param4;
         var xspeed:Number = param5;
         var yspeed:Number = param6;
         var zspeed:Number = param7;
         var step:Number = param8;
         var rotation:Number = param9;
         var gravity:Number = param10;
         var scale:Number = param11;
         var effect:String = param12;
         var effecttime:Number = param13;
         var testMap:Boolean = param14;
         try
         {
            viewname = String($EffectChuck[name.toLowerCase()]);
            if(null != viewname)
            {
               view = new (SwfLoader.getViewObjectByName(viewname))();
               try
               {
                  view.gotoAndStop(name);
               }
               catch(e:ArgumentError)
               {
               }
               if(view.currentLabel != name)
               {
                  view.gotoAndStop(Math.floor(Math.random() * view.totalFrames) + 1);
               }
               if(Math.abs(rotation) > 15)
               {
                  view.rotation = Math.random() * 360;
               }
               view.x = sx;
               view.y = sy - sz;
               view.myX = sx;
               view.myY = sy;
               view.myZ = sz;
               if(Math.abs(scale) == 1)
               {
                  view.scaleX = scale;
               }
               else
               {
                  view.scaleX = view.scaleY = scale;
               }
               index = Data.cont_object.numChildren - 1;
               if(index < 0)
               {
                  index = 0;
               }
               Data.cont_object.addChildAt(view,index);
               _item.push([step,view,xspeed,yspeed,zspeed,rotation,gravity,scale,effect,effecttime,testMap]);
            }
         }
         catch(e:Error)
         {
            switch(true)
            {
               case e is ReferenceError:
               case e is TypeError:
               default:
                  throw §§pop().§§slot[1];
            }
         }
         return view;
      }
      
      public static function chuckView(param1:MovieClip, param2:Number, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0, param7:Number = 5, param8:Number = 14, param9:Number = 60, param10:Number = NaN, param11:Number = 1, param12:String = null, param13:Number = 3, param14:Boolean = false) : DisplayObject
      {
         param1.x = param2;
         param1.y = param3 - param4;
         param1.myX = param2;
         param1.myY = param3;
         param1.myZ = param4;
         if(Math.abs(param11) == 1)
         {
            param1.scaleX = param11;
         }
         else
         {
            param1.scaleX = param1.scaleY = param11;
         }
         _item.push([param8,param1,param5,param6,param7,param9,param10,param11,param12,param13,param14]);
         return param1;
      }
      
      public static function chuckText(param1:String, param2:Number, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0, param7:Number = 5, param8:Number = 14, param9:Number = 60, param10:Number = NaN, param11:DisplayObjectContainer = null, param12:Number = 0, param13:Number = 8) : DisplayObject
      {
         var _loc16_:DisplayObject = null;
         var _loc14_:MovieClip = new MovieClip();
         var _loc15_:TextField;
         (_loc15_ = new TextField()).htmlText = "<font size=\'" + param13.toString() + "\' face=\'Impact\' color=\'#" + param12.toString(16) + "\'>" + param1 + "</font>";
         _loc15_.x = -_loc15_.textWidth / 2;
         _loc15_.y = -_loc15_.textHeight;
         _loc15_.selectable = false;
         _loc15_.mouseEnabled = false;
         _loc15_.mouseWheelEnabled = false;
         _loc15_.filters = [new GlowFilter(param12,1,3,3,1)];
         _loc14_.mouseEnabled = false;
         _loc14_.mouseChildren = false;
         _loc14_.addChild(_loc15_);
         if(null != param11)
         {
            param11.addChild(_loc14_);
         }
         else if(null != Data.cont_object)
         {
            Data.cont_object.addChild(_loc14_);
         }
         if(null != _loc14_.parent)
         {
            _loc16_ = $EffectChuck.chuckView(_loc14_,param2,param3,param4,param5,param6,param7,param8,param9,param10);
         }
         return _loc16_;
      }
      
      public static function update() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:MovieClip = null;
         var _loc4_:Number = NaN;
         var _loc5_:Rectangle = null;
         _loc1_ = _item.length - 1;
         while(_loc1_ >= 0)
         {
            _loc3_ = _item[_loc1_][1];
            _loc3_.myX += _item[_loc1_][2];
            _loc3_.myY += _item[_loc1_][3];
            _loc3_.myZ += _item[_loc1_][4];
            _loc3_.x = _loc3_.myX;
            _loc3_.y = _loc3_.myY - _loc3_.myZ;
            _loc4_ = Math.atan2(_item[_loc1_][3],_item[_loc1_][2]) * 180 / Math.PI;
            _loc3_.alpha = Math.min(_item[_loc1_][0] / 6,1);
            _loc3_.rotation += _item[_loc1_][5];
            if(!isNaN(_item[_loc1_][6]))
            {
               _item[_loc1_][4] -= _item[_loc1_][6];
            }
            if(Math.abs(_item[_loc1_][7]) < 1)
            {
               _item[_loc1_][7] += 0.0026;
            }
            if(Math.abs(_item[_loc1_][7]) == 1)
            {
               _loc3_.scaleX = _item[_loc1_][7];
            }
            else
            {
               _loc3_.scaleX = _loc3_.scaleY = _item[_loc1_][7];
            }
            if(_item[_loc1_][8] != null)
            {
               if(Math.floor(_item[_loc1_][0] % _item[_loc1_][9]) == 0)
               {
                  _loc5_ = _loc3_.getBounds(_loc3_);
                  ControlEffect.addEffect(_item[_loc1_][8],_loc3_.myX,_loc3_.myY,_loc3_.myZ,_loc3_.scaleX,_loc4_);
               }
            }
            --_item[_loc1_][0];
            if(!_item[_loc1_][10])
            {
            }
            if(_item[_loc1_][0] <= 0)
            {
               removeItemByIndex(_loc1_);
            }
            _loc1_--;
         }
      }
      
      private static function removeItemByIndex(param1:Number) : void
      {
         var _loc2_:Array = _item.splice(param1,1)[0];
         var _loc3_:Sprite = _loc2_[1];
         if(null != _loc3_.parent)
         {
            _loc3_.parent.removeChild(_loc3_);
         }
      }
      
      public static function deleteMe() : void
      {
         var _loc1_:Number = NaN;
         _loc1_ = _item.length - 1;
         while(_loc1_ >= 0)
         {
            removeItemByIndex(_loc1_);
            _loc1_--;
         }
      }
   }
}
