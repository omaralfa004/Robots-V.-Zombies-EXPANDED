package com.miniclip.gamemanager
{
   import core.version;
   
   public class API
   {
      
      public static var version:* = new core.version();
      
      {
         version.major = 3;
         version.minor = 5;
         version.build = 5;
         version.revision = "$Rev: 40 $ ".split(" ")[1];
      }
      
      public function API()
      {
         super();
      }
   }
}
