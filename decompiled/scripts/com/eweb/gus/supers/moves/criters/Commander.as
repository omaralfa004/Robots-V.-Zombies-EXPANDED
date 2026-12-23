package com.eweb.gus.supers.moves.criters
{
   import com.eweb.gus.controls.Create;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.map.MapInfo;
   import com.eweb.gus.supers.moves.Criter;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.uis.UIHealth;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import universals.gus.ControlManage;
   import universals.gus.NumberObject;
   import universals.gus.SwfLoader;
   
   public class Commander extends Criter
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      private var _ui:UIHealth;
      
      public function Commander(param1:MovieClip, param2:String)
      {
         _ui = new UIHealth(new (SwfLoader.getViewObjectByName("ui_health"))());
         super();
         _view = param1;
         _name = param2;
         addChild(_view);
         manage.push(this);
         _enemyitem = [Enemy];
         gotoFrame("stand");
         _speed = 3;
         _shadow = new (SwfLoader.getViewObjectByName("Shadow"))();
         Data.cont_object.addChild(_shadow);
         init();
         if(null != _ui)
         {
            addChild(_ui);
            _ui.y = -height;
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
            findPosEvent();
            findSpeedEvent();
            blockEvent();
            roundEvent();
            uiEvent();
            effectScaleEvent();
         }
      }
      
      protected function uiEvent() : void
      {
         if(null != _ui)
         {
            _ui.scaleX = scaleX;
            _ui.setHP(_health.hp / _health.hp_total);
         }
      }
      
      protected function roundEvent() : void
      {
         var _loc1_:MapInfo = Map2$5D.isWorldInfo(myX,myY,[_map]);
         if(_loc1_.getIsAround())
         {
            if(myZ - _loc1_.height < 45)
            {
               jumpAction("jump",1);
            }
            if(myZ - _loc1_.height < 40)
            {
               jumpAction("jump",5);
            }
         }
      }
      
      override protected function clearEvent() : void
      {
      }
      
      public function findPosEvent() : void
      {
         if(_actionframe.finished)
         {
            if(null != Data.keycontrol)
            {
               if(Data.keycontrol.key_MOUSE_down)
               {
                  if(Map2$5D.isWorldInfo(Data.cont_object.mouseX,Data.cont_object.mouseY).height == 0)
                  {
                     _postVec.posX = Data.cont_object.mouseX;
                     _postVec.posY = Data.cont_object.mouseY;
                     scaleX = NumberObject.sign(_postVec.posX - myX);
                  }
               }
            }
         }
      }
      
      public function findSpeedEvent() : void
      {
         var _loc1_:Number = NaN;
         if(_actionframe.finished)
         {
            if(NumberObject.distanceXY(_postVec.posX - myX,_postVec.posY - myY) < _speed)
            {
               _postVec.speedX = 0;
               _postVec.speedY = 0;
               if(_state.isWalk())
               {
                  _state.state = _state.M_STAND;
                  gotoFrame("stand");
               }
            }
            else
            {
               _loc1_ = Math.atan2(_postVec.posY - myY,_postVec.posX - myX);
               _postVec.speedX = Math.cos(_loc1_) * _speed * speed_slow;
               _postVec.speedY = Math.sin(_loc1_) * _speed * speed_slow;
               if(_state.isStand())
               {
                  _state.state = _state.M_WALK;
                  gotoFrame("walk");
               }
            }
         }
      }
      
      protected function blockEvent() : void
      {
         if(_state.isWalk())
         {
            if(_postVec.blocktypeX == 1)
            {
               jumpAction("jumpblock",5);
            }
         }
      }
      
      override public function moveXYZ(param1:Number, param2:Number, param3:Number) : void
      {
         super.moveXYZ(param1,param2,param3);
         _postVec.posX = param1;
         _postVec.posY = param2;
         _postVec.posZ = param3;
      }
      
      override public function callHelp(param1:String, param2:Point) : Boolean
      {
         return super.callHelp(param1,param2);
      }
      
      private function callBronSmog(param1:String, param2:Point) : void
      {
         switch(Data.enemyInfo.getBronSmog())
         {
            case 1:
               Create.CEnemy([null,"Bron",param2.x,param2.y,0,1,param1]);
               break;
            case 2:
               Create.CEnemy([null,"Bron",param2.x + 30,param2.y,0,1,param1]);
               Create.CEnemy([null,"Bron",param2.x - 30,param2.y,0,1,param1]);
               break;
            case 3:
               Create.CEnemy([null,"Bron",param2.x + 100,param2.y,0,1,param1]);
               Create.CEnemy([null,"Bron",param2.x,param2.y,0,1,param1]);
               Create.CEnemy([null,"Bron",param2.x - 100,param2.y,0,1,param1]);
         }
      }
      
      private function callBronBomb(param1:String, param2:Point) : void
      {
         switch(Data.enemyInfo.getBronBomb())
         {
            case 1:
               Create.CEnemy([null,"Bron",param2.x,param2.y,0,1,param1]);
               break;
            case 2:
               Create.CEnemy([null,"Bron",param2.x + 30,param2.y + 30,0,1,param1]);
               Create.CEnemy([null,"Bron",param2.x - 30,param2.y - 30,0,1,param1]);
               break;
            case 3:
               Create.CEnemy([null,"Bron",param2.x,param2.y,0,1,param1]);
               Create.CEnemy([null,"Bron",param2.x + 30,param2.y + 30,0,1,param1]);
               Create.CEnemy([null,"Bron",param2.x - 30,param2.y - 30,0,1,param1]);
         }
      }
      
      private function callPlane(param1:String, param2:Point) : void
      {
         switch(Data.enemyInfo.getPlaneTotal())
         {
            case 1:
               Create.CEnemy(["Plane_1","Plane",-120,param2.y,100,1,param1]);
               break;
            case 2:
               Create.CEnemy(["Plane_1","Plane",-120,param2.y - 50,100,1,param1]);
               Create.CEnemy(["Plane_1","Plane",-120,param2.y + 50,100,1,param1]);
               break;
            case 3:
               Create.CEnemy(["Plane_1","Plane",-250,param2.y - 70,100,1,param1]);
               Create.CEnemy(["Plane_1","Plane",-120,param2.y,100,1,param1]);
               Create.CEnemy(["Plane_1","Plane",-250,param2.y + 70,100,1,param1]);
         }
      }
      
      override public function beBeaten(param1:TypeAttack) : void
      {
         super.beBeaten(param1);
         if(isDead())
         {
         }
      }
      
      override public function deleteMe() : void
      {
         super.deleteMe();
         manage.splice(this);
         if(null != _ui)
         {
            _ui.deleteMe();
         }
      }
   }
}
