package com.eweb.gus.supers
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.ControlStaticFunction;
   import com.eweb.gus.supers.moves.criters.Commander;
   import com.eweb.gus.supers.moves.criters.ais.Allied;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import universals.gus.ControlManage;
   
   public class Smog extends SuperObject
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      private var _intime:Number;
      
      private var _inside:Array;
      
      public function Smog(param1:MovieClip, param2:String)
      {
         _intime = 35 * 20 + Math.random() * 35;
         _inside = [];
         super();
         _name = param2;
         _view = param1;
         addChild(param1);
         manage.push(this);
         _enemyitem = [Enemy,Allied,Commander];
         init();
      }
      
      override protected function addUpdate() : void
      {
         manage.push_update(this);
      }
      
      override protected function removeUpdate() : void
      {
         manage.splice_update(this);
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         if(!_pause)
         {
            slowEnemyEment();
            removeEvent();
         }
      }
      
      private function removeEvent() : void
      {
         --_intime;
         if(_intime > 0)
         {
            alpha = Math.min(_intime / 20,1);
         }
         else
         {
            deleteMe();
         }
      }
      
      private function slowEnemyEment() : void
      {
         var _loc1_:SuperObject = null;
         var _loc2_:Array = ControlStaticFunction.getEnemy(_enemyitem);
         var _loc3_:Rectangle = this.getRect(_view);
         _loc3_.x += myX;
         _loc3_.y += myY;
         for each(_loc1_ in _loc2_)
         {
            if(!_loc1_.isDead())
            {
               if(_loc3_.contains(_loc1_.myX,_loc1_.myY))
               {
                  if(_inside.indexOf(_loc1_) == -1)
                  {
                     if(!_loc1_.insmog)
                     {
                        _inside.push(_loc1_);
                        _loc1_.slowSpeed(0.5);
                        _loc1_.speed_slow = 0.5;
                        _loc1_.insmog = true;
                     }
                  }
               }
               else if(_inside.indexOf(_loc1_) != -1)
               {
                  if(_loc1_.insmog)
                  {
                     _inside.splice(_inside.indexOf(_loc1_),1);
                     _loc1_.slowSpeed(2);
                     _loc1_.speed_slow = 1;
                     _loc1_.insmog = false;
                  }
               }
            }
         }
      }
      
      override public function deleteMe() : void
      {
         var _loc1_:SuperObject = null;
         super.deleteMe();
         manage.splice(this);
         for each(_loc1_ in _inside)
         {
            if(_loc1_.insmog)
            {
               _loc1_.slowSpeed(2);
               _loc1_.speed_slow = 1;
               _loc1_.insmog = false;
            }
         }
         _inside = [];
      }
   }
}
