package universals.gus
{
   import com.eweb.gus.uis.uipanels.UI_INFO;
   
   public class NumberLimit
   {
       
      
      private var _value:Number = 0;
      
      private var _max:Number = Infinity;
      
      private var _min:Number;
      
      public function NumberLimit()
      {
         _min = -Infinity;
         super();
      }
      
      public function setLimit(param1:Number = -Infinity, param2:Number = Infinity) : void
      {
         _max = param2;
         _min = param1;
      }
      
      public function add(param1:Number) : Number
      {
         var _loc2_:Number = _value;
         _value += param1;
         if(_value < _min)
         {
            _value = _min;
         }
         if(_value > _max)
         {
            _value = _max;
         }
         if(UI_INFO.value)
         {
            UI_INFO.value.updateShowBtn();
         }
         if(param1 < -10)
         {
            UI_INFO.value.addMoneyFlash();
         }
         return _value - _loc2_;
      }
      
      public function getValue() : Number
      {
         return _value;
      }
      
      public function getMax() : Number
      {
         return _max;
      }
      
      public function getMin() : Number
      {
         return _min;
      }
      
      public function getUnuse() : Number
      {
         return _max - _value;
      }
   }
}
