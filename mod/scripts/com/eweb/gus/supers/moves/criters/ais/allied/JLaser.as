package com.eweb.gus.supers.moves.criters.ais.allied
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.ControlStaticFunction;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.supers.moves.Criter;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.supers.moves.criters.ais.enemys.EBuild;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.types.TypeBulletInfo;
   import com.oaxoa.fx.Lightning;
   import com.oaxoa.fx.LightningFadeType;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.BlendMode;
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   import universals.gus.ControlManage;
   import universals.gus.SwfLoader;
   
   public class JLaser
   {
      
      public static const manage:ControlManage = new ControlManage("updateEvent");
       
      
      private var _model_1:MovieClip;
      
      private var _model_2:MovieClip;
      
      private var _ll:Lightning;

      private var _bm1:Bitmap;

      private var _bm2:Bitmap;

      private var _holder1:MovieClip;

      private var _holder2:MovieClip;

      private var _animTick:int = 0;
      
      public function JLaser()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         _model_1 = new (SwfLoader.getViewObjectByName("Enemy_8"))() as MovieClip;
         _model_2 = new (SwfLoader.getViewObjectByName("Enemy_8"))() as MovieClip;
         _model_1.gotoAndStop("walk");
         _model_2.gotoAndStop("walk");
         _model_1.x = -50;
         _model_2.x = -50;
         _model_1.y = 265;
         _model_2.y = 343;
         _model_1.scaleX = _model_1.scaleY = _model_2.scaleX = _model_2.scaleY = 0.5;
         _model_1.myY = 265;
         _model_2.myY = 343;
         manage.push(this);
         manage.push_update(this);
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
         _ll.endX = _model_2.x - 1;
         _ll.endY = _model_2.y - _model_2.height + 8;
         _ll.startX = _model_1.x - 1;
         _ll.startY = _model_1.y - _model_1.height + 8;
         _ll.update();
         _ll.myY = 266;
         Data.cont_object.addChildAt(_ll,0);
         Data.cont_object.addChildAt(_model_1,0);
         Data.cont_object.addChildAt(_model_2,0);
         _model_1.alpha = 0;
         _model_2.alpha = 0;
         _bm1 = new Bitmap();
         _bm2 = new Bitmap();
         _bm1.smoothing = false;
         _bm2.smoothing = false;
         _bm1.scaleX = _bm1.scaleY = _bm2.scaleX = _bm2.scaleY = 0.5;
         _holder1 = new MovieClip();
         _holder2 = new MovieClip();
         _holder1.myY = 265;
         _holder2.myY = 343;
         _holder1.addChild(_bm1);
         _holder2.addChild(_bm2);
         Data.cont_object.addChild(_holder1);
         Data.cont_object.addChild(_holder2);
         syncBitmaps();
      }

      private function syncBitmaps() : void
      {
         var frameBd:BitmapData = Criter.getFrameBitmap("Enemy_8_R","walk",_animTick);
         if(frameBd != null)
         {
            if(_bm1.bitmapData != frameBd)
            {
               _bm1.bitmapData = frameBd;
               _bm2.bitmapData = frameBd;
               _bm1.x = -frameBd.width * 0.25;
               _bm1.y = -(frameBd.height - Criter.getBottomPad("Enemy_8")) * 0.5;
               _bm2.x = -frameBd.width * 0.25;
               _bm2.y = -(frameBd.height - Criter.getBottomPad("Enemy_8")) * 0.5;
            }
         }
         if(_holder1 != null)
         {
            _holder1.x = _model_1.x;
            _holder1.y = _model_1.y;
         }
         if(_holder2 != null)
         {
            _holder2.x = _model_2.x;
            _holder2.y = _model_2.y;
         }
      }
      
      public function updateEvent() : void
      {
         _animTick++;
         _model_1.x += 2;
         _model_2.x += 2;
         syncBitmaps();
         if(_ll)
         {
            _ll.endX = _model_2.x - 3;
            _ll.endY = _model_2.y - _model_2.height + 10;
            _ll.startX = _model_1.x - 3;
            _ll.startY = _model_1.y - _model_1.height + 10;
            _ll.update();
         }
         attack();
         if(_model_1.x > 800)
         {
            deleteMe();
         }
      }
      
      private function attack() : void
      {
         var _loc2_:SuperObject = null;
         var _loc3_:TypeBulletInfo = null;
         var _loc4_:TypeAttack = null;
         if(_model_1.x > 650)
         {
            return;
         }
         var _loc1_:Array = ControlStaticFunction.getEnemyRef([Enemy]);
         for each(_loc2_ in _loc1_)
         {
            if(!_loc2_.isDead())
            {
               if(!_loc2_.isUnfind())
               {
                  if(!(_loc2_ as EBuild))
                  {
                     if(_loc2_.getState() != "fly")
                     {
                        if(Math.abs(_loc2_.myX - _model_1.x) <= 2)
                        {
                           _loc3_ = new TypeBulletInfo();
                           _loc3_.shoot_effect = null;
                           _loc3_.attack_hp = 100 * Data.enemyInfo.getAttackMul();
                           _loc3_.attack_area_radius = 20;
                           _loc3_.attack_shakeX = 3;
                           _loc3_.attack_shakeY = 1;
                           _loc3_.attack_shaketime = 5;
                           _loc3_.bullet_view_name = "Bullet_1";
                           _loc3_.move_type = 3;
                           (_loc4_ = ControlStaticFunction.bulletToAttack(_loc3_)).attack_white = 10;
                           _loc2_.beBeaten(_loc4_);
                        }
                     }
                  }
               }
            }
         }
      }
      
      public function deleteMe() : void
      {
         manage.splice(this);
         manage.splice_update(this);
         if(_ll)
         {
            _ll.kill();
         }
         if(Boolean(_ll) && Boolean(_ll.parent))
         {
            _ll.parent.removeChild(_ll);
         }
         if(Boolean(_model_1) && Boolean(_model_1.parent))
         {
            _model_1.parent.removeChild(_model_1);
         }
         if(Boolean(_model_2) && Boolean(_model_2.parent))
         {
            _model_2.parent.removeChild(_model_2);
         }
         if(Boolean(_holder1) && Boolean(_holder1.parent))
         {
            _holder1.parent.removeChild(_holder1);
         }
         if(Boolean(_holder2) && Boolean(_holder2.parent))
         {
            _holder2.parent.removeChild(_holder2);
         }
         _holder1 = null;
         _holder2 = null;
         _bm1 = null;
         _bm2 = null;
         _ll = null;
      }
   }
}
