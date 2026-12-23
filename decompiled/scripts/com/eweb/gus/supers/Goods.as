package com.eweb.gus.supers
{
   import com.eweb.gus.$EffectChuck;
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import flash.display.MovieClip;
   import universals.gus.ControlManage;
   
   public class Goods extends SuperObject
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
      
      private static var _Goods_1:Goods;
      
      private static var _Goods_2:Goods;
      
      private static var _Goods_3:Goods;
      
      private static var _Goods_4:Goods;
       
      
      private var _maxValue:int;
      
      private var _count:int = 0;
      
      private var _mineOff:Boolean;
      
      private var _mineCount:int;
      
      private const mineTimer:int = 120;
      
      private var _countTimer:int = 0;
      
      public function Goods(param1:MovieClip, param2:String)
      {
         super();
         _name = param2;
         _view = param1;
         addChild(param1);
         manage.push(this);
         _map = _view["map"];
         if(null != _map)
         {
            _mapXoffset = _map.x;
            _mapYoffset = _map.y;
            Map2$5D.addObjectMap(_map);
         }
         init();
         _maxValue = int(_name.substr(_name.indexOf("_") + 1));
         gotoFrame("stand");
         if(_name == "Goods_6")
         {
            _mineOff = true;
         }
      }
      
      public static function addEffect(param1:String, param2:Number) : void
      {
         if(Goods[param1])
         {
            Goods[param1].playerFrame(param2);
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
      
      override protected function realXYEvent() : void
      {
         super.realXYEvent();
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         if(Data.pause)
         {
            stopframe();
            return;
         }
         if(_mineOff)
         {
            if(++_mineCount % mineTimer == 0)
            {
               Data.gameInfo.money.add(Data.gameInfo.addMoney);
               $EffectChuck.chuckText("$ +" + Data.gameInfo.addMoney.toString(),x + 12,y - 35,0,0,0,2,20,0,0,Data.cont_ui,10747645,17);
            }
         }
         if(_countTimer)
         {
            playerFrame(_countTimer);
            --_countTimer;
            if(!_countTimer)
            {
               if(_view.mc)
               {
                  _view.mc.stop();
               }
            }
         }
      }
      
      override public function stopAction() : Boolean
      {
         if(Boolean(_view["mc"]) && Boolean(_view["mc"]["mc"]))
         {
            _view["mc"]["mc"].stop();
            _stopitem.push(_view["mc"]["mc"]);
         }
         else if(_view["mc"])
         {
            super.stopAction();
         }
         return false;
      }
      
      override public function playAction() : Boolean
      {
         if(_name == "Goods_6")
         {
            if(Boolean(_view["mc"]) && Boolean(_view["mc"]["mc"]))
            {
               _view["mc"]["mc"].play();
            }
            else
            {
               super.playAction();
            }
            if(_view.mc.currentFrame == 46)
            {
               _view.mc.stop();
            }
            return false;
         }
         if(Boolean(_view["mc"]) && Boolean(_view["mc"]["mc"]))
         {
            if(_countTimer)
            {
               _view["mc"]["mc"].play();
            }
         }
         else if(_view["mc"])
         {
            super.playAction();
         }
         return false;
      }
      
      private function stopFtames() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         while(_loc1_ < _view.mc.numChildren)
         {
            if(_view.mc.getChildAt(_loc1_) as MovieClip)
            {
               (_view.mc.getChildAt(_loc1_) as MovieClip).stop();
               _loc2_ = 0;
               while(_loc2_ < (_view.mc.getChildAt(_loc1_) as MovieClip).numChildren)
               {
                  if((_view.mc.getChildAt(_loc1_) as MovieClip).getChildAt(_loc2_) as MovieClip)
                  {
                     ((_view.mc.getChildAt(_loc1_) as MovieClip).getChildAt(_loc2_) as MovieClip).stop();
                  }
                  _loc2_++;
               }
            }
            _loc1_++;
         }
      }
      
      private function playerFrame(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(_view.mc)
         {
            _loc2_ = 0;
            while(_loc2_ < _view.mc.numChildren)
            {
               if(_view.mc.getChildAt(_loc2_) as MovieClip)
               {
                  (_view.mc.getChildAt(_loc2_) as MovieClip).play();
                  _loc3_ = 0;
                  while(_loc3_ < (_view.mc.getChildAt(_loc2_) as MovieClip).numChildren)
                  {
                     if((_view.mc.getChildAt(_loc2_) as MovieClip).getChildAt(_loc3_) as MovieClip)
                     {
                        ((_view.mc.getChildAt(_loc2_) as MovieClip).getChildAt(_loc3_) as MovieClip).play();
                     }
                     _loc3_++;
                  }
               }
               _loc2_++;
            }
         }
         _countTimer = param1;
      }
      
      override protected function finishedstop() : void
      {
         if(_name != "Goods_6")
         {
            super.finishedstop();
         }
         if(_view.mc)
         {
            _view.mc.gotoAndStop(_view.mc.totalFrames);
            addFrameEvent();
            ctrateCheckOff();
         }
      }
      
      private function ctrateCheckOff() : void
      {
         if(_name == "Goods_1")
         {
            UI_INFO.value.onCBulid.push(8);
            UI_INFO.value.onCBulid.push(1);
            UI_INFO.value.onCBulid.push(2);
         }
         else if(_name == "Goods_2")
         {
            UI_INFO.value.onCBulid.push(3);
            UI_INFO.value.onCBulid.push(5);
            UI_INFO.value.onCBulid.push(7);
            UI_INFO.value.setOlckOff(1);
         }
         else if(_name == "Goods_3")
         {
            UI_INFO.value.onCBulid.push(4);
            UI_INFO.value.onCBulid.push(6);
            UI_INFO.value.setOlckOff(2);
         }
         else if(_name == "Goods_4")
         {
            UI_INFO.value.setOlckOff(3);
         }
         UI_INFO.value.updateSelectBtn();
      }
      
      private function addFrameEvent() : void
      {
         if(_view && _view.mc && Boolean(_view.mc.mc))
         {
            Goods["_" + _name] = this;
            stopFtames();
         }
      }
      
      override public function deleteMe() : void
      {
         if(_Goods_1 == this)
         {
            _Goods_1 = null;
         }
         else if(_Goods_2 == this)
         {
            _Goods_2 = null;
         }
         else if(_Goods_3 == this)
         {
            _Goods_3 = null;
         }
         else if(_Goods_4 == this)
         {
            _Goods_4 = null;
         }
         super.deleteMe();
         manage.splice(this);
      }
   }
}
