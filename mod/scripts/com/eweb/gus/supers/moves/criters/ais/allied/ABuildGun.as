package com.eweb.gus.supers.moves.criters.ais.allied
{
   import com.eweb.gus.controls.ControlEffect;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.supers.moves.criters.ais.Allied;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import com.oaxoa.fx.Lightning;
   import com.oaxoa.fx.LightningFadeType;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.BlendMode;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import universals.gus.SwfLoader;
   
   public class ABuildGun extends Allied
   {
      
      public static var length:Number = 0;
       
      
      private var _ll:Lightning;
      
      private var _view_name:String;
      
      private var _fortressBarrier:Boolean;
      
      private var _droneStage:int = 0;
      
      private var _droneTick:int = 0;
      
      private var _beamTick:int = 0;
      
      private var _topDroneBm:Bitmap;
      
      private var _botDroneBm:Bitmap;
      
      private static var _droneCache:Object = {};
      
      private static const DRONE_STATES:Array = ["pod","unfold","hover","extend","charge"];
      
      private var _topHolder:MovieClip;
      
      private var _topView:MovieClip;
      
      private var _topMask:Shape;
      
      private var _bottomMask:Shape;
      
      private var _beamHolder:MovieClip;
      
      private var _winterGunBm:Bitmap;
      
      private var _winterGunFrames:Array;
      
      public function ABuildGun(param1:MovieClip, param2:String)
      {
         super(param1,param2);
         param1.scaleX = param1.scaleY = 1;
         removeShadow();
         _view_name = param2;
         _state.state = _state.M_FLY;
         if(_view_name == "BuildGun_3")
         {
            ++length;
            initSplitLayers();
         }
         else if(Level.isWinter() && (_view_name == "BuildGun_1" || _view_name == "BuildGun_2"))
         {
            initWinterGunView();
         }
         gotoFrame("output");
         syncSplitLayers();
      }
      
      private function initWinterGunView() : void
      {
         _view.alpha = 0;
         _winterGunBm = new Bitmap();
         _winterGunBm.smoothing = false;
         var isBg1:Boolean = _view_name == "BuildGun_1";
         _winterGunBm.x = isBg1 ? -32 : -36;
         _winterGunBm.y = isBg1 ? -57 : -56;
         addChild(_winterGunBm);
         var url:String = isBg1 ? "sprites/buildings_winter/buildgun_1_sheet.png?v=4" : "sprites/buildings_winter/buildgun_2.png?v=4";
         var ldr:Loader = new Loader();
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(ldr.content is Bitmap && _winterGunBm != null)
            {
               var src:BitmapData = (ldr.content as Bitmap).bitmapData;
               if(!isBg1)
               {
                  _winterGunFrames = [src];
                  _winterGunBm.bitmapData = src;
               }
               else
               {
                  _winterGunFrames = [];
                  var rect:Rectangle = new Rectangle(0,0,80,65);
                  var zero:Point = new Point(0,0);
                  var i:int = 0;
                  while(i < 4)
                  {
                     rect.x = i * 80;
                     var bd:BitmapData = new BitmapData(80,65,true,0);
                     bd.copyPixels(src,rect,zero);
                     _winterGunFrames.push(bd);
                     i++;
                  }
                  _winterGunBm.bitmapData = _winterGunFrames[0] as BitmapData;
               }
            }
         });
         ldr.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
         {
         });
         ldr.load(new URLRequest(url));
      }
      
      private function initSplitLayers() : void
      {
         _bottomMask = new Shape();
         _bottomMask.graphics.beginFill(0);
         _bottomMask.graphics.drawRect(-160,-100,320,220);
         _bottomMask.graphics.endFill();
         addChild(_bottomMask);
         _view.mask = _bottomMask;
         _topHolder = new MovieClip();
         _topHolder.myY = 262;
         _topView = new (SwfLoader.getViewObjectByName("BuildGun_3"))() as MovieClip;
         _topView.gotoAndStop("output");
         _topMask = new Shape();
         _topMask.graphics.beginFill(0);
         _topMask.graphics.drawRect(-160,-320,320,220);
         _topMask.graphics.endFill();
         _topHolder.addChild(_topView);
         _topHolder.addChild(_topMask);
         _topView.mask = _topMask;
         Data.cont_object.addChild(_topHolder);
         _beamHolder = new MovieClip();
         _beamHolder.myY = 250;
         _beamHolder.myZ = 0;
         _beamHolder.myX = 0;
         Data.cont_object.addChild(_beamHolder);
      }
      
      private function syncSplitLayers() : void
      {
         if(_topHolder != null)
         {
            _topHolder.x = myX;
            _topHolder.y = myY;
            _topHolder.scaleX = scaleX;
            _topHolder.visible = visible;
            _topHolder.alpha = alpha;
            _topHolder.transform.colorTransform = transform.colorTransform;
            if(_view != null && _topView != null)
            {
               if(_view.currentLabel != null && _topView.currentLabel != _view.currentLabel)
               {
                  _topView.gotoAndStop(_view.currentLabel);
               }
               if(_view.mc != null && _topView.mc != null && _topView.mc.currentFrame != _view.mc.currentFrame)
               {
                  _topView.mc.gotoAndStop(_view.mc.currentFrame);
               }
            }
         }
         if(_beamHolder != null)
         {
            _beamHolder.x = myX;
            _beamHolder.y = myY;
            _beamHolder.scaleX = scaleX;
            _beamHolder.visible = visible && !isDead();
            _beamHolder.alpha = alpha;
         }
      }
      
      override public function moveXYZ(param1:Number, param2:Number, param3:Number) : void
      {
         super.moveXYZ(param1,param2,param3);
         syncSplitLayers();
      }
      
      override public function init() : void
      {
         super.init();
      }
      
      private static function preloadDrones() : void
      {
         var st:String = null;
         var side:String = null;
         for each(side in ["top","bot"])
         {
            for each(st in DRONE_STATES)
            {
               loadDroneFrame("drone_" + side + "_" + st);
            }
         }
      }

      private static function loadDroneFrame(param1:String) : void
      {
         var key:String = param1;
         if(_droneCache[key] != null)
         {
            return;
         }
         _droneCache[key] = false;
         var ldr:Loader = new Loader();
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(ldr.content is Bitmap)
            {
               _droneCache[key] = (ldr.content as Bitmap).bitmapData;
            }
         });
         ldr.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
         {
         });
         ldr.load(new URLRequest("sprites/mobile_fortress/drones/" + key + ".png"));
      }

      public function makeFortressBarrier(param1:Number) : void
      {
         if(_view_name == "BuildGun_3" && !_fortressBarrier)
         {
            --length;
            _fortressBarrier = true;
         }
         _health.hp_total = _health.hp = _health.hp_total * param1;
         preloadDrones();
         if(_view != null)
         {
            _view.visible = false;
            _view.mask = null;
         }
         if(_bottomMask != null)
         {
            if(_bottomMask.parent != null)
            {
               _bottomMask.parent.removeChild(_bottomMask);
            }
            _bottomMask = null;
         }
         if(_topView != null)
         {
            _topView.visible = false;
            _topView.mask = null;
         }
         if(_topMask != null)
         {
            if(_topMask.parent != null)
            {
               _topMask.parent.removeChild(_topMask);
            }
            _topMask = null;
         }
         if(_topDroneBm == null && _topHolder != null)
         {
            _topHolder.myY = 268;
            _topHolder.myZ = 200;
            _topDroneBm = new Bitmap();
            _topDroneBm.x = -19;
            _topDroneBm.y = -130;
            _topHolder.addChild(_topDroneBm);
         }
         if(_botDroneBm == null)
         {
            _botDroneBm = new Bitmap();
            _botDroneBm.x = -19;
            _botDroneBm.y = -24;
            addChild(_botDroneBm);
         }
         _droneStage = 0;
         _droneTick = 0;
         syncDroneFrames();
      }

      private function syncDroneFrames() : void
      {
         var st:String = DRONE_STATES[Math.min(4,_droneStage)];
         var topBd:BitmapData = _droneCache["drone_top_" + st] as BitmapData;
         var botBd:BitmapData = _droneCache["drone_bot_" + st] as BitmapData;
         if(_topDroneBm != null && topBd != null && _topDroneBm.bitmapData != topBd)
         {
            _topDroneBm.bitmapData = topBd;
         }
         if(_botDroneBm != null && botBd != null && _botDroneBm.bitmapData != botBd)
         {
            _botDroneBm.bitmapData = botBd;
         }
      }
      
      override protected function findFlySpeedAction() : Boolean
      {
         return false;
      }
      
      override public function updateEvent() : void
      {
         if(_fortressBarrier)
         {
            super.updateEvent();
            if(_droneStage < 4)
            {
               ++_droneTick;
               if(_droneTick >= 4)
               {
                  _droneTick = 0;
                  ++_droneStage;
               }
            }
            syncDroneFrames();
         }
         else
         {
            if(_view.currentLabel != "output")
            {
               super.updateEvent();
            }
            if(_view && _view.currentLabel == "output" && Boolean(_view.mc) && _view.mc.currentFrame == _view.mc.totalFrames)
            {
               _view.gotoAndStop("stand");
            }
         }
         addLi();
         if(_ll && ++_beamTick % 3 == 0)
         {
            _ll.update();
         }
         if(_winterGunBm != null && _winterGunFrames != null && _winterGunFrames.length > 1)
         {
            var gIdx:int = _view != null && (_view.currentLabel == "s_attack1" || _view.currentLabel == "s_attack2") ? (1 + (_view.currentFrame % (_winterGunFrames.length - 1))) : 0;
            if(_winterGunBm.bitmapData != _winterGunFrames[gIdx])
            {
               _winterGunBm.bitmapData = _winterGunFrames[gIdx] as BitmapData;
            }
         }
         syncSplitLayers();
      }
      
      private function addLi() : void
      {
         if(_name != "BuildGun_3")
         {
            return;
         }
         if(_ll)
         {
            return;
         }
         if(_fortressBarrier)
         {
            if(_droneStage < 4)
            {
               return;
            }
         }
         else if(_view.currentLabel != "stand" || !_view.mc)
         {
            return;
         }
         _ll = new Lightning(16777215,2);
         _ll.blendMode = BlendMode.ADD;
         _ll.childrenDetachedEnd = true;
         _ll.childrenLifeSpanMin = 0.1;
         _ll.childrenLifeSpanMax = 2;
         _ll.childrenMaxCount = 1;
         _ll.childrenMaxCountDecay = 0.5;
         _ll.steps = 24;
         _ll.alphaFadeType = LightningFadeType.TIP_TO_END;
         var _loc1_:GlowFilter = new GlowFilter();
         _loc1_.color = 16777215;
         _loc1_.strength = 2.8;
         _loc1_.quality = 1;
         _loc1_.blurX = _loc1_.blurY = 6;
         _ll.filters = [_loc1_];
         _ll.childrenProbability = 0.15;
         _ll.childrenDetachedEnd = false;
         _ll.alphaFadeType = LightningFadeType.GENERATION;
         _ll.killAllChildren();
         _ll.startX = _fortressBarrier ? 0 : -14;
         _ll.startY = _fortressBarrier ? -114 : -144;
         _ll.endX = _fortressBarrier ? 0 : -14;
         _ll.endY = _fortressBarrier ? -18 : -45;
         _ll.update();
         if(_beamHolder != null)
         {
            _beamHolder.addChild(_ll);
         }
         else
         {
            _view.addChild(_ll);
            _view.setChildIndex(_ll,_view.numChildren - 2);
         }
      }
      
      override public function beBeaten(param1:TypeAttack) : void
      {
         super.beBeaten(param1);
         if(isDead() && !_fortressBarrier)
         {
            UI_INFO.value.setEnable("skill_1",true);
         }
      }
      
      private function removeThis() : void
      {
         var _loc1_:TypeAttack = null;
         if(_view)
         {
            _loc1_ = new TypeAttack();
            _loc1_.attack_hp = 100000;
            beBeaten(_loc1_);
            ControlEffect.addEffect("特效_爆炸3",myX - 25,myY - 40,0,1);
            ControlEffect.addEffect("特效_爆炸3",myX - 25,myY - 155,0,1);
         }
      }
      
      override public function deleteMe() : void
      {
         if(_view_name == "BuildGun_3")
         {
            if(!_fortressBarrier)
            {
               --length;
            }
            ControlEffect.addEffect("特效_爆炸3",myX - 25,myY - 40,0,1);
            ControlEffect.addEffect("特效_爆炸3",myX - 25,myY - 155,0,1);
         }
         if(_ll != null)
         {
            _ll.kill();
            if(_ll.parent != null)
            {
               _ll.parent.removeChild(_ll);
            }
            _ll = null;
         }
         if(_topHolder != null && _topHolder.parent != null)
         {
            _topHolder.parent.removeChild(_topHolder);
         }
         if(_beamHolder != null && _beamHolder.parent != null)
         {
            _beamHolder.parent.removeChild(_beamHolder);
         }
         _topHolder = null;
         _topView = null;
         _beamHolder = null;
         _topDroneBm = null;
         _botDroneBm = null;
         _winterGunBm = null;
         _winterGunFrames = null;
         super.deleteMe();
      }
   }
}
