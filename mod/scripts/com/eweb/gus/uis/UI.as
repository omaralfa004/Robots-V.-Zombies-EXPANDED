package com.eweb.gus.uis
{
   import com.eweb.gus.controls.ControlSound;
   import com.eweb.gus.controls.ControlStaticFunction;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.uis.uipanels.UI_MISSION;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.media.SoundMixer;
   import flash.media.SoundTransform;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   import gs.TweenLite;
   import universals.gus.ControlManage;
   import universals.gus.SoundObject;
   import universals.gus.SwfLoader;
   
   public class UI extends Sprite
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      protected var _view:Sprite;
      
      protected var _totalScoreTxt:TextField;
      
      protected var _levelScoreTxt:TextField;
      
      protected var _totalScore:Number = 0;
      
      protected var _levelScore:Number = 0;
      
      protected var _addScore:Number = 20;
      
      protected var _time:Number = 0;
      
      public function UI(param1:Sprite)
      {
         super();
         _view = param1;
         addChild(_view);
         addEventListener(MouseEvent.MOUSE_OVER,mouse_overHD);
         addEventListener(MouseEvent.MOUSE_OUT,mouse_outHD);
         addEventListener(MouseEvent.MOUSE_MOVE,mouse_moveHD);
         addEventListener(MouseEvent.MOUSE_DOWN,mouse_downHD);
         Config.stage.addEventListener(MouseEvent.MOUSE_UP,mouse_upHD);
         addEventListener(MouseEvent.CLICK,clickHD);
         tabChildren = false;
         manage.push(this);
         sound(true);
         pauseAction(true);
         init();
         hideMiniclipLogos(_view);
      }

      protected function hideMiniclipLogos(param1:DisplayObjectContainer) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:String = null;
         if(null == param1)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            _loc3_ = param1.getChildAt(_loc2_);
            if(null == _loc3_)
            {
               _loc2_++;
               continue;
            }
            try
            {
               _loc4_ = String(_loc3_.name).toLowerCase();
            }
            catch(e:Error)
            {
               _loc4_ = "";
            }
            if(_loc4_ == "minilogo" || _loc4_ == "link_miniclip" || _loc4_ == "link_moregames" || _loc4_ == "moregames" || _loc4_.indexOf("miniclip") != -1)
            {
               _loc3_.visible = false;
               if("mouseEnabled" in _loc3_)
               {
                  _loc3_.mouseEnabled = false;
               }
            }
            else if(_loc3_ is DisplayObjectContainer)
            {
               hideMiniclipLogos(_loc3_ as DisplayObjectContainer);
            }
            _loc2_++;
         }
      }
      
      public function init() : void
      {
      }
      
      public function setEnable(param1:String, param2:Boolean) : void
      {
         if(null != _view && null != _view[param1])
         {
            if(_view[param1].mouseEnabled != param2)
            {
               _view[param1].mouseEnabled = param2;
               if(_view[param1] is DisplayObjectContainer)
               {
                  _view[param1].mouseChildren = param2;
               }
               if(!param2)
               {
                  _view[param1].transform.colorTransform = new ColorTransform(0.3,0.3,0.3);
               }
               else
               {
                  _view[param1].transform.colorTransform = new ColorTransform();
               }
            }
         }
      }
      
      public function alphaInAction(param1:Function = null) : void
      {
         alpha = 0;
         TweenLite.to(this,1,{
            "alpha":1,
            "onComplete":param1
         });
      }
      
      protected function addScoreEvent() : void
      {
         addEventListener(Event.ENTER_FRAME,scoreEvent);
      }
      
      protected function scoreEvent(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         _totalScore = Math.floor(Math.min(_totalScore + _addScore,Data.score_total));
         _levelScore = Math.floor(Math.min(_levelScore + _addScore,Data.score));
         if(null != _totalScoreTxt)
         {
            if(_totalScoreTxt.text != _totalScore.toString())
            {
               _totalScoreTxt.text = _totalScore.toString();
               _loc2_ = true;
            }
         }
         if(null != _levelScoreTxt)
         {
            if(_levelScoreTxt.text != _levelScore.toString())
            {
               _levelScoreTxt.text = _levelScore.toString();
               _loc2_ = true;
            }
         }
         if(!_loc2_)
         {
            removeEventListener(Event.ENTER_FRAME,scoreEvent);
         }
      }
      
      public function updateEvent() : void
      {
         ++_time;
      }
      
      protected function clickHD(param1:MouseEvent) : void
      {
         var array:Array = null;
         var event:MouseEvent = param1;
         Config.stage.focus = null;
         try
         {
            this[event.target.name]();
            ControlSound.addSound("SFX_按钮点击");
         }
         catch(e:ReferenceError)
         {
            try
            {
               array = event.target.name.split("_");
               this[array[0]](array);
               ControlSound.addSound("SFX_按钮点击");
            }
            catch(e:ReferenceError)
            {
            }
         }
      }
      
      protected function mouse_upHD(param1:MouseEvent) : void
      {
      }
      
      protected function mouse_downHD(param1:MouseEvent) : void
      {
      }
      
      protected function mouse_overHD(param1:MouseEvent) : void
      {
      }
      
      protected function mouse_outHD(param1:MouseEvent) : void
      {
      }
      
      protected function mouse_moveHD(param1:MouseEvent) : void
      {
      }
      
      protected function addUpdate() : void
      {
         manage.push_update(this);
      }
      
      protected function removeUpdate() : void
      {
         manage.splice_update(this);
      }
      
      protected function link(param1:Array) : void
      {
         var _loc3_:URLRequest = null;
         var _loc2_:String = String(param1[1]);
         switch(_loc2_)
         {
            case "moregames":
               _loc3_ = new URLRequest("http://www.miniclip.com/");
               navigateToURL(_loc3_,"_self");
               break;
            case "miniclip":
               _loc3_ = new URLRequest("http://www.miniclip.com/");
               navigateToURL(_loc3_,"_blank");
               break;
            default:
               _loc3_ = new URLRequest("http://www.freegameswow.com/");
               navigateToURL(_loc3_,"_blank");
         }
      }
      
      protected function highscores() : void
      {
         ControlStaticFunction.showHighScore();
      }
      
      protected function sethighscore(param1:Boolean = true) : void
      {
         ControlStaticFunction.setHighScore();
      }
      
      protected function miniLogo() : void
      {
         var _loc1_:URLRequest = new URLRequest("http://www.miniclip.com/");
         navigateToURL(_loc1_,"_blank");
      }
      
      protected function aboutus() : void
      {
      }
      
      protected function start() : void
      {
      }
      
      protected function help() : void
      {
      }
      
      protected function back() : void
      {
      }
      
      protected function close() : void
      {
      }
      
      protected function submit() : void
      {
      }
      
      protected function option() : void
      {
      }
      
      protected function menu() : void
      {
      }
      
      protected function next() : void
      {
      }
      
      protected function defaul() : void
      {
      }
      
      protected function low() : void
      {
      }
      
      protected function high() : void
      {
      }
      
      protected function medium() : void
      {
      }
      
      protected function yes() : void
      {
      }
      
      protected function no() : void
      {
      }
      
      protected function resume() : void
      {
      }
      
      protected function quit() : void
      {
      }
      
      protected function quick() : void
      {
      }
      
      protected function select(param1:Array) : void
      {
      }
      
      protected function lineup(param1:Array) : void
      {
      }
      
      protected function item(param1:Array) : void
      {
      }
      
      protected function skill(param1:Array) : void
      {
      }
      
      protected function buy(param1:Array) : void
      {
      }
      
      protected function mine(param1:Array) : void
      {
      }
      
      protected function W() : void
      {
      }
      
      protected function S() : void
      {
      }
      
      protected function A() : void
      {
      }
      
      protected function D() : void
      {
      }
      
      protected function J() : void
      {
      }
      
      protected function K() : void
      {
      }
      
      protected function TAB() : void
      {
      }
      
      protected function pause() : void
      {
      }
      
      protected function newgame() : void
      {
      }
      
      protected function loadgame() : void
      {
      }
      
      protected function addskill() : void
      {
      }
      
      protected function done() : void
      {
      }
      
      protected function credits() : void
      {
      }
      
      protected function easy() : void
      {
      }
      
      protected function normal() : void
      {
      }
      
      protected function hard() : void
      {
      }
      
      protected function player(param1:Array) : void
      {
      }
      
      protected function mission() : void
      {
         Config.document.addChild(new UI_MISSION(new (SwfLoader.getViewObjectByName(Language.language + "_ui_成就系统"))()));
         transition();
      }
      
      public function sureAction(param1:Boolean) : void
      {
      }
      
      protected function sound(param1:Boolean = false) : void
      {
         var onlyView:Boolean = param1;
         if(!onlyView)
         {
            Data.stopsound = !Data.stopsound;
         }
         if(null != _view["sound"])
         {
            if(Data.stopsound)
            {
               SoundObject.soundvolume(0);
               SoundObject.musicvolume(0);
               SoundMixer.soundTransform = new SoundTransform(0);
               try
               {
                  _view["sound"].gotoAndStop("select");
               }
               catch(e:ArgumentError)
               {
                  _view["sound"].stop();
               }
            }
            else
            {
               SoundObject.soundvolume(Data.sound_volume);
               SoundObject.musicvolume(Data.music_volume);
               SoundMixer.soundTransform = new SoundTransform(1);
               try
               {
                  _view["sound"].gotoAndStop("unSelect");
               }
               catch(e:ArgumentError)
               {
                  _view["sound"].stop();
               }
            }
         }
      }
      
      public function pauseAction(param1:Boolean = false) : void
      {
         var onlyView:Boolean = param1;
         if(!onlyView)
         {
            Data.pause = !Data.pause;
         }
         if(null != _view["pause"])
         {
            if(Data.pause)
            {
               try
               {
                  _view["pause"].gotoAndStop("select");
               }
               catch(e:ArgumentError)
               {
                  _view["pause"].stop();
               }
            }
            else
            {
               try
               {
                  _view["pause"].gotoAndStop("unSelect");
               }
               catch(e:ArgumentError)
               {
                  _view["pause"].stop();
               }
            }
         }
      }
      
      protected function transition() : void
      {
         var _loc1_:Number = 0;
         _loc1_ = Config.document.numChildren - 1;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         Config.document.addChild(new UINoise());
      }
      
      public function deleteMe() : void
      {
         removeEventListener(MouseEvent.MOUSE_OVER,mouse_overHD);
         removeEventListener(MouseEvent.MOUSE_OUT,mouse_outHD);
         removeEventListener(MouseEvent.MOUSE_MOVE,mouse_moveHD);
         removeEventListener(MouseEvent.MOUSE_DOWN,mouse_downHD);
         Config.stage.removeEventListener(MouseEvent.MOUSE_UP,mouse_upHD);
         removeEventListener(MouseEvent.CLICK,clickHD);
         if(parent)
         {
            parent.removeChild(this);
         }
         manage.splice(this);
      }
   }
}
