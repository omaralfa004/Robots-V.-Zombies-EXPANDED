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
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.supers.moves.criters.ais.allied.ABuildGun;
   import com.eweb.gus.uis.JAtomBombEffect;
   import com.eweb.gus.uis.JGameInfo;
   import com.eweb.gus.uis.UI;
   import fl.motion.easing.Back;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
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
      
      private const _TITLE_ITEM:Array = ["select_1","select_2","select_3","select_4","select_5","select_6","select_7","select_8","select_9","item_1","item_2","item_3","skill_1","skill_2","skill_3","skill_4","olck_1","olck_2","olck_3","buy_0","buy_1","buy_2","buy_3","buy_4","buy_5","mine_1","mine_2","mine_3","mine_4"];
      
      private var _infos:JGameInfo;
      
      private var _onComplet:Function;
      
      private var _count:int;
      
      private var _effe:MovieClip;
      
      private var _jiaxieeff:MovieClip;
      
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
         }
         _loc1_ = 1;
         while(_loc1_ <= 9)
         {
            _view["select_" + _loc1_].enabled = false;
            _view["select_" + _loc1_].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
            (_view["num_" + _loc1_] as TextField).mouseEnabled = false;
            _loc1_++;
         }
         _view["mine_2"].enabled = false;
         _view["mine_2"].transform.colorTransform = new ColorTransform(0,0,0,0,0,0,0,0);
         _view["mine_2"].useHandCursor = false;
         _view["buy_0"].enabled = false;
         _view["buy_0"].transform.colorTransform = new ColorTransform(0,0,0,0,0,0,0,0);
         _view["buy_0"].useHandCursor = false;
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
            _loc3_ = ControlLevel.isCanUSE(_loc2_);
            if(_loc2_ == 1)
            {
               _loc3_ &&= ABuildGun.length < 1;
            }
            if(!_loc3_)
            {
               _view["skill_" + _loc2_].enabled = false;
               _view["skill_" + _loc2_].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
            }
            else
            {
               _view["skill_" + _loc2_].enabled = true;
               _view["skill_" + _loc2_].transform.colorTransform = new ColorTransform();
            }
            _loc2_++;
         }
         _loc2_ = 1;
         var _loc4_:Number = Data.gameInfo.xp.getValue();
         while(_loc2_ <= 9)
         {
            if(Enemy.isBoss)
            {
               _view["_JENEMY_" + _loc2_].enabled = false;
               _view["_JENEMY_" + _loc2_].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
            }
            else if(_loc4_ < JLineupDatas._money["_JENEMY_" + _loc2_] || this["_jcount_" + _loc2_] != 0)
            {
               _view["_JENEMY_" + _loc2_].enabled = false;
               _view["_JENEMY_" + _loc2_].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
               if(this["_jcount_" + _loc2_] != 0)
               {
                  this["_jcount_" + _loc2_] = this["_jcount_" + _loc2_] - 1;
               }
            }
            else
            {
               _view["_JENEMY_" + _loc2_].enabled = true;
               _view["_JENEMY_" + _loc2_].transform.colorTransform = new ColorTransform();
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
         if(JLineupDatas._checkMoney(param1.target.name) > Data.gameInfo.xp.getValue())
         {
            return;
         }
         if(this["_jcount_" + int(String(param1.target.name).substr(String(param1.target.name).lastIndexOf("_") + 1))] != 0)
         {
            return;
         }
         Data.gameInfo.xp.add(JLineupDatas._checkMoney(param1.target.name) * -1);
         ControlLevel.armySOS(int(String(param1.target.name).substr(String(param1.target.name).lastIndexOf("_") + 1)));
         this["_jcount_" + int(String(param1.target.name).substr(String(param1.target.name).lastIndexOf("_") + 1))] = 24 * 60;
         addCDView(param1.target.name,24 * 60);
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
         index = 1;
         while(index <= 8)
         {
            value = ControlLevel.isCanCreate(index);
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
            index++;
         }
         temp_money = Data.gameInfo.money.getValue();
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
               if(_view["mine_" + index].useHandCursor != false)
               {
                  if(Level.mineFieldMoney > temp_money)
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
         if(Level.getEnemyMoney(8) + Level.getEnemyMoney(1) + Level.getEnemyMoney(2) <= Data.gameInfo.money.getValue() && Data.gameInfo.people.getUnuse() >= Level.getEnemyPeople(8) + Level.getEnemyPeople(1) + Level.getEnemyPeople(2))
         {
            _view["item_1"].enabled = true;
            _view["item_1"].transform.colorTransform = new ColorTransform();
         }
         else
         {
            _view["item_1"].enabled = false;
            _view["item_1"].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
         }
         if(Level.getEnemyMoney(3) + Level.getEnemyMoney(5) + Level.getEnemyMoney(7) <= Data.gameInfo.money.getValue() && Data.gameInfo.people.getUnuse() >= Level.getEnemyPeople(3) + Level.getEnemyPeople(5) + Level.getEnemyPeople(7))
         {
            _view["item_2"].enabled = true;
            _view["item_2"].transform.colorTransform = new ColorTransform();
         }
         else
         {
            _view["item_2"].enabled = false;
            _view["item_2"].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
         }
         if(Level.getEnemyMoney(4) + Level.getEnemyMoney(6) <= Data.gameInfo.money.getValue() && Data.gameInfo.people.getUnuse() >= Level.getEnemyPeople(4) + Level.getEnemyPeople(6))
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
         while(_loc1_ < _GOLD_XY.length)
         {
            _goldArr.push(Create.CGoods(["Gold_1","Gold",_GOLD_XY[_loc1_][0],_GOLD_XY[_loc1_][1],0,1]));
            _loc1_++;
         }
      }
      
      override protected function mouse_overHD(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(_TITLE_ITEM.indexOf(param1.target.name) != -1)
         {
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
         ControlLevel.armySOS(param1[1]);
      }
      
      override protected function select(param1:Array) : void
      {
         ControlLevel.addAllied(param1[1],addCDView);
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
         super.item(param1);
         ControlLevel.addAlliedItem(param1[1],addCDView);
      }
      
      override protected function skill(param1:Array) : void
      {
         if(!_view[param1[0] + "_" + param1[1]].enabled)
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
            if(_loc1_.currentFrame == _loc1_.totalFrames)
            {
               _loc1_.gotoAndStop(1);
            }
            else
            {
               _loc1_.nextFrame();
            }
            Config.stage.frameRate = Config.frameRate + Config.frameRate * (_loc1_.currentFrame - 1) * 5;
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
         if(param1[1] <= 3)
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
         Data.gameInfo.money.add(_loc2_[0] * -1);
      }
      
      override protected function mine(param1:Array) : void
      {
         if(_view[param1[0] + "_" + param1[1]].useHandCursor == false)
         {
            return;
         }
         super.mine(param1);
         if(Level.mineFieldMoney > Data.gameInfo.money.getValue())
         {
            return;
         }
         Create.CGoods(["Goods_6","Goods",_view[param1[0] + "_" + param1[1]].x,_view[param1[0] + "_" + param1[1]].y,0,1]);
         _view[param1[0] + "_" + param1[1]].enabled = false;
         _view[param1[0] + "_" + param1[1]].transform.colorTransform = new ColorTransform(0,0,0,0,0,0,0,0);
         _view[param1[0] + "_" + param1[1]].useHandCursor = false;
         Data.gameInfo.money.add(Level.mineFieldMoney * -1);
      }
      
      override public function deleteMe() : void
      {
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
                     "color":6750207,
                     "alpha":1,
                     "blurX":20,
                     "blurY":20,
                     "strength":4,
                     "quality":1
                  }});
                  _loc3_.stop();
                  _loc3_.x = _view["mine_" + _loc2_].x;
                  _loc3_.y = _view["mine_" + _loc2_].y;
                  _loc2_++;
               }
         }
      }
   }
}
