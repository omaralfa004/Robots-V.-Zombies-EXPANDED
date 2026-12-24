package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.controls.ControlLevel;
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.controls.CountTime;
   import com.eweb.gus.controls.Create;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.JLineupDatas;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.supers.Gold;
   import com.eweb.gus.supers.Goods;
   import com.eweb.gus.supers.moves.Criter;
   import com.eweb.gus.supers.moves.criters.ais.Allied;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.supers.moves.criters.ais.allied.ABuildGun;
   import com.eweb.gus.uis.JAtomBombEffect;
   import com.eweb.gus.uis.JGameInfo;
   import com.eweb.gus.uis.UI;
   import fl.motion.easing.Back;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import com.eweb.gus.supers.moves.criters.ais.enemys.EBuild;
   import flash.ui.Keyboard;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.filters.GlowFilter;
   import flash.display.Shape;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import gs.TweenMax;
   import universals.gus.ControlTime;
   import universals.gus.NumberObject;
   import universals.gus.SwfLoader;
   import universals.gus.ViewCD;
   
   public class UI_INFO extends UI
   {
      
      public static var value:UI_INFO;
       
      
      public var onCBulid:Array;
      
      private var _colorDatas:Object;
      
      private var _flashArr:Array;
      
      private var _allColor:ColorTransform;
      
      private var money:Number = 0;
      
      private var _createYzdEff:Boolean;
      
      private var _lansquenetCount:int;
      
      private var _lansquenetOff:Boolean = true;
      
      private var _lansquenetIce:int = 0;
      
      private var _jcount_1:int = 0;
      
      private var _jcount_2:int = 0;
      
      private var _jcount_3:int = 0;
      
      private var _jcount_4:int = 0;
      
      private var _jcount_5:int = 0;
      
      private var _jcount_6:int = 0;
      
      private var _jcount_7:int = 0;
      
      private var _jcount_8:int = 0;
      
      private var _jcount_9:int = 0;
      
      private const _GOLD_XY:Array = [[424,462],[340,424],[380,235],[414,180]];
      
      private var _goldArr:Array;
      
      private const _TITLE_ITEM:Array = ["select_1","select_2","select_3","select_4","select_5","select_6","select_7","select_8","select_9","item_1","item_2","item_3","skill_1","skill_2","skill_3","skill_4","olck_1","olck_2","olck_3","olck_7","buy_0","buy_1","buy_2","buy_3","buy_4","buy_5","mine_1","mine_2","mine_3","mine_4","select_10","select_11","select_12","select_13","select_14","select_15","skill_5","buy_6"];
      
      public var _infos:JGameInfo;
      
      private var _hoveredMineGoods:Goods;
      
      private var _onComplet:Function;
      
      private var _count:int;
      
      private var _effe:MovieClip;
      
      private var _jiaxieeff:MovieClip;
      
      private var _winterHudCreated:Boolean;
      private var _hudIconsApplied:Object = {};
      
      public function UI_INFO(param1:Sprite)
      {
         onCBulid = [];
         _colorDatas = {
            "old":{
               "rm":1,
               "gm":1,
               "bm":1,
               "am":1,
               "ro":0,
               "go":0,
               "bo":0,
               "ao":0
            },
            "white":{
               "rm":1,
               "gm":1,
               "bm":1,
               "am":0.8,
               "ro":60,
               "go":60,
               "bo":60,
               "ao":0
            },
            "white_full":{
               "rm":1,
               "gm":1,
               "bm":1,
               "am":1,
               "ro":255,
               "go":255,
               "bo":255,
               "ao":0
            },
            "red_lillte":{
               "rm":1,
               "gm":1,
               "bm":1,
               "am":0.8,
               "ro":80,
               "go":0,
               "bo":0,
               "ao":0
            },
            "red":{
               "rm":1,
               "gm":1,
               "bm":1,
               "am":1,
               "ro":200,
               "go":0,
               "bo":0,
               "ao":0
            },
            "blue_lillte":{
               "rm":1,
               "gm":1,
               "bm":1,
               "am":0.8,
               "ro":0,
               "go":0,
               "bo":100,
               "ao":0
            },
            "blue":{
               "rm":1,
               "gm":1,
               "bm":1,
               "am":1,
               "ro":0,
               "go":0,
               "bo":255,
               "ao":0
            },
            "yellow":{
               "rm":1,
               "gm":1,
               "bm":1,
               "am":1,
               "ro":255,
               "go":255,
               "bo":-255,
               "ao":0
            }
         };
         _flashArr = [];
         _goldArr = [];
         if(null != value)
         {
            value.deleteMe();
         }
         value = this;
         super(param1);
         addUpdate();
      }
      
      override public function init() : void
      {
         var _loc1_:Number = NaN;
         if(null != _view["quick"])
         {
            _view["quick"].stop();
            _view["quick"].mouseChildren = false;
            _view["quick"].buttonMode = true;
         }
         _loc1_ = 1;
         while(_loc1_ <= 9)
         {
            _view["select_" + _loc1_].enabled = false;
            _view["select_" + _loc1_].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
            (_view["num_" + _loc1_] as TextField).mouseEnabled = false;
            _loc1_++;
         }
         var startMine:String = Level.isWinter() ? "mine_1" : "mine_2";
         _view[startMine].enabled = false;
         _view[startMine].transform.colorTransform = new ColorTransform(0,0,0,0,0,0,0,0);
         _view[startMine].useHandCursor = false;
         _view["buy_0"].enabled = false;
         _view["buy_0"].transform.colorTransform = new ColorTransform(0,0,0,0,0,0,0,0);
         _view["buy_0"].useHandCursor = false;
         if(Level.hasAddedContent())
         {
            createWinterHud();
         }
         updateShowBtn();
         giveGoldEvent();
         var _loc2_:int = 0;
         while(_loc2_ < 4)
         {
            _view["guang_" + _loc2_].visible = false;
            _loc2_++;
         }
         _view["jiaxie"].visible = false;
         _view["jiaxie"].buttonMode = true;
         _loc1_ = 1;
         while(_loc1_ <= 9)
         {
            _view["_JENEMY_" + _loc1_].addEventListener(MouseEvent.CLICK,createLansquenet);
            _loc1_++;
         }
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         rushViewEvent();
         flashEvent();
         updateHudIcons();
      }

      private static const DIM_CT:ColorTransform = new ColorTransform(0.3,0.3,0.3);

      private static const NORMAL_CT:ColorTransform = new ColorTransform();

      private var _allHudIconsDone:Boolean = false;

      private function buildHudButtonState(param1:Rectangle, param2:BitmapData, param3:Rectangle, param4:int, param5:Boolean) : Sprite
      {
         var s:Sprite = new Sprite();
         var compact:Boolean = _winterHudCreated;
         var w:Number = compact ? 26 : Math.max(24,param1.width);
         var h:Number = compact ? 26 : Math.max(24,param1.height);
         var x0:Number = compact ? 0 : param1.x;
         var y0:Number = compact ? 0 : param1.y;
         var bg:uint = compact ? 4204120 : (param5 ? 2958405 : 2564148);
         var border:uint = compact ? 6045824 : (param5 ? 6045824 : 5266810);
         if(param4 == 1)
         {
            bg = compact ? 5386864 : (param5 ? 3812699 : 3419468);
            border = compact ? 8280744 : (param5 ? 9268928 : 8096440);
         }
         else if(param4 == 2)
         {
            bg = compact ? 3152964 : (param5 ? 2103604 : 1841450);
            border = compact ? 4534916 : (param5 ? 4733010 : 4079948);
         }
         if(compact)
         {
            s.graphics.lineStyle(1,border,1);
            s.graphics.beginFill(bg,1);
            s.graphics.drawRoundRect(x0 + 0.5,y0 + 0.5,w - 1,h - 1,3,3);
            s.graphics.endFill();
            s.graphics.lineStyle(1,param4 == 2 ? 1118481 : 16777215,param4 == 1 ? 0.28 : 0.12);
            s.graphics.drawRoundRect(x0 + 1.5,y0 + 1.5,w - 3,h - 3,2,2);
         }
         else
         {
            s.graphics.lineStyle(1.5,border,1);
            s.graphics.beginFill(bg,1);
            s.graphics.drawRoundRect(x0 + 0.75,y0 + 0.75,w - 1.5,h - 1.5,5,5);
            s.graphics.endFill();
            s.graphics.lineStyle(1,param4 == 2 ? 1118481 : 16777215,param4 == 1 ? 0.35 : 0.16);
            s.graphics.drawRoundRect(x0 + 2,y0 + 2,w - 4,h - 4,4,4);
         }
         var inner:Sprite = new Sprite();
         var pad:Number = compact ? 2 : 3;
         var iw:Number = Math.max(16,w - pad * 2);
         var ih:Number = Math.max(16,h - pad * 2);
         inner.x = x0 + pad + (param4 == 2 ? 1 : 0);
         inner.y = y0 + pad + (param4 == 2 ? 1 : 0);
         inner.scrollRect = new Rectangle(0,0,iw,ih);
         var bm:Bitmap = new Bitmap(param2);
         bm.smoothing = true;
         var sc:Number = Math.min((iw - 2) / param3.width,(ih - 2) / param3.height);
         bm.scaleX = bm.scaleY = sc;
         bm.x = (iw - param3.width * sc) * 0.5 - param3.x * sc;
         bm.y = (ih - param3.height * sc) * 0.5 - param3.y * sc;
         inner.addChild(bm);
         s.addChild(inner);
         return s;
      }

      private function updateHudIcons() : void
      {
         if(_allHudIconsDone || null == _view)
         {
            return;
         }
         var troops:Array = [1,2,3,4,5,6,7,8,10,11,12,13,14,15];
         var idx:int = 0;
         var key:String = null;
         var btn:DisplayObject = null;
         var sb:SimpleButton = null;
         var bd:BitmapData = null;
         var br:Rectangle = null;
         var tb:Rectangle = null;
         var pending:Boolean = false;
         for each(idx in troops)
         {
            key = "select_" + idx;
            if(_hudIconsApplied[key] || null == _view[key])
            {
               continue;
            }
            bd = Criter.getFrameBitmap("Enemy_" + idx,"stand",1);
            if(null == bd)
            {
               pending = true;
               continue;
            }
            _hudIconsApplied[key] = true;
            btn = _view[key] as DisplayObject;
            tb = bd.getColorBoundsRect(4278190080,0,false);
            if(tb.width < 1 || tb.height < 1)
            {
               tb = new Rectangle(0,0,bd.width,bd.height);
            }
            if(btn is SimpleButton)
            {
               sb = btn as SimpleButton;
               br = _winterHudCreated ? new Rectangle(0,0,26,26) : (sb.upState != null ? sb.upState.getBounds(sb) : new Rectangle(0,0,44,44));
               sb.upState = buildHudButtonState(br,bd,tb,0,idx >= 10);
               sb.overState = buildHudButtonState(br,bd,tb,1,idx >= 10);
               sb.downState = buildHudButtonState(br,bd,tb,2,idx >= 10);
               sb.hitTestState = sb.upState;
            }
            else if(btn is Sprite)
            {
               var sp:Sprite = btn as Sprite;
               br = _winterHudCreated ? new Rectangle(0,0,26,26) : sp.getBounds(sp);
               while(sp.numChildren > 0)
               {
                  sp.removeChildAt(0);
               }
               sp.graphics.clear();
               sp.addChild(buildHudButtonState(br,bd,tb,0,idx >= 10));
            }
            if(null != _view["num_" + idx] && _view["num_" + idx].parent == _view)
            {
               var keepTopIdx:int = _view.numChildren - 1;
               if(_winterHudCreated && null != _view["olck_1"] && _view["olck_1"].parent == _view)
               {
                  keepTopIdx = Math.min(keepTopIdx,_view.getChildIndex(_view["olck_1"]));
               }
               _view.setChildIndex(_view["num_" + idx],keepTopIdx);
            }
         }
         if(!pending)
         {
            _allHudIconsDone = true;
         }
      }
      
      public function addMoneyFlash() : void
      {
         _flashArr.push([_view["num_money"],10,2,"yellow"]);
      }
      
      private function flashEvent() : void
      {
         var _loc2_:Array = null;
         if(!_flashArr.length)
         {
            return;
         }
         _allColor = new ColorTransform();
         var _loc1_:int = int(_flashArr.length - 1);
         while(_loc1_ >= 0)
         {
            _loc2_ = _flashArr[_loc1_];
            if(_loc2_[1] == 0)
            {
               _flashArr.splice(_flashArr.indexOf(_loc2_),1);
               return;
            }
            --_loc2_[1];
            if(_loc2_[1] % (_loc2_[2] * 2) <= _loc2_[2] - 1)
            {
               checkColor("old");
            }
            else
            {
               checkColor(_loc2_[3]);
            }
            if(_loc2_[0] is SimpleButton && _loc2_[0].enabled || _loc2_[0] is Gold)
            {
               _loc2_[0].transform.colorTransform = _allColor;
            }
            _loc1_--;
         }
      }
      
      private function checkColor(param1:String) : void
      {
         _allColor.redMultiplier = _colorDatas[param1].rm;
         _allColor.greenMultiplier = _colorDatas[param1].gm;
         _allColor.blueMultiplier = _colorDatas[param1].bm;
         _allColor.alphaMultiplier = _colorDatas[param1].am;
         _allColor.redOffset = _colorDatas[param1].ro;
         _allColor.greenOffset = _colorDatas[param1].go;
         _allColor.blueOffset = _colorDatas[param1].bo;
         _allColor.alphaOffset = _colorDatas[param1].ao;
      }
      
      private function rushViewEvent() : void
      {
         var _loc3_:Boolean = false;
         var _loc1_:Number = Data.gameInfo.money.getValue();
         if(money != _loc1_)
         {
            money += NumberObject.sign(_loc1_ - money) * 30;
            money = Math.min(money,_loc1_);
         }
         if(null != _view["num_m"])
         {
            NumberObject.numberToView(Data.gameInfo.gameTime.getMinute(),2,_view["num_m"]);
         }
         if(null != _view["num_s"])
         {
            NumberObject.numberToView(Data.gameInfo.gameTime.getSecond(),2,_view["num_s"]);
         }
         if(_view["outputTest"])
         {
            _view["outputTest"].text = Data.gameInfo.gameTime.getAllTimeMM().toString();
         }
         if(null != _view["num_money"])
         {
            NumberObject.numberToView(money,5,_view["num_money"]);
         }
         if(null != _view["num_p"])
         {
            NumberObject.numberToView(Data.gameInfo.people.getValue(),2,_view["num_p"]);
         }
         if(null != _view["num_p_total"])
         {
            NumberObject.numberToView(Data.gameInfo.people.getMax(),2,_view["num_p_total"]);
         }
         if(null != _view["num_xp"])
         {
            NumberObject.numberToView(Data.gameInfo.xp.getValue(),5,_view["num_xp"]);
         }
         var _loc2_:Number = 1;
         while(_loc2_ <= 4)
         {
            _loc3_ = ControlLevel.isCanUSE(_loc2_) && isSkillAssetsFinished(_loc2_);
            if(_loc2_ == 1)
            {
               _loc3_ &&= ABuildGun.length < 1;
            }
            if(_view["skill_" + _loc2_].enabled != _loc3_)
            {
               _view["skill_" + _loc2_].enabled = _loc3_;
               _view["skill_" + _loc2_].transform.colorTransform = _loc3_ ? NORMAL_CT : DIM_CT;
            }
            _loc2_++;
         }
         if(_winterHudCreated && _view["skill_" + Level.MINE_SURGE_SKILL] != null)
         {
            _loc3_ = Goods.museumBuilt && ControlLevel.isCanUSE(Level.MINE_SURGE_SKILL);
            if(_view["skill_" + Level.MINE_SURGE_SKILL].enabled != _loc3_)
            {
               _view["skill_" + Level.MINE_SURGE_SKILL].enabled = _loc3_;
               _view["skill_" + Level.MINE_SURGE_SKILL].transform.colorTransform = _loc3_ ? NORMAL_CT : DIM_CT;
            }
         }
         _loc2_ = 1;
         var _loc4_:Number = Data.gameInfo.xp.getValue();
         while(_loc2_ <= 9)
         {
            var canLineup:Boolean = false;
            if(Enemy.isBoss || !isLineupAssetsFinished(_loc2_))
            {
               canLineup = false;
            }
            else if(_loc4_ < JLineupDatas._money["_JENEMY_" + _loc2_] || this["_jcount_" + _loc2_] != 0)
            {
               canLineup = false;
               if(this["_jcount_" + _loc2_] != 0)
               {
                  this["_jcount_" + _loc2_] = this["_jcount_" + _loc2_] - 1;
               }
            }
            else
            {
               canLineup = true;
            }
            if(_view["_JENEMY_" + _loc2_].enabled != canLineup)
            {
               _view["_JENEMY_" + _loc2_].enabled = canLineup;
               _view["_JENEMY_" + _loc2_].transform.colorTransform = canLineup ? NORMAL_CT : DIM_CT;
            }
            _loc2_++;
         }
         if(_infos)
         {
            _infos.nextFrame();
         }
         if(Data.level == 8)
         {
            if(Data.gameInfo.xp.getValue() > 10000 && !_createYzdEff)
            {
               new JAtomBombEffect();
               _createYzdEff = true;
            }
         }
      }
      
      private function lansquenet() : void
      {
         var _loc1_:MovieClip = null;
         var _loc3_:MovieClip = null;
         if(!_lansquenetOff)
         {
            return;
         }
         ++_lansquenetCount;
         if(_lansquenetCount / 24 % 10 == 0)
         {
            if(_lansquenetIce >= JLineupDatas["_JLEVEL_" + Data.level].length)
            {
               _lansquenetIce = 0;
            }
            _loc3_ = new (SwfLoader.getViewObjectByName("雇佣军"))();
            _loc3_.name = "_JENEMY_" + JLineupDatas["_JLEVEL_" + Data.level][_lansquenetIce];
            _loc3_.gotoAndStop(JLineupDatas.lineupType["_JENEMY_" + (_lansquenetIce + 1)]);
            _loc3_.mouseChildren = false;
            _loc3_.buttonMode = true;
            _loc3_.addEventListener(MouseEvent.CLICK,createLansquenet);
            _view["indos"]["ctn"].addChild(_loc3_);
            ++_lansquenetIce;
         }
         var _loc2_:int = _view["indos"]["ctn"].numChildren - 1;
         while(_loc2_ >= 0)
         {
            _loc1_ = _view["indos"]["ctn"].getChildAt(_loc2_) as MovieClip;
            if(_loc1_ != null)
            {
               _loc1_.x += 0.5;
               if(_loc1_.x > 330)
               {
                  _loc1_.parent.removeChild(_loc1_);
                  _loc1_.removeEventListener(MouseEvent.CLICK,createLansquenet);
               }
            }
            _loc2_--;
         }
      }
      
      private function createLansquenet(param1:MouseEvent) : void
      {
         var _loc2_:int = int(String(param1.target.name).substr(String(param1.target.name).lastIndexOf("_") + 1));
         if(!isLineupAssetsFinished(_loc2_))
         {
            return;
         }
         if(JLineupDatas._checkMoney(param1.target.name) > Data.gameInfo.xp.getValue())
         {
            return;
         }
         if(this["_jcount_" + _loc2_] != 0)
         {
            return;
         }
         Data.gameInfo.xp.add(JLineupDatas._checkMoney(param1.target.name) * -1);
         ControlLevel.armySOS(_loc2_);
         this["_jcount_" + _loc2_] = 24 * 60;
         addCDView(param1.target.name,24 * 60);
      }

      private function isTroopAssetsFinished(param1:Number) : Boolean
      {
         return Criter.hasUnit(Level.getEnemyName(param1));
      }

      private function isBundleAssetsFinished(param1:Array) : Boolean
      {
         var _loc2_:Number = NaN;
         for each(_loc2_ in param1)
         {
            if(!isTroopAssetsFinished(_loc2_))
            {
               return false;
            }
         }
         return true;
      }

      private function isLineupAssetsFinished(param1:int) : Boolean
      {
         var _loc3_:Array = null;
         var _loc2_:Array = JLineupDatas["_JENEMY_" + param1] as Array;
         if(_loc2_ == null)
         {
            return false;
         }
         for each(_loc3_ in _loc2_)
         {
            if(!Criter.hasUnit(String(_loc3_[0])))
            {
               return false;
            }
         }
         return true;
      }

      private function isSkillAssetsFinished(param1:int) : Boolean
      {
         return true;
      }
      
      public function setHP(param1:String, param2:Number) : void
      {
         if(null != _view[param1] && null != _view[param1]["msk"])
         {
            if(param2 != _view[param1]["msk"].scaleX)
            {
               _view[param1]["msk"].scaleX = param2;
            }
         }
      }
      
      public function updateShowBtn() : void
      {
         var temp_money:Number;
         var value:Boolean = false;
         var index:Number = 1;
         var troops:Array = [1,2,3,4,5,6,7,8];
         if(_winterHudCreated)
         {
            troops = troops.concat(WINTER_TROOPS);
         }
         for each(index in troops)
         {
            value = ControlLevel.isCanCreate(index) && isTroopAssetsFinished(index);
            if(!value)
            {
               _view["select_" + index].enabled = false;
               _view["select_" + index].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
            }
            else
            {
               _view["select_" + index].enabled = true;
               _view["select_" + index].transform.colorTransform = new ColorTransform();
            }
         }
         temp_money = Data.gameInfo.money.getValue();
         if(_winterHudCreated && _view["buy_" + Level.EXPERIMENTAL_FACTORY] != null)
         {
            updateWinterSiteBtn("buy_" + Level.EXPERIMENTAL_FACTORY,Level.getBuildInfo(Level.EXPERIMENTAL_FACTORY)[0] <= temp_money);
         }
         index = 1;
         while(index <= 5)
         {
            if(_view["buy_" + index].useHandCursor != false)
            {
               if(Level.getBuildInfo(index)[0] > temp_money)
               {
                  _view["buy_" + index].enabled = false;
                  _view["buy_" + index].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
               }
               else
               {
                  _view["buy_" + index].enabled = true;
                  _flashArr.push([_view["buy_" + index],10,5,"white"]);
               }
            }
            if(index < 5)
            {
               var builtMine:Goods = getMineGoods(index);
               if(null != builtMine)
               {
                  var upgradable:Boolean = builtMine.canUpgradeTurbo();
                  _view["mine_" + index].enabled = upgradable;
                  _view["mine_" + index].useHandCursor = upgradable;
                  _view["mine_" + index].transform.colorTransform = new ColorTransform(0,0,0,0,0,0,0,0);
                  builtMine.useHandCursor = upgradable;
               }
               else if(_view["mine_" + index].useHandCursor != false)
               {
                  if(Level.getMineCost(index) > temp_money)
                  {
                     _view["mine_" + index].enabled = false;
                     _view["mine_" + index].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
                  }
                  else
                  {
                     _view["mine_" + index].enabled = true;
                     if(_goldArr.length >= 4)
                     {
                        new CountTime(Math.random() * 500,function():*
                        {
                           _flashArr.push([_goldArr[0],10,5,"white"]);
                        });
                        new CountTime(Math.random() * 500,function():*
                        {
                           _flashArr.push([_goldArr[1],10,5,"white"]);
                        });
                        new CountTime(Math.random() * 500,function():*
                        {
                           _flashArr.push([_goldArr[2],10,5,"white"]);
                        });
                        new CountTime(Math.random() * 500,function():*
                        {
                           _flashArr.push([_goldArr[3],10,5,"white"]);
                        });
                     }
                  }
               }
            }
            index++;
         }
         if(isBundleAssetsFinished([8,1,2]) && onCBulid.indexOf(8) != -1 && onCBulid.indexOf(1) != -1 && onCBulid.indexOf(2) != -1 && Level.getEnemyMoney(8) + Level.getEnemyMoney(1) + Level.getEnemyMoney(2) <= Data.gameInfo.money.getValue() && Data.gameInfo.people.getUnuse() >= Level.getEnemyPeople(8) + Level.getEnemyPeople(1) + Level.getEnemyPeople(2))
         {
            _view["item_1"].enabled = true;
            _view["item_1"].transform.colorTransform = new ColorTransform();
         }
         else
         {
            _view["item_1"].enabled = false;
            _view["item_1"].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
         }
         if(isBundleAssetsFinished([3,5,7]) && onCBulid.indexOf(3) != -1 && onCBulid.indexOf(5) != -1 && onCBulid.indexOf(7) != -1 && Level.getEnemyMoney(3) + Level.getEnemyMoney(5) + Level.getEnemyMoney(7) <= Data.gameInfo.money.getValue() && Data.gameInfo.people.getUnuse() >= Level.getEnemyPeople(3) + Level.getEnemyPeople(5) + Level.getEnemyPeople(7))
         {
            _view["item_2"].enabled = true;
            _view["item_2"].transform.colorTransform = new ColorTransform();
         }
         else
         {
            _view["item_2"].enabled = false;
            _view["item_2"].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
         }
         if(isBundleAssetsFinished([4,6]) && onCBulid.indexOf(4) != -1 && onCBulid.indexOf(6) != -1 && Level.getEnemyMoney(4) + Level.getEnemyMoney(6) <= Data.gameInfo.money.getValue() && Data.gameInfo.people.getUnuse() >= Level.getEnemyPeople(4) + Level.getEnemyPeople(6))
         {
            _view["item_3"].enabled = true;
            _view["item_3"].transform.colorTransform = new ColorTransform();
         }
         else
         {
            _view["item_3"].enabled = false;
            _view["item_3"].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
         }
      }
      
      public function updateSelectBtn() : void
      {
         updateShowBtn();
      }
      
      private function updateWinterSiteBtn(param1:String, param2:Boolean) : void
      {
         if(_view[param1].useHandCursor == false)
         {
            return;
         }
         var wasEnabled:Boolean = Boolean(_view[param1].enabled);
         _view[param1].enabled = param2;
         if(param1 == "buy_" + Level.EXPERIMENTAL_FACTORY)
         {
            _view[param1].transform.colorTransform = param2 ? new ColorTransform() : new ColorTransform(0.35,0.35,0.35);
            if(!param2 && null != _view[param1]["setFactoryHover"])
            {
               _view[param1].setFactoryHover(false);
            }
            if(param2 && !wasEnabled)
            {
               _flashArr.push([_view[param1],10,5,"white"]);
            }
         }
         else
         {
            _view[param1].transform.colorTransform = param2 ? new ColorTransform() : new ColorTransform(0.45,0.45,0.45);
         }
      }
      
      private function removeWinterSiteBtn(param1:String) : void
      {
         _view[param1].enabled = false;
         _view[param1].useHandCursor = false;
         _view[param1].visible = false;
      }
      
      public function setHPHide(param1:Boolean = false) : void
      {
         if(null != _view["hp1"])
         {
            _view["hp1"].visible = param1;
         }
         if(null != _view["hp2"])
         {
            _view["hp2"].visible = param1;
         }
      }
      
      private function giveGoldEvent() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = Level.isWinter() ? winterGoldXY() : _GOLD_XY;
         while(_loc1_ < _loc2_.length)
         {
            if(!(Level.isWinter() && _loc1_ == 0))
            {
               _goldArr.push(Create.CGoods(["Gold_1","Gold",_loc2_[_loc1_][0],_loc2_[_loc1_][1] - 2,0,1]));
            }
            _loc1_++;
         }
      }
      
      override protected function mouse_overHD(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(_TITLE_ITEM.indexOf(param1.target.name) != -1)
         {
            _hoveredMineGoods = null;
            _loc2_ = String(param1.target.name);
            _loc2_ = _loc2_.replace("select","enemy");
            setInfo(_loc2_,new Point(param1.target.x + param1.target.width / 2,param1.target.y));
            _lansquenetOff = true;
            setShowShow(param1.target.name,true);
         }
         else if(param1.target.name.search("_JENEMY_") != -1)
         {
            setInfo(param1.target.name,new Point(_view["indos"].x + param1.target.x + param1.target.width / 2,_view["indos"].y + param1.target.y));
            _lansquenetOff = false;
            setShowShow(param1.target.name,false);
         }
         else
         {
            setInfo(null);
            _lansquenetOff = true;
            setShowShow(param1.target.name,false);
         }
      }
      
      override protected function mouse_outHD(param1:MouseEvent) : void
      {
         setInfo(null);
         _lansquenetOff = true;
         setShowShow("aaaaaaaaa",false);
      }
      
      private function setShowShow(param1:String, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = int(param1.substr(4));
         if(!param2 || param1.search("buy") == -1 || _loc3_ > 3)
         {
            _loc4_ = 0;
            while(_loc4_ < 4)
            {
               _view["guang_" + _loc4_].visible = false;
               _loc4_++;
            }
            return;
         }
         _view["guang_" + _loc3_].visible = true;
      }
      
      private function setInfo(param1:String, param2:Point = null) : void
      {
         if(_infos)
         {
            _infos.deleteMe();
            _infos = null;
         }
         if(param2 != null)
         {
            _infos = new JGameInfo([Language.getTitle(param1),Language.getDoc(param1)],param2);
         }
      }
      
      public function setOlckOff(param1:int) : void
      {
         if(null == _view["olck_" + param1])
         {
            return;
         }
         _view["olck_" + param1].mouseEnabled = false;
         if(_view["olck_" + param1] is Sprite)
         {
            (_view["olck_" + param1] as Sprite).mouseChildren = false;
         }
         TweenMax.to(_view["olck_" + param1],0.25,{
            "bezierThrough":[{
               "x":_view["olck_" + param1].x,
               "y":_view["olck_" + param1].y + 90
            }],
            "alpha":0,
            "ease":Back.easeIn
         });
      }
      
      override protected function lineup(param1:Array) : void
      {
         if(!isLineupAssetsFinished(int(param1[1])))
         {
            return;
         }
         ControlLevel.armySOS(param1[1]);
      }
      
      override protected function select(param1:Array) : void
      {
         if(!isTroopAssetsFinished(Number(param1[1])))
         {
            return;
         }
         if(int(param1[1]) == Level.ASSASSIN_TROOP)
         {
            selectAssassin();
            return;
         }
         if(int(param1[1]) == Level.MOBILE_FORTRESS_TROOP)
         {
            selectFortress();
            return;
         }
         ControlLevel.addAllied(param1[1],addCDView);
      }
      
      private function selectAssassin() : void
      {
         try
         {
            var unitName:String = Level.getEnemyName(Level.ASSASSIN_TROOP);
            if(isFortressTargeting)
            {
               cancelFortressTargeting();
            }
            if(isAssassinTargeting)
            {
               cancelAssassinTargeting();
               return;
            }
            if(!ControlLevel.isCanCreate(Level.ASSASSIN_TROOP))
            {
               ControlSYS.hudFlash("Assassin unavailable (need $250, 1 pop, off CD)",16737843);
               return;
            }
            if(ControlLevel._cdManage != null && ControlLevel._cdManage[unitName] != null && !ControlLevel._cdManage[unitName].isDelete())
            {
               ControlSYS.hudFlash("Assassin is recharging",11167487);
               return;
            }
            beginAssassinTargeting(function():void
            {
               if(!ControlLevel.isCanCreate(Level.ASSASSIN_TROOP))
               {
                  Allied.releasePendingAssassinTargets();
                  return;
               }
               ControlLevel.addAllied(Level.ASSASSIN_TROOP,addCDView);
            });
         }
         catch(e:Error)
         {
            ControlSYS.hudFlash("ASSASSIN ERR: " + e.message,16724787);
         }
      }

      private function selectFortress() : void
      {
         var name:String = Level.getEnemyName(Level.MOBILE_FORTRESS_TROOP);
         if(isFortressTargeting || !ControlLevel.isCanCreate(Level.MOBILE_FORTRESS_TROOP))
         {
            return;
         }
         if(ControlLevel._cdManage != null && ControlLevel._cdManage[name] != null && !ControlLevel._cdManage[name].isDelete())
         {
            ControlSYS.hudFlash("Mobile Fortress is recharging",6737151);
            return;
         }
         beginFortressTargeting(function(targetX:Number):void
         {
            if(!ControlLevel.isCanCreate(Level.MOBILE_FORTRESS_TROOP))
            {
               return;
            }
            Allied.pendingFortressTargetX = targetX;
            ControlLevel.addAllied(Level.MOBILE_FORTRESS_TROOP,addCDView);
         });
      }
      
      public function JNumVSelect(param1:Number) : void
      {
         if(int(_view["num_" + param1].text) - 1 == 0)
         {
            _view["num_" + param1].text = "";
         }
         else
         {
            _view["num_" + param1].text = String(int(_view["num_" + param1].text) - 1);
         }
      }
      
      public function JNumNSelect(param1:Number) : void
      {
         _view["num_" + param1].text = String(int(_view["num_" + param1].text) + 1);
      }
      
      public function JjiaxieShow(param1:Function) : void
      {
         ++_count;
         _view["jiaxie"].visible = true;
         _onComplet = param1;
         _view["jiaxie"].addEventListener(MouseEvent.CLICK,clickJiaxie);
         if(_count == 1)
         {
            _effe = new 指引();
            _view.addChild(_effe);
            _effe.x = 400;
            _effe.y = 285;
            TweenMax.to(_effe,1,{
               "bezier":[{
                  "x":452,
                  "y":158
               },{
                  "x":200,
                  "y":60
               },{
                  "x":68,
                  "y":60
               }],
               "orientToBezier":true,
               "onComplete":jMovehander
            });
         }
         else if(_effe)
         {
            _effe.parent.removeChild(_effe);
            _effe = null;
         }
      }
      
      private function jMovehander() : void
      {
         if(Boolean(_effe) && Boolean(_effe.parent))
         {
            _effe.parent.removeChild(_effe);
         }
         _effe = null;
         _effe = new 提示鼠标();
         _view.addChild(_effe);
         _effe.x = 68;
         _effe.y = 60;
      }
      
      private function clickJiaxie(param1:MouseEvent) : void
      {
         if(Boolean(_effe) && Boolean(_effe.parent))
         {
            _effe.parent.removeChild(_effe);
         }
         _effe = null;
         _view["jiaxie"].removeEventListener(MouseEvent.CLICK,clickJiaxie);
         if(_onComplet != null)
         {
            _onComplet();
            _onComplet = null;
         }
         _view["jiaxie"].visible = false;
         _view["jiaxie"].output.text = String(int(_view["jiaxie"].output.text) - 1);
         if(Boolean(_jiaxieeff) && Boolean(_jiaxieeff.parent))
         {
            _jiaxieeff.parent.removeChild(_jiaxieeff);
         }
         _jiaxieeff = null;
         _jiaxieeff = new 加血特效();
         _view.addChild(_jiaxieeff);
         _jiaxieeff.y = -52;
         _jiaxieeff.addFrameScript(_jiaxieeff.totalFrames - 1,removeEffect);
         if(_effe)
         {
            _effe.parent.removeChild(_effe);
            _effe = null;
         }
      }
      
      private function removeEffect() : void
      {
         if(Boolean(_jiaxieeff) && Boolean(_jiaxieeff.parent))
         {
            _jiaxieeff.parent.removeChild(_jiaxieeff);
         }
         _jiaxieeff = null;
      }
      
      protected function addCDView(param1:String, param2:Number) : ViewCD
      {
         var _loc3_:ViewCD = null;
         var _loc4_:Sprite = null;
         var _loc5_:Rectangle = null;
         var _loc6_:Array = null;
         var _loc7_:ControlTime = null;
         if(null != _view[param1])
         {
            if(param2 > 0)
            {
               if(null == _view[param1 + "cd"])
               {
                  _view[param1 + "cd"] = new Sprite();
                  _view[param1 + "cd"].alpha = 0.5;
                  addChild(_view[param1 + "cd"]);
                  _view[param1 + "cd"].mouseChildren = false;
                  _view[param1 + "cd"].mouseEnabled = false;
                  _view[param1 + "cd"].buttonMode = false;
               }
               _loc4_ = _view[param1 + "cd"];
               _loc3_ = new ViewCD(param2);
               _loc5_ = _view[param1].getRect(_view);
               _loc6_ = [new Point(_loc5_.x + _loc5_.width / 2,_loc5_.y),new Point(_loc5_.x + _loc5_.width,_loc5_.y),new Point(_loc5_.x + _loc5_.width,_loc5_.y + _loc5_.height),new Point(_loc5_.x,_loc5_.y + _loc5_.height),new Point(_loc5_.x,_loc5_.y)];
               _loc3_.setByArray(_loc6_,_loc4_,param1,addCDView);
               if(!(param1 == "skill_1" && ABuildGun.length >= 2))
               {
                  (_loc7_ = new ControlTime(Config.frameRate)).addFunction(param2,setEnable,false,param1,true);
                  _loc7_.addFunction(param2 + 1,_loc7_.deleteMe);
               }
            }
         }
         return _loc3_;
      }
      
      override protected function item(param1:Array) : void
      {
         if(!_view["item_" + param1[1]].enabled)
         {
            return;
         }
         super.item(param1);
         ControlLevel.addAlliedItem(param1[1],addCDView);
      }
      
      override protected function skill(param1:Array) : void
      {
         if(!_view[param1[0] + "_" + param1[1]].enabled || !isSkillAssetsFinished(int(param1[1])))
         {
            return;
         }
         super.skill(param1);
         ControlLevel.addSkill(param1[1],addCDView);
      }
      
      override protected function pause() : void
      {
         pauseAction();
      }
      
      override public function pauseAction(param1:Boolean = false) : void
      {
         super.pauseAction(param1);
         if(Data.pause)
         {
            Config.document.addChild(new UI_PAUSE(new (SwfLoader.getViewObjectByName(Language.language + "_ui_暂停"))(),this));
         }
         else if(UI_PAUSE.value != null)
         {
            UI_PAUSE.value.deleteMe();
         }
      }
      
      override protected function quit() : void
      {
         Config.document.addChild(new UI_HELP(new (SwfLoader.getViewObjectByName(Language.language + "_ui_帮助页面"))()));
      }
      
      override public function sureAction(param1:Boolean) : void
      {
         Data.pause = false;
         if(param1)
         {
            ControlSYS.gameClear();
            Config.document.addChildAt(new UI_START(new (SwfLoader.getViewObjectByName(Language.language + "_ui_开始"))()),0);
            transition();
            deleteMe();
         }
      }
      
      override protected function quick() : void
      {
         var _loc1_:MovieClip = _view["quick"];
         if(null != _loc1_)
         {
            if(_loc1_.currentFrame >= _loc1_.totalFrames)
            {
               _loc1_.gotoAndStop(1);
            }
            else
            {
               _loc1_.nextFrame();
            }
            ControlSYS.speedMultiplier = Math.max(1,Math.min(3,_loc1_.currentFrame));
            Config.stage.frameRate = Config.frameRate;
         }
      }
      
      override protected function buy(param1:Array) : void
      {
         if(_view[param1[0] + "_" + param1[1]].useHandCursor == false)
         {
            return;
         }
         super.buy(param1);
         var _loc2_:Array = Level.getBuildInfo(param1[1]);
         if(_loc2_[0] > Data.gameInfo.money.getValue())
         {
            return;
         }
         if(param1[1] <= 3 || param1[1] == Level.EXPERIMENTAL_FACTORY)
         {
            Create.CGoods(_loc2_[1]);
         }
         else
         {
            Create.CAllied(_loc2_[1]);
         }
         _view[param1[0] + "_" + param1[1]].enabled = false;
         _view[param1[0] + "_" + param1[1]].transform.colorTransform = new ColorTransform(0,0,0,0,0,0,0,0);
         _view[param1[0] + "_" + param1[1]].useHandCursor = false;
         if(param1[1] == Level.EXPERIMENTAL_FACTORY || Level.isWinter())
         {
            removeWinterSiteBtn(param1[0] + "_" + param1[1]);
         }
         Data.gameInfo.money.add(_loc2_[0] * -1);
      }
      
      public function getMineGoods(param1:int) : Goods
      {
         var btn:DisplayObject = null != _view ? _view["mine_" + param1] as DisplayObject : null;
         if(null == btn)
         {
            return null;
         }
         return Goods.findMineAt(btn.x,btn.y);
      }
      
      public function mineIndexFor(param1:Goods) : int
      {
         var i:int = 1;
         while(i <= 4)
         {
            if(getMineGoods(i) == param1)
            {
               return i;
            }
            i++;
         }
         return -1;
      }
      
      public function showMineCardFor(param1:Goods) : void
      {
         var idx:int = mineIndexFor(param1);
         if(idx == -1)
         {
            return;
         }
         _hoveredMineGoods = param1;
         setInfo("mine_" + idx,new Point(param1.x + 12,param1.y));
      }
      
      public function hideMineCardFor(param1:Goods) : void
      {
         if(_hoveredMineGoods == param1)
         {
            _hoveredMineGoods = null;
            setInfo(null);
         }
      }
      
      override protected function mine(param1:Array) : void
      {
         var idx:int = int(param1[1]);
         var existing:Goods = getMineGoods(idx);
         if(null != existing)
         {
            if(existing.upgradeToTurbo() && null != _view[param1[0] + "_" + param1[1]])
            {
               setInfo("mine_" + idx,new Point(_view[param1[0] + "_" + param1[1]].x + _view[param1[0] + "_" + param1[1]].width / 2,_view[param1[0] + "_" + param1[1]].y));
            }
            return;
         }
         if(_view[param1[0] + "_" + param1[1]].useHandCursor == false)
         {
            return;
         }
         super.mine(param1);
         var cost:Number = Level.getMineCost(param1[1]);
         if(cost > Data.gameInfo.money.getValue())
         {
            return;
         }
         var mine:Goods = Create.CGoods(["Goods_6","Goods",_view[param1[0] + "_" + param1[1]].x,_view[param1[0] + "_" + param1[1]].y,0,1]) as Goods;
         mine.setPayoutMul(Level.getMinePayoutMul(param1[1]));
         _view[param1[0] + "_" + param1[1]].enabled = false;
         _view[param1[0] + "_" + param1[1]].transform.colorTransform = new ColorTransform(0,0,0,0,0,0,0,0);
         _view[param1[0] + "_" + param1[1]].useHandCursor = false;
         Data.gameInfo.money.add(cost * -1);
         updateShowBtn();
         setInfo("mine_" + idx,new Point(_view[param1[0] + "_" + param1[1]].x + _view[param1[0] + "_" + param1[1]].width / 2,_view[param1[0] + "_" + param1[1]].y));
      }
      
      override public function deleteMe() : void
      {
         cancelAssassinTargeting();
         cancelFortressTargeting();
         var _loc1_:int = 1;
         while(_loc1_ <= 9)
         {
            if(_view)
            {
               _view["_JENEMY_" + _loc1_].removeEventListener(MouseEvent.CLICK,createLansquenet);
            }
            _loc1_++;
         }
         _goldArr = [];
         super.deleteMe();
         value = null;
      }
      
      public function showEnds(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         switch(param1)
         {
            case "support":
               _loc2_ = 1;
               while(_loc2_ <= 4)
               {
                  _loc3_ = new (SwfLoader.getViewObjectByName("Goods_6"))();
                  _view.addChild(_loc3_);
                  TweenMax.to(_loc3_,0,{"glowFilter":{
                     "color":Level.isWinter() ? 16749622 : 6750207,
                     "alpha":Level.isWinter() ? 0.5 : 1,
                     "blurX":Level.isWinter() ? 8 : 20,
                     "blurY":Level.isWinter() ? 8 : 20,
                     "strength":Level.isWinter() ? 1.5 : 4,
                     "quality":1
                  }});
                  _loc3_.stop();
                  _loc3_.x = _view["mine_" + _loc2_].x;
                  _loc3_.y = _view["mine_" + _loc2_].y;
                  _loc2_++;
               }
         }
      }

   
      private static const TARGET_FIELD_HEIGHT:Number = 470;
   
      private static const PICK_PADDING:Number = 8;
   
      private static const TARGET_TUNNEL_X:Number = 650;
   
      private static var _targetOverlay:Sprite;
   
      private static var _targetCrosshair:Shape;
   
      private static var _targetHint:TextField;
   
      private static var _assassinTargets:Array = [];
   
      private static var _targetConfirm:Function;
      
      private static var _targetCards:Sprite;
      
      private static var _fortressOverlay:Sprite;
      
      private static var _fortressReticle:Sprite;
      
      private static var _fortressConfirm:Function;
      
      private static var _fortressTopDrone:Bitmap;
      
      private static var _fortressBotDrone:Bitmap;
   
   
      private static function get isAssassinTargeting() : Boolean
      {
         return null != _targetOverlay;
      }
   
      private static function beginAssassinTargeting(param1:Function) : void
      {
         if(isAssassinTargeting || null == Data.cont_ui)
         {
            return;
         }
         _targetConfirm = param1;
         _assassinTargets = [];
         _targetOverlay = new Sprite();
         _targetOverlay.graphics.beginFill(0,0.01);
         _targetOverlay.graphics.drawRect(0,0,760,TARGET_FIELD_HEIGHT);
         _targetOverlay.graphics.endFill();
         _targetOverlay.buttonMode = true;
         _targetOverlay.useHandCursor = false;
         _targetCrosshair = new Shape();
         _targetCrosshair.graphics.lineStyle(2,16724787);
         _targetCrosshair.graphics.drawCircle(0,0,11);
         _targetCrosshair.graphics.moveTo(-17,0);
         _targetCrosshair.graphics.lineTo(-5,0);
         _targetCrosshair.graphics.moveTo(5,0);
         _targetCrosshair.graphics.lineTo(17,0);
         _targetCrosshair.graphics.moveTo(0,-17);
         _targetCrosshair.graphics.lineTo(0,-5);
         _targetCrosshair.graphics.moveTo(0,5);
         _targetCrosshair.graphics.lineTo(0,17);
         _targetOverlay.addChild(_targetCrosshair);
         var hintBg:Shape = new Shape();
         hintBg.graphics.lineStyle(1,16724787,0.65);
         hintBg.graphics.beginFill(986895,0.82);
         hintBg.graphics.drawRoundRect(150,52,460,42,8,8);
         hintBg.graphics.endFill();
         _targetOverlay.addChild(hintBg);
         _targetHint = ControlSYS.hudLabel("",16764057,12);
         _targetHint.y = 57;
         _targetOverlay.addChild(_targetHint);
         _targetOverlay.addChild(targetButton("GO",16724787,confirmTargets,330));
         _targetOverlay.addChild(targetButton("CANCEL",10066329,cancelAssassinTargeting,430));
         _targetOverlay.addEventListener(MouseEvent.CLICK,pickTarget);
         Data.cont_ui.addChild(_targetOverlay);
         _targetCards = new Sprite();
         _targetCards.x = 596;
         _targetCards.y = 442;
         Data.cont_ui.addChild(_targetCards);
         Config.stage.addEventListener(KeyboardEvent.KEY_DOWN,targetKeyDown);
         refreshTargetHint();
         refreshTargetCards();
         updateAssassinTargeting();
      }

      private static function refreshTargetCards() : void
      {
         if(null == _targetCards)
         {
            return;
         }
         while(_targetCards.numChildren > 0)
         {
            _targetCards.removeChildAt(0);
         }
         var idx:int = 0;
         while(idx < 4)
         {
            var card:Sprite = new Sprite();
            var cx:Number = idx * 40;
            card.x = cx;
            if(idx < _assassinTargets.length)
            {
               var foe:Enemy = _assassinTargets[idx] as Enemy;
               card.graphics.lineStyle(1,9520196,1);
               card.graphics.beginFill(5776934,0.96);
               card.graphics.drawRoundRect(0,0,36,36,3,3);
               card.graphics.endFill();
               card.graphics.lineStyle(1,16765650,0.16);
               card.graphics.drawRoundRect(1,1,34,34,2,2);
               var bd:BitmapData = Criter.getFrameBitmap(foe.getName(),"stand",1);
               if(null != bd)
               {
                  var tb:Rectangle = bd.getColorBoundsRect(4278190080,0,false);
                  if(tb.width < 1 || tb.height < 1)
                  {
                     tb = new Rectangle(0,0,bd.width,bd.height);
                  }
                  var inner:Sprite = new Sprite();
                  inner.x = 3;
                  inner.y = 3;
                  inner.scrollRect = new Rectangle(0,0,30,30);
                  var bm:Bitmap = new Bitmap(bd);
                  bm.smoothing = true;
                  var sc:Number = Math.min(28 / tb.width,28 / tb.height);
                  bm.scaleX = bm.scaleY = sc;
                  bm.x = (30 - tb.width * sc) * 0.5 - tb.x * sc;
                  bm.y = (30 - tb.height * sc) * 0.5 - tb.y * sc;
                  inner.addChild(bm);
                  card.addChild(inner);
               }
               card.buttonMode = true;
               card.mouseChildren = false;
               bindTargetCardClick(card,foe);
            }
            else
            {
               card.graphics.lineStyle(1,6297140,0.75);
               card.graphics.beginFill(2758168,0.72);
               card.graphics.drawRoundRect(0,0,36,36,3,3);
               card.graphics.endFill();
            }
            _targetCards.addChild(card);
            idx++;
         }
      }

      private static function bindTargetCardClick(param1:Sprite, param2:Enemy) : void
      {
         var targetFoe:Enemy = param2;
         param1.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            param1.stopPropagation();
            var pos:int = _assassinTargets.indexOf(targetFoe);
            if(pos != -1)
            {
               _assassinTargets.splice(pos,1);
               Allied.markAssassinTarget(targetFoe,false);
               refreshTargetHint();
               refreshTargetCards();
            }
         });
      }
   
      private static function targetButton(param1:String, param2:uint, param3:Function, param4:Number) : Sprite
      {
         var _loc5_:Sprite = new Sprite();
         _loc5_.graphics.lineStyle(1,param2);
         _loc5_.graphics.beginFill(1118481,0.85);
         _loc5_.graphics.drawRoundRect(0,0,70,22,8,8);
         _loc5_.graphics.endFill();
         var _loc6_:TextField = ControlSYS.hudLabel(param1,param2,12);
         _loc6_.x = 35 - _loc6_.width / 2;
         _loc6_.y = 3;
         _loc5_.addChild(_loc6_);
         _loc5_.x = param4 - 35;
         _loc5_.y = 102;
         _loc5_.buttonMode = true;
         _loc5_.mouseChildren = false;
         _loc5_.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            param1.stopPropagation();
            param3();
         });
         return _loc5_;
      }
   
      private static function usedTargetBudget() : int
      {
         var _loc2_:Enemy = null;
         var _loc1_:int = 0;
         for each(_loc2_ in _assassinTargets)
         {
            _loc1_ += Level.getAssassinWeight(_loc2_.getName());
         }
         return _loc1_;
      }
   
      private static function refreshTargetHint() : void
      {
         _targetHint.text = "ASSASSIN: click zombies to mark them  (" + usedTargetBudget() + "/" + Level.ASSASSIN_BUDGET + " pts, heavy zombies count alone)\nENTER / GO to deploy, ESC to cancel";
         _targetHint.x = 380 - _targetHint.width / 2;
      }
   
      public static function updateAssassinTargeting() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Boolean = false;
         if(!isAssassinTargeting)
         {
            return;
         }
         _targetCrosshair.x = _targetOverlay.mouseX;
         _targetCrosshair.y = _targetOverlay.mouseY;
         _loc1_ = int(_assassinTargets.length - 1);
         while(_loc1_ >= 0)
         {
            if(Enemy(_assassinTargets[_loc1_]).isDead() || null == _assassinTargets[_loc1_].parent)
            {
               _assassinTargets.splice(_loc1_,1);
               _loc2_ = true;
            }
            _loc1_--;
         }
         if(null != _targetCards)
         {
            _targetCards.y = value != null && value._infos != null ? 342 : 442;
         }
         if(_loc2_)
         {
            refreshTargetHint();
            refreshTargetCards();
         }
      }
   
      private static function pickTarget(param1:MouseEvent) : void
      {
         var _loc2_:Enemy = findZombie(new Point(param1.stageX,param1.stageY));
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(null == _loc2_)
         {
            return;
         }
         _loc4_ = _assassinTargets.indexOf(_loc2_);
         if(_loc4_ != -1)
         {
            return;
         }
         _loc3_ = Level.getAssassinWeight(_loc2_.getName());
         if(_loc3_ >= Level.ASSASSIN_SINGLE_TARGET_WEIGHT)
         {
            if(_assassinTargets.length > 0)
            {
               ControlSYS.hudFlash("Heavy zombies must be the only target",16737843);
               return;
            }
            _assassinTargets.push(_loc2_);
            Allied.markAssassinTarget(_loc2_,true);
            refreshTargetCards();
            confirmTargets();
            return;
         }
         if(usedTargetBudget() + _loc3_ > Level.ASSASSIN_BUDGET)
         {
            ControlSYS.hudFlash("Not enough target points",16737843);
            return;
         }
         _assassinTargets.push(_loc2_);
         Allied.markAssassinTarget(_loc2_,true);
         refreshTargetHint();
         refreshTargetCards();
         if(usedTargetBudget() == Level.ASSASSIN_BUDGET)
         {
            confirmTargets();
         }
      }
   
      private static function findZombie(param1:Point) : Enemy
      {
         var foe:Enemy = null;
         var localPt:Point = null != Data.cont_object ? Data.cont_object.globalToLocal(param1) : param1;
         var best:Enemy = null;
         var bestDist:Number = Infinity;
         var dx:Number = 0;
         var dy:Number = 0;
         var dist:Number = 0;
         for each(foe in Enemy.manage.item)
         {
            if(foe is EBuild || foe.isDead() || foe.myX > TARGET_TUNNEL_X || Level.getAssassinWeight(foe.getName()) <= 0)
            {
               continue;
            }
            dx = Math.abs(foe.myX - localPt.x);
            dy = Math.abs((foe.y - 22) - localPt.y);
            if(dx > 34 || dy > 38)
            {
               continue;
            }
            dist = dx * dx + dy * dy;
            if(dist < bestDist)
            {
               bestDist = dist;
               best = foe;
            }
         }
         return best;
      }
   
      private static function targetKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.ESCAPE)
         {
            cancelAssassinTargeting();
         }
         else if(param1.keyCode == Keyboard.ENTER)
         {
            confirmTargets();
         }
      }
   
      private static function confirmTargets() : void
      {
         var _loc1_:Function = _targetConfirm;
         if(!isAssassinTargeting || _assassinTargets.length == 0)
         {
            return;
         }
         Allied.pendingAssassinTargets = _assassinTargets;
         _assassinTargets = [];
         closeTargeting();
         _loc1_();
      }
   
      public static function cancelAssassinTargeting() : void
      {
         var _loc1_:Enemy = null;
         for each(_loc1_ in _assassinTargets)
         {
            Allied.markAssassinTarget(_loc1_,false);
         }
         _assassinTargets = [];
         closeTargeting();
      }
   
      private static function closeTargeting() : void
      {
         Config.stage.removeEventListener(KeyboardEvent.KEY_DOWN,targetKeyDown);
         if(null != _targetOverlay)
         {
            _targetOverlay.removeEventListener(MouseEvent.CLICK,pickTarget);
            if(null != _targetOverlay.parent)
            {
               _targetOverlay.parent.removeChild(_targetOverlay);
            }
         }
         if(null != _targetCards && null != _targetCards.parent)
         {
            _targetCards.parent.removeChild(_targetCards);
         }
         _targetOverlay = null;
         _targetCrosshair = null;
         _targetHint = null;
         _targetConfirm = null;
         _targetCards = null;
      }

      private static function get isFortressTargeting() : Boolean
      {
         return null != _fortressOverlay;
      }

      private static function beginFortressTargeting(param1:Function) : void
      {
         if(isFortressTargeting || null == Data.cont_ui)
         {
            return;
         }
         _fortressConfirm = param1;
         _fortressOverlay = new Sprite();
         _fortressOverlay.graphics.beginFill(0,0.01);
         _fortressOverlay.graphics.drawRect(0,0,760,TARGET_FIELD_HEIGHT);
         _fortressOverlay.graphics.endFill();
         _fortressOverlay.buttonMode = true;
         _fortressOverlay.useHandCursor = false;

         var hintTf:TextField = ControlSYS.hudLabel("DEPLOY MOBILE FORTRESS - CLICK BRIDGE TO PARK & PROJECT BARRIER (ESC CANCEL)",11859199,11);
         hintTf.x = 380 - hintTf.width / 2;
         hintTf.y = 58;
         _fortressOverlay.addChild(hintTf);

         _fortressReticle = new Sprite();
         _fortressReticle.mouseEnabled = false;
         _fortressReticle.mouseChildren = false;
         var bx:Number = 45;
         var dashed:Shape = new Shape();
         dashed.graphics.lineStyle(2,3992831,0.55);
         var segY:Number = 256;
         while(segY < 350)
         {
            dashed.graphics.moveTo(bx,segY);
            dashed.graphics.lineTo(bx,Math.min(segY + 6,350));
            segY += 12;
         }
         _fortressReticle.addChild(dashed);

         var groundRing:Shape = new Shape();
         groundRing.graphics.lineStyle(2,5961215,0.92);
         groundRing.graphics.beginFill(53951,0.12);
         groundRing.graphics.drawEllipse(-34,-13,68,26);
         groundRing.graphics.endFill();
         groundRing.graphics.lineStyle(1.5,16766800,0.85);
         groundRing.graphics.drawEllipse(-20,-8,40,16);
         groundRing.graphics.lineStyle(2,7928575,0.95);
         groundRing.graphics.moveTo(-42,0);
         groundRing.graphics.lineTo(-25,0);
         groundRing.graphics.moveTo(25,0);
         groundRing.graphics.lineTo(42,0);
         groundRing.graphics.moveTo(0,-18);
         groundRing.graphics.lineTo(0,-10);
         groundRing.graphics.moveTo(0,10);
         groundRing.graphics.lineTo(0,18);
         groundRing.graphics.lineStyle(0,0,0);
         groundRing.graphics.beginFill(16770660,1);
         groundRing.graphics.drawEllipse(-3,-2,6,4);
         groundRing.graphics.endFill();
         groundRing.filters = [new GlowFilter(42495,0.8,6,6,2)];
         _fortressReticle.addChild(groundRing);

         _fortressTopDrone = new Bitmap();
         _fortressTopDrone.alpha = 0.78;
         _fortressTopDrone.x = bx - 19;
         _fortressTopDrone.y = 240;
         _fortressReticle.addChild(_fortressTopDrone);
         _fortressBotDrone = new Bitmap();
         _fortressBotDrone.alpha = 0.78;
         _fortressBotDrone.x = bx - 19;
         _fortressBotDrone.y = 342;
         _fortressReticle.addChild(_fortressBotDrone);
         loadPreviewDrone("sprites/mobile_fortress/drones/drone_top_hover.png",_fortressTopDrone);
         loadPreviewDrone("sprites/mobile_fortress/drones/drone_bot_hover.png",_fortressBotDrone);

         _fortressOverlay.addChild(_fortressReticle);
         _fortressOverlay.addChild(targetButton("CANCEL",10066329,cancelFortressTargeting,380));
         _fortressOverlay.addEventListener(MouseEvent.CLICK,pickFortressSpot);
         Data.cont_ui.addChild(_fortressOverlay);
         Config.stage.addEventListener(KeyboardEvent.KEY_DOWN,fortressKeyDown);
         updateFortressTargeting();
      }

      private static function loadPreviewDrone(param1:String, param2:Bitmap) : void
      {
         var url:String = param1;
         var bm:Bitmap = param2;
         var ldr:Loader = new Loader();
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(ldr.content is Bitmap && null != bm)
            {
               bm.bitmapData = (ldr.content as Bitmap).bitmapData;
            }
         });
         ldr.load(new URLRequest(url));
      }

      public static function updateFortressTargeting() : void
      {
         if(!isFortressTargeting)
         {
            return;
         }
         var tx:Number = Math.max(140,Math.min(600,_fortressOverlay.mouseX));
         var ty:Number = Math.max(262,Math.min(344,_fortressOverlay.mouseY));
         _fortressReticle.x = tx;
         _fortressReticle.getChildAt(1).y = ty;
         _fortressReticle.getChildAt(0).y = 0;
      }

      private static function pickFortressSpot(param1:MouseEvent) : void
      {
         if(!isFortressTargeting)
         {
            return;
         }
         var tx:Number = Math.max(140,Math.min(600,_fortressOverlay.mouseX));
         var cb:Function = _fortressConfirm;
         cancelFortressTargeting();
         if(null != cb)
         {
            cb(tx);
         }
      }

      private static function fortressKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.ESCAPE)
         {
            cancelFortressTargeting();
         }
      }

      public static function cancelFortressTargeting() : void
      {
         Config.stage.removeEventListener(KeyboardEvent.KEY_DOWN,fortressKeyDown);
         if(null != _fortressOverlay)
         {
            _fortressOverlay.removeEventListener(MouseEvent.CLICK,pickFortressSpot);
            if(null != _fortressOverlay.parent)
            {
               _fortressOverlay.parent.removeChild(_fortressOverlay);
            }
         }
         _fortressOverlay = null;
         _fortressReticle = null;
         _fortressConfirm = null;
         _fortressTopDrone = null;
         _fortressBotDrone = null;
      }
   
   
      private static const WINTER_TROOPS:Array = [10,11,12,13,14,15];
   
      private static const SLOT:Number = 42;
   
      private static const LAYOUT_ITEMS:Array = [["buy_0",0],["buy_1",1],["buy_2",2],["buy_3",3],["buy_4",4],["buy_5",5]];
   
      private function createWinterHud() : void
      {
         _winterHudCreated = true;
         if(Level.isWinter())
         {
            relayoutWinter();
         }
         if(Level.isWinter() || Level.isTestV())
         {
            createFactoryPad();
         }
         createWinterPanel();
      }
   
      private static function winterGoldXY() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = 1;
         while(_loc2_ <= 4)
         {
            _loc1_.push(Level.getWinterMineXY(_loc2_));
            _loc2_++;
         }
         return _loc1_;
      }
   
      private static const WINTER_BUY_PREVIEWS:Object = {
         "1":["sprites/buildings_winter/goods_2_preview.png?v=5",-68,-120,131,124],
         "2":["sprites/buildings_winter/goods_3_preview.png?v=5",-65.5,-129,126,136],
         "3":["sprites/buildings_winter/goods_4_preview.png?v=5",-39.5,-98,67,99],
         "4":["sprites/buildings_winter/buildgun_1_preview.png?v=5",-32,-57,80,65],
         "5":["sprites/buildings_winter/buildgun_2_preview.png?v=5",-36,-56,73,60]
      };

      private function relayoutWinter() : void
      {
         var _loc1_:Array = null;
         var _loc2_:DisplayObject = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 1;
         for each(_loc1_ in LAYOUT_ITEMS)
         {
            var idx:int = int(_loc1_[1]);
            _loc2_ = _view[_loc1_[0]];
            if(null == _loc2_)
            {
               continue;
            }
            if(WINTER_BUY_PREVIEWS[String(idx)] != null)
            {
               hideUnusedHudItem(String(_loc1_[0]));
               createWinterBuildPad(idx,WINTER_BUY_PREVIEWS[String(idx)] as Array);
            }
            else
            {
               _loc3_ = Level.getDefaultBuildInfo(idx)[1];
               _loc4_ = Level.getBuildInfo(idx)[1];
               _loc2_.x += _loc4_[2] - _loc3_[2];
               _loc2_.y += _loc4_[3] - _loc3_[3];
            }
         }
         while(_loc5_ <= 4)
         {
            _loc2_ = _view["mine_" + _loc5_];
            if(null != _loc2_)
            {
               createWinterMinePad(_loc5_,_loc2_);
            }
            _loc5_++;
         }
      }

      private function createWinterMinePad(param1:int, param2:DisplayObject) : void
      {
         var xy:Array = Level.getWinterMineXY(param1);
         var wasEnabled:Boolean = "enabled" in param2 ? Boolean(param2["enabled"]) : true;
         var wasHand:Boolean = "useHandCursor" in param2 ? Boolean(param2["useHandCursor"]) : true;
         var oldCt:ColorTransform = param2.transform.colorTransform;
         hideUnusedHudItem("mine_" + param1);
         var hitSp:Sprite = new Sprite();
         hitSp.graphics.beginFill(0,0.01);
         hitSp.graphics.drawRect(-45,-48,90,72);
         hitSp.graphics.endFill();
         var upSp:Sprite = new Sprite();
         upSp.graphics.beginFill(0,0.01);
         upSp.graphics.drawRect(-45,-48,90,72);
         upSp.graphics.endFill();
         var overSp:Sprite = new Sprite();
         overSp.graphics.beginFill(0,0.01);
         overSp.graphics.drawRect(-45,-48,90,72);
         overSp.graphics.endFill();
         var pad:SimpleButton = new SimpleButton(upSp,overSp,overSp,hitSp);
         pad.x = Number(xy[0]);
         pad.y = Number(xy[1]);
         pad.name = "mine_" + param1;
         pad.enabled = wasEnabled;
         pad.useHandCursor = wasHand;
         pad.transform.colorTransform = oldCt;
         var ldr:Loader = new Loader();
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(ldr.content is Bitmap)
            {
               var bm:Bitmap = ldr.content as Bitmap;
               bm.smoothing = false;
               bm.x = -49;
               bm.y = -104;
               overSp.addChild(bm);
            }
         });
         ldr.load(new URLRequest("sprites/buildings_winter/goods_6_preview.png?v=5"));
         _view[pad.name] = pad;
         _view.addChildAt(pad,0);
      }

      private function createWinterBuildPad(param1:int, param2:Array) : void
      {
         var buildPos:Array = Level.getBuildInfo(param1)[1];
         var ox:Number = Number(param2[1]);
         var oy:Number = Number(param2[2]);
         var bw:Number = Number(param2[3]);
         var bh:Number = Number(param2[4]);
         var holder:Sprite = new Sprite();
         holder.graphics.beginFill(0,0.01);
         holder.graphics.drawRect(ox,oy,bw,bh);
         holder.graphics.endFill();
         var pad:SimpleButton = new SimpleButton(holder,holder,holder,holder);
         pad.x = Number(buildPos[2]);
         pad.y = Number(buildPos[3]) - Number(buildPos[4]);
         var ldr:Loader = new Loader();
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(ldr.content is Bitmap)
            {
               var bm:Bitmap = ldr.content as Bitmap;
               bm.smoothing = false;
               bm.x = ox;
               bm.y = oy;
               holder.addChild(bm);
            }
         });
         ldr.load(new URLRequest(String(param2[0])));
         pad.name = "buy_" + param1;
         _view[pad.name] = pad;
         _view.addChildAt(pad,0);
      }
   
      private function registerWinterButton(param1:MovieClip, param2:String) : void
      {
         param1.name = param2;
         param1.buttonMode = true;
         param1.mouseChildren = false;
         _view[param2] = param1;
         _view.addChild(param1);
      }
   
      private function winterFrame(param1:uint, param2:Number, param3:Number) : MovieClip
      {
         var _loc4_:MovieClip = new MovieClip();
         _loc4_.graphics.lineStyle(2,param1,0.9);
         _loc4_.graphics.beginFill(1118500,0.88);
         _loc4_.graphics.drawRoundRect(0,0,param2,param3,10,10);
         _loc4_.graphics.endFill();
         return _loc4_;
      }
   
      private function addWinterCaption(param1:MovieClip, param2:String, param3:uint, param4:Number) : void
      {
         var _loc5_:TextField = ControlSYS.hudLabel(param2,param3,8);
         _loc5_.x = param4 / 2 - _loc5_.width / 2;
         _loc5_.y = param4 - 12;
         param1.addChild(_loc5_);
      }
   
      private function hideUnusedHudItem(param1:String) : void
      {
         var itemObj:Object = _view[param1];
         if(null == itemObj)
         {
            return;
         }
         itemObj.visible = false;
         if("enabled" in itemObj)
         {
            itemObj.enabled = false;
         }
         if("mouseEnabled" in itemObj)
         {
            itemObj.mouseEnabled = false;
         }
      }

      private function moveExistingTroopSlot(param1:int, param2:Number, param3:Number) : void
      {
         var slotBtn:DisplayObject = _view["select_" + param1] as DisplayObject;
         if(null == slotBtn)
         {
            return;
         }
         var dx:Number = param2 - slotBtn.x;
         var dy:Number = param3 - slotBtn.y;
         slotBtn.scaleX = 1;
         slotBtn.scaleY = 1;
         slotBtn.x = param2;
         slotBtn.y = param3;
         _view.setChildIndex(slotBtn,_view.numChildren - 1);
         var numTf:TextField = _view["num_" + param1] as TextField;
         if(null != numTf)
         {
            numTf.x += dx;
            numTf.y += dy;
            numTf.mouseEnabled = false;
            _view.setChildIndex(numTf,_view.numChildren - 1);
         }
      }

      private function createNewTroopSlot(param1:int, param2:Number, param3:Number) : void
      {
         var holderSp:Sprite = new Sprite();
         holderSp.graphics.lineStyle(1,6045824,1);
         holderSp.graphics.beginFill(4204120,1);
         holderSp.graphics.drawRoundRect(0.5,0.5,25,25,3,3);
         holderSp.graphics.endFill();
         var slotSb:SimpleButton = new SimpleButton(holderSp,holderSp,holderSp,holderSp);
         slotSb.name = "select_" + param1;
         slotSb.x = param2;
         slotSb.y = param3;
         slotSb.enabled = false;
         slotSb.transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
         _view["select_" + param1] = slotSb;
         _view.addChild(slotSb);
         var numTf:TextField = ControlSYS.hudLabel("",16776960,9);
         numTf.x = param2 + 16;
         numTf.y = param3 + 14;
         numTf.mouseEnabled = false;
         _view["num_" + param1] = numTf;
         _view.addChild(numTf);
      }

      private function raiseHudChild(param1:String) : void
      {
         if(null != _view[param1] && _view[param1].parent == _view)
         {
            _view.setChildIndex(_view[param1],_view.numChildren - 1);
         }
      }

      private function createWinterPanel() : void
      {
         var hudBg:Sprite = new Sprite();
         hudBg.x = 0;
         hudBg.y = 444;
         hudBg.mouseEnabled = false;
         hudBg.mouseChildren = false;
         _view.addChild(hudBg);
         var hudLdr:Loader = new Loader();
         hudLdr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(hudLdr.content is Bitmap)
            {
               var hudBm:Bitmap = hudLdr.content as Bitmap;
               hudBm.smoothing = false;
               hudBg.addChild(hudBm);
            }
         });
         hudLdr.load(new URLRequest("sprites/bottom_hud_v7_frame.png?v=2"));

         hideUnusedHudItem("select_9");
         hideUnusedHudItem("num_9");
         hideUnusedHudItem("item_1");
         hideUnusedHudItem("item_2");
         hideUnusedHudItem("item_3");

         if(null != _view["num_money"])
         {
            _view["num_money"].y -= 38;
            if(_view["num_money"] is Sprite)
            {
               (_view["num_money"] as Sprite).mouseEnabled = false;
               (_view["num_money"] as Sprite).mouseChildren = false;
            }
            raiseHudChild("num_money");
         }

         raiseHudChild("skill_1");
         raiseHudChild("skill_2");
         raiseHudChild("skill_3");
         raiseHudChild("skill_4");
         raiseHudChild("olck_3");
         raiseHudChild("guang_3");

         moveExistingTroopSlot(8,51,537);
         moveExistingTroopSlot(1,81,537);
         moveExistingTroopSlot(2,111,537);

         moveExistingTroopSlot(3,169,537);
         moveExistingTroopSlot(5,199,537);
         moveExistingTroopSlot(7,229,537);

         moveExistingTroopSlot(4,316,537);
         moveExistingTroopSlot(6,346,537);

         createNewTroopSlot(10,54,498);
         createNewTroopSlot(11,84,498);
         createNewTroopSlot(12,114,498);
         createNewTroopSlot(13,144,498);
         createNewTroopSlot(14,259,537);
         createNewTroopSlot(15,376,537);

         var olckSrc:DisplayObject = _view["olck_1"] as DisplayObject;
         if(null != olckSrc)
         {
            var lockBd:BitmapData = new BitmapData(144,44,true,0);
            lockBd.draw(olckSrc,new Matrix(1,0,0,1,6,6));
            var lockBm:Bitmap = new Bitmap(lockBd);
            lockBm.smoothing = true;
            lockBm.x = -6;
            lockBm.y = -6;
            var olck7:MovieClip = new MovieClip();
            olck7.addChild(lockBm);
            olck7.name = "olck_7";
            olck7.mouseChildren = false;
            olck7.transform.colorTransform = olckSrc.transform.colorTransform;
            olck7.filters = olckSrc.filters;
            olck7.x = 44;
            olck7.y = 495;
            olck7.scaleX = 138 / 132;
            olck7.scaleY = 1;
            _view["olck_7"] = olck7;
            _view.addChild(olck7);

            olckSrc.x = 160;
            olckSrc.y = 535;
            olckSrc.scaleX = 135 / 132;
            olckSrc.scaleY = 1;
            raiseHudChild("olck_1");
         }
         if(null != _view["olck_2"])
         {
            _view["olck_2"].x = 309;
            _view["olck_2"].y = 535;
            _view["olck_2"].scaleX = 1;
            _view["olck_2"].scaleY = 1;
            raiseHudChild("olck_2");
         }
         if(null != _view["guang_0"])
         {
            _view["guang_0"].x = 58;
            _view["guang_0"].y = 537.65;
            raiseHudChild("guang_0");
         }
         if(null != _view["guang_1"])
         {
            _view["guang_1"].x = 174;
            _view["guang_1"].y = 536.25;
            raiseHudChild("guang_1");
         }
         if(null != _view["guang_2"])
         {
            _view["guang_2"].x = 321.35;
            _view["guang_2"].y = 537;
            raiseHudChild("guang_2");
         }

         if(Level.isWinter())
         {
            var surgeMc:MovieClip = winterFrame(16763955,28,28);
            drawSurgeIcon(surgeMc);
            surgeMc.x = 380;
            surgeMc.y = 494;
            registerWinterButton(surgeMc,"skill_" + Level.MINE_SURGE_SKILL);
         }
      }
   
      private function drawSurgeIcon(param1:MovieClip) : void
      {
         var _loc2_:Shape = new Shape();
         _loc2_.graphics.lineStyle(1.5,16763955);
         _loc2_.graphics.beginFill(11163135,0.9);
         _loc2_.graphics.moveTo(14,4);
         _loc2_.graphics.lineTo(23,14);
         _loc2_.graphics.lineTo(14,24);
         _loc2_.graphics.lineTo(5,14);
         _loc2_.graphics.lineTo(14,4);
         _loc2_.graphics.endFill();
         _loc2_.graphics.lineStyle(1.8,16777215);
         _loc2_.graphics.moveTo(15.5,7.5);
         _loc2_.graphics.lineTo(11.5,14);
         _loc2_.graphics.lineTo(16.5,13.5);
         _loc2_.graphics.lineTo(12.5,20.5);
         param1.addChild(_loc2_);
      }
   
      private function createFactoryPad() : void
      {
         var buildPos:Array = Level.getBuildInfo(Level.EXPERIMENTAL_FACTORY)[1];
         var pad:MovieClip = new MovieClip();
         pad.graphics.beginFill(0,0.01);
         pad.graphics.drawRect(-58,-138,116,142);
         pad.graphics.endFill();
         pad.x = buildPos[2];
         pad.y = buildPos[3];
         var upHolder:Sprite = new Sprite();
         var overHolder:Sprite = new Sprite();
         overHolder.visible = false;
         pad.addChild(upHolder);
         pad.addChild(overHolder);
         var isHovered:Boolean = false;
         var overLoaded:Boolean = false;
         var syncHover:Function = function(hovered:Boolean):void
         {
            isHovered = hovered && pad.enabled && pad.useHandCursor != false;
            var showOver:Boolean = isHovered && overLoaded;
            upHolder.visible = !showOver;
            overHolder.visible = showOver;
         };
         pad["setFactoryHover"] = syncHover;
         pad.addEventListener(MouseEvent.ROLL_OVER,function(param1:MouseEvent):void
         {
            syncHover(true);
         });
         pad.addEventListener(MouseEvent.ROLL_OUT,function(param1:MouseEvent):void
         {
            syncHover(false);
         });
         var upLdr:Loader = new Loader();
         upLdr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(upLdr.content is Bitmap)
            {
               var upBm:Bitmap = upLdr.content as Bitmap;
               upBm.smoothing = true;
               upBm.x = -upBm.width * 0.5;
               upBm.y = -(upBm.height - 6);
               upHolder.addChild(upBm);
            }
         });
         upLdr.load(new URLRequest(Level.isWinter() ? "sprites/buildings_winter/goods_7_preview.png?v=5" : "sprites/experimental_factory_anim/preview_green.png?v=3"));
         var overLdr:Loader = new Loader();
         overLdr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            if(overLdr.content is Bitmap)
            {
               var overBm:Bitmap = overLdr.content as Bitmap;
               overBm.smoothing = true;
               overBm.alpha = 0.52;
               overBm.x = -overBm.width * 0.5;
               overBm.y = -(overBm.height - 6);
               overHolder.addChild(overBm);
               overLoaded = true;
               syncHover(isHovered);
            }
         });
         overLdr.load(new URLRequest(Level.isWinter() ? "sprites/buildings_winter/goods_7_hover.png?v=4" : "sprites/experimental_factory_anim/built_1.png?v=3"));
         pad.name = "buy_" + Level.EXPERIMENTAL_FACTORY;
         pad.buttonMode = true;
         pad.mouseChildren = false;
         _view[pad.name] = pad;
         _view.addChildAt(pad,0);
      }
   }
}
