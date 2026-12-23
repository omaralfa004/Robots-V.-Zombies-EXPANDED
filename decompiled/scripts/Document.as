package
{
   import com.eweb.gus.controls.ControlStaticFunction;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.uis.uipanels.UI_LOAD;
   import com.eweb.gus.uis.uipanels.UI_START;
   import com.miniclip.MiniclipGameManager;
   import com.miniclip.events.GameManagerEvent;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.StageScaleMode;
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import flash.text.TextField;
   import universals.gus.DefinedEvent;
   import universals.gus.SwfLoader;
   
   public class Document extends MovieClip
   {
       
      
      private var _loadinfo:MovieClip;
      
      private var _sitelock:Sprite;
      
      public function Document()
      {
         super();
         if(stage)
         {
            init();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,init);
         }
      }
      
      private function checkDomainAndStartGame(param1:Event = null) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,checkDomainAndStartGame);
         MiniclipGameManager.addEventListener(GameManagerEvent.GAME_READY,handleGameManagerReady);
         MiniclipGameManager.init(stage);
      }
      
      private function handleGameManagerReady(param1:Event) : void
      {
         MiniclipGameManager.removeEventListener(GameManagerEvent.GAME_READY,handleGameManagerReady);
         if(MiniclipGameManager.services.validateLocation())
         {
            init();
            Data.isCanCalledMiniclip = true;
         }
      }
      
      public function uiLoad() : void
      {
         trace_text("SiteLock >" + ControlStaticFunction.allowSite(stage,["flashgamelicense.com","freegameswow.com",""]));
         if(ControlStaticFunction.allowSite(stage,["flashgamelicense.com","freegameswow.com","miniclip.com","developers.miniclip.com"]))
         {
            if(null != _sitelock)
            {
               if(null != _sitelock.parent)
               {
                  _sitelock.parent.removeChild(_sitelock);
               }
            }
            _sitelock = null;
            loadAsset();
         }
         else if(null != _sitelock)
         {
            _sitelock.x = _sitelock.y = 0;
         }
      }
      
      private function trace_text(param1:*) : void
      {
         var _loc2_:TextField = null;
         if(null != _loadinfo)
         {
            _loc2_ = _loadinfo["trace_text"];
            if(null != _loc2_)
            {
               if(null != param1)
               {
                  _loc2_.appendText("-->:   ");
                  _loc2_.appendText(param1.toString());
                  _loc2_.appendText("\n");
               }
            }
         }
      }
      
      private function uiloadHD(param1:Event) : void
      {
         if(null != _loadinfo)
         {
            _loadinfo["loadscroll"].scaleX = SwfLoader.isPercent / 100;
         }
      }
      
      private function progressHD(param1:ProgressEvent) : void
      {
         var _loc2_:LoaderInfo = null;
         if(null != param1)
         {
            _loc2_ = param1.target as LoaderInfo;
            _loadinfo["loadscroll"].scaleX = _loc2_.bytesLoaded / _loc2_.bytesTotal;
            _loadinfo["txt"].text = (Math.round(_loc2_.bytesLoaded / _loc2_.bytesTotal * 10000) / 100).toString();
            if(loaderInfo.bytesTotal <= loaderInfo.bytesLoaded)
            {
               completeHD(param1);
            }
         }
         else
         {
            _loadinfo["loadscroll"].scaleX = 1;
            _loadinfo["txt"].text = (100).toString();
         }
      }
      
      private function completeHD(param1:Event) : void
      {
         var _loc2_:LoaderInfo = null;
         if(null != param1)
         {
            _loc2_ = param1.target as LoaderInfo;
            _loc2_.removeEventListener(ProgressEvent.PROGRESS,progressHD);
            _loc2_.removeEventListener(Event.COMPLETE,completeHD);
         }
         _loadinfo["txt"].text = (100).toString();
         loadAsset();
         if(null != _loadinfo)
         {
            SwfLoader.text = _loadinfo["txt"];
            _loadinfo["txt"].text = (100).toString();
         }
         trace_text("Asset" + " load.");
      }
      
      private function init(param1:Event = null) : void
      {
         Config.stage = stage;
         Config.document = this;
         Config.frameRate = stage.frameRate;
         stage.scaleMode = StageScaleMode.NO_SCALE;
         loadAsset();
      }
      
      private function loadAsset() : void
      {
         Config.document.addChildAt(new UI_START(new (SwfLoader.getViewObjectByName(Language.language + "_ui_开始"))()),0);
         Data.sharedToData();
      }
      
      private function swfloaderHD(param1:Event = null) : void
      {
         MiniclipGameManager.addEventListener(GameManagerEvent.GAME_READY,handleGameManagerReady);
         MiniclipGameManager.init(stage);
         if(null != param1)
         {
            param1.target.removeEventListener(DefinedEvent.LOAD_ALL_COMPLETE,swfloaderHD);
         }
         removeEventListener(Event.ENTER_FRAME,uiloadHD);
         if(_loadinfo != null)
         {
            Config.document.addChildAt(new UI_LOAD(_loadinfo),0);
            _loadinfo = null;
         }
         else
         {
            Config.document.addChildAt(new UI_START(new (SwfLoader.getViewObjectByName(Language.language + "_ui_开始"))()),0);
         }
         if(SwfLoader.text.parent == this)
         {
            removeChild(SwfLoader.text);
         }
      }
   }
}
