package com.eweb.gus.camera
{
   import com.eweb.gus.map.Map2$5D;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import universals.gus.NumberObject;
   
   public class CameraBy2D
   {
      
      private static var _sx:Number = Map2$5D.Width / 2;
      
      private static var _sy:Number = Map2$5D.Height / 2;
      
      private static var _posx:Number = 0;
      
      private static var _posy:Number = 0;
      
      private static var _offsetx:Number = 0;
      
      private static var _offsety:Number = 80;
      
      private static var _isMove:Boolean = true;
      
      private static var _isJust:Boolean = false;
      
      private static var _xspeed:Number = 0;
      
      private static var _yspeed:Number = 0;
      
      private static var _speedMul:Number = 1;
      
      private static var _speedMAX:Number = 30;
      
      private static var _movetype:Number = 0;
      
      private static var _myLooker:Sprite;
      
      private static var _posxOffset:Number = 0;
      
      private static var _posyOffset:Number = 0;
      
      private static var _xyOffsetMul:Number = 0.3;
      
      private static var _lockUD:Number = 0;
      
      private static var _lockLR:Number = 0;
      
      private static var _left:Number;
      
      private static var _right:Number;
      
      private static var _up:Number;
      
      private static var _down:Number;
      
      private static var _lock_memory:Object;
      
      private static var _resident_lock:Rectangle;
      
      private static var _resident_area:Rectangle;
      
      private static var _resident_drive:CameraDrive = new CameraDrive(Map2$5D.getName());
      
      private static var _switch_lock:Rectangle;
      
      private static var _lockY:Boolean;
      
      private static var _lockX:Boolean;
       
      
      public function CameraBy2D()
      {
         super();
      }
      
      public static function upDateEvents(param1:Boolean = false) : Boolean
      {
         var _loc2_:Boolean = false;
         findResidentEvent();
         findPosEvent();
         modfinPosEvent();
         moveEvent();
         return mapEvent(param1);
      }
      
      public static function setLooker(param1:Sprite) : void
      {
         if(_myLooker != param1)
         {
            _myLooker = param1;
         }
         if(null == _myLooker)
         {
            _posx = _sx;
            _posy = _sy;
         }
      }
      
      public static function setLockDrive(param1:String) : void
      {
         _resident_drive = new CameraDrive(param1);
      }
      
      public static function setPosOffset(param1:Number, param2:Number) : void
      {
         var _loc3_:Rectangle = new Rectangle(-Map2$5D.Width / 2,-Map2$5D.Height / 2,Map2$5D.Width,Map2$5D.Height);
         _loc3_.inflate(-Map2$5D.Width * (1 - _xyOffsetMul) / 2,-Map2$5D.Height * (1 - _xyOffsetMul) / 2);
         if(!_loc3_.contains(param1,param2))
         {
            setPosOffset(param1 * 0.9,param2 * 0.9);
         }
         else
         {
            _posxOffset = Math.round(param1);
            _posyOffset = Math.round(param2);
         }
      }
      
      public static function movePostXY(param1:Number, param2:Number) : void
      {
         if(!isNaN(param1))
         {
            _posx = param1;
         }
         if(!isNaN(param2))
         {
            _posy = param2;
         }
         if(!isNaN(param1) || !isNaN(param2))
         {
            _isMove = true;
         }
      }
      
      public static function getPosX() : Number
      {
         return _posx;
      }
      
      public static function getPosY() : Number
      {
         return _posy;
      }
      
      public static function getXspeed() : Number
      {
         var _loc1_:Number = 0;
         if(_isMove)
         {
            _loc1_ = _xspeed;
         }
         return _loc1_;
      }
      
      public static function getLooker() : Sprite
      {
         return _myLooker;
      }
      
      public static function getYspeed() : Number
      {
         var _loc1_:Number = 0;
         if(_isMove)
         {
            _loc1_ = _yspeed;
         }
         return _loc1_;
      }
      
      public static function lockScreen(param1:Rectangle) : void
      {
         _switch_lock = param1;
      }
      
      public static function unlockScreen() : void
      {
         _switch_lock = null;
      }
      
      public static function isLockScreen() : Boolean
      {
         return _switch_lock != null;
      }
      
      public static function setYLock(param1:Boolean) : void
      {
         if(_lockY != param1)
         {
            _lockY = param1;
         }
      }
      
      public static function setXLock(param1:Boolean) : void
      {
         if(_lockX != param1)
         {
            _lockX = param1;
         }
      }
      
      public static function setYOffset(param1:Number) : void
      {
         if(isNaN(param1))
         {
            throw new Error("错误的参数传递");
         }
         if(param1 != _offsety)
         {
            _offsety = param1;
         }
      }
      
      public static function setXOffset(param1:Number) : void
      {
         if(isNaN(param1))
         {
            throw new Error("错误的参数传递");
         }
         if(param1 != _offsetx)
         {
            _offsetx = param1;
         }
      }
      
      public static function getXOffset() : Number
      {
         return _offsetx;
      }
      
      public static function isInScreen(param1:Number, param2:Number, param3:Number = 1, param4:Number = NaN) : Boolean
      {
         var _loc5_:Boolean = false;
         if(isNaN(param4))
         {
            param4 = param3;
         }
         return Math.abs(_sx - param1) < Map2$5D.Width / 2 * param3 && Math.abs(_sy - param2) < Map2$5D.Height / 2 * param4;
      }
      
      public static function isRectangleInScreen(param1:Rectangle, param2:Number = 1) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Rectangle = new Rectangle(X - Map2$5D.Width / 2,Y - Map2$5D.Height / 2,Map2$5D.Width,Map2$5D.Height);
         _loc4_.width *= param2;
         _loc4_.height *= param2;
         _loc4_.x -= (_loc4_.width - Map2$5D.Width) / 2;
         _loc4_.y -= (_loc4_.height - Map2$5D.Height) / 2;
         return !_loc4_.intersection(param1).isEmpty();
      }
      
      public static function get X() : Number
      {
         return _sx;
      }
      
      public static function get Y() : Number
      {
         return _sy;
      }
      
      public static function moveToXY() : Boolean
      {
         var _loc1_:Boolean = false;
         if(null != _myLooker)
         {
            _isJust = true;
            findPosEvent();
            _sx = _posx;
            _sy = _posy;
            _isMove = true;
            mapEvent(true);
            findResidentEvent();
            modfinPosEvent();
            _sx = _posx;
            _sy = _posy;
            _isMove = true;
            mapEvent(true);
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      public static function setMoveLock(param1:Number, param2:Number) : void
      {
         _lockLR = param1;
         _lockUD = param2;
         _left = _right = _down = _up = NaN;
      }
      
      public static function getMoveLock() : Array
      {
         return [_lockLR,_lockUD];
      }
      
      public static function stopMoveLock() : void
      {
         if(null == _lock_memory)
         {
            _lock_memory = new Object();
            _lock_memory._lockLR = _lockLR;
            _lock_memory._lockUD = _lockUD;
            _lock_memory._left = _left;
            _lock_memory._right = _right;
            _lock_memory._down = _down;
            _lock_memory._up = _up;
            _lockLR = 0;
            _lockUD = 0;
         }
      }
      
      public static function resumeMoveLock() : void
      {
         if(null != _lock_memory)
         {
            _lockLR = _lock_memory._lockLR;
            _lockUD = _lock_memory._lockUD;
            _lock_memory = null;
         }
      }
      
      private static function findResidentEvent() : void
      {
         var _loc1_:Rectangle = null;
         var _loc2_:Array = null;
         if(_resident_area == null || !_resident_area.contains(_sx,_sy))
         {
            _resident_area = null;
            _resident_lock = null;
            for each(_loc2_ in _resident_drive.getValue())
            {
               _loc1_ = _loc2_[0];
               if(_loc1_.contains(_sx,_sy))
               {
                  _resident_area = _loc2_[0];
                  _resident_lock = _loc2_[1];
                  break;
               }
            }
         }
      }
      
      private static function findPosEvent() : void
      {
         if(null != _myLooker)
         {
            if(!_lockX)
            {
               if(_posx - _offsetx != Math.round(_myLooker.x + _posxOffset))
               {
                  _isMove = true;
                  _posx = Math.round(_myLooker.x) + _offsetx + _posxOffset;
               }
            }
            if(!_lockY)
            {
               if(_posy + _offsety != Math.round(_myLooker.y + _posyOffset))
               {
                  _isMove = true;
                  _posy = Math.round(_myLooker.y) - _offsety + _posyOffset;
               }
            }
         }
      }
      
      private static function modfinPosEvent() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(!_isJust)
         {
            if(_switch_lock != null)
            {
               _loc1_ = _switch_lock.containsRect(getRectangle());
               _loc3_ = Math.round(_switch_lock.width + _switch_lock.x - Map2$5D.Width / 2);
               _loc4_ = Math.round(_switch_lock.x + Map2$5D.Width / 2);
               if(_posx > _loc3_)
               {
                  if(_loc1_ || Math.round(_posx - _loc3_) <= 5)
                  {
                     _posx = _loc3_;
                  }
                  else
                  {
                     _posx = Math.round((_loc3_ - X) * 0.1 + X);
                  }
               }
               if(_posx < _loc4_)
               {
                  if(_loc1_ || Math.round(_posx - _loc4_) <= 5)
                  {
                     _posx = _loc4_;
                  }
                  else
                  {
                     _posx = (_loc4_ - X) * 0.1 + X;
                  }
               }
               _loc3_ = Math.round(_switch_lock.height + _switch_lock.y - Map2$5D.Height / 2);
               _loc4_ = Math.round(_switch_lock.y + Map2$5D.Height / 2);
               if(_posy > _loc3_)
               {
                  if(_loc1_ || Math.round(_posy - _loc3_) <= 5)
                  {
                     _posy = _loc3_;
                  }
                  else
                  {
                     _posy = Math.round((_loc3_ - Y) * 0.1 + Y);
                  }
               }
               if(_posy < _loc4_)
               {
                  if(_loc1_ || Math.round(_posy - _loc4_) <= 5)
                  {
                     _posy = _loc4_;
                  }
                  else
                  {
                     _posy = Math.round((_loc4_ - Y) * 0.1 + Y);
                  }
               }
            }
            else
            {
               switch(_lockLR)
               {
                  case 1:
                     if(!isNaN(_left) && _posx < _left)
                     {
                        _posx = _left;
                     }
                     break;
                  case 2:
                     if(!isNaN(_right) && _posx > _right)
                     {
                        _posx = _right;
                     }
               }
               switch(_lockUD)
               {
                  case 1:
                     if(!isNaN(_up) && _posy < _up)
                     {
                        _posy = _up;
                     }
                     break;
                  case 2:
                     if(!isNaN(_down) && _posy > _down)
                     {
                        _posy = _down;
                     }
               }
            }
         }
         if(!_isJust)
         {
            if(_resident_lock != null)
            {
               if(_posx > Math.round(_resident_lock.width + _resident_lock.x - Map2$5D.Width / 2))
               {
                  _posx = Math.round(_resident_lock.width + _resident_lock.x - Map2$5D.Width / 2);
               }
               if(_posx < Math.round(_resident_lock.x + Map2$5D.Width / 2))
               {
                  _posx = Math.round(_resident_lock.x + Map2$5D.Width / 2);
               }
               if(_posy > Math.round(_resident_lock.height + _resident_lock.y - Map2$5D.Height / 2))
               {
                  _posy = Math.round(_resident_lock.height + _resident_lock.y - Map2$5D.Height / 2);
               }
               if(_posy < Math.round(_resident_lock.y + Map2$5D.Height / 2))
               {
                  _posy = Math.round(_resident_lock.y + Map2$5D.Height / 2);
               }
            }
         }
         if(!_isJust)
         {
            if(_posx > Map2$5D.rectangle.width + Map2$5D.rectangle.x - Map2$5D.Width / 2)
            {
               _posx = Map2$5D.rectangle.width + Map2$5D.rectangle.x - Map2$5D.Width / 2;
               _isMove = true;
               _isJust = true;
            }
            if(_posx < Map2$5D.rectangle.x + Map2$5D.Width / 2)
            {
               _posx = Map2$5D.rectangle.x + Map2$5D.Width / 2;
               _isMove = true;
               _isJust = true;
            }
            if(_posy > Map2$5D.rectangle.height + Map2$5D.rectangle.y - Map2$5D.Height / 2)
            {
               _posy = Map2$5D.rectangle.height + Map2$5D.rectangle.y - Map2$5D.Height / 2;
               _isMove = true;
               _isJust = true;
            }
            if(_posy < Map2$5D.rectangle.y + Map2$5D.Height / 2)
            {
               _posy = Map2$5D.rectangle.y + Map2$5D.Height / 2;
               _isMove = true;
               _isJust = true;
            }
         }
         return _loc2_;
      }
      
      private static function moveEvent() : void
      {
         var _loc1_:Number = NaN;
         if(_isMove)
         {
            _xspeed = (_posx - _sx) * _speedMul;
            _yspeed = (_posy - _sy) * _speedMul;
            if(!isNaN(_speedMAX))
            {
               if(Math.sqrt(Math.pow(_xspeed,2) + Math.pow(_yspeed,2)) > _speedMAX)
               {
                  _loc1_ = Math.atan2(_yspeed,_xspeed);
                  _xspeed = Math.cos(_loc1_) * _speedMAX;
                  _yspeed = Math.sin(_loc1_) * _speedMAX;
               }
            }
            if(_xspeed != 0)
            {
               if(Math.abs(_xspeed) < 3)
               {
                  _xspeed = 1 * NumberObject.sign(_posx - _sx);
               }
            }
            if(_yspeed != 0)
            {
               if(Math.abs(_yspeed) < 3)
               {
                  _yspeed = 1 * NumberObject.sign(_posy - _sy);
               }
            }
            _xspeed = Math.round(_xspeed);
            _yspeed = Math.round(_yspeed);
            if(_posx != _sx)
            {
               _sx += _xspeed;
            }
            if(_posy != _sy)
            {
               _sy += _yspeed;
            }
            _left = _right = _sx;
            _down = _up = _sy;
            if(Math.abs(_xspeed) + Math.abs(_yspeed) == 0)
            {
               _isMove = false;
            }
         }
      }
      
      private static function mapEvent(param1:Boolean = false) : Boolean
      {
         var _loc2_:Boolean = false;
         if(_isMove || _isJust)
         {
            _isJust = false;
            Map2$5D.rushView(_sx,_sy,param1);
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      public static function getRectangle() : Rectangle
      {
         return new Rectangle(X - Map2$5D.Width / 2,Y - Map2$5D.Height / 2,Map2$5D.Width,Map2$5D.Height);
      }
      
      public static function setSpeedMAX(param1:Number) : void
      {
         _speedMAX = param1;
      }
      
      public static function deleteMe() : void
      {
         CameraBy2D.unlockScreen();
         _sx = Map2$5D.Width / 2;
         _sy = Map2$5D.Height / 2;
         _posx = 0;
         _posy = 0;
         _offsetx = 0;
         _offsety = 80;
         _isMove = true;
         _isJust = false;
         _xspeed = 0;
         _yspeed = 0;
         _movetype = 0;
         _myLooker = null;
         _resident_lock = null;
         _resident_area = null;
         _resident_drive = new CameraDrive(Map2$5D.getName());
         _switch_lock = null;
         _lockX = false;
         _lockY = false;
         _lockLR = _lockUD = 0;
         _left = _right = _up = _down = 0;
         _posxOffset = _posyOffset = 0;
         _lock_memory = null;
      }
   }
}
