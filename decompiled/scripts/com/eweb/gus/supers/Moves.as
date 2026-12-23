package com.eweb.gus.supers
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.map.MapInfo;
   
   public class Moves extends SuperObject
   {
       
      
      public function Moves()
      {
         super();
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         if(!_pause)
         {
            moveEvent();
            downEvent();
            jumpEvent();
            adjustEvent();
            realXYEvent();
            _state.state;
            shadowEvent();
         }
      }
      
      protected function shadowEvent() : void
      {
         if(null != _shadow)
         {
            if(_state.isJump())
            {
               _shadow.myX = myX;
               _shadow.myY = myY - 0.1;
               _shadow.myZ = Map2$5D.isWorldInfo(myX,myY,[_map]).height;
            }
            else if(_state.isFly())
            {
               _shadow.myX = myX;
               _shadow.myY = myY - 0.1;
               _shadow.myZ = 0;
            }
            else
            {
               _shadow.myX = myX;
               _shadow.myY = myY - 0.1;
               _shadow.myZ = myZ;
            }
            _shadow.x = _shadow.myX;
            _shadow.y = _shadow.myY - _shadow.myZ;
            if(_shadowscaleAble)
            {
               if(_view != null)
               {
                  if(_shadow.width != _view.width * 0.5 + _shadowadd)
                  {
                     if(_shadow.width > _view.width * 0.5 + _shadowadd)
                     {
                        _shadow.width -= 0.5;
                     }
                     else
                     {
                        _shadow.width += 0.5;
                     }
                     if(Math.abs(_shadow.width - _view.width * 0.5 - _shadowadd) <= 0.5)
                     {
                        _shadowadd *= -1;
                     }
                  }
               }
            }
            if(_shadow.alpha != alpha)
            {
               _shadow.alpha = alpha;
            }
            if(_shadow.scaleX != scaleX)
            {
               _shadow.scaleX = Math.abs(_shadow.scaleX) * scaleX;
            }
         }
      }
      
      protected function moveEvent() : void
      {
         var _loc1_:MapInfo = null;
         if(0 != _postVec.blocktypeX)
         {
            _postVec.blocktypeX = 0;
         }
         if(0 != _postVec.blocktypeY)
         {
            _postVec.blocktypeY = 0;
         }
         if(0 != _postVec.blocktypeZ)
         {
            _postVec.blocktypeZ = 0;
         }
         if(0 != _postVec.speedX)
         {
            _postVec.blocktypeX = 1;
            _loc1_ = Map2$5D.isWorldInfo(_postVec.speedX + _postVec.x,_postVec.y,[_map]);
            if(_loc1_.height - _postVec.z > 100)
            {
               _postVec.blocktypeX = 2;
            }
            if(_loc1_.height <= _postVec.z)
            {
               _postVec.x += _postVec.speedX;
               _postVec.blocktypeX = 0;
            }
         }
         if(0 != _postVec.speedY)
         {
            _postVec.blocktypeY = 1;
            _loc1_ = Map2$5D.isWorldInfo(_postVec.speedY,_postVec.y + _postVec.speedY,[_map]);
            if(_loc1_.height <= _postVec.z)
            {
               _postVec.y += _postVec.speedY;
               _postVec.blocktypeY = 0;
            }
         }
      }
      
      protected function jumpEvent() : void
      {
         var _loc1_:MapInfo = null;
         if(_state.isFly())
         {
            _loc1_ = Map2$5D.isWorldInfo(_postVec.x,_postVec.y,[_map]);
            if(_postVec.z + _postVec.speedZ > _loc1_.height)
            {
               _postVec.z += _postVec.speedZ;
            }
            else
            {
               _postVec.z = _loc1_.height;
               _state.state = _state.M_STAND;
               _postVec.speedZ = 0;
               _postVec.speedY = 0;
               _postVec.speedX = 0;
            }
         }
         if(_state.isJump())
         {
            if(_postVec.speedZ > -20)
            {
               _postVec.speedZ -= 0.5;
            }
            _loc1_ = Map2$5D.isWorldInfo(_postVec.x,_postVec.y,[_map]);
            if(_postVec.z + _postVec.speedZ > _loc1_.height)
            {
               _postVec.z += _postVec.speedZ;
            }
            else
            {
               _postVec.z = _loc1_.height;
               _state.state = _state.M_STAND;
               _postVec.speedZ = 0;
               _postVec.speedY = 0;
               _postVec.speedX = 0;
            }
         }
      }
      
      protected function downEvent() : void
      {
         var _loc1_:MapInfo = null;
         if(!_state.isFly())
         {
            if(!_state.isJump())
            {
               _loc1_ = Map2$5D.isWorldInfo(_postVec.x,_postVec.y,[_map]);
               if(!_loc1_.isMottle)
               {
                  if(_postVec.z > _loc1_.height)
                  {
                     if(_postVec.z != 0)
                     {
                        jumpAction(null,1);
                     }
                  }
               }
            }
         }
      }
      
      protected function adjustEvent() : void
      {
      }
      
      public function jumpAction(param1:String, param2:Number) : void
      {
         if(null != param1)
         {
            gotoFrame(param1);
         }
         _state.state = _state.M_JUMP;
         _postVec.speedZ = param2;
      }
   }
}
