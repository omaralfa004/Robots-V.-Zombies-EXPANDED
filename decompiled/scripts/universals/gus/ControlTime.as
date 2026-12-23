package universals.gus
{
   public class ControlTime
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      protected var _frame:Number = -1;
      
      protected var _function:Array;
      
      protected var _frameRate:Number = 1;
      
      protected var _count_down:Boolean;
      
      protected var _isDelete:Boolean;
      
      public function ControlTime(param1:Number = 12, param2:Boolean = false)
      {
         super();
         _frameRate = param1;
         _count_down = param2;
         manage.push(this);
         manage.push_update(this);
      }
      
      public static function clear() : void
      {
         var _loc2_:ControlTime = null;
         var _loc1_:Array = manage.item;
         for each(_loc2_ in _loc1_)
         {
            _loc2_.deleteMe();
         }
      }
      
      public function updateEvent() : void
      {
         if(_count_down)
         {
            --_frame;
         }
         else
         {
            ++_frame;
         }
         callEvent();
      }
      
      private function callEvent() : void
      {
         var _loc1_:FunctionBack = null;
         var _loc2_:Number = NaN;
         if(null != _function)
         {
            _loc2_ = _function.length - 1;
            while(_loc2_ >= 0)
            {
               _loc1_ = _function[_loc2_];
               if(_frame == 0 && _loc1_.time == 0 || _frame != 0 && _frame % _loc1_.time == 0)
               {
                  if(null != _loc1_.parameter && _loc1_.parameter.length > 0)
                  {
                     _loc1_.func.apply(null,_loc1_.parameter);
                  }
                  else
                  {
                     _loc1_.func();
                  }
                  if(_function == null)
                  {
                     return;
                  }
                  if(_function != null && !_loc1_.isLoop)
                  {
                     _loc1_.deleteMe();
                     _function.splice(_loc2_,1);
                  }
               }
               _loc2_--;
            }
            if(_function != null && _function.length <= 0)
            {
               _function = null;
            }
         }
      }
      
      public function addFunction(param1:Number, param2:Function, param3:Boolean = false, ... rest) : void
      {
         var _loc5_:FunctionBack;
         (_loc5_ = new FunctionBack()).time = param1;
         _loc5_.func = param2;
         _loc5_.parameter = rest;
         _loc5_.isLoop = param3;
         if(_function == null)
         {
            _function = [];
         }
         _function.push(_loc5_);
      }
      
      public function setTime(param1:Number, param2:Number, param3:Number) : void
      {
         _frame = param3 + param2 * 60 + param1 * 60 * 60;
      }
      
      public function setTime2(param1:Number) : void
      {
         _frame = param1;
      }
      
      public function getSecond() : Number
      {
         return int(_frame / _frameRate) % 60;
      }
      
      public function getMinute() : Number
      {
         return int(_frame / _frameRate / 60) % 60;
      }
      
      public function getHour() : Number
      {
         return int(_frame / _frameRate / 3600);
      }
      
      public function getAllTimeMM() : Number
      {
         return int(_frame / _frameRate);
      }
      
      public function isDelete() : Boolean
      {
         return _isDelete;
      }
      
      public function deleteMe() : void
      {
         manage.splice(this);
         _function = null;
         _isDelete = true;
      }
   }
}

class FunctionBack
{
    
   
   public var func:Function;
   
   public var time:Number;
   
   public var isLoop:Boolean;
   
   public var parameter:Array;
   
   public function FunctionBack()
   {
      super();
   }
   
   public function deleteMe() : void
   {
      func = null;
      parameter = null;
   }
}
