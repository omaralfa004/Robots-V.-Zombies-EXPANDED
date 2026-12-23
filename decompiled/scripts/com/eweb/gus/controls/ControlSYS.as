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
   import flash.display.Sprite;
   import flash.events.Event;
   import universals.gus.ControlTime;
   import universals.gus.NumberObject;
   import universals.gus.SwfLoader;
   import universals.gus.ViewCD;
   
   public class ControlSYS
   {
      
      private static var _depthmanager:Number = 0;
       
      
      public function ControlSYS()
      {
         super();
      }
      
      public static function gameStart() : void
      {
         dataInit();
         Data.dataToShade(true);
         ControlLevel.setGameData(Data.gameDifficulty);
         createCont();
         createMap();
         createUI();
         createHero();
         createBackMusic();
         Data.keycontrol = new Control();
         Config.stage.addEventListener(Event.ENTER_FRAME,enter_frameHD);
         new JShowLevelEffect();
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
         Config.stage.removeEventListener(Event.ENTER_FRAME,enter_frameHD);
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
            UI.manage.update();
            JLaser.manage.update();
            if(++_depthmanager % 3 == 0)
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
   }
}
