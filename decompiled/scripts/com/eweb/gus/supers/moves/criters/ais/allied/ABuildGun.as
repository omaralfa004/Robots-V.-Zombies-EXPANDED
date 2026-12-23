package com.eweb.gus.supers.moves.criters.ais.allied
{
   import com.eweb.gus.controls.ControlEffect;
   import com.eweb.gus.supers.moves.criters.ais.Allied;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.uis.uipanels.UI_INFO;
   import com.oaxoa.fx.Lightning;
   import com.oaxoa.fx.LightningFadeType;
   import flash.display.BlendMode;
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   
   public class ABuildGun extends Allied
   {
      
      public static var length:Number = 0;
       
      
      private var _ll:Lightning;
      
      private var _view_name:String;
      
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
         }
         gotoFrame("output");
      }
      
      override public function init() : void
      {
         super.init();
      }
      
      override protected function findFlySpeedAction() : Boolean
      {
         return false;
      }
      
      override public function updateEvent() : void
      {
         if(_view.currentLabel != "output")
         {
            super.updateEvent();
         }
         if(_view && _view.currentLabel == "output" && Boolean(_view.mc) && _view.mc.currentFrame == _view.mc.totalFrames)
         {
            _view.gotoAndStop("stand");
         }
         addLi();
         if(_ll)
         {
            _ll.update();
         }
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
         if(_view.currentLabel != "stand")
         {
            return;
         }
         if(!_view.mc)
         {
            return;
         }
         _ll = new Lightning(16777215,2);
         _ll.blendMode = BlendMode.ADD;
         _ll.childrenDetachedEnd = true;
         _ll.childrenLifeSpanMin = 0.1;
         _ll.childrenLifeSpanMax = 2;
         _ll.childrenMaxCount = 4;
         _ll.childrenMaxCountDecay = 0.5;
         _ll.steps = 150;
         _ll.alphaFadeType = LightningFadeType.TIP_TO_END;
         var _loc1_:GlowFilter = new GlowFilter();
         _loc1_.color = 16777215;
         _loc1_.strength = 3.5;
         _loc1_.quality = 3;
         _loc1_.blurX = _loc1_.blurY = 10;
         _ll.filters = [_loc1_];
         _ll.childrenProbability = 0.3;
         _ll.childrenDetachedEnd = false;
         _ll.alphaFadeType = LightningFadeType.GENERATION;
         _ll.killAllChildren();
         _ll.startX = -14;
         _ll.startY = -144;
         _ll.endX = -14;
         _ll.endY = -45;
         _ll.update();
         _view.addChild(_ll);
         _view.setChildIndex(_ll,_view.numChildren - 2);
      }
      
      override public function beBeaten(param1:TypeAttack) : void
      {
         super.beBeaten(param1);
         if(isDead())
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
            --length;
            ControlEffect.addEffect("特效_爆炸3",myX - 25,myY - 40,0,1);
            ControlEffect.addEffect("特效_爆炸3",myX - 25,myY - 155,0,1);
         }
         super.deleteMe();
      }
   }
}
