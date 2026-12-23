package com.eweb.gus.supers
{
   import com.eweb.gus.$EffectChuck;
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import universals.gus.ControlManage;
   
   public class Goods extends SuperObject
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
      
      private static var _Goods_1:Goods;
      
      private static var _Goods_2:Goods;
      
      private static var _Goods_3:Goods;
      
      private static var _Goods_4:Goods;
      
      private static var _Goods_7:Goods;
      
      public static var museumBuilt:Boolean;
      
      private static const SURGE_PAYOUTS:int = 2;
      
      public static const TURBO_COST:Number = 300;
      
      public static const TURBO_BONUS:Number = 25;
      
      public static const TURBO_MAX:int = 2;
      
      public static const TOTAL_MINES:int = 4;
      
      private static const WINTER_TURBO_MINE_URL:String = "sprites/buildings_winter/goods_6_turbo_sheet.png?v=5";
      
      private static const C1_TURBO_MINE_SPEC:Array = ["sprites/goods_6_c1_turbo_sheet.png?v=1",112,130,8,-50,-108,1];
      
      private static const WINTER_SPECS:Object = {
         "Goods_1":["sprites/buildings_winter/goods_1_sheet.png?v=4",127,135,8,-65,-129,0],
         "Goods_2":["sprites/buildings_winter/goods_2_sheet.png?v=4",131,124,8,-68,-120,0],
         "Goods_3":["sprites/buildings_winter/goods_3_sheet.png?v=4",126,136,8,-65.5,-129,0],
         "Goods_4":["sprites/buildings_winter/goods_4_sheet.png?v=4",67,99,8,-39.5,-98,0],
         "Goods_6":["sprites/buildings_winter/goods_6_sheet.png?v=4",112,130,8,-49,-104,1],
         "Goods_7":["sprites/buildings_winter/goods_7_sheet.png?v=4",138,155,8,-69,-149,1]
      };
      
      private static var _winterSheetCache:Object = {};
      
      private var _winterSpec:Array;
      
      private var _maxValue:int;
      
      private var _payoutMul:Number = 1;
      
      private var _surgeTicks:int = 0;
      
      private var _turbo:Boolean = false;
      
      private var _count:int = 0;
      
      private var _mineOff:Boolean;
      
      private var _mineCount:int;
      
      private const mineTimer:int = 144;
      
      private var _countTimer:int = 0;
      
      private var _factoryBm:Bitmap;
      
      private var _factoryFrames:Array;
      
      private var _factoryTick:int = 0;
      
      private var _factoryDropY:Number = 0;
      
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
            buttonMode = true;
            useHandCursor = false;
            mouseChildren = false;
            addEventListener(MouseEvent.CLICK,onMineClick);
            addEventListener(MouseEvent.ROLL_OVER,onMineOver);
            addEventListener(MouseEvent.ROLL_OUT,onMineOut);
         }
         if(Level.isWinter() && WINTER_SPECS[_name] != null)
         {
            initWinterBuildingView(WINTER_SPECS[_name] as Array);
         }
         else if(_name == "Goods_7")
         {
            initExperimentalFactoryView();
         }
      }
      
      public static function addEffect(param1:String, param2:Number) : void
      {
         triggerFactoryEffect(param1,param2);
      }

      public static function triggerFactoryEffect(param1:String, param2:Number) : void
      {
         if(Goods[param1])
         {
            Goods[param1].playerFrame(param2);
         }
      }
      
      public static function surgeMines() : int
      {
         var _loc2_:Goods = null;
         var _loc1_:int = 0;
         for each(_loc2_ in manage.item)
         {
            if(_loc2_._mineOff)
            {
               _loc2_._surgeTicks = SURGE_PAYOUTS;
               _loc2_.showSurge();
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public static function turboCount() : int
      {
         var _loc2_:Goods = null;
         var _loc1_:int = 0;
         for each(_loc2_ in manage.item)
         {
            if(_loc2_._turbo)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public function get isTurbo() : Boolean
      {
         return _turbo;
      }
      
      public static function builtMineCount() : int
      {
         var _loc2_:Goods = null;
         var _loc1_:int = 0;
         for each(_loc2_ in manage.item)
         {
            if(_loc2_._mineOff)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public static function allMinesBuilt() : Boolean
      {
         return builtMineCount() >= TOTAL_MINES;
      }
      
      public static function findMineAt(param1:Number, param2:Number) : Goods
      {
         var _loc3_:Goods = null;
         for each(_loc3_ in manage.item)
         {
            if(_loc3_._mineOff && Math.abs(_loc3_.myX - param1) <= 20 && Math.abs(_loc3_.myY - param2) <= 20)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function canUpgradeTurbo() : Boolean
      {
         return Level.hasAddedContent() && _mineOff && !_turbo && allMinesBuilt() && turboCount() < TURBO_MAX;
      }
      
      public function upgradeToTurbo() : Boolean
      {
         if(!Level.hasAddedContent() || !_mineOff || _turbo || Data.pause)
         {
            return false;
         }
         if(!allMinesBuilt())
         {
            $EffectChuck.chuckText("BUILD ALL 4 MINES!",x + 12,y - 50,0,0,0,2,20,0,0,Data.cont_ui,16737843,14);
            return false;
         }
         if(turboCount() >= TURBO_MAX)
         {
            $EffectChuck.chuckText("MAX 2 TURBO!",x + 12,y - 50,0,0,0,2,20,0,0,Data.cont_ui,16737843,14);
            return false;
         }
         if(Data.gameInfo.money.getValue() < TURBO_COST)
         {
            $EffectChuck.chuckText("NEED $" + TURBO_COST,x + 12,y - 50,0,0,0,2,20,0,0,Data.cont_ui,16737843,14);
            return false;
         }
         Data.gameInfo.money.add(-TURBO_COST);
         _turbo = true;
         useHandCursor = false;
         if(Level.isWinter() && _winterSpec != null)
         {
            loadWinterSheet(WINTER_TURBO_MINE_URL,_winterSpec);
         }
         else
         {
            initWinterBuildingView(C1_TURBO_MINE_SPEC,true);
         }
         $EffectChuck.chuckText("TURBO +$25!",x + 12,y - 50,0,0,0,2,20,0,0,Data.cont_ui,11163135,16);
         if(UI_INFO.value != null)
         {
            UI_INFO.value.updateShowBtn();
         }
         return true;
      }
      
      private function onMineClick(param1:MouseEvent) : void
      {
         if(upgradeToTurbo() && UI_INFO.value != null)
         {
            UI_INFO.value.showMineCardFor(this);
         }
      }
      
      private function onMineOver(param1:MouseEvent) : void
      {
         useHandCursor = canUpgradeTurbo();
         if(UI_INFO.value != null)
         {
            UI_INFO.value.showMineCardFor(this);
         }
      }
      
      private function onMineOut(param1:MouseEvent) : void
      {
         if(UI_INFO.value != null)
         {
            UI_INFO.value.hideMineCardFor(this);
         }
      }
      
      public function setPayoutMul(param1:Number) : void
      {
         _payoutMul = param1;
      }
      
      private function initWinterBuildingView(param1:Array, param2:Boolean = false) : void
      {
         var spec:Array = param1;
         _winterSpec = spec;
         if(!param2)
         {
            _view.alpha = 0;
         }
         _factoryDropY = param2 ? 0 : -260;
         var sc:Number = spec.length > 7 ? Number(spec[7]) : 1;
         _factoryBm = new Bitmap();
         _factoryBm.scaleX = sc;
         _factoryBm.scaleY = sc;
         _factoryBm.smoothing = sc != 1;
         _factoryBm.x = Number(spec[4]);
         _factoryBm.y = Number(spec[5]) + _factoryDropY;
         addChild(_factoryBm);
         loadWinterSheet(String(spec[0]),spec);
      }
      
      private function loadWinterSheet(param1:String, param2:Array) : void
      {
         var url:String = param1;
         var spec:Array = param2;
         if(_winterSheetCache[url] != null)
         {
            _factoryFrames = _winterSheetCache[url] as Array;
            if(_factoryBm != null && _factoryFrames.length > 0)
            {
               _factoryBm.bitmapData = _factoryFrames[int(_factoryTick / 4) % _factoryFrames.length] as BitmapData;
            }
            return;
         }
         var frames:Array = [];
         _winterSheetCache[url] = frames;
         _factoryFrames = frames;
         var ldr:Loader = new Loader();
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(ldr.content is Bitmap)
            {
               var src:BitmapData = (ldr.content as Bitmap).bitmapData;
               var cw:int = int(spec[1]);
               var ch:int = int(spec[2]);
               var n:int = int(spec[3]);
               var rect:Rectangle = new Rectangle(0,0,cw,ch);
               var zero:Point = new Point(0,0);
               var i:int = 0;
               while(i < n)
               {
                  rect.x = i * cw;
                  var bd:BitmapData = new BitmapData(cw,ch,true,0);
                  bd.copyPixels(src,rect,zero);
                  frames.push(bd);
                  i++;
               }
            }
         });
         ldr.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
         {
         });
         ldr.load(new URLRequest(url));
      }
      
      private function initExperimentalFactoryView() : void
      {
         _view.alpha = 0;
         _factoryDropY = -260;
         _factoryBm = new Bitmap();
         _factoryFrames = [null,null,null,null,null,null,null,null];
         addChild(_factoryBm);
         var _loc1_:int = 1;
         while(_loc1_ <= 8)
         {
            loadFactoryFrame(_loc1_ - 1,"sprites/experimental_factory_anim/built_" + _loc1_ + ".png");
            _loc1_++;
         }
      }
      
      private function loadFactoryFrame(param1:int, param2:String) : void
      {
         var idx:int = param1;
         var loader:Loader = new Loader();
         loader.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(loader.content is Bitmap)
            {
               _factoryFrames[idx] = (loader.content as Bitmap).bitmapData;
            }
         });
         loader.load(new URLRequest(param2));
      }
      
      private function showSurge() : void
      {
         $EffectChuck.chuckText("SURGE x2",x + 12,y - 50,0,0,0,2,20,0,0,Data.cont_ui,16763955,17);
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
         var _loc1_:Number = NaN;
         super.updateEvent();
         if(Data.pause)
         {
            stopframe();
            return;
         }
         if(_factoryBm != null && _factoryFrames != null && _factoryFrames.length > 0)
         {
            if(_factoryDropY < 0)
            {
               _factoryDropY = Math.min(0,_factoryDropY + 18);
            }
            var _loc2_:int = 0;
            if(_winterSpec == null || int(_winterSpec[6]) == 1 || _countTimer > 0)
            {
               _loc2_ = int(_factoryTick / 4) % _factoryFrames.length;
            }
            if(_factoryFrames[_loc2_] != null && _factoryBm.bitmapData != _factoryFrames[_loc2_])
            {
               _factoryBm.bitmapData = _factoryFrames[_loc2_] as BitmapData;
               if(_winterSpec == null)
               {
                  _factoryBm.x = -_factoryBm.bitmapData.width * 0.5;
               }
            }
            if(_factoryBm.bitmapData != null)
            {
               if(_view != null && _view.alpha > 0)
               {
                  _view.alpha = 0;
               }
               _factoryBm.y = (_winterSpec != null ? Number(_winterSpec[5]) : -(_factoryBm.bitmapData.height - 6)) + _factoryDropY;
            }
            ++_factoryTick;
         }
         if(_mineOff)
         {
            if(++_mineCount % mineTimer == 0)
            {
               _loc1_ = Data.gameInfo.addMoney * _payoutMul;
               if(_turbo)
               {
                  _loc1_ += TURBO_BONUS;
               }
               if(_surgeTicks > 0)
               {
                  _loc1_ *= 2;
                  --_surgeTicks;
               }
               Data.gameInfo.money.add(_loc1_);
               $EffectChuck.chuckText("$ +" + _loc1_.toString(),x + 12,y - 35,0,0,0,2,20,0,0,Data.cont_ui,_loc1_ > Data.gameInfo.addMoney ? 16763955 : 10747645,17);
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
            UI_INFO.value.onCBulid.push(14);
            UI_INFO.value.setOlckOff(1);
         }
         else if(_name == "Goods_3")
         {
            UI_INFO.value.onCBulid.push(4);
            UI_INFO.value.onCBulid.push(6);
            UI_INFO.value.onCBulid.push(15);
            UI_INFO.value.setOlckOff(2);
         }
         else if(_name == "Goods_4")
         {
            museumBuilt = true;
            UI_INFO.value.setOlckOff(3);
         }
         else if(_name == "Goods_7")
         {
            UI_INFO.value.onCBulid.push(10);
            UI_INFO.value.onCBulid.push(11);
            UI_INFO.value.onCBulid.push(12);
            UI_INFO.value.onCBulid.push(13);
            UI_INFO.value.setOlckOff(7);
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
         else if(_Goods_7 == this)
         {
            _Goods_7 = null;
         }
         if(_name == "Goods_4")
         {
            museumBuilt = false;
         }
         if(_name == "Goods_6")
         {
            removeEventListener(MouseEvent.CLICK,onMineClick);
            removeEventListener(MouseEvent.ROLL_OVER,onMineOver);
            removeEventListener(MouseEvent.ROLL_OUT,onMineOut);
         }
         super.deleteMe();
         manage.splice(this);
      }
   }
}
