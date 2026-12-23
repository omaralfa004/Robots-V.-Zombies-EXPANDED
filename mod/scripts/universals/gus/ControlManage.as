package universals.gus
{
   public class ControlManage
   {
       
      
      private var _item:Array;
      
      private var _item_obj:Array;
      
      private var _updateFunction:String;
      
      public function ControlManage(param1:String)
      {
         _item = [];
         _item_obj = [];
         super();
         _updateFunction = param1;
      }
      
      public function push_update(param1:*) : void
      {
         var _loc2_:Number = _item.indexOf(param1);
         if(_loc2_ == -1)
         {
            _item.push(param1);
         }
      }
      
      public function push(param1:*) : void
      {
         var _loc2_:Number = _item_obj.indexOf(param1);
         if(_loc2_ == -1)
         {
            _item_obj.push(param1);
         }
      }
      
      public function splice_update(param1:*) : void
      {
         var _loc2_:Number = _item.indexOf(param1);
         if(_loc2_ != -1)
         {
            _item.splice(_loc2_,1);
         }
      }
      
      public function splice(param1:*) : void
      {
         var _loc2_:Number = _item_obj.indexOf(param1);
         if(_loc2_ != -1)
         {
            _item_obj.splice(_loc2_,1);
            splice_update(param1);
         }
      }
      
      public function update() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:Number = NaN;
         _loc2_ = _item.length - 1;
         while(_loc2_ >= 0)
         {
            _loc1_ = _item[_loc2_];
            if(null != _loc1_)
            {
               try
               {
                  _loc1_[_updateFunction]();
               }
               catch(e:Error)
               {
                  trace("RVZ ControlManage err:",e);
               }
            }
            _loc2_--;
         }
      }
      
      public function get item() : Array
      {
         return _item_obj.slice();
      }
      
      public function get rawItem() : Array
      {
         return _item_obj;
      }
   }
}
