package com.miniclip.loggers
{
   import flash.external.ExternalInterface;
   
   public class _Firebug implements Loggable
   {
       
      
      private var _name:String;
      
      public function _Firebug(param1:String)
      {
         super();
         _name = param1;
      }
      
      private function _isAvailable() : Boolean
      {
         return ExternalInterface.available;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function log(param1:String) : void
      {
         if(_isAvailable())
         {
            ExternalInterface.call("console.log",param1);
         }
      }
      
      public function info(param1:String) : void
      {
         if(_isAvailable())
         {
            ExternalInterface.call("console.info",param1);
         }
      }
      
      public function debug(param1:String) : void
      {
         if(_isAvailable())
         {
            ExternalInterface.call("console.debug",param1);
         }
      }
      
      public function warn(param1:String) : void
      {
         if(_isAvailable())
         {
            ExternalInterface.call("console.warn",param1);
         }
      }
      
      public function error(param1:String) : void
      {
         if(_isAvailable())
         {
            ExternalInterface.call("console.error",param1);
         }
      }
   }
}
