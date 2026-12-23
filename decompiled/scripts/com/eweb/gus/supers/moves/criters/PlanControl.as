package com.eweb.gus.supers.moves.criters
{
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.supers.moves.Criter;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.types.TypeAttack;
   import flash.display.MovieClip;
   import flash.geom.ColorTransform;
   import universals.gus.ControlManage;
   import universals.gus.SwfLoader;
   
   public class PlanControl extends Criter
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      private var _float:Number = 1;
      
      public function PlanControl(param1:MovieClip, param2:String)
      {
         super();
         _view = param1;
         _name = param2;
         addChild(_view);
         manage.push(this);
         _enemyitem = [Enemy];
         _state.state = _state.M_FLY;
         _view.scaleX = _view.scaleY = 0.5;
         _speed = 3;
         _shadow = new (SwfLoader.getViewObjectByName(param2 + "_shadow"))();
         Data.cont_object.addChild(_shadow);
         init();
         gotoFrame("fly");
         _shadowscaleAble = false;
      }
      
      override protected function addUpdate() : void
      {
         manage.push_update(this);
      }
      
      override protected function removeUpdate() : void
      {
         manage.splice_update(this);
      }
      
      override public function set scaleX(param1:Number) : void
      {
         super.scaleX = param1;
         if(param1 == -1)
         {
            transform.colorTransform = new ColorTransform(1,1.5);
         }
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         if(!_pause)
         {
            AIEvent();
            removeEvent();
            floatEvent();
         }
      }
      
      protected function removeEvent() : void
      {
         if(_postVec.x >= 630)
         {
            if(!isDead())
            {
               beBeaten(new TypeAttack({
                  "attack_hp":999999,
                  "attack_fire":99
               }));
            }
         }
      }
      
      protected function AIEvent() : void
      {
         if(_actionframe.finished)
         {
            switch(true)
            {
               case flyAI():
            }
         }
      }
      
      protected function floatEvent() : void
      {
         if(!isDead())
         {
            _view.y += _float;
            if(Math.abs(_view.y) > 10)
            {
               _float *= -1;
            }
         }
         else if(_view.rotation < 90)
         {
            _view.rotation += Math.max(_view.rotation * 0.3,1);
         }
      }
      
      private function flyAI() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_state.isFly())
         {
            if(_postVec.speedX != _speed * scaleX)
            {
               _postVec.speedX = _speed * scaleX;
            }
         }
         return _loc1_;
      }
      
      override protected function doFunction(param1:String, param2:*) : void
      {
         var functionName:String = param1;
         var value:* = param2;
         if(value != null)
         {
            try
            {
               this[functionName].apply(this,value);
            }
            catch(e:Error)
            {
               switch(true)
               {
                  case e is ArgumentError:
                  case e is TypeError:
                     this[functionName](value);
                     break;
                  default:
                     throw §§pop().§§slot[1];
               }
            }
         }
         else
         {
            this[functionName]();
         }
      }
      
      override public function deleteMe() : void
      {
         super.deleteMe();
         manage.splice(this);
      }
   }
}
