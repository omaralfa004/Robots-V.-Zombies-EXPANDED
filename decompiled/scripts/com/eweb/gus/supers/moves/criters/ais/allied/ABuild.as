package com.eweb.gus.supers.moves.criters.ais.allied
{
   import com.eweb.gus.controls.ControlLevel;
   import com.eweb.gus.supers.moves.criters.ais.Allied;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class ABuild extends Allied
   {
       
      
      private var _jiaxieOff:Boolean;
      
      private var _jiaxieCount:int;
      
      private var _jiaxietot:int;
      
      private var _offsss:Boolean;
      
      public function ABuild(param1:MovieClip, param2:String)
      {
         super(param1,param2);
         _walkAble = false;
         param1.scaleX = param1.scaleY = 1;
         removeShadow();
      }
      
      override public function beBeaten(param1:TypeAttack) : void
      {
         var attackInfo:TypeAttack = param1;
         super.beBeaten(attackInfo);
         if(null != UI_INFO.value)
         {
            UI_INFO.value.setHP("hp1",Math.floor(_health.hp / _health.hp_total * 100) / 100);
         }
         if(_jiaxieCount < 3 && _health.hp / _health.hp_total < 0.5)
         {
            if(!_jiaxieOff)
            {
               _jiaxieOff = true;
               UI_INFO.value.JjiaxieShow(function():*
               {
                  ++_jiaxieCount;
                  _jiaxietot = _health.hp_total * 0.1;
                  _offsss = true;
               });
            }
         }
         if(isDead())
         {
            deleteMe();
            ControlLevel.loseAction();
         }
      }
      
      override public function updateEvent() : void
      {
         if(_offsss)
         {
            jupdate();
         }
         super.updateEvent();
      }
      
      private function jupdate() : void
      {
         var _loc1_:int = _jiaxietot * 0.3;
         _health.hp += _loc1_;
         _jiaxietot -= _loc1_;
         if(_jiaxietot <= 5)
         {
            _jiaxieOff = false;
            _offsss = false;
         }
         if(null != UI_INFO.value)
         {
            UI_INFO.value.setHP("hp1",Math.floor(_health.hp / _health.hp_total * 100) / 100);
         }
      }
      
      override public function deleteMe() : void
      {
         removeEventListener(Event.ENTER_FRAME,jupdate);
         super.deleteMe();
      }
   }
}
