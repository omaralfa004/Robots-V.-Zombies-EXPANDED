package universals.gus
{
   import com.eweb.gus.controls.ControlLevel;
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class ViewCD
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      private var _frame:Number;
      
      private var _frame_total:Number;
      
      private var _polygon:Array;
      
      private var _cont:Sprite;
      
      private var _center:Point;
      
      private var _ratio:Number = 0;
      
      private var _which:Number;
      
      private var _onComplet:Function;
      
      public function ViewCD(param1:Number)
      {
         var _loc2_:SimpleButton = null;
         super();
         _frame_total = _frame = param1;
         manage.push(this);
      }
      
      public static function clear() : void
      {
         while(manage.item.length > 0)
         {
            manage.item[0].deleteMe();
         }
      }
      
      private static function atan2(param1:Number, param2:Number) : Number
      {
         var _loc3_:Number = Math.atan2(param1,param2);
         if(_loc3_ < 0)
         {
            _loc3_ += Math.PI * 2;
         }
         return _loc3_;
      }
      
      public function setByArray(param1:Array, param2:Sprite, param3:String, param4:Function, param5:Point = null) : void
      {
         var _loc6_:Point = null;
         _polygon = param1;
         _cont = param2;
         _center = param5;
         _which = param3.search("select") != -1 ? int(param3.substr(7)) : -1;
         _onComplet = param4;
         if(_center == null)
         {
            _center = new Point();
            for each(_loc6_ in _polygon)
            {
               _center.x += _loc6_.x;
               _center.y += _loc6_.y;
            }
            _center.x /= _polygon.length;
            _center.y /= _polygon.length;
         }
         manage.push_update(this);
      }
      
      public function updateEvent() : void
      {
         dataEvent() && polygonEvent();
      }
      
      private function dataEvent() : Boolean
      {
         var _loc1_:Boolean = true;
         --_frame;
         if(_frame <= 0)
         {
            _loc1_ = false;
            deleteMe(true);
         }
         else
         {
            _ratio = _frame / _frame_total * Math.PI * 2;
         }
         return _loc1_;
      }
      
      private function polygonEvent() : void
      {
         var _loc2_:Point = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Boolean = false;
         var _loc10_:int = 0;
         var _loc1_:Array = clone(_polygon);
         var _loc3_:Point = _loc1_[0].clone();
         var _loc4_:Number = Math.PI * 2 - _ratio;
         _cont.graphics.clear();
         if(_center == null)
         {
            _center = new Point();
            for each(_loc2_ in _loc1_)
            {
               _center.x += _loc2_.x;
               _center.y += _loc2_.y;
            }
            _center.x /= _loc1_.length;
            _center.y /= _loc1_.length;
         }
         var _loc8_:Number = atan2(_loc3_.y - _center.y,_loc3_.x - _center.x);
         _cont.graphics.beginFill(0);
         _cont.graphics.moveTo(_center.x,_center.y);
         _loc1_.push(_loc3_.clone());
         var _loc9_:int = 0;
         while(_loc1_.length > 1)
         {
            _loc9_++;
            if(_loc9_ > 50)
            {
               deleteMe();
               return;
            }
            if((_loc6_ = atan2(_loc1_[_loc1_.length - 2].y - _center.y,_loc1_[_loc1_.length - 2].x - _center.x)) < _loc8_)
            {
               _loc6_ += Math.PI * 2;
            }
            if(Math.abs(_loc6_ - _loc8_) <= _ratio)
            {
               _loc6_ = Math.atan2(_loc1_[_loc1_.length - 2].y - _loc1_[_loc1_.length - 1].y,_loc1_[_loc1_.length - 2].x - _loc1_[_loc1_.length - 1].x);
               _loc2_ = new Point();
               _loc2_.x = Math.cos(_loc6_) * 1;
               _loc2_.y = Math.sin(_loc6_) * 1;
               _loc6_ = Infinity;
               if(_ratio <= 0.02)
               {
                  _loc1_.pop();
                  break;
               }
               _loc10_ = 0;
               while(Math.abs(_loc6_ - _loc8_) > _ratio)
               {
                  if(_loc10_++ > 200)
                  {
                     return;
                  }
                  _loc1_[_loc1_.length - 1].x += _loc2_.x;
                  _loc1_[_loc1_.length - 1].y += _loc2_.y;
                  if((_loc6_ = atan2(_loc1_[_loc1_.length - 1].y - _center.y,_loc1_[_loc1_.length - 1].x - _center.x)) < _loc8_)
                  {
                     _loc6_ += Math.PI * 2;
                  }
               }
               break;
            }
            _loc1_.pop();
         }
         while(_loc1_.length > 0)
         {
            _cont.graphics.lineTo(_loc1_[0].x,_loc1_[0].y);
            _loc1_.shift();
         }
         _cont.graphics.lineTo(_center.x,_center.y);
         _cont.graphics.endFill();
      }
      
      private function clone(param1:Array) : Array
      {
         var _loc2_:Array = null;
         var _loc3_:Number = NaN;
         if(null != param1)
         {
            _loc2_ = [];
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               _loc2_[_loc3_] = param1[_loc3_].clone();
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      public function deleteMe(param1:Boolean = false) : void
      {
         var _loc2_:int = 0;
         manage.splice(this);
         _cont.graphics.clear();
         _polygon = null;
         _cont = null;
         _center = null;
         if(_which > 0 && param1)
         {
            _loc2_ = 0;
            while(_loc2_ < ControlLevel.addAllienWaitList.length)
            {
               if(ControlLevel.addAllienWaitList[_loc2_][0] == _which)
               {
                  ControlLevel.addAllied(_which,_onComplet,false);
                  ControlLevel.addAllienWaitList.splice(_loc2_,1);
                  UI_INFO.value.JNumVSelect(_which);
                  break;
               }
               _loc2_++;
            }
         }
         _onComplet = null;
      }
   }
}
