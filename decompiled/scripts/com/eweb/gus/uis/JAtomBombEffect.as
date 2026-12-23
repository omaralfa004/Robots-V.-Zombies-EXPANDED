package com.eweb.gus.uis
{
   import com.eweb.gus.controls.ControlStaticFunction;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.types.TypeBulletInfo;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import universals.gus.SwfLoader;
   
   public class JAtomBombEffect
   {
      
      public static var atomBomb:JAtomBombEffect;
       
      
      private var _model:MovieClip;
      
      private var _effect:MovieClip;
      
      public function JAtomBombEffect()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         var _loc1_:Class = SwfLoader.getViewObjectByName("原子弹特效");
         _model = new _loc1_();
         Data.cont_object.addChildAt(_model,0);
         _model.x = 377;
         _model.y = 295;
         _model.buttonMode = true;
         _model.addEventListener(MouseEvent.CLICK,mouseClick);
         atomBomb = this;
      }
      
      private function mouseClick(param1:MouseEvent) : void
      {
         _model.buttonMode = false;
         _model.removeEventListener(MouseEvent.CLICK,mouseClick);
         _model.parent.removeChild(_model);
         _model = null;
         var _loc2_:Class = SwfLoader.getViewObjectByName("特效_原子弹");
         _effect = new _loc2_();
         Data.cont_ui.addChildAt(_effect,0);
         _effect.play();
         _effect.x = 377;
         _effect.y = 295;
         _effect.addFrameScript(_effect.totalFrames - 1,attack);
      }
      
      private function attack() : void
      {
         var _loc3_:TypeBulletInfo = null;
         var _loc4_:TypeAttack = null;
         var _loc1_:Array = Enemy.manage.item;
         var _loc2_:int = int(_loc1_.length - 1);
         while(_loc2_ >= 0)
         {
            if(_loc1_[_loc2_].getName() == "Zombie_6")
            {
               _loc3_ = new TypeBulletInfo();
               _loc3_.attack_hp = _loc1_[_loc2_].getHealthHP() - 1000;
               _loc3_.attack_area_radius = 20;
               _loc3_.attack_shakeX = 3;
               _loc3_.attack_shaketime = 5;
               _loc3_.attack_shakeY = 1;
               _loc3_.bullet_view_name = "Bullet_1";
               _loc3_.move_type = 3;
               (_loc4_ = ControlStaticFunction.bulletToAttack(_loc3_)).attack_white = 10;
               _loc1_[_loc2_].beBeaten(_loc4_);
            }
            _loc2_--;
         }
         deleteMe();
      }
      
      public function deleteMe() : void
      {
         if(!atomBomb)
         {
            return;
         }
         if(_model)
         {
            _model.removeEventListener(MouseEvent.CLICK,mouseClick);
            if(_model.parent)
            {
               _model.parent.removeChild(_model);
            }
            _model = null;
         }
         if(_effect)
         {
            _effect.stop();
            if(_effect.parent)
            {
               _effect.parent.removeChild(_effect);
            }
            _effect = null;
         }
         atomBomb = null;
      }
   }
}
