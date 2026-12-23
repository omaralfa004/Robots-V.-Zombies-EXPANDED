package com.eweb.gus.uis.uipanels
{
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.controls.ControlSound;
   import com.eweb.gus.datas.Config;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Language;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.uis.UI;
   import flash.display.DisplayObject;
   import flash.display.GradientType;
   import flash.display.Shape;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import universals.gus.SwfLoader;
   
   public class UI_SELECT_LEVEL extends UI
   {
      
      public static var openWinterOnInit:Boolean = false;
      
      private var _winterBtn:SimpleButton;
      
      private var _modeBtn:SimpleButton;
      
      private var _winterHeader:Sprite;
      
      private var _inWinter:Boolean = false;
      
      private var _origPos:Array;
      
      private var _col1X:Number = 112;
      
      private var _col2X:Number = 298;
      
      private var _row2Y:Number = 219;
      
      private var _row3Y:Number = 285;
      
      private var _pillW:Number = 220;
      
      private var _pillH:Number = 44;
      
      public function UI_SELECT_LEVEL(param1:Sprite)
      {
         super(param1);
         ControlSound.addSound("SFX_开始背景",true,true);
         Config.stage.focus = null;
      }
      
      override public function init() : void
      {
         var i:int = 1;
         Data.sharedToData();
         super.init();
         _origPos = [];
         while(i <= Data.level_max)
         {
            var btn:DisplayObject = _view["select_" + i] as DisplayObject;
            if(null != btn)
            {
               _origPos[i] = {"x":btn.x,"y":btn.y};
            }
            i++;
         }
         if(_origPos[1] != null)
         {
            _col1X = _origPos[1].x;
         }
         if(_origPos[5] != null)
         {
            _col2X = _origPos[5].x;
         }
         if(_origPos[2] != null)
         {
            _row2Y = _origPos[2].y;
         }
         if(_origPos[3] != null)
         {
            _row3Y = _origPos[3].y;
         }
         var backObj:DisplayObject = _view["back"] as DisplayObject;
         var missionObj:DisplayObject = _view["mission"] as DisplayObject;
         var backRect:Rectangle = backObj != null ? backObj.getBounds(_view) : new Rectangle(488,374,220,44);
         var missionRect:Rectangle = missionObj != null ? missionObj.getBounds(_view) : new Rectangle(488,318,220,44);
         _pillW = Math.max(180,Math.round(backRect.width));
         _pillH = Math.max(36,Math.round(backRect.height));
         var pillX:Number = Math.round(backRect.x);
         var stepY:Number = Math.max(_pillH + 8,Math.round(backRect.y - missionRect.y));
         
         _winterBtn = buildSilverPillButton(_pillW,_pillH,"WINTER CITY",0x000000,4708351);
         _winterBtn.name = "winter_city_btn";
         _winterBtn.x = pillX;
         _winterBtn.y = Math.round(missionRect.y - stepY * 2);
         _winterBtn.addEventListener(MouseEvent.CLICK,onWinterBtnClick);
         addChild(_winterBtn);
         
         _modeBtn = new SimpleButton();
         _modeBtn.name = "c1_mode_toggle";
         _modeBtn.x = pillX;
         _modeBtn.y = Math.round(missionRect.y - stepY);
         _modeBtn.useHandCursor = true;
         _modeBtn.addEventListener(MouseEvent.CLICK,onModeBtnClick);
         addChild(_modeBtn);
         refreshModeButton();
         
         _winterHeader = buildWinterHeader();
         _winterHeader.visible = false;
         addChild(_winterHeader);
         
         if(openWinterOnInit)
         {
            openWinterOnInit = false;
            showCampaignTwo();
         }
         else
         {
            showCampaignOne();
         }
      }
      
      private function buildSilverPillButton(param1:Number, param2:Number, param3:String, param4:uint, param5:uint, param6:Boolean = false) : SimpleButton
      {
         var sb:SimpleButton = new SimpleButton();
         sb.useHandCursor = true;
         sb.upState = drawSilverPillState(param1,param2,param3,param4,0,param5,param6);
         sb.overState = drawSilverPillState(param1,param2,param3,param4,1,param5,param6);
         sb.downState = drawSilverPillState(param1,param2,param3,param4,2,param5,param6);
         sb.hitTestState = sb.upState;
         return sb;
      }
      
      private function refreshModeButton() : void
      {
         var isDefault:Boolean = Level.isTestV();
         var lbl:String = isDefault ? "DEFAULT" : "ORIGINAL GAME";
         var ink:uint = 0x000000;
         var glowCol:uint = isDefault ? 3461008 : 8949648;
         _modeBtn.upState = drawSilverPillState(_pillW,_pillH,lbl,ink,0,glowCol,!isDefault);
         _modeBtn.overState = drawSilverPillState(_pillW,_pillH,lbl,ink,1,glowCol,!isDefault);
         _modeBtn.downState = drawSilverPillState(_pillW,_pillH,lbl,ink,2,glowCol,!isDefault);
         _modeBtn.hitTestState = _modeBtn.upState;
      }
      
      private function drawSilverPillState(param1:Number, param2:Number, param3:String, param4:uint, param5:int, param6:uint, param7:Boolean = false) : Sprite
      {
         var s:Sprite = new Sprite();
         var r:Number = Math.round(param2 * 0.44);
         var mx:Matrix = new Matrix();
         mx.createGradientBox(param1,param2,Math.PI * 0.5);
         var colors:Array;
         if(param5 == 2)
         {
            colors = [10594480,8226701,11515575,14476005,15923450];
         }
         else if(param5 == 1)
         {
            colors = param7 ? [15923450,14541543,12173766,9476253,13489625] : [16777215,15856888,13686490,10463404,15528179];
         }
         else
         {
            colors = param7 ? [15396592,13883867,11449529,8884115,12765132] : [16777215,15199214,12699850,9410206,14476005];
         }
         var alphas:Array = [1,1,1,1,1];
         var ratios:Array = [0,64,126,144,255];
         s.graphics.lineStyle(1.5,1448222,1);
         s.graphics.beginGradientFill(GradientType.LINEAR,colors,alphas,ratios,mx);
         s.graphics.drawRoundRect(0.75,0.75,param1 - 1.5,param2 - 1.5,r * 2,r * 2);
         s.graphics.endFill();
         
         s.graphics.lineStyle(1,param5 == 1 ? 12708607 : 15923450,param5 == 2 ? 0.28 : 0.72);
         s.graphics.drawRoundRect(2,2,param1 - 4,param2 - 4,Math.max(4,r * 2 - 2),Math.max(4,r * 2 - 2));
         
         var filters:Array = [new DropShadowFilter(3,90,0,0.75,6,6,1.2)];
         if(param5 == 1)
         {
            filters.push(new GlowFilter(param6,0.45,10,10,1.6,1));
         }
         s.filters = filters;
         
         var tf:TextField = new TextField();
         var fmt:TextFormat = new TextFormat("Arial",14,param4,true,null,null,null,null,TextFormatAlign.CENTER);
         fmt.letterSpacing = 0.5;
         tf.defaultTextFormat = fmt;
         tf.autoSize = TextFieldAutoSize.LEFT;
         tf.selectable = false;
         tf.mouseEnabled = false;
         tf.text = param3;
         tf.x = Math.round(param1 * 0.5 - tf.width * 0.5) + (param5 == 2 ? 1 : 0);
         tf.y = Math.round(param2 * 0.5 - tf.height * 0.5) + (param5 == 2 ? 1 : 0);
         tf.filters = [new DropShadowFilter(1,90,16777215,0.48,0,1,1)];
         s.addChild(tf);
         return s;
      }
      
      private function buildWinterHeader() : Sprite
      {
         var wrap:Sprite = new Sprite();
         var label:String = "WINTER CITY";
         var maskSp:Sprite = new Sprite();
         var tf:TextField = new TextField();
         var fmt:TextFormat = new TextFormat("Impact",28,16777215,true,null,null,null,null,TextFormatAlign.CENTER);
         fmt.letterSpacing = 2.0;
         tf.defaultTextFormat = fmt;
         tf.autoSize = TextFieldAutoSize.LEFT;
         tf.selectable = false;
         tf.mouseEnabled = false;
         tf.text = label;
         maskSp.addChild(tf);
         
         var grad:Sprite = new Sprite();
         var mx:Matrix = new Matrix();
         mx.createGradientBox(tf.width + 8,tf.height + 4,Math.PI * 0.5);
         grad.graphics.beginGradientFill(GradientType.LINEAR,[16773832,16751662,14243850,16767370],[1,1,1,1],[0,105,155,255],mx);
         grad.graphics.drawRect(0,0,tf.width + 8,tf.height + 4);
         grad.graphics.endFill();
         
         grad.cacheAsBitmap = true;
         maskSp.cacheAsBitmap = true;
         grad.mask = maskSp;
         
         var titleGroup:Sprite = new Sprite();
         titleGroup.addChild(grad);
         titleGroup.addChild(maskSp);
         titleGroup.filters = [
            new GlowFilter(594719,1,4,4,8,2),
            new GlowFilter(4708351,0.55,10,10,1.4,1),
            new DropShadowFilter(2,90,0,0.9,3,3,1.4)
         ];
         titleGroup.x = -tf.width * 0.5;
         wrap.addChild(titleGroup);
         
         var lineW:Number = 320;
         var bar:Shape = new Shape();
         var lmx:Matrix = new Matrix();
         lmx.createGradientBox(lineW,3,0,-lineW * 0.5,0);
         bar.graphics.beginGradientFill(GradientType.LINEAR,[5097727,10085887,5097727],[0,0.95,0],[0,128,255],lmx);
         bar.graphics.drawRect(-lineW * 0.5,tf.height + 4,lineW,2);
         bar.graphics.endFill();
         wrap.addChild(bar);
         
         var gridCenterX:Number = 276;
         if(_view["select_1"] != null && _view["select_5"] != null)
         {
            var r1:Rectangle = _view["select_1"].getBounds(_view);
            var r5:Rectangle = _view["select_5"].getBounds(_view);
            gridCenterX = (r1.left + r5.right) * 0.5;
         }
         wrap.x = Math.round(gridCenterX);
         wrap.y = Math.max(114,Math.round(_row2Y - tf.height - 26));
         wrap.mouseEnabled = false;
         wrap.mouseChildren = false;
         return wrap;
      }
      
      private function showCampaignOne() : void
      {
         _inWinter = false;
         var i:int = 1;
         while(i <= Data.level_max)
         {
            var btn:DisplayObject = _view["select_" + i] as DisplayObject;
            if(null != btn)
            {
               btn.visible = true;
               if(_origPos[i] != null)
               {
                  btn.x = _origPos[i].x;
                  btn.y = _origPos[i].y;
               }
               setEnable("select_" + i,Data.level_lock >= i);
            }
            i++;
         }
         if(null != _view["mission"])
         {
            _view["mission"].visible = true;
         }
         _winterBtn.visible = true;
         _modeBtn.visible = true;
         _winterHeader.visible = false;
      }
      
      private function showCampaignTwo() : void
      {
         _inWinter = true;
         var slots:Array = [
            [_col1X,_row2Y],
            [_col2X,_row2Y],
            [_col1X,_row3Y],
            [_col2X,_row3Y]
         ];
         var i:int = 1;
         while(i <= Data.level_max)
         {
            var btn:DisplayObject = _view["select_" + i] as DisplayObject;
            if(null != btn)
            {
               if(i <= 4)
               {
                  btn.visible = true;
                  btn.x = slots[i - 1][0];
                  btn.y = slots[i - 1][1];
                  var targetLvl:int = Level.WINTER_LEVEL - 1 + i;
                  setEnable("select_" + i,Data.level_lock >= targetLvl || Level.isWinterDebugUnlocked());
               }
               else
               {
                  btn.visible = false;
               }
            }
            i++;
         }
         if(null != _view["mission"])
         {
            _view["mission"].visible = false;
         }
         _winterBtn.visible = false;
         _modeBtn.visible = false;
         _winterHeader.visible = true;
      }
      
      private function onWinterBtnClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         ControlSound.addSound("SFX_按钮点击");
         showCampaignTwo();
         transition();
      }
      
      private function onModeBtnClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         Level.setTestV(!Level.isTestV());
         refreshModeButton();
         ControlSound.addSound("SFX_按钮点击");
      }
      
      override protected function select(param1:Array) : void
      {
         var slot:int = int(param1[1]);
         Data.level = _inWinter ? Level.WINTER_LEVEL - 1 + slot : slot;
         ControlSYS.gameClear();
         ControlSYS.gameStart();
         transition();
         deleteMe();
      }
      
      override protected function back() : void
      {
         if(_inWinter)
         {
            showCampaignOne();
            transition();
            return;
         }
         Config.document.addChildAt(new UI_START(new (SwfLoader.getViewObjectByName(Language.language + "_ui_开始"))()),0);
         transition();
         deleteMe();
      }
      
      override public function deleteMe() : void
      {
         if(null != _winterBtn)
         {
            _winterBtn.removeEventListener(MouseEvent.CLICK,onWinterBtnClick);
         }
         if(null != _modeBtn)
         {
            _modeBtn.removeEventListener(MouseEvent.CLICK,onModeBtnClick);
         }
         super.deleteMe();
      }
   }
}
