package com.eweb.gus.types
{
   import flash.utils.describeType;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   
   public class TypeSuper
   {
       
      
      private var _info:Object;
      
      public function TypeSuper(param1:Object = null)
      {
         super();
         _info = param1;
         init();
      }
      
      public function init() : void
      {
         var _loc1_:String = null;
         if(_info != null)
         {
            for(_loc1_ in _info)
            {
               this[_loc1_] = _info[_loc1_];
            }
         }
      }
      
      public function clone() : *
      {
         var _loc1_:Object = getObject();
         var _loc2_:Class = getDefinitionByName(getQualifiedClassName(this)) as Class;
         return new _loc2_(_loc1_);
      }
      
      public function getObject() : Object
      {
         var _loc3_:XML = null;
         var _loc1_:XML = describeType(this);
         var _loc2_:Object = {};
         for each(_loc3_ in _loc1_.children())
         {
            if(_loc3_.name() == "variable")
            {
               _loc2_[_loc3_.@name] = this[_loc3_.@name];
            }
         }
         return _loc2_;
      }
      
      public function deleteMe() : void
      {
         var _loc2_:String = null;
         var _loc1_:Object = getObject();
         for(_loc2_ in _loc1_)
         {
            _loc1_[_loc2_] = null;
            this[_loc2_] = null;
         }
      }
   }
}
