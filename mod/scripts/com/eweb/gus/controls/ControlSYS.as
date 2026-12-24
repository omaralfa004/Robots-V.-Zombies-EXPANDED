package com.eweb.gus.controls
{
   import com.eweb.gus.$EffectByPlayOver;
   import com.eweb.gus.$EffectChuck;
   import com.eweb.gus.$EffectShake;
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.camera.CameraBy2D;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.supers.BornControl;
   import com.eweb.gus.supers.Gold;
   import com.eweb.gus.supers.Goods;
   import com.eweb.gus.supers.Skill;
   import com.eweb.gus.supers.Smog;
   import com.eweb.gus.supers.moves.Bullet;
   import com.eweb.gus.supers.moves.Props;
   import com.eweb.gus.supers.moves.criters.Commander;
   import com.eweb.gus.supers.moves.criters.PlanControl;
   import com.eweb.gus.supers.moves.criters.ais.Allied;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.supers.moves.criters.ais.allied.JLaser;
   import com.eweb.gus.uis.JAtomBombEffect;
   import com.eweb.gus.uis.JShowLevelEffect;
   import com.eweb.gus.uis.UI;
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import com.eweb.gus.supers.moves.criters.ais.enemys.EBuild;
   import gs.TweenLite;
   import flash.text.TextFormatAlign;
   import flash.text.TextFormat;
   import flash.text.TextFieldAutoSize;
   import flash.net.URLRequest;
   import flash.filters.DropShadowFilter;
   import flash.events.IOErrorEvent;
   import flash.display.Shape;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import universals.gus.ControlTime;
   import universals.gus.NumberObject;
   import universals.gus.SwfLoader;
   import universals.gus.ViewCD;
   
   public class ControlSYS
   {
      
      private static var _depthmanager:Number = 0;
      public static var speedMultiplier:int = 1;
      public static var isRenderTick:Boolean = true;
      public static var tickCount:int = 0;
       
      
      public function ControlSYS()
      {
         super();
      }
      
      
      
      
      
      
      
      
      
      public static function gameStart() : void
      {
         try
         {
            speedMultiplier = 1;
            isRenderTick = true;
            tickCount = 0;
            dataInit();
            Data.dataToShade(true);
            ControlLevel.setGameData(Data.gameDifficulty);
            createCont();
            createMap();
            createUI();
            createHero();
            startWinter();
            createBackMusic();
            Data.keycontrol = new Control();
            Config.stage.addEventListener(Event.ENTER_FRAME,enter_frameHD);
            new JShowLevelEffect();
         }
         catch(e:Error)
         {
            trace("[RVZ_ERR]",e.message,e.getStackTrace());
            var _errTf:TextField = hudLabel("ERR: " + e.message,16724787,12);
            _errTf.x = 20;
            _errTf.y = 20;
            Config.stage.addChild(_errTf);
         }
      }
      
      private static function dataInit() : void
      {
         Data.kill_level = {};
         Data.score = 0;
         Data.pause = false;
         Data.gameInfo = Level.getInfo(Data.level);
      }
      
      public static function gameClear() : void
      {
         var _loc1_:SuperObject = null;
         var _loc3_:UI = null;
         speedMultiplier = 1;
         Config.stage.removeEventListener(Event.ENTER_FRAME,enter_frameHD);
         stopWinter();
         if(JLaser.manage.item.length)
         {
            JLaser.manage.item[0].deleteMe();
         }
         var _loc2_:Array = ControlStaticFunction.getEnemy([Enemy,Allied,Commander,Goods,Smog,Bullet,BornControl,Props,Skill,Gold,PlanControl]);
         for each(_loc1_ in _loc2_)
         {
            _loc1_.deleteMe();
         }
         _loc2_ = UI.manage.item;
         for each(_loc3_ in _loc2_)
         {
            _loc3_.deleteMe();
         }
         ControlTime.clear();
         Map2$5D.deleteMe();
         CameraBy2D.deleteMe();
         $EffectChuck.deleteMe();
         $EffectByPlayOver.clear();
         ControlLevel.deleteMe();
         ViewCD.clear();
         if(null != Data.keycontrol)
         {
            Data.keycontrol.deleteMe();
         }
         clearCont();
         ControlStaticFunction.cleanupMemory();
         ControlLevel.addAllienWaitList = [];
         ControlLevel.deleteEnemyData();
         if(JAtomBombEffect.atomBomb)
         {
            JAtomBombEffect.atomBomb.deleteMe();
         }
         if(JShowLevelEffect.jshowLevelEffect)
         {
            JShowLevelEffect.jshowLevelEffect.deleteMe();
         }
      }
      
      private static function createCont() : void
      {
         Data.cont = new Sprite();
         Data.cont_move = new Sprite();
         Data.cont_object = new Sprite();
         Data.cont_fore1 = new Sprite();
         Data.cont_fore1.mouseEnabled = false;
         Data.cont_fore1.mouseChildren = false;
         Data.cont_fore2 = new Sprite();
         Data.cont_fore2.mouseEnabled = false;
         Data.cont_fore2.mouseChildren = false;
         Data.cont_ui = new Sprite();
         Data.cont_back1 = new Sprite();
         Data.cont_back2 = new Sprite();
         Config.document.addChildAt(Data.cont_ui,0);
         Config.document.addChildAt(Data.cont,0);
         Data.cont.addChild(Data.cont_back1);
         Data.cont.addChild(Data.cont_move);
         Data.cont.addChild(Data.cont_fore1);
         Data.cont.addChild(Data.cont_fore2);
         Data.cont_move.addChild(Data.cont_back2);
         Data.cont_move.addChild(Data.cont_object);
      }
      
      private static function clearCont() : void
      {
         if(null != Data.cont && null != Data.cont.parent)
         {
            Data.cont.parent.removeChild(Data.cont);
         }
         if(null != Data.cont_ui && null != Data.cont_ui.parent)
         {
            Data.cont_ui.parent.removeChild(Data.cont_ui);
         }
         Data.cont = null;
         Data.cont_move = null;
         Data.cont_object = null;
         Data.cont_fore1 = null;
         Data.cont_fore2 = null;
         Data.cont_ui = null;
         Data.cont_back1 = null;
         Data.cont_back2 = null;
      }
      
      private static function createMap() : void
      {
         var _loc4_:Sprite = null;
         var _loc1_:String = Level.getInfoMap(Data.level);
         var _loc2_:Sprite = new (SwfLoader.getViewObjectByName(_loc1_))() as Sprite;
         var _loc3_:Sprite = new (SwfLoader.getViewObjectByName("Level_f1"))();
         if(null != _loc2_)
         {
            _loc4_ = _loc2_["map"];
         }
         Map2$5D.create(_loc2_,_loc4_,_loc1_);
         Map2$5D.addForeMap(_loc3_);
         Data.cont_back1.addChild(Map2$5D.getView());
         Data.cont_move.addChild(Map2$5D.getObjMap());
         Data.cont_fore1.addChild(Map2$5D.getFore());
         Map2$5D.getObjMap().visible = false;
      }
      
      private static function createUI() : void
      {
         Data.cont_ui.addChild(new UI_INFO(new (SwfLoader.getViewObjectByName("cn_ui_info"))()));
      }
      
      private static function createHero() : void
      {
         Create.CAllied(["Build_1","Build",60,303,0,1,""]);
         Create.CEnemy(["Build_1","Build",650,303,0,1,""]);
      }
      
      private static function createBackMusic() : void
      {
         var _loc1_:String = Level.getInfoMusic(Data.level);
         ControlSound.addSound(_loc1_,true,true);
      }
      
      private static function enter_frameHD(param1:Event) : void
      {
         var _loc2_:Array = null;
         var _loc3_:SuperObject = null;
         if(!Data.pause && !Data.pause_memory)
         {
            CameraBy2D.upDateEvents();
            moveCameraEvent();
            var _loc4_:int = speedMultiplier > 1 ? speedMultiplier : 1;
            while(_loc4_ > 0 && !Data.pause && !Data.pause_memory)
            {
               tickCount++;
               isRenderTick = _loc4_ == 1;
               Enemy.manage.update();
               Allied.manage.update();
               Commander.manage.update();
               PlanControl.manage.update();
               Bullet.manage.update();
               Smog.manage.update();
               ControlLevel.updateEvent();
               $EffectChuck.update();
               $EffectShake.update();
               BornControl.manage.update();
               Props.manage.update();
               ControlTime.manage.update();
               ViewCD.manage.update();
               Skill.manage.update();
               Goods.manage.update();
               Gold.manage.update();
               JLaser.manage.update();
               updateWinterLogic();
               _loc4_--;
            }
            isRenderTick = true;
            if(_winterActive)
            {
               updateSnow(speedMultiplier > 1 ? speedMultiplier : 1);
            }
            UI.manage.update();
            if(++_depthmanager % 6 == 0)
            {
               ControlStaticFunction.depthManager(Data.cont_object);
            }
         }
         else if(Data.pause != Data.pause_memory)
         {
            _loc2_ = ControlStaticFunction.getEnemy([Enemy,Allied,Goods,Bullet]);
            if(!Data.pause_memory)
            {
               for each(_loc3_ in _loc2_)
               {
                  _loc3_.stopAction();
               }
               $EffectByPlayOver.stop();
            }
            else
            {
               for each(_loc3_ in _loc2_)
               {
                  _loc3_.playAction();
               }
               $EffectByPlayOver.play();
            }
            Data.pause_memory = Data.pause;
         }
      }
      
      private static function moveCameraEvent() : void
      {
         Data.cont_move.x = -CameraBy2D.X + Map2$5D.Width / 2;
         Data.cont_move.y = -CameraBy2D.Y + Map2$5D.Height / 2;
         if(Data.keycontrol.key_A_pressed)
         {
            CameraBy2D.movePostXY(CameraBy2D.X - Config.CAMER_SPEED,NaN);
         }
         else if(Data.keycontrol.key_D_pressed)
         {
            CameraBy2D.movePostXY(CameraBy2D.X + Config.CAMER_SPEED,NaN);
         }
         else if(!CameraBy2D.isInScreen(Data.cont_move.mouseX,Data.cont_move.mouseY,0.8,2))
         {
            CameraBy2D.movePostXY(CameraBy2D.X + Config.CAMER_SPEED * NumberObject.sign(Data.cont_move.mouseX - CameraBy2D.X),NaN);
         }
      }

   
      private static const SUPER_CHARGE_SECONDS:Number = 3.5;
   
      private static const SNOW_FLAKES:int = 70;
   
      private static const SNOW_ALPHA:Number = 0.55;
   
      private static const FIELD_HEIGHT:Number = 470;
   
      private static var _winterActive:Boolean;
   
      private static var _winterMapLoader:Loader;
   
      private static var _winterMapLoading:Boolean;
   
      private static var _snow:Shape;
   
      private static var _flakes:Array;
   
      private static var _charged:Array = [];
   
      private static var _foreOverlayLoader:Loader;
   
   
      public static function startWinter() : void
      {
         if(!Level.isWinter())
         {
            loadForeOverlay("sprites/level_b1_left_fore.png?v=3");
            if(Level.isTestV())
            {
               loadMapOverlay("sprites/level_b1_testv.jpg?v=3");
            }
            return;
         }
         _winterActive = true;
         Allied.superChargeFrames = 0;
         loadMapOverlay(WINTER_MAP_URL);
         loadForeOverlay("level9/winter_fore.png?v=3");
         createSnow();
         frostBases();
      }
   
      public static function stopWinter() : void
      {
         UI_INFO.cancelAssassinTargeting();
         Allied.superChargeFrames = 0;
         _charged = [];
         if(null != _foreOverlayLoader)
         {
            if(null != _foreOverlayLoader.parent)
            {
               _foreOverlayLoader.parent.removeChild(_foreOverlayLoader);
            }
            _foreOverlayLoader.unload();
            _foreOverlayLoader = null;
         }
         if(null != Map2$5D.getFore())
         {
            Map2$5D.getFore().visible = true;
         }
         if(null != _winterMapLoader)
         {
            _winterMapLoader.contentLoaderInfo.removeEventListener(Event.COMPLETE,winterMapLoaded);
            _winterMapLoader.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,winterMapFailed);
            if(_winterMapLoading)
            {
               _winterMapLoader.close();
            }
            if(null != _winterMapLoader.parent)
            {
               _winterMapLoader.parent.removeChild(_winterMapLoader);
            }
            _winterMapLoader.unload();
            _winterMapLoader = null;
         }
         _snow = null;
         _flakes = null;
         _winterActive = false;
      }
   
      public static function updateWinter() : void
      {
         updateWinterLogic();
         if(_winterActive)
         {
            updateSnow(1);
         }
      }

      private static function updateWinterLogic() : void
      {
         if(Allied.superChargeFrames > 0 && --Allied.superChargeFrames == 0)
         {
            endSuperCharge();
         }
         if(isRenderTick)
         {
            UI_INFO.updateAssassinTargeting();
            UI_INFO.updateFortressTargeting();
         }
      }
   
      public static function superCharge() : void
      {
         var _loc1_:Allied = null;
         var _loc2_:Boolean = Allied.superChargeFrames > 0;
         Allied.superChargeFrames = Math.round(SUPER_CHARGE_SECONDS * Config.frameRate);
         for each(_loc1_ in Allied.manage.item)
         {
            if(_charged.indexOf(_loc1_) == -1 && !_loc1_.isDead() && _loc1_.getName().indexOf("Enemy_") == 0)
            {
               _loc1_._isSuperCharged = true;
               _charged.push(_loc1_);
            }
         }
         if(!_loc2_ && null != Data.cont_ui)
         {
            hudFlash("SUPER CHARGE!  x2 ATTACK SPEED",6750207);
         }
      }
   
      private static function endSuperCharge() : void
      {
         var unit:Allied = null;
         for each(unit in _charged)
         {
            unit._isSuperCharged = false;
         }
         _charged = [];
      }
   
      private static function loadForeOverlay(param1:String) : void
      {
         var ldr:Loader = new Loader();
         _foreOverlayLoader = ldr;
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(_foreOverlayLoader == ldr && null != Data.cont_fore1)
            {
               Data.cont_fore1.addChild(ldr);
            }
         });
         ldr.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
         {
         });
         ldr.load(new URLRequest(param1));
      }
   
      private static function loadMapOverlay(param1:String) : void
      {
         _winterMapLoader = new Loader();
         _winterMapLoader.contentLoaderInfo.addEventListener(Event.COMPLETE,winterMapLoaded);
         _winterMapLoader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,winterMapFailed);
         _winterMapLoading = true;
         _winterMapLoader.load(new URLRequest(param1));
      }
   
      private static function winterMapLoaded(param1:Event) : void
      {
         _winterMapLoading = false;
         if((!_winterActive && !Level.isTestV()) || null == Data.cont_back1)
         {
            return;
         }
         Data.cont_back1.addChildAt(_winterMapLoader,Math.min(1,Data.cont_back1.numChildren));
         if(_winterActive && null != Map2$5D.getFore())
         {
            Map2$5D.getFore().visible = false;
         }
      }
   
      private static function winterMapFailed(param1:IOErrorEvent) : void
      {
         _winterMapLoading = false;
         if(null != Data.cont_back1 && Data.cont_back1.numChildren > 0)
         {
            winterFrost(Data.cont_back1.getChildAt(0));
         }
      }
   
      private static function createSnow() : void
      {
         var _loc1_:int = 0;
         _snow = new Shape();
         _snow.alpha = SNOW_ALPHA;
         _flakes = [];
         while(_loc1_ < SNOW_FLAKES)
         {
            _flakes.push([Math.random() * 760,Math.random() * FIELD_HEIGHT,Math.random() * 0.6 + 0.35,Math.random() * 1.2 + 0.6,Math.random() * Math.PI * 2]);
            _loc1_++;
         }
         (null != Data.cont_fore2 ? Data.cont_fore2 : Data.cont_back1).addChild(_snow);
      }
   
      private static function updateSnow(step:int = 1) : void
      {
         var flake:Array = null;
         var sz:Number = NaN;
         if(null == _snow)
         {
            return;
         }
         _snow.graphics.clear();
         _snow.graphics.beginFill(16777215);
         for each(flake in _flakes)
         {
            flake[1] += flake[2] * step;
            flake[4] += 0.03 * step;
            flake[0] += (Math.sin(flake[4]) * 0.35 - 0.15) * step;
            if(flake[1] > FIELD_HEIGHT)
            {
               flake[1] = -4;
               flake[0] = Math.random() * 760;
            }
            if(flake[0] < -4)
            {
               flake[0] += 768;
            }
            sz = flake[3] * 1.7;
            _snow.graphics.drawRect(flake[0],flake[1],sz,sz);
         }
         _snow.graphics.endFill();
      }
   
      private static function frostBases() : void
      {
         var _loc1_:Allied = null;
         var _loc2_:Enemy = null;
         for each(_loc1_ in Allied.manage.item)
         {
            if(_loc1_.getName() == "Build_1")
            {
               winterFrost(_loc1_);
            }
         }
         for each(_loc2_ in Enemy.manage.item)
         {
            if(_loc2_ is EBuild)
            {
               winterFrost(_loc2_);
            }
         }
      }
   
      public static const WINTER_MAP_URL:String = "level9/winter_map.jpg?v=3";
   
      private static const FROST:Array = [0.55,0.25,0.08,0,8,0.18,0.62,0.1,0,16,0.2,0.3,0.75,0,40,0,0,0,1,0];
   
      private static const BOMBER:Array = [1,0.35,0.1,0,35,0.25,0.45,0.05,0,0,0.05,0.05,0.25,0,0,0,0,0,1,0];
   
      private static const CHARGER:Array = [0.25,0.1,0.05,0,0,0.1,0.8,0.25,0,35,0.1,0.35,1,0,70,0,0,0,1,0];
   
      private static const ASSASSIN:Array = [0.5,0.1,0.25,0,15,0.05,0.2,0.05,0,0,0.3,0.1,0.75,0,35,0,0,0,1,0];
   
      private static const FORTRESS:Array = [0.3,0.5,0.12,0,10,0.3,0.52,0.12,0,18,0.32,0.56,0.16,0,38,0,0,0,1,0];
   
   
      private static function snowCap() : DropShadowFilter
      {
         return new DropShadowFilter(3,90,16777215,0.85,1,3,2,1,true);
      }
   
      public static function winterFrost(param1:DisplayObject) : void
      {
         param1.filters = [new ColorMatrixFilter(FROST),snowCap()];
      }
   
      public static function unitTint(param1:String) : ColorMatrixFilter
      {
         switch(param1)
         {
            case "Enemy_10":
               return new ColorMatrixFilter(BOMBER);
            case "Enemy_11":
               return new ColorMatrixFilter(CHARGER);
            case "Enemy_12":
               return new ColorMatrixFilter(ASSASSIN);
            default:
               return new ColorMatrixFilter(FORTRESS);
         }
      }
   
      public static function chargeGlow() : GlowFilter
      {
         return new GlowFilter(6750207,0.9,8,8,3,1);
      }
   
   
      public static function hudLabel(param1:String, param2:uint, param3:int = 11, param4:Boolean = true) : TextField
      {
         var _loc5_:TextField = new TextField();
         _loc5_.defaultTextFormat = new TextFormat("Arial",param3,param2,param4,null,null,null,null,TextFormatAlign.CENTER);
         _loc5_.autoSize = TextFieldAutoSize.LEFT;
         _loc5_.selectable = false;
         _loc5_.mouseEnabled = false;
         _loc5_.text = param1;
         _loc5_.filters = [new GlowFilter(0,1,3,3,4,1)];
         return _loc5_;
      }
   
      public static function hudFlash(param1:String, param2:uint) : void
      {
         if(null == Data.cont_ui)
         {
            return;
         }
         var _loc3_:TextField = hudLabel(param1,param2,16);
         _loc3_.x = 380 - _loc3_.width / 2;
         _loc3_.y = 70;
         Data.cont_ui.addChild(_loc3_);
         TweenLite.to(_loc3_,1.6,{
            "y":40,
            "alpha":0,
            "delay":0.6,
            "onComplete":removeHudText,
            "onCompleteParams":[_loc3_]
         });
      }
   
      private static function removeHudText(param1:TextField) : void
      {
         if(null != param1.parent)
         {
            param1.parent.removeChild(param1);
         }
      }
   }
}
