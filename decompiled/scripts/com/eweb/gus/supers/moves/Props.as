package com.eweb.gus.supers.moves
{
   import com.eweb.gus.$EffectChuck;
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.ControlEffect;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.supers.Moves;
   import com.eweb.gus.types.TypeProps;
   import flash.display.MovieClip;
   import flash.utils.getQualifiedClassName;
   import universals.gus.ControlManage;
   import universals.gus.NumberObject;
   
   public class Props extends Moves
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      private var _propsinfo:TypeProps;
      
      private var _isfindcommander:SuperObject;
      
      private var _jumpdone:Number = 0;
      
      private var _remove_time:Number = 350;
      
      public function Props(param1:MovieClip, param2:TypeProps)
      {
         super();
         manage.push(this);
         _propsinfo = param2;
         _view = param1;
         _name = getQualifiedClassName(_view);
         addChild(param1);
         _speed = 10;
         init();
         addShadow();
         if(null != _shadow)
         {
            _shadow.height = 6;
            _shadow.width = width;
         }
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
            AIEvent();
            removeEvent();
            normalEvent();
         }
      }
      
      protected function normalEvent() : void
      {
         if(_actionframe.finished)
         {
            if(_state.isStand())
            {
               switch(true)
               {
                  case _state.isCreep():
                     gotoFrame("creep");
                     break;
                  case _state.isSquat():
                     gotoFrame("squat");
                     break;
                  default:
                     gotoFrame("stand");
               }
            }
         }
      }
      
      private function removeEvent() : void
      {
         if(null == _isfindcommander)
         {
            if(_remove_time-- <= 0)
            {
               Data.cont_back2.addChild($EffectChuck.chuck("black_land",myX,myY,myZ,0,0,0,300,0));
               ControlEffect.addEffect("特效_地雷爆炸",myX,myY,myZ,1,0);
               chuckland(30);
               deleteMe();
            }
         }
      }
      
      private function AIEvent() : void
      {
         switch(true)
         {
            case jumpAI():
            case walkAI():
            case standAI():
         }
         otherAI();
      }
      
      private function jumpAI() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_state.isJump())
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      private function walkAI() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Number = NaN;
         if(_state.isWalk())
         {
            _loc1_ = true;
            if(null != _isfindcommander)
            {
               _loc2_ = NumberObject.getNumBySpeedAdd(NumberObject.distanceXY(_postVec.speedX,_postVec.speedY),_speed,0,0.5);
               _postVec.speedX = Math.cos(Math.atan2(_isfindcommander.myY - myY,_isfindcommander.myX - myX)) * _loc2_;
               _postVec.speedY = Math.sin(Math.atan2(_isfindcommander.myY - myY,_isfindcommander.myX - myX)) * _loc2_;
            }
            else
            {
               standDone();
            }
         }
         return _loc1_;
      }
      
      private function standAI() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_state.isStand())
         {
            _loc1_ = true;
            if(null != _isfindcommander)
            {
               walkDone();
            }
            else if(_jumpdone > 0)
            {
               _jumpdone *= 0.46;
               _postVec.posX *= 0.64;
               _postVec.posY *= 0.64;
               _postVec.speedX = _postVec.posX;
               _postVec.speedY = _postVec.posY;
               jumpAction("jump",_jumpdone);
               if(_jumpdone <= 3)
               {
                  _jumpdone = 0;
               }
            }
         }
         return _loc1_;
      }
      
      private function otherAI() : void
      {
         if(null != _isfindcommander)
         {
            if(NumberObject.distanceXY(myX - _isfindcommander.myX,myY - _isfindcommander.myY) < _speed)
            {
               _isfindcommander.addProps(_propsinfo);
               deleteMe();
            }
         }
         if(Boolean(_postVec.blocktypeX) || Boolean(_postVec.blocktypeY))
         {
            jumpAction("jump",5);
         }
      }
      
      private function standDone() : void
      {
         _state.state = _state.M_STAND;
         gotoFrame("stand");
      }
      
      private function walkDone() : void
      {
         _state.state = _state.M_WALK;
         gotoFrame("walk");
      }
      
      public function setCommander(param1:SuperObject, param2:Number) : void
      {
         if(_isfindcommander == null)
         {
            _isfindcommander = param1;
            _postVec.speedX = Math.cos(Math.atan2(_isfindcommander.myY - myY,_isfindcommander.myX - myX)) * _speed * param2;
            _postVec.speedY = Math.sin(Math.atan2(_isfindcommander.myY - myY,_isfindcommander.myX - myX)) * _speed * param2;
            walkDone();
            addUpdate();
         }
      }
      
      public function setJump(param1:Number) : void
      {
         if(null == _isfindcommander)
         {
            _jumpdone = param1;
            _postVec.posX = _postVec.speedX = (Math.random() * 2 + 1) * NumberObject.random(1,-1);
            _postVec.posY = _postVec.speedY = (Math.random() * 1 + 1) * NumberObject.random(1,-1);
            if(myY <= 250)
            {
               _postVec.speedY = Math.abs(_postVec.speedY);
            }
            if(myY >= 350)
            {
               _postVec.speedY = Math.abs(_postVec.speedY) * -1;
            }
            if(myX >= 1500)
            {
               _postVec.speedX = Math.abs(_postVec.speedX) * -1;
            }
            if(myX <= 100)
            {
               _postVec.speedX = Math.abs(_postVec.speedX);
            }
            jumpAction("jump",_jumpdone);
         }
      }
      
      override public function deleteMe() : void
      {
         super.deleteMe();
         manage.splice(this);
      }
   }
}
