package com.eweb.gus.controls
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.types.TypeBulletInfo;
   import com.miniclip.MiniclipGameManager;
   import com.miniclip.events.HighscoreEvent;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Stage;
   import flash.net.LocalConnection;
   
   public class ControlStaticFunction
   {
       
      
      public function ControlStaticFunction()
      {
         super();
      }
      
      public static function bulletToAttack(param1:TypeBulletInfo) : TypeAttack
      {
         var _loc2_:TypeAttack = null;
         if(null != param1)
         {
            _loc2_ = new TypeAttack();
            _loc2_.attack_angle = param1.bullet_angle;
            _loc2_.attack_hp = param1.attack_hp;
            _loc2_.attack_doing = param1.attack_done;
            _loc2_.attack_effect = param1.attack_type;
            _loc2_.attack_sound = param1.attack_type;
            _loc2_.attack_fire = param1.attack_fire;
            _loc2_.attacker = param1.bullet_shooter;
         }
         return _loc2_;
      }
      
      private static var _depthArr:Array = [];

      public static function getEnemy(param1:Array) : Array
      {
         var _loc3_:Class = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            _loc2_ = _loc2_.concat(_loc3_["manage"]["item"]);
         }
         return _loc2_;
      }

      public static function getEnemyRef(param1:Array) : Array
      {
         if(param1 != null && param1.length == 1)
         {
            return param1[0]["manage"]["rawItem"] as Array;
         }
         return getEnemy(param1);
      }
      
      public static function depthManager(param1:DisplayObjectContainer) : void
      {
         var child:DisplayObject = null;
         var count:int = param1.numChildren;
         _depthArr.length = 0;
         var idx:int = 0;
         while(idx < count)
         {
            _depthArr.push(param1.getChildAt(idx));
            idx++;
         }
         _depthArr.sortOn(["myY","myZ","myX"],[Array.NUMERIC,Array.NUMERIC,Array.NUMERIC]);
         var pos:int = 0;
         while(pos < count)
         {
            child = _depthArr[pos] as DisplayObject;
            if(child != null)
            {
               if(child is SuperObject && (child as SuperObject).isDead())
               {
                  if(param1.getChildIndex(child) != 0)
                  {
                     param1.setChildIndex(child,0);
                  }
               }
               else if(param1.getChildIndex(child) != pos)
               {
                  param1.setChildIndex(child,pos);
               }
            }
            pos++;
         }
         _depthArr.length = 0;
      }
      
      public static function allowSite(param1:Stage, param2:Array) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:String = null;
         var _loc5_:String;
         var _loc6_:Number = (_loc5_ = param1.loaderInfo.url).indexOf("://") + 3;
         var _loc7_:Number = _loc5_.indexOf("/",_loc6_);
         var _loc8_:String;
         var _loc9_:Number = (_loc8_ = _loc5_.substring(_loc6_,_loc7_)).lastIndexOf(".") - 1;
         var _loc10_:Number = _loc8_.lastIndexOf(".",_loc9_) + 1;
         _loc4_ = _loc8_.substring(_loc10_,_loc8_.length);
         return param2.indexOf(_loc4_) != -1;
      }
      
      public static function cleanupMemory() : void
      {
         try
         {
            new LocalConnection().connect("foo");
            new LocalConnection().connect("foo");
            new LocalConnection().connect("foo");
            new LocalConnection().connect("foo");
         }
         catch(e:Error)
         {
         }
      }
      
      public static function showHighScore() : void
      {
         if(Data.isCanCalledMiniclip)
         {
            MiniclipGameManager.services.addEventListener(HighscoreEvent.CLOSE,handleHSBClosed);
            MiniclipGameManager.services.showHighscores();
         }
      }
      
      public static function setHighScore() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(Data.isCanCalledMiniclip)
         {
            _loc1_ = 0;
            _loc2_ = int(Data.jLevelScoreList.length - 1);
            while(_loc2_ >= 0)
            {
               _loc1_ += Data.jLevelScoreList[_loc2_];
               _loc2_--;
            }
            MiniclipGameManager.services.addEventListener(HighscoreEvent.CLOSE,handleHSBClosed);
            MiniclipGameManager.services.saveHighscore(_loc1_);
         }
      }
      
      private static function handleHSBClosed(param1:*) : void
      {
         MiniclipGameManager.services.removeEventListener(HighscoreEvent.CLOSE,handleHSBClosed);
      }
   }
}
