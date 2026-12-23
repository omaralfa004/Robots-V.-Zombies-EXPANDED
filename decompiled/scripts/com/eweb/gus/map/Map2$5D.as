package com.eweb.gus.map
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Map2$5D
   {
      
      private static var _map:Sprite;
      
      private static var _map_fore:Sprite;
      
      private static var _map_added:Sprite;
      
      private static var _map_fore_added:Sprite;
      
      private static var _map_hit:Sprite;
      
      private static var _map_object:Sprite;
      
      private static var _name:String;
      
      private static var _view:Bitmap;
      
      private static var _view_data:BitmapData;
      
      private static var _fore:Bitmap;
      
      private static var _fore_data:BitmapData;
      
      public static const Width:Number = 760;
      
      public static const Height:Number = 570;
      
      private static var _drive:MapDriver = new MapDriver();
      
      private static var _memory:Object = {};
      
      private static var _info:Array = [];
      
      private static var _map9midview:Array = [];
      
      private static var _bit2X:BitmapData;
      
      private static var _isLoop:Boolean;
      
      private static var _isLoopStar:Array;
      
      private static var _isLoopPage:Number;
      
      private static var _isLoopAspect:String;
      
      private static var _isLoopRandom:Boolean;
      
      public static const LEFT:String = "left";
      
      public static const RIGHT:String = "right";
      
      public static const UP:String = "up";
      
      public static const DOWN:String = "down";
       
      
      public function Map2$5D()
      {
         super();
      }
      
      public static function create(param1:Sprite, param2:Sprite, param3:String) : void
      {
         _view_data = new BitmapData(Width,Height);
         _view = new Bitmap(_view_data);
         _map_hit = new Sprite();
         _map_object = new Sprite();
         _map_added = new Sprite();
         _bit2X = new BitmapData(2,2);
         _map = param1;
         _map_hit.addChild(param2);
         _name = param3;
         mapInfo();
      }
      
      public static function rushView(param1:Number, param2:Number, param3:Boolean = false) : Boolean
      {
         var _loc4_:Boolean = false;
         if(_map9midview.toString() == [Math.floor(param2 / Height),Math.floor(param1 / Width)].toString())
         {
            _view_data.draw(_map_added,new Matrix(1,0,0,1,-param1 + Width / 2,-param2 + Height / 2));
            if(null != _fore_data)
            {
               _fore_data.fillRect(_fore.getBounds(_fore),0);
               _fore_data.draw(_map_fore_added,new Matrix(1,0,0,1,-param1 + Width / 2,-param2 + Height / 2));
            }
            _loc4_ = true;
         }
         else
         {
            if(!param3)
            {
               memoryClear();
            }
            next9map(param1,param2,param3);
         }
         return _loc4_;
      }
      
      public static function getView() : Bitmap
      {
         return _view;
      }
      
      public static function getFore() : Bitmap
      {
         return _fore;
      }
      
      public static function isAtLand(param1:Number, param2:Number, param3:Number) : Boolean
      {
         var _loc5_:* = false;
         var _loc6_:MapInfo = isMapInfo.apply(null,arguments);
         var _loc7_:MapInfo = isObjectInfo.apply(null,arguments);
         return (_loc5_ = Math.floor(Math.abs(_loc6_.height - param3)) <= 1) || Math.floor(Math.abs(_loc7_.height - param3)) <= 1;
      }
      
      public static function isObjectInfo(param1:Number, param2:Number, param3:Array = null) : MapInfo
      {
         var _loc4_:MapInfo = null;
         var _loc6_:Number = NaN;
         var _loc5_:Point = new Point(param1,param2);
         var _loc7_:Array;
         if((_loc7_ = getObjectsUnderPoint(_map_object,_map_object.localToGlobal(_loc5_))).length)
         {
            if(null == param3 || -1 == param3.indexOf(_loc7_[0]))
            {
               (_loc4_ = new MapInfo()).objmap = _loc7_[0];
               _bit2X.fillRect(new Rectangle(0,0,2,2),16777215);
               _bit2X.draw(_map_object,new Matrix(1,0,0,1,-param1,-param2));
               _loc6_ = _bit2X.getPixel(1,1);
               _loc4_.typeByNumber = _loc6_;
               _loc4_.color = _loc6_;
            }
         }
         return _loc4_;
      }
      
      private static function getObjectsUnderPoint(param1:Sprite, param2:Point) : Array
      {
         var _loc3_:Array = [];
         var _loc4_:Number = param1.numChildren;
         var _loc5_:Number = 0;
         _loc5_ = _loc4_ - 1;
         while(_loc5_ >= 0)
         {
            if((param1.getChildAt(_loc5_) as DisplayObject).hitTestPoint(param2.x,param2.y))
            {
               _loc3_.push(param1.getChildAt(_loc5_));
            }
            _loc5_--;
         }
         return _loc3_;
      }
      
      public static function isMapInfo(param1:Number, param2:Number) : MapInfo
      {
         var _loc3_:MapInfo = new MapInfo();
         var _loc4_:Number = 0;
         _loc3_.typeByNumber = _loc4_;
         _loc3_.color = _loc4_;
         return _loc3_;
      }
      
      public static function isWorldInfo(param1:Number, param2:Number, param3:Array = null) : MapInfo
      {
         var _loc5_:MapInfo = null;
         var _loc6_:MapInfo;
         if((_loc6_ = isObjectInfo(param1,param2,param3)) == null)
         {
            _loc6_ = _loc5_ = isMapInfo(param1,param2);
         }
         return _loc6_;
      }
      
      public static function addObjectMap(param1:Sprite) : void
      {
         if(_map_object != null)
         {
            _map_object.addChild(param1);
         }
      }
      
      public static function addForeMap(param1:Sprite) : void
      {
         _map_fore = param1;
         _map_fore_added = new Sprite();
         _fore_data = new BitmapData(Width,Height,true,0);
         _fore = new Bitmap(_fore_data);
      }
      
      public static function getName() : String
      {
         return _name;
      }
      
      public static function getAllMap() : Sprite
      {
         return _map_added;
      }
      
      public static function getObjMap() : Sprite
      {
         return _map_object;
      }
      
      public static function setAllMap() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = 0;
         var _loc9_:Number = 0;
         if(_drive.isPrototypeOf(_name))
         {
            _loc2_ = _drive[_name];
         }
         for each(_loc3_ in _loc2_)
         {
            _loc6_ = Width;
            _loc7_ = Height;
            _loc4_ = _loc3_[1] * Width + Width / 2;
            _loc5_ = _loc3_[0] * Height + Height / 2;
            Map2$5D.rushView(_loc4_,_loc5_);
            if(_loc3_[3] != 0)
            {
               while(_loc8_ != Map2$5D.rectangle.width)
               {
                  _loc8_ = Map2$5D.rectangle.width;
                  _loc7_ = 0;
                  while(_loc7_ <= Map2$5D.rectangle.height)
                  {
                     if(Map2$5D.rectangle.width > _loc4_ + _loc6_ && Map2$5D.rectangle.height > _loc5_ + _loc7_)
                     {
                        Map2$5D.rushView(_loc4_ + _loc6_,_loc5_ + _loc7_,true);
                     }
                     if(Map2$5D.rectangle.x > _loc4_ - _loc6_ && Map2$5D.rectangle.height > _loc5_ + _loc7_)
                     {
                        Map2$5D.rushView(_loc4_ - _loc6_,_loc5_ + _loc7_,true);
                     }
                     if(Map2$5D.rectangle.width > _loc4_ + _loc6_ && Map2$5D.rectangle.y > _loc5_ - _loc7_)
                     {
                        Map2$5D.rushView(_loc4_ + _loc6_,_loc5_ - _loc7_,true);
                     }
                     if(Map2$5D.rectangle.x > _loc4_ - _loc6_ && Map2$5D.rectangle.y > _loc5_ - _loc7_)
                     {
                        Map2$5D.rushView(_loc4_ - _loc6_,_loc5_ - _loc7_,true);
                     }
                     _loc7_ += Height;
                  }
                  _loc6_ += Width;
               }
            }
            if(_loc3_[2] != 0)
            {
               while(_loc9_ != Map2$5D.rectangle.height)
               {
                  _loc9_ = Map2$5D.rectangle.height;
                  _loc6_ = 0;
                  while(_loc6_ <= Map2$5D.rectangle.width)
                  {
                     if(Map2$5D.rectangle.width > _loc4_ + _loc6_ && Map2$5D.rectangle.height > _loc5_ + _loc7_)
                     {
                        Map2$5D.rushView(_loc4_ + _loc6_,_loc5_ + _loc7_,true);
                     }
                     if(Map2$5D.rectangle.x > _loc4_ - _loc6_ && Map2$5D.rectangle.height > _loc5_ + _loc7_)
                     {
                        Map2$5D.rushView(_loc4_ - _loc6_,_loc5_ + _loc7_,true);
                     }
                     if(Map2$5D.rectangle.width > _loc4_ + _loc6_ && Map2$5D.rectangle.y > _loc5_ - _loc7_)
                     {
                        Map2$5D.rushView(_loc4_ + _loc6_,_loc5_ - _loc7_,true);
                     }
                     if(Map2$5D.rectangle.x > _loc4_ - _loc6_ && Map2$5D.rectangle.y > _loc5_ - _loc7_)
                     {
                        Map2$5D.rushView(_loc4_ - _loc6_,_loc5_ - _loc7_,true);
                     }
                     _loc6_ += Width;
                  }
                  _loc7_ += Height;
               }
            }
         }
         _loc4_ = Width / 2;
         _loc5_ = Height / 2;
         while(_loc4_ < Map2$5D.rectangle.width || Map2$5D.rectangle.width == 0)
         {
            while(_loc5_ < Map2$5D.rectangle.height || Map2$5D.rectangle.height == 0)
            {
               Map2$5D.rushView(_loc4_,_loc5_,true);
               _loc5_ += Height;
            }
            _loc5_ = 0;
            _loc4_ += Width;
         }
         return _loc1_;
      }
      
      private static function globalToLocal(param1:Point) : Point
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc2_:Point = param1;
         if(_memory[Math.floor(_loc2_.y / Height)] != null && _memory[Math.floor(_loc2_.y / Height)][Math.floor(_loc2_.x / Width)] != null)
         {
            _loc3_ = Number(_memory[Math.floor(_loc2_.y / Height)][Math.floor(_loc2_.x / Width)][1]);
            _loc4_ = Number(_memory[Math.floor(_loc2_.y / Height)][Math.floor(_loc2_.x / Width)][2]);
            if(_loc2_.x >= 0)
            {
               _loc2_.x = _loc2_.x % Width + Math.abs(_info[_loc3_][_loc4_][0].tx);
            }
            else
            {
               _loc2_.x = Width + _loc2_.x % Width + Math.abs(_info[_loc3_][_loc4_][0].tx);
            }
            if(_loc2_.y >= 0)
            {
               _loc2_.y = _loc2_.y % Height + Math.abs(_info[_loc3_][_loc4_][0].ty);
            }
            else
            {
               _loc2_.y = Height + _loc2_.y % Height + Math.abs(_info[_loc3_][_loc4_][0].ty);
            }
         }
         return _loc2_;
      }
      
      private static function memoryClear() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         for(_loc1_ in _memory)
         {
            for(_loc2_ in _memory[_loc1_])
            {
               if(_memory[_loc1_][_loc2_] != null)
               {
                  if(Math.abs(_map9midview[0] - Number(_loc1_)) >= 5 || Math.abs(_map9midview[1] - Number(_loc2_)) >= 5)
                  {
                     if(null != _memory[_loc1_][_loc2_][0])
                     {
                        if(_memory[_loc1_][_loc2_][0].parent != null)
                        {
                           _memory[_loc1_][_loc2_][0].parent.removeChild(_memory[_loc1_][_loc2_][0]);
                           _memory[_loc1_][_loc2_][0].bitmapData.dispose();
                        }
                     }
                     if(null != _memory[_loc1_][_loc2_][7])
                     {
                        if(_memory[_loc1_][_loc2_][7].parent != null)
                        {
                           _memory[_loc1_][_loc2_][7].parent.removeChild(_memory[_loc1_][_loc2_][7]);
                           _memory[_loc1_][_loc2_][7].bitmapData.dispose();
                        }
                     }
                     _memory[_loc1_][_loc2_] = null;
                  }
               }
            }
         }
      }
      
      private static function next9map(param1:Number, param2:Number, param3:Boolean) : void
      {
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         _map9midview = [Math.floor(param2 / Height),Math.floor(param1 / Width)];
         if(_map != null && _map_added.width == 0)
         {
            if(_map9midview[0] < 0)
            {
               _map9midview[0] = 0;
            }
            if(_map9midview[0] >= _map.height / Height)
            {
               _map9midview[0] = _map.height / Height - 1;
            }
            if(_map9midview[1] < 0)
            {
               _map9midview[1] = 0;
            }
            if(_map9midview[1] >= _map.width / Width)
            {
               _map9midview[1] = _map.width / Width - 1;
            }
         }
         if(_memory[_map9midview[0]] == null || _memory[_map9midview[0]][_map9midview[1]] == null)
         {
            give9mid();
            give9excursionsLoop(_map9midview[0],_map9midview[1]);
         }
         if(_isLoop)
         {
            give9loop();
         }
         _loc4_ = -1;
         while(_loc4_ <= 1)
         {
            _loc5_ = -1;
            while(_loc5_ <= 1)
            {
               if(_memory[_map9midview[0] + _loc4_] == null)
               {
                  _memory[_map9midview[0] + _loc4_] = {};
               }
               if(_memory[_map9midview[0] + _loc4_][_map9midview[1] + _loc5_] == null)
               {
                  _memory[_map9midview[0] + _loc4_][_map9midview[1] + _loc5_] = give9excursion(_loc4_,_loc5_);
                  give9excursionsLoop(_map9midview[0] + _loc4_,_map9midview[1] + _loc5_);
               }
               if(_memory[_map9midview[0] + _loc4_][_map9midview[1] + _loc5_] != null)
               {
                  _map_added.addChild(_memory[_map9midview[0] + _loc4_][_map9midview[1] + _loc5_][0]);
                  if(null != _fore_data)
                  {
                     _map_fore_added.addChild(_memory[_map9midview[0] + _loc4_][_map9midview[1] + _loc5_][7]);
                  }
               }
               _loc5_++;
            }
            _loc4_++;
         }
         rushView(param1,param2);
      }
      
      private static function give9loop() : void
      {
         var _loc1_:Bitmap = null;
         var _loc2_:Bitmap = null;
         var _loc3_:Array = [];
         _isLoopAspect;
         _isLoopPage;
         _isLoopRandom;
         _isLoopStar;
         switch(_isLoopAspect)
         {
            case LEFT:
               _loc3_[0] = _map9midview[0];
               _loc3_[1] = _map9midview[1] - 1;
               _loc3_[2] = _isLoopStar[2];
               if(!_isLoopRandom)
               {
                  _loc3_[3] = _isLoopStar[3] + (_loc3_[1] - _isLoopStar[1]) % _isLoopPage;
               }
               else
               {
                  _loc3_[3] = _isLoopStar[3] - Math.floor(Math.random() * _isLoopPage);
               }
               break;
            case RIGHT:
               _loc3_[0] = _map9midview[0];
               _loc3_[1] = _map9midview[1] + 1;
               _loc3_[2] = _isLoopStar[2];
               if(!_isLoopRandom)
               {
                  _loc3_[3] = _isLoopStar[3] + (_loc3_[1] - _isLoopStar[1]) % _isLoopPage;
               }
               else
               {
                  _loc3_[3] = _isLoopStar[3] + Math.floor(Math.random() * _isLoopPage);
               }
               break;
            case UP:
               _loc3_[0] = _map9midview[0] - 1;
               _loc3_[1] = _map9midview[1];
               if(!_isLoopRandom)
               {
                  _loc3_[2] = _isLoopStar[2] + (_loc3_[0] - _isLoopStar[0]) % _isLoopPage;
               }
               else
               {
                  _loc3_[2] = _isLoopStar[2] - Math.floor(Math.random() * _isLoopPage);
               }
               _loc3_[3] = _isLoopStar[3];
               break;
            case DOWN:
               _loc3_[0] = _map9midview[0] + 1;
               _loc3_[1] = _map9midview[1];
               if(!_isLoopRandom)
               {
                  _loc3_[2] = _isLoopStar[2] + (_loc3_[0] - _isLoopStar[0]) % _isLoopPage;
               }
               else
               {
                  _loc3_[2] = _isLoopStar[2] + Math.floor(Math.random() * _isLoopPage);
               }
               _loc3_[3] = _isLoopStar[3];
         }
         if(_memory[_loc3_[0]] == null)
         {
            _memory[_loc3_[0]] = {};
         }
         if(_memory[_loc3_[0]][_loc3_[1]] == null)
         {
            _loc1_ = new Bitmap();
            _loc1_.bitmapData = new BitmapData(Width,Height);
            _loc1_.bitmapData.draw(_map,_info[_loc3_[2]][_loc3_[3]][0]);
            _loc1_.x = _loc3_[1] * Width;
            _loc1_.y = _loc3_[0] * Height;
            if(null != _fore_data)
            {
               _loc2_ = new Bitmap();
               _loc2_.bitmapData = new BitmapData(Width,Height,true,0);
               _loc2_.bitmapData.draw(_map_fore,_info[_loc3_[2]][_loc3_[3]][0]);
               _loc2_.x = _loc3_[1] * Width;
               _loc2_.y = _loc3_[0] * Height;
            }
            _memory[_loc3_[0]][_loc3_[1]] = [_loc1_,_loc3_[2],_loc3_[3],_info[_loc3_[2]][_loc3_[3]][1],_info[_loc3_[2]][_loc3_[3]][2],_info[_loc3_[2]][_loc3_[3]][3],_info[_loc3_[2]][_loc3_[3]][4],_loc2_];
         }
      }
      
      private static function give9excursionsLoop(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Bitmap = null;
         var _loc5_:Bitmap = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         if(_memory[param1] != null)
         {
            if(_memory[param1][param2] != null)
            {
               _loc6_ = Number(_memory[param1][param2][1]);
               _loc7_ = Number(_memory[param1][param2][2]);
               _loc8_ = Math.abs(_memory[param1][param2][3]) / _memory[param1][param2][3];
               _loc3_ = 1;
               while(_loc3_ < Math.abs(_memory[param1][param2][3]))
               {
                  _loc9_ = 0;
                  while(_loc9_ < _memory[param1][param2][5])
                  {
                     _loc10_ = _loc9_ + _loc3_ * _loc8_ * _memory[param1][param2][5];
                     _loc11_ = _loc9_;
                     if(_memory[param1][param2][6])
                     {
                        _loc11_ = Math.floor(Math.random() * _memory[param1][param2][5]);
                     }
                     if(_memory[param1 + _loc10_] == null)
                     {
                        _memory[param1 + _loc10_] = {};
                     }
                     (_loc4_ = new Bitmap()).bitmapData = new BitmapData(Width,Height);
                     _loc4_.bitmapData.draw(_map,_info[_loc6_ + _loc11_ * _loc8_][_loc7_][0]);
                     _loc4_.x = param2 * Width;
                     _loc4_.y = (param1 + _loc10_) * Height;
                     if(null != _fore_data)
                     {
                        (_loc5_ = new Bitmap()).bitmapData = new BitmapData(Width,Height,true,0);
                        _loc5_.bitmapData.draw(_map_fore,_info[_loc6_ + _loc11_ * _loc8_][_loc7_][0]);
                        _loc5_.x = param2 * Width;
                        _loc5_.y = (param1 + _loc10_) * Height;
                     }
                     _memory[param1 + _loc10_][param2] = [_loc4_,_loc6_ + _loc11_ * _loc8_,_loc7_,_info[_loc6_ + _loc11_ * _loc8_][_loc7_][1],_info[_loc6_ + _loc11_ * _loc8_][_loc7_][2],_info[_loc6_ + _loc11_ * _loc8_][_loc7_][3],_info[_loc6_ + _loc11_ * _loc8_][_loc7_][4],_loc5_];
                     _loc9_++;
                  }
                  _loc3_++;
               }
               _loc8_ = Math.abs(_memory[param1][param2][4]) / _memory[param1][param2][4];
               _loc3_ = 1;
               while(_loc3_ <= Math.abs(_memory[param1][param2][4]))
               {
                  _loc9_ = 0;
                  while(_loc9_ < _memory[param1][param2][5])
                  {
                     _loc10_ = _loc9_ + _loc3_ * _loc8_ * _memory[param1][param2][5];
                     _loc11_ = _loc9_;
                     if(_memory[param1][param2][6])
                     {
                        _loc11_ = Math.floor(Math.random() * _memory[param1][param2][5]);
                     }
                     (_loc4_ = new Bitmap()).bitmapData = new BitmapData(Width,Height);
                     _loc4_.bitmapData.draw(_map,_info[_loc6_][_loc7_ + _loc11_ * _loc8_][0]);
                     _loc4_.x = (param2 + _loc10_) * Width;
                     _loc4_.y = param1 * Height;
                     if(null != _fore_data)
                     {
                        (_loc5_ = new Bitmap()).bitmapData = new BitmapData(Width,Height,true,0);
                        _loc5_.bitmapData.draw(_map_fore,_info[_loc6_][_loc7_ + _loc11_ * _loc8_][0]);
                        _loc5_.x = (param2 + _loc10_) * Width;
                        _loc5_.y = param1 * Height;
                     }
                     _memory[param1][param2 + _loc10_] = [_loc4_,_loc6_,_loc7_ + _loc11_ * _loc8_,_info[_loc6_][_loc7_ + _loc11_ * _loc8_][1],_info[_loc6_][_loc7_ + _loc11_ * _loc8_][2],_info[_loc6_][_loc7_ + _loc11_ * _loc8_][3],_info[_loc6_][_loc7_ + _loc11_ * _loc8_][4],_loc5_];
                     _loc9_++;
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      private static function give9excursion(param1:Number, param2:Number) : Array
      {
         var bitmap:Bitmap = null;
         var fore:Bitmap = null;
         var info_x:Number = NaN;
         var info_y:Number = NaN;
         var excursionx:Number = param1;
         var excursiony:Number = param2;
         var result:Array = null;
         var loop:Number = 0;
         try
         {
            info_x = _memory[_map9midview[0]][_map9midview[1]][1] + excursionx;
            info_y = _memory[_map9midview[0]][_map9midview[1]][2] + excursiony;
            if(_info[info_x] != null)
            {
               if(_info[info_x][info_y] != null)
               {
                  bitmap = new Bitmap();
                  bitmap.bitmapData = new BitmapData(Width,Height);
                  bitmap.bitmapData.draw(_map,_info[info_x][info_y][0]);
                  bitmap.x = (_map9midview[1] + excursiony) * Width;
                  bitmap.y = (_map9midview[0] + excursionx) * Height;
                  if(null != _fore_data)
                  {
                     fore = new Bitmap();
                     fore.bitmapData = new BitmapData(Width,Height,true,0);
                     fore.bitmapData.draw(_map_fore,_info[info_x][info_y][0]);
                     fore.x = (_map9midview[1] + excursiony) * Width;
                     fore.y = (_map9midview[0] + excursionx) * Height;
                  }
                  result = [bitmap,info_x,info_y,_info[info_x][info_y][1],_info[info_x][info_y][2],_info[info_x][info_y][3],_info[info_x][info_y][4],fore];
               }
            }
         }
         catch(e:TypeError)
         {
         }
         finally
         {
            return result;
         }
      }
      
      private static function give9mid() : void
      {
         var bitmap:Bitmap = null;
         var fore:Bitmap = null;
         if(_memory[_map9midview[0]] == null)
         {
            _memory[_map9midview[0]] = {};
         }
         try
         {
            bitmap = new Bitmap();
            bitmap.bitmapData = new BitmapData(Width,Height);
            bitmap.bitmapData.draw(_map,_info[_map9midview[0]][_map9midview[1]][0]);
            bitmap.x = _map9midview[1] * Width;
            bitmap.y = _map9midview[0] * Height;
            if(null != _fore_data)
            {
               fore = new Bitmap();
               fore.bitmapData = new BitmapData(Width,Height,true,0);
               fore.bitmapData.draw(_map_fore,_info[_map9midview[0]][_map9midview[1]][0]);
               fore.x = _map9midview[1] * Width;
               fore.y = _map9midview[0] * Height;
            }
            _memory[_map9midview[0]][_map9midview[1]] = [bitmap,_map9midview[0],_map9midview[1],_info[_map9midview[0]][_map9midview[1]][1],_info[_map9midview[0]][_map9midview[1]][2],_info[_map9midview[0]][_map9midview[1]][3],_info[_map9midview[0]][_map9midview[1]][4],fore];
         }
         catch(e:TypeError)
         {
         }
      }
      
      private static function mapInfo() : void
      {
         var _loc5_:Matrix = null;
         var _loc6_:Array = null;
         var _loc1_:Number = _map.width;
         var _loc2_:Number = _map.height;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         _loc4_ = 0;
         while(_loc4_ < Math.round(_loc2_ / Height) * Height)
         {
            _info[_loc4_ / Height] = [];
            _loc3_ = 0;
            while(_loc3_ < Math.round(_loc1_ / Width) * Width)
            {
               _loc5_ = new Matrix(1,0,0,1,-_loc3_,-_loc4_);
               _info[_loc4_ / Height].push([_loc5_,0,0,0,0]);
               _loc3_ += Width;
            }
            _loc4_ += Height;
         }
         if(_drive.hasOwnProperty(_name))
         {
            for each(_loc6_ in _drive[_name])
            {
               _info[_loc6_[0]][_loc6_[1]][1] = _loc6_[2];
               _info[_loc6_[0]][_loc6_[1]][2] = _loc6_[3];
               _info[_loc6_[0]][_loc6_[1]][3] = _loc6_[4];
               _info[_loc6_[0]][_loc6_[1]][4] = _loc6_[5];
            }
         }
      }
      
      public static function isOverLoop() : void
      {
         _isLoopPage = Number("NaN");
         _isLoop = false;
         _isLoopAspect = null;
         _isLoopRandom = false;
         _isLoopStar = null;
      }
      
      public static function isStartLoop(param1:String, param2:Number, param3:Boolean) : void
      {
         _isLoop = true;
         _isLoopAspect = param1;
         _isLoopRandom = param3;
         _isLoopPage = param2;
         _isLoopStar = [_map9midview[0],_map9midview[1],_memory[_map9midview[0]][_map9midview[1]][1],_memory[_map9midview[0]][_map9midview[1]][2]];
      }
      
      public static function get rectangle() : Rectangle
      {
         return _map_added.getRect(_map_added);
      }
      
      public static function deleteMe() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         for(_loc1_ in _memory)
         {
            for(_loc2_ in _memory[_loc1_])
            {
               if(_memory[_loc1_][_loc2_] != null)
               {
                  _memory[_loc1_][_loc2_][0].bitmapData.dispose();
                  if(null != _memory[_loc1_][_loc2_][7])
                  {
                     _memory[_loc1_][_loc2_][7].bitmapData.dispose();
                  }
               }
            }
         }
         _memory = {};
         if(null != _map && null != _map.parent)
         {
            _map.parent.removeChild(_map);
         }
         _map = null;
         if(null != _map_fore && null != _map_fore.parent)
         {
            _map.parent.removeChild(_map);
         }
         _map = null;
         if(null != _map_added && null != _map_added.parent)
         {
            _map_added.parent.removeChild(_map_added);
         }
         _map_added = null;
         if(null != _map_hit && null != _map_hit.parent)
         {
            _map_hit.parent.removeChild(_map_hit);
         }
         _map_hit = null;
         if(null != _map_object && null != _map_object.parent)
         {
            _map_object.parent.removeChild(_map_object);
         }
         _map_object = null;
         _name = null;
         _info = [];
         if(null != _bit2X)
         {
            _bit2X.dispose();
         }
         _isLoop = false;
         _isLoopStar = null;
         _isLoopPage = NaN;
         _isLoopAspect = null;
         _map9midview = [];
         _isLoop;
         _isLoopStar;
         _isLoopPage;
         _isLoopAspect;
         if(null != _view && null != _view.parent)
         {
            _view.parent.removeChild(_view);
         }
         if(null != _view_data)
         {
            _view_data.dispose();
         }
         _view = null;
         _view_data = null;
         if(null != _fore && null != _fore.parent)
         {
            _fore.parent.removeChild(_fore);
         }
         if(null != _fore_data)
         {
            _fore_data.dispose();
         }
         _fore = null;
         _fore_data = null;
      }
   }
}
