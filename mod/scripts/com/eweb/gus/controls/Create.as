package com.eweb.gus.controls
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.supers.Gold;
   import com.eweb.gus.supers.Goods;
   import com.eweb.gus.supers.Smog;
   import com.eweb.gus.supers.moves.Bullet;
   import com.eweb.gus.supers.moves.Criter;
   import com.eweb.gus.supers.moves.criters.AIControl;
   import com.eweb.gus.supers.moves.criters.PlanControl;
   import com.eweb.gus.supers.moves.criters.ais.Allied;
   import com.eweb.gus.supers.moves.criters.ais.Enemy;
   import com.eweb.gus.supers.moves.criters.ais.allied.ABuild;
   import com.eweb.gus.supers.moves.criters.ais.allied.ABuildGun;
   import com.eweb.gus.supers.moves.criters.ais.enemys.EBuild;
   import com.eweb.gus.supers.moves.criters.ais.enemys.EBuildGun;
   import com.eweb.gus.types.TypeBulletInfo;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import gs.TweenMax;
   import universals.gus.SwfLoader;
   
   public class Create
   {
       
      
      public function Create()
      {
         super();
      }
      
      public static function CBullet(param1:Array, param2:TypeBulletInfo) : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:String = param2.bullet_view_name;
         if(null != param2.bullet_view_name)
         {
            _loc3_ = new (SwfLoader.getViewObjectByName(param2.bullet_view_name))() as MovieClip;
         }
         else
         {
            _loc3_ = new MovieClip();
         }
         if(_loc4_ == null)
         {
            _loc4_ = "bullet_empty";
         }
         var _loc5_:Bullet;
         (_loc5_ = new Bullet(_loc3_,_loc4_,param2)).rotation = param2.bullet_anglez * 180 / Math.PI;
         if(param1[2] < 0)
         {
            param1[2] = Math.abs(param1[2]);
            param1[1] += param1[2] * 2;
         }
         _loc5_.moveXYZ(param1[0],param1[1],param1[2]);
         Data.cont_object.addChildAt(_loc5_,0);
      }
      
      public static function CAllied(param1:Array, param2:Boolean = false) : AIControl
      {
         var _loc4_:AIControl = null;
         var _loc3_:MovieClip = new (SwfLoader.getViewObjectByName(Level.getViewSymbol(param1[0])))() as MovieClip;
         switch(param1[1])
         {
            case "Person":
               _loc4_ = new Allied(_loc3_,param1[0]);
               ControlLevel.setCreate(param1[0]);
               ++Data.createEnemy;
               if(Data.createEnemy >= 10 && Data.createEnemy < 500)
               {
                  ControlLevel.medalAction(4);
               }
               else if(Data.createEnemy >= 500 && Data.createEnemy < 2000)
               {
                  ControlLevel.medalAction(5);
               }
               else if(Data.createEnemy >= 2000)
               {
                  ControlLevel.medalAction(6);
               }
               if(!param2 && !Allied.isExperimental(param1[0]))
               {
                  TweenMax.to(_loc3_,1,{"colorMatrixFilter":{"hue":220}});
               }
               else if(param2 && !Allied.isExperimental(param1[0]) && _loc4_ is Criter)
               {
                  (_loc4_ as Criter).setBundleTint(true);
               }
               break;
            case "Build":
               _loc4_ = new ABuild(_loc3_,param1[0]);
               break;
            case "BuildGun":
               _loc4_ = new ABuildGun(_loc3_,param1[0]);
               ++Data.createGun;
               if(Data.createGun >= 10)
               {
                  ControlLevel.medalAction(11);
               }
               else if(Data.createGun == 1)
               {
                  ControlLevel.medalAction(10);
               }
         }
         if(null != _loc4_)
         {
            _loc4_.moveXYZ(param1[2],param1[3],param1[4]);
            _loc4_.scaleX = param1[5];
            _loc4_.setAble(param1[6]);
            Data.cont_object.addChild(_loc4_);
         }
         if(param2)
         {
            _loc4_.gotoMove();
         }
         return _loc4_;
      }
      
      public static function CEnemy(param1:Array, param2:Boolean = false) : void
      {
         var view:MovieClip = null;
         var value:SuperObject = null;
         var info:Array = param1;
         var gotoMove:Boolean = param2;
         if(null != info[0])
         {
            view = new (SwfLoader.getViewObjectByName(Level.getViewSymbol(String(info[0]))))() as MovieClip;
         }
         switch(info[1])
         {
            case "Person":
               value = new Enemy(view,info[0]);
               break;
            case "Build":
               value = new EBuild(view,info[0]);
               break;
            case "BuildGun":
               value = new EBuildGun(view,info[0]);
         }
         if(null != value)
         {
            value.moveXYZ(info[2],info[3],info[4]);
            value.scaleX = info[5];
            if(info[0] == "Zombie_5" || info[0] == "Zombie_7")
            {
               Data.cont_object.addChild(value);
               new CountTime(10000,function():*
               {
                  if(value.parent && (info[0] != "Zombie_7" || value.myZ > 0))
                  {
                     Data.cont_ui.addChild(value);
                  }
               });
            }
            else
            {
               Data.cont_object.addChild(value);
            }
         }
         if(gotoMove)
         {
            value["gotoMove"]();
         }
      }
      
      public static function CGoods(param1:Array) : Sprite
      {
         var _loc3_:SuperObject = null;
         var _loc2_:MovieClip = new (SwfLoader.getViewObjectByName(Level.getViewSymbol(param1[0])))() as MovieClip;
         switch(param1[1])
         {
            case "Goods":
               _loc3_ = new Goods(_loc2_,param1[0]);
               break;
            case "Smog":
               _loc3_ = new Smog(_loc2_,param1[0]);
               break;
            case "Gold":
               _loc3_ = new Gold(_loc2_,param1[0]);
         }
         if(null != _loc3_)
         {
            _loc3_.moveXYZ(param1[2],param1[3],param1[4]);
            _loc3_.scaleX = param1[5];
            Data.cont_object.addChild(_loc3_);
         }
         return _loc3_;
      }
      
      public static function CGold(param1:Array) : void
      {
         var _loc3_:SuperObject = null;
         var _loc2_:MovieClip = new (SwfLoader.getViewObjectByName(param1[0]))() as MovieClip;
         switch(param1[1])
         {
            case "Gold":
               _loc3_ = new Gold(_loc2_,param1[0]);
         }
         if(null != _loc3_)
         {
            _loc3_.moveXYZ(param1[2],param1[3],param1[4]);
            _loc3_.scaleX = param1[5];
            Data.cont_object.addChild(_loc3_);
         }
      }
      
      public static function CPlane(param1:Array) : void
      {
         var _loc3_:SuperObject = null;
         var _loc2_:MovieClip = new (SwfLoader.getViewObjectByName(param1[0]))() as MovieClip;
         switch(param1[1])
         {
            case "Plane":
               _loc3_ = new PlanControl(_loc2_,param1[0]);
         }
         if(null != _loc3_)
         {
            _loc3_.moveXYZ(param1[2],param1[3],param1[4]);
            _loc3_.scaleX = param1[5];
            Data.cont_ui.addChild(_loc3_);
         }
      }
   }
}
