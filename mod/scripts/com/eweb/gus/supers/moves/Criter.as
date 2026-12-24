package com.eweb.gus.supers.moves
{
   import com.eweb.gus.SuperObject;
   import com.eweb.gus.controls.ControlEffect;
   import com.eweb.gus.controls.ControlSYS;
   import com.eweb.gus.controls.ControlStaticFunction;
   import com.eweb.gus.controls.CountTime;
   import com.eweb.gus.controls.Create;
   import com.eweb.gus.datas.Data;
   import com.eweb.gus.datas.DesignInfoAttack;
   import com.eweb.gus.datas.Level;
   import com.eweb.gus.map.Map2$5D;
   import com.eweb.gus.supers.Moves;
   import com.eweb.gus.supers.moves.criters.ais.allied.ABuild;
   import com.eweb.gus.supers.moves.criters.ais.enemys.EBuild;
   import com.eweb.gus.types.TypeAttack;
   import com.eweb.gus.types.TypeBulletInfo;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.filters.GlowFilter;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import universals.gus.NumberObject;
   
   public class Criter extends Moves
   {
      private static const UNIT_SHEETS:Object = {
         "Enemy_1":["machine_gunner",68,60,8,8,1,0],
         "Enemy_2":["shield_soldier",68,62,8,8,1,0],
         "Enemy_3":["goliath",96,84,8,8,1,0],
         "Enemy_4":["missile_vehicle",132,96,8,8,1,0],
         "Enemy_5":["anti_air_infantry",96,74,8,8,0,0],
         "Enemy_6":["tank",156,114,8,8,0,0],
         "Enemy_7":["mortar_soldier",88,76,8,8,0,0],
         "Enemy_8":["blade_soldier",88,66,8,8,0,0],
         "Enemy_10":["suicide_bomber",104,66,8,8,0,0],
         "Enemy_11":["super_charger",96,80,10,8,1,0],
         "Enemy_12":["assassin",86,72,8,8,1,0],
         "Enemy_13":["mobile_fortress",152,102,8,8,0,1],
         "Enemy_14":["axe_vanguard",78,79,10,8,0,0],
         "Enemy_15":["vehicle_platoon",204,104,8,12,0,0],
         "Zombie_1":["base_zombie",48,38,8,8,0,0],
         "Zombie_2":["wraith",54,42,8,8,0,0],
         "Zombie_3":["nightmare",62,52,8,8,0,0],
         "Zombie_4":["brute",72,60,8,8,0,0],
         "Zombie_4_T2":["brute_t2",72,60,8,8,0,0],
         "Zombie_5":["aerial_zombie",58,52,8,8,0,0],
         "Zombie_6":["boss_tank",180,132,8,8,0,0],
         "Zombie_7":["aerial_zombie_2",64,72,8,8,0,0]
      };

      private static const T2_UNITS:Array = ["Zombie_1","Zombie_2","Zombie_3","Zombie_5","Zombie_6","Zombie_7"];
      private static const PURPLE_UNITS:Array = ["Enemy_1","Enemy_2","Enemy_3","Enemy_4","Enemy_5","Enemy_6","Enemy_7","Enemy_8"];
      private static const MARK_FILTERS:Array = [new GlowFilter(16721960,0.95,8,8,3)];
      private static const TELEPORT_FILTERS:Array = [new GlowFilter(6745855,0.9,8,8,2)];
      private static const CHARGE_FILTERS:Array = [new GlowFilter(6750207,0.9,8,8,3,1)];
      private static const EMPTY_FILTERS:Array = [];
      private static const IDENTITY_CT:ColorTransform = new ColorTransform();
      private static const ZERO_PT:Point = new Point(0,0);

      private static const BOTTOM_PAD:Object = {
         "Enemy_1":6,
         "Enemy_2":6,
         "Enemy_3":6,
         "Enemy_4":8,
         "Enemy_5":6,
         "Enemy_6":12,
         "Enemy_7":6,
         "Enemy_8":6,
         "Enemy_10":6,
         "Enemy_11":6,
         "Enemy_12":6,
         "Enemy_13":8,
         "Enemy_14":6,
         "Enemy_15":6,
         "Zombie_1":4,
         "Zombie_2":4,
         "Zombie_3":4,
         "Zombie_4":4,
         "Zombie_4_T2":4,
         "Zombie_5":4,
         "Zombie_6":6,
         "Zombie_7":8,
         "Zombie_8":13,
         "Zombie_9":4,
         "Zombie_10":5,
         "Zombie_11":5
      };

      private static const TOTAL_FRAMES:Object = {
         "Enemy_1":{"s_attack1":23,"q_attack1":21,"c_attack1":23,"throw1":25,"s_die1":24},
         "Enemy_2":{"s_attack1":23,"q_attack1":21,"c_attack1":23,"throw1":30,"s_die1":24},
         "Enemy_3":{"s_attack1":40,"q_attack1":60,"c_attack1":20,"throw1":30,"s_die1":24},
         "Enemy_4":{"s_attack1":107,"c_attack1":33,"c_attack2":33,"s_die1":24},
         "Enemy_5":{"s_attack1":95,"c_attack1":95,"q_attack1":80,"s_die1":24},
         "Enemy_6":{"s_attack1":75,"q_attack1":64,"s_die1":24},
         "Enemy_7":{"s_attack1":104,"q_attack1":104,"c_attack1":104,"s_die1":24},
         "Enemy_8":{"s_attack1":32,"s_die1":24},
         "Enemy_10":{"s_attack1":32,"s_die1":24},
         "Enemy_11":{"s_attack1":20,"q_attack1":20,"c_attack1":20,"s_die1":24},
         "Enemy_12":{"s_attack1":16,"s_die1":24},
         "Enemy_13":{"s_attack1":75,"q_attack1":64,"s_die1":24},
         "Enemy_14":{"s_attack1":32,"s_die1":24},
         "Enemy_15":{"s_attack1":75,"q_attack1":64,"s_die1":24},
         "Zombie_1":{"s_attack1":60,"s_die1":25},
         "Zombie_2":{"s_attack1":50,"s_die1":27},
         "Zombie_3":{"s_attack1":37,"s_die1":9},
         "Zombie_4":{"s_attack1":40,"s_die1":28},
         "Zombie_4_T2":{"s_attack1":40,"s_die1":28},
         "Zombie_5":{"s_attack1":100,"s_die1":17},
         "Zombie_6":{"s_attack1":55,"s_attack2":60,"s_attack3":121,"s_die1":17},
         "Zombie_7":{"s_attack1":100,"s_die1":17},
         "Zombie_8":{"s_attack1":48,"s_die1":36},
         "Zombie_9":{"s_attack1":48,"s_die1":28},
         "Zombie_10":{"s_attack1":32,"s_die1":32},
         "Zombie_11":{"s_attack1":32,"s_die1":28}
      };

      private static const MODULAR_SHEETS:Object = {};
      private static const WINTER_MODULAR_SHEETS:Object = {
         "Zombie_1":["frostbite_winter",48,38,8,8,["imperial_captain_torn","shinel_greatcoat","tattered_gymnasterka","naval_frost_coat"],["ushanka_burgundy","officer_cap","papakha_fur","steel_helmet"]],
         "Zombie_1_T2":["frostbite_t2_winter",48,38,8,8,["imperial_captain_torn","shinel_greatcoat","tattered_gymnasterka","naval_frost_coat"],["ushanka_burgundy","officer_cap","papakha_fur","steel_helmet"]],
         "Zombie_2":["wraith_winter",54,42,8,8,["arctic_white_fur","timber_wolf_pelt","glacial_frostbite"],[]],
         "Zombie_2_T2":["wraith_t2_winter",54,42,8,8,["crimson_frost_pelt","obsidian_wolf_pelt","blood_glacier_pelt"],[]],
         "Zombie_3":["nightmare_winter",62,52,8,8,["arctic_white_fur","timber_wolf_pelt","glacial_frostbite"],[]],
         "Zombie_3_T2":["nightmare_t2_winter",62,52,8,8,["crimson_frost_pelt","obsidian_wolf_pelt","blood_glacier_pelt"],[]],
         "Zombie_4":["brute_winter",72,60,8,8,["imperial_captain_uniform","russian_shinel_greatcoat","imperial_guards_tunic"],["ushanka_burgundy","officer_cap","papakha_fur"]],
         "Zombie_4_T2":["brute_t2_winter",72,60,8,8,["imperial_captain_uniform","russian_shinel_greatcoat","imperial_guards_tunic"],["ushanka_burgundy","officer_cap","papakha_fur"]],
         "Zombie_5":["aerial_zombie_winter",58,52,8,8,["arctic_white_fur","timber_wolf_pelt","glacial_frostbite"],[]],
         "Zombie_5_T2":["aerial_zombie_t2_winter",58,52,8,8,["crimson_frost_pelt","obsidian_wolf_pelt","blood_glacier_pelt"],[]],
         "Zombie_7":["aerial_zombie_2_winter",64,72,8,8,["arctic_white_fur","timber_wolf_pelt","glacial_frostbite"],[]],
         "Zombie_7_T2":["aerial_zombie_2_t2_winter",64,72,8,8,["crimson_frost_pelt","obsidian_wolf_pelt","blood_glacier_pelt"],[]]
      };
      private static var _cache:Object = {};
      private static var _modularRaw:Object = {};
      private static var _preloaded:Boolean = false;

      public static function hasUnit(param1:String) : Boolean
      {
         return UNIT_SHEETS[param1] != null || MODULAR_SHEETS[param1] != null || WINTER_MODULAR_SHEETS[param1] != null || param1 == "Zombie_8" || param1 == "Zombie_9" || param1 == "Zombie_10" || param1 == "Zombie_11";
      }

      public static function isRobotUnit(param1:String) : Boolean
      {
         return hasUnit(param1) && param1.indexOf("Enemy_") == 0;
      }

      public static function getBottomPad(param1:String) : Number
      {
         return BOTTOM_PAD[param1] != null ? Number(BOTTOM_PAD[param1]) : 6;
      }

      public static function preloadAll() : void
      {
         var unitKey:String = null;
         var spec:Array = null;
         if(_preloaded)
         {
            return;
         }
         _preloaded = true;
         for(unitKey in UNIT_SHEETS)
         {
            spec = UNIT_SHEETS[unitKey] as Array;
            loadSheet(unitKey,"sprites/" + spec[0] + "/sheet.png?v=19",spec);
         }
         for each(unitKey in T2_UNITS)
         {
            spec = UNIT_SHEETS[unitKey] as Array;
            loadSheet(unitKey + "_T2","sprites/" + spec[0] + "/sheet_t2.png?v=14",spec);
         }
         for each(unitKey in PURPLE_UNITS)
         {
            spec = UNIT_SHEETS[unitKey] as Array;
            loadSheet(unitKey + "_P","sprites/" + spec[0] + "/sheet_purple.png?v=13",spec);
         }
         spec = UNIT_SHEETS["Enemy_8"] as Array;
         loadSheet("Enemy_8_R","sprites/" + spec[0] + "/sheet_red.png?v=13",spec);
         for(unitKey in MODULAR_SHEETS)
         {
            spec = MODULAR_SHEETS[unitKey] as Array;
            loadModularUnit(unitKey,spec);
         }
         for(unitKey in WINTER_MODULAR_SHEETS)
         {
            spec = WINTER_MODULAR_SHEETS[unitKey] as Array;
            loadModularUnit("W_" + unitKey,spec);
         }
         loadSiberianBoss();
         loadBruteBoss();
         loadZombieGeneral();
         loadUssrSupport();
      }

      private static function loadBruteBoss() : void
      {
         _cache["Zombie_9"] = {};
         loadHorizontalStrip("Zombie_9","sprites/brute_boss_winter/stand_sheet.png?v=14","stand",4,72,60,false);
         loadHorizontalStrip("Zombie_9","sprites/brute_boss_winter/walk_sheet.png?v=14","walk",12,72,60,false);
         loadHorizontalStrip("Zombie_9","sprites/brute_boss_winter/attack_sheet.png?v=15","s_attack1",12,72,60,false);
         loadHorizontalStrip("Zombie_9","sprites/brute_boss_winter/death_sheet.png?v=14","s_die1",8,72,60,false);
      }

      private static function loadSiberianBoss() : void
      {
         _cache["Zombie_8"] = {};
         loadHorizontalStrip("Zombie_8","sprites/siberian_monstrosity/stand_sheet.png?v=1","stand",8,200,144,true);
         loadHorizontalStrip("Zombie_8","sprites/siberian_monstrosity/walk_sheet.png?v=1","walk",12,200,144,true);
         loadHorizontalStrip("Zombie_8","sprites/siberian_monstrosity/ground_smash_sheet.png?v=1","s_attack1",12,200,144,true);
         loadHorizontalStrip("Zombie_8","sprites/siberian_monstrosity/death_sheet.png?v=1","s_die1",12,200,144,true);
      }

      private static function loadZombieGeneral() : void
      {
         _cache["Zombie_10"] = {};
         loadHorizontalStrip("Zombie_10","sprites/zombie_general_winter/stand_sheet.png?v=1","stand",4,112,96,true);
         loadHorizontalStrip("Zombie_10","sprites/zombie_general_winter/walk_sheet.png?v=1","walk",8,112,96,true);
         loadHorizontalStrip("Zombie_10","sprites/zombie_general_winter/attack_sheet.png?v=1","s_attack1",8,112,96,true);
         loadHorizontalStrip("Zombie_10","sprites/zombie_general_winter/summon_sheet.png?v=1","summon",8,112,96,true);
         loadHorizontalStrip("Zombie_10","sprites/zombie_general_winter/death_sheet.png?v=1","s_die1",8,112,96,true);
      }

      private static function loadUssrSupport() : void
      {
         _cache["Zombie_11"] = {};
         loadHorizontalStrip("Zombie_11","sprites/ussr_support_winter/stand_sheet.png?v=1","stand",4,80,60,true);
         loadHorizontalStrip("Zombie_11","sprites/ussr_support_winter/walk_sheet.png?v=1","walk",8,80,60,true);
         loadHorizontalStrip("Zombie_11","sprites/ussr_support_winter/attack_sheet.png?v=1","s_attack1",8,80,60,true);
         loadHorizontalStrip("Zombie_11","sprites/ussr_support_winter/death_sheet.png?v=1","s_die1",8,80,60,true);
      }

      private static function loadHorizontalStrip(param1:String, param2:String, param3:String, param4:int, param5:int, param6:int, param7:Boolean) : void
      {
         var cacheKey:String = param1;
         var url:String = param2;
         var prefix:String = param3;
         var count:int = param4;
         var cw:int = param5;
         var ch:int = param6;
         var flipX:Boolean = param7;
         var ldr:Loader = new Loader();
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            try
            {
               var src:BitmapData = ldr.content["bitmapData"] as BitmapData;
               if(src == null)
               {
                  return;
               }
               var bucket:Object = _cache[cacheKey];
               var rect:Rectangle = new Rectangle(0,0,cw,ch);
               var temp:BitmapData = flipX ? new BitmapData(cw,ch,true,0) : null;
               var flipMat:Matrix = flipX ? new Matrix(-1,0,0,1,cw,0) : null;
               var i:int = 1;
               while(i <= count)
               {
                  rect.x = (i - 1) * cw;
                  rect.y = 0;
                  var frameBd:BitmapData = new BitmapData(cw,ch,true,0);
                  if(flipX)
                  {
                     temp.fillRect(temp.rect,0);
                     temp.copyPixels(src,rect,ZERO_PT);
                     frameBd.draw(temp,flipMat);
                  }
                  else
                  {
                     frameBd.copyPixels(src,rect,ZERO_PT);
                  }
                  bucket[prefix + "_" + i] = frameBd;
                  i++;
               }
               if(temp != null)
               {
                  temp.dispose();
               }
            }
            catch(e:Error)
            {
            }
         });
         ldr.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
         {
         });
         ldr.load(new URLRequest(url));
      }

      private static function loadModularUnit(param1:String, param2:Array) : void
      {
         var unitKey:String = param1;
         var spec:Array = param2;
         var folder:String = String(spec[0]);
         var outfits:Array = spec[5] as Array;
         var hats:Array = spec[6] as Array;
         var state:Object = {
            "spec":spec,
            "body":null,
            "outfits":[],
            "hats":[]
         };
         _modularRaw[unitKey] = state;
         loadModularBitmap("sprites/" + folder + "/body.png?v=12",function(bd:BitmapData):void
         {
            state["body"] = bd;
            rebuildModularVariants(unitKey);
         });
         var oi:int = 0;
         while(oi < outfits.length)
         {
            state["outfits"].push(null);
            loadModularSlot(unitKey,state["outfits"],oi,"sprites/" + folder + "/outfits/" + outfits[oi] + ".png?v=12");
            oi++;
         }
         var hi:int = 0;
         while(hi < hats.length)
         {
            state["hats"].push(null);
            loadModularSlot(unitKey,state["hats"],hi,"sprites/" + folder + "/hats/" + hats[hi] + ".png?v=8");
            hi++;
         }
      }

      private static function loadModularSlot(param1:String, param2:Array, param3:int, param4:String) : void
      {
         var unitKey:String = param1;
         var arr:Array = param2;
         var idx:int = param3;
         loadModularBitmap(param4,function(bd:BitmapData):void
         {
            arr[idx] = bd;
            rebuildModularVariants(unitKey);
         });
      }

      private static function loadModularBitmap(param1:String, param2:Function) : void
      {
         var url:String = param1;
         var onDone:Function = param2;
         var ldr:Loader = new Loader();
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            try
            {
               var bd:BitmapData = ldr.content["bitmapData"] as BitmapData;
               if(bd != null)
               {
                  onDone(bd);
               }
            }
            catch(e:Error)
            {
            }
         });
         ldr.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
         {
         });
         ldr.load(new URLRequest(url));
      }

      private static function rebuildModularVariants(param1:String) : void
      {
         var state:Object = _modularRaw[param1];
         if(state == null || state["body"] == null)
         {
            return;
         }
         var bodyBd:BitmapData = state["body"] as BitmapData;
         var spec:Array = state["spec"] as Array;
         var cw:int = int(spec[1]);
         var ch:int = int(spec[2]);
         var walkN:int = int(spec[3]);
         var dieN:int = int(spec[4]);
         var outfits:Array = state["outfits"] as Array;
         var hats:Array = state["hats"] as Array;
         var totalSlots:int = 4 + walkN + 8 + dieN;
         var bandH:int = int(Math.ceil(totalSlots / 8)) * ch;
         var oCount:int = outfits.length > 0 ? outfits.length : 1;
         var hCount:int = hats.length > 0 ? hats.length : 1;
         var oi:int = 0;
         while(oi < oCount)
         {
            var outfitBd:BitmapData = outfits.length > 0 ? (outfits[oi] as BitmapData) : null;
            if(outfits.length > 0 && outfitBd == null)
            {
               oi++;
               continue;
            }
            var hi:int = 0;
            while(hi < hCount)
            {
               var hatBd:BitmapData = hats.length > 0 ? (hats[hi] as BitmapData) : null;
               if(hats.length > 0 && hatBd == null)
               {
                  hi++;
                  continue;
               }
               var comboKey:String = param1 + "_m_" + oi + "_" + hi;
               if(_cache[comboKey] == null)
               {
                  var bucket:Object = {};
                  var rect:Rectangle = new Rectangle(0,0,cw,ch);
                  var slot:int = 0;
                  var i:int = 1;
                  while(i <= 4)
                  {
                     sliceModularFrame(bodyBd,outfitBd,hatBd,bucket,"stand_" + i,slot++,cw,ch,bandH,rect);
                     i++;
                  }
                  i = 1;
                  while(i <= walkN)
                  {
                     sliceModularFrame(bodyBd,outfitBd,hatBd,bucket,"walk_" + i,slot++,cw,ch,bandH,rect);
                     i++;
                  }
                  i = 1;
                  while(i <= 8)
                  {
                     sliceModularFrame(bodyBd,outfitBd,hatBd,bucket,"s_attack1_" + i,slot++,cw,ch,bandH,rect);
                     i++;
                  }
                  i = 1;
                  while(i <= dieN)
                  {
                     sliceModularFrame(bodyBd,outfitBd,hatBd,bucket,"s_die1_" + i,slot++,cw,ch,bandH,rect);
                     i++;
                  }
                  _cache[comboKey] = bucket;
                  if(_cache[param1] == null)
                  {
                     _cache[param1] = bucket;
                  }
               }
               hi++;
            }
            oi++;
         }
      }

      private static function sliceModularFrame(param1:BitmapData, param2:BitmapData, param3:BitmapData, param4:Object, param5:String, param6:int, param7:int, param8:int, param9:int, param10:Rectangle) : void
      {
         var col:int = param6 % 8;
         var row:int = int(param6 / 8);
         var fx:int = col * param7;
         var fy:int = row * param8;
         var frameBd:BitmapData = new BitmapData(param7,param8,true,0);
         // Band 0: far limbs + far sleeve/trousers
         param10.x = fx;
         param10.y = fy;
         frameBd.copyPixels(param1,param10,ZERO_PT,null,null,true);
         if(param2 != null)
         {
            frameBd.copyPixels(param2,param10,ZERO_PT,null,null,true);
         }
         // Band 1: torso + near leg + coat torso/near pants
         param10.y = param9 + fy;
         frameBd.copyPixels(param1,param10,ZERO_PT,null,null,true);
         if(param2 != null)
         {
            frameBd.copyPixels(param2,param10,ZERO_PT,null,null,true);
         }
         // Band 2: head + hat locked cleanly above collar
         param10.y = param9 * 2 + fy;
         frameBd.copyPixels(param1,param10,ZERO_PT,null,null,true);
         if(param3 != null)
         {
            param10.y = fy;
            frameBd.copyPixels(param3,param10,ZERO_PT,null,null,true);
         }
         // Band 3: foreground arm/ice block + near sleeve cuff
         param10.y = param9 * 3 + fy;
         frameBd.copyPixels(param1,param10,ZERO_PT,null,null,true);
         if(param2 != null)
         {
            param10.y = param9 * 2 + fy;
            frameBd.copyPixels(param2,param10,ZERO_PT,null,null,true);
         }
         param4[param5] = frameBd;
      }

      private static function getModularSpec(param1:String) : Array
      {
         if(Level.isWinter() && WINTER_MODULAR_SHEETS[param1] != null)
         {
            return WINTER_MODULAR_SHEETS[param1] as Array;
         }
         return MODULAR_SHEETS[param1] as Array;
      }

      private static function getModularCacheBase(param1:String) : String
      {
         if(Level.isWinter() && WINTER_MODULAR_SHEETS[param1] != null)
         {
            return "W_" + param1;
         }
         return param1;
      }

      public static function pickModularVariantKey(param1:String) : String
      {
         var spec:Array = getModularSpec(param1);
         if(spec == null)
         {
            return "";
         }
         var cacheBase:String = getModularCacheBase(param1);
         var oCount:int = Math.max(1,(spec[5] as Array).length);
         var hCount:int = Math.max(1,(spec[6] as Array).length);
         var oi:int = int(Math.random() * oCount);
         var hi:int = int(Math.random() * hCount);
         var k:String = "_m_" + oi + "_" + hi;
         return _cache[cacheBase + k] != null ? k : "";
      }

      private static function loadSheet(param1:String, param2:String, param3:Array) : void
      {
         var cacheKey:String = param1;
         var url:String = param2;
         var cw:int = int(param3[1]);
         var ch:int = int(param3[2]);
         var walkN:int = int(param3[3]);
         var dieN:int = int(param3[4]);
         var hasCAtk:Boolean = int(param3[5]) == 1;
         var hasDeploy:Boolean = int(param3[6]) == 1;
         if(_cache[cacheKey] == null)
         {
            _cache[cacheKey] = {};
         }
         var ldr:Loader = new Loader();
         ldr.contentLoaderInfo.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            try
            {
               var src:BitmapData = ldr.content["bitmapData"] as BitmapData;
               if(src == null)
               {
                  return;
               }
               var bucket:Object = _cache[cacheKey];
               var slot:int = 0;
               var rect:Rectangle = new Rectangle(0,0,cw,ch);
               var i:int = 1;
               while(i <= 4)
               {
                  sliceFrame(src,bucket,"stand_" + i,slot++,cw,ch,rect);
                  i++;
               }
               i = 1;
               while(i <= walkN)
               {
                  sliceFrame(src,bucket,"walk_" + i,slot++,cw,ch,rect);
                  i++;
               }
               var atkN:int = cacheKey.indexOf("Enemy_6") == 0 || cacheKey.indexOf("Enemy_8") == 0 ? 16 : 8;
               i = 1;
               while(i <= atkN)
               {
                  sliceFrame(src,bucket,"s_attack1_" + i,slot++,cw,ch,rect);
                  i++;
               }
               i = 1;
               while(i <= dieN)
               {
                  sliceFrame(src,bucket,"s_die1_" + i,slot++,cw,ch,rect);
                  i++;
               }
               if(cacheKey.indexOf("Zombie_6") == 0)
               {
                  i = 1;
                  while(i <= 8)
                  {
                     sliceFrame(src,bucket,"s_attack2_" + i,slot++,cw,ch,rect);
                     i++;
                  }
                  i = 1;
                  while(i <= 8)
                  {
                     sliceFrame(src,bucket,"s_attack3_" + i,slot++,cw,ch,rect);
                     i++;
                  }
               }
               if(hasCAtk)
               {
                  i = 1;
                  while(i <= 8)
                  {
                     sliceFrame(src,bucket,"c_attack1_" + i,slot++,cw,ch,rect);
                     i++;
                  }
               }
               if(hasDeploy)
               {
                  i = 1;
                  while(i <= 6)
                  {
                     sliceFrame(src,bucket,"deploy_" + i,slot++,cw,ch,rect);
                     i++;
                  }
               }
            }
            catch(e:Error)
            {
            }
         });
         ldr.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
         {
         });
         ldr.load(new URLRequest(url));
      }

      private static function sliceFrame(param1:BitmapData, param2:Object, param3:String, param4:int, param5:int, param6:int, param7:Rectangle) : void
      {
         var col:int = param4 % 8;
         var row:int = int(param4 / 8);
         param7.x = col * param5;
         param7.y = row * param6;
         var frameBd:BitmapData = new BitmapData(param5,param6,true,0);
         frameBd.copyPixels(param1,param7,ZERO_PT);
         param2[param3] = frameBd;
      }

      public static function getFrameBitmap(param1:String, param2:String, param3:int) : BitmapData
      {
         var _loc5_:String = null;
         var _loc6_:int = 1;
         var _loc7_:int = 24;
         var _loc4_:Object = _cache[param1];
         if(_loc4_ == null)
         {
            return null;
         }
         if(param3 < 1)
         {
            param3 = 1;
         }
         if(param2 == "deploy")
         {
            _loc5_ = "deploy";
            _loc6_ = Math.min(6,int((param3 - 1) / 3) + 1);
         }
         else if(param2 == "walk" || param2 == "move" || param2 == "fly" || param2 == "jump")
         {
            _loc5_ = "walk";
            var _loc9_:int = (param1 == "Zombie_8" || param1 == "Zombie_9") ? 12 : (param1 == "Enemy_14" || param1 == "Enemy_11" ? 10 : 8);
            _loc6_ = int((param3 - 1) / 3) % _loc9_ + 1;
         }
         else if(param2 != null && (param2.indexOf("attack") != -1 || param2.indexOf("throw") != -1))
         {
            _loc5_ = _loc4_[param2 + "_1"] != null ? param2 : "s_attack1";
            if(TOTAL_FRAMES[param1] != null && TOTAL_FRAMES[param1][param2] != null)
            {
               _loc7_ = int(TOTAL_FRAMES[param1][param2]);
            }
            if((param1 == "Enemy_4" && param2 == "s_attack1") || (param1.indexOf("Zombie_6") == 0 && param2 == "s_attack3"))
            {
               _loc6_ = int((param3 - 1) / 3) % 8 + 1;
            }
            else
            {
               var atkMax:int = (param1 == "Zombie_8" || param1 == "Zombie_9") ? 12 : (param1.indexOf("Enemy_6") == 0 || param1.indexOf("Enemy_8") == 0 ? 16 : 8);
               _loc6_ = Math.min(atkMax,int((param3 - 1) * atkMax / Math.max(1,_loc7_)) + 1);
            }
         }
         else if(param2 != null && (param2.indexOf("die") != -1 || param2 == "lose"))
         {
            _loc5_ = "s_die1";
            if(TOTAL_FRAMES[param1] != null && TOTAL_FRAMES[param1]["s_die1"] != null)
            {
               _loc7_ = int(TOTAL_FRAMES[param1]["s_die1"]);
            }
            var _loc8_:int = param1 == "Enemy_15" || param1 == "Zombie_8" ? 12 : 8;
            _loc6_ = Math.min(_loc8_,int((param3 - 1) * _loc8_ / Math.max(1,_loc7_)) + 1);
         }
         else
         {
            _loc5_ = "stand";
            var standMax:int = param1 == "Zombie_8" ? 8 : 4;
            _loc6_ = int((param3 - 1) / 6) % standMax + 1;
         }
         return (_loc4_[_loc5_ + "_" + _loc6_] as BitmapData) || (_loc4_["stand_1"] as BitmapData);
      }
       
      
      protected var _attack_wait:Number = 0;
      
      protected var _attack_wait_total:Number = 50;

      protected var _customBitmap:Bitmap;
      protected var _bossBar:Shape;
      protected var _lastBossHp:Number = -1;
      protected var _customAnimTick:int = 0;
      protected var _customSummonTick:int = 0;
      protected var _customLastLabel:String = "";
      protected var _isBundleTint:Boolean = false;
      protected var _isFastTier:Boolean = false;
      protected var _cosmeticVariant:String = "";

      public function setBundleTint(param1:Boolean) : void
      {
         _isBundleTint = param1;
      }

      public function setFastTier(param1:Boolean) : void
      {
         _isFastTier = param1;
         if(param1)
         {
            _cosmeticVariant = "";
         }
      }

      override protected function chuckeffect() : void
      {
         if(hasUnit(_name))
         {
            return;
         }
         super.chuckeffect();
      }
      
      public var _isAssassinMarked:Boolean = false;
      
      public var _isSuperCharged:Boolean = false;
      
      private var _lastFilterMode:int = 0;
      
      private var _lastCtDirty:Boolean = false;
      
      public function Criter()
      {
         super();
      }
      
      override public function init() : void
      {
         super.init();
         if(null != _shadow)
         {
            _shadow.alpha = hasUnit(_name) ? 0.14 : 0.28;
         }
         _lookfar = Math.random() * _lookfar * 0.2 + _lookfar * 0.8;
         if(null != _view)
         {
            _map = _view["map"];
            if(null != _map)
            {
               _mapXoffset = _map.x;
               _mapYoffset = _map.y;
               Map2$5D.addObjectMap(_map);
            }
            if(hasUnit(_name))
            {
               cacheAsBitmap = false;
               _view.cacheAsBitmap = false;
               preloadAll();
               _cosmeticVariant = pickModularVariantKey(_name);
               _customBitmap = new Bitmap();
               _customBitmap.smoothing = false;
               addChild(_customBitmap);
            }
         }
      }
      
      override public function updateEvent() : void
      {
         super.updateEvent();
         if(!_pause)
         {
            normalEvent();
            clearEvent();
            updateCustomSprite();
         }
      }

      protected function updateCustomSprite() : void
      {
         var _loc1_:String = null;
         var _loc2_:int = 1;
         var _loc3_:BitmapData = null;
         var _loc4_:int = 0;
         var _loc5_:DisplayObject = null;
         if(null == _customBitmap || null == _view)
         {
            return;
         }
         _loc1_ = _actionframe.label;
         if(_loc1_ != _customLastLabel)
         {
            _customLastLabel = _loc1_;
            _customAnimTick = 1;
         }
         else if(_actionframe.play)
         {
            _customAnimTick++;
         }
         if(!ControlSYS.isRenderTick)
         {
            return;
         }
         if(_loc1_ != null && (_loc1_.indexOf("attack") != -1 || _loc1_.indexOf("throw") != -1 || _loc1_.indexOf("die") != -1))
         {
            _loc2_ = _actionframe.currentFrame > 0 ? int(_actionframe.currentFrame) : _customAnimTick;
         }
         else
         {
            _loc2_ = _customAnimTick;
         }
         var sheetKey:String = _name;
         var lookupKey:String = (_isFastTier && Level.isWinter() && WINTER_MODULAR_SHEETS[_name + "_T2"] != null) ? (_name + "_T2") : _name;
         var modSpec:Array = getModularSpec(lookupKey);
         if(modSpec != null)
         {
            var modBase:String = getModularCacheBase(lookupKey);
            if(_cosmeticVariant == "")
            {
               _cosmeticVariant = pickModularVariantKey(lookupKey);
            }
            if(_cosmeticVariant != "" && _cache[modBase + _cosmeticVariant] != null)
            {
               sheetKey = modBase + _cosmeticVariant;
            }
            else if(_cache[modBase] != null)
            {
               sheetKey = modBase;
            }
         }
         else if(_isBundleTint && _cache[_name + "_P"] != null)
         {
            sheetKey = _name + "_P";
         }
         else if(_isFastTier && _cache[_name + "_T2"] != null)
         {
            sheetKey = _name + "_T2";
         }
         if(_customSummonTick > 0 && _cache[_name] != null)
         {
            var sf:int = Math.max(1,Math.min(8,int((28 - _customSummonTick) * 8 / 28) + 1));
            _loc3_ = (_cache[_name]["summon_" + sf] as BitmapData) || getFrameBitmap(sheetKey,_loc1_,_loc2_);
         }
         else
         {
            _loc3_ = getFrameBitmap(sheetKey,_loc1_,_loc2_);
         }
         if(_loc3_ == null && sheetKey != _name)
         {
            _loc3_ = getFrameBitmap(_name,_loc1_,_loc2_);
         }
         if(_loc3_ != null)
         {
            var _loc7_:Number = _name == "Zombie_9" ? 2.0 : (_name == "Zombie_8" ? 0.60 : ((_name == "Enemy_4" || _name == "Enemy_6" || _name == "Enemy_13" || _name == "Enemy_14" || _name == "Zombie_6") ? 1.1 : 1.0));
            var _loc9_:Number = 1.0;
            var _loc10_:Number = 1.0;
            var _loc11_:Boolean = false;
            if(_name == "Enemy_14" && _loc1_ != null)
            {
               if(_loc1_.indexOf("attack") != -1)
               {
                  _loc9_ = _loc10_ = 1.1;
               }
               else if(_loc1_.indexOf("die") != -1)
               {
                  _loc9_ = _loc10_ = 1.05;
               }
            }
            if(_name == "Zombie_2" && _loc1_ == "move")
            {
               var _loc8_:int = _actionframe.currentFrame > 0 ? int(_actionframe.currentFrame) : int((_customAnimTick - 1) % 14 + 1);
               if(_loc8_ <= 5)
               {
                  var _loc12_:Number = (_loc8_ - 1) / 4.0;
                  _loc9_ = 1.0 - 0.65 * _loc12_;
                  _loc10_ = 1.0 + 0.35 * _loc12_;
                  _customBitmap.alpha = 1.0 - 0.85 * _loc12_;
                  _loc11_ = true;
               }
               else if(_loc8_ <= 8)
               {
                  _loc9_ = 0.35;
                  _loc10_ = 1.35;
                  _customBitmap.alpha = 0.12;
                  _loc11_ = true;
               }
               else if(_loc8_ <= 14)
               {
                  var _loc13_:Number = (_loc8_ - 8) / 6.0;
                  _loc9_ = 0.35 + 0.65 * _loc13_;
                  _loc10_ = 1.35 - 0.35 * _loc13_;
                  _customBitmap.alpha = 0.15 + 0.85 * _loc13_;
                  _loc11_ = true;
               }
               else
               {
                  _customBitmap.alpha = 1;
               }
            }
            else if(_customBitmap.alpha != 1)
            {
               _customBitmap.alpha = 1;
            }
            var _loc14_:Number = Math.abs(_view.scaleX) * _loc7_ * _loc9_;
            var _loc15_:Number = Math.abs(_view.scaleY) * _loc7_ * _loc10_;
            if(_customBitmap.bitmapData != _loc3_ || _customBitmap.scaleX != _loc14_ || _customBitmap.scaleY != _loc15_)
            {
               _customBitmap.bitmapData = _loc3_;
               _customBitmap.scaleX = _loc14_;
               _customBitmap.scaleY = _loc15_;
               _customBitmap.x = _name == "Zombie_8" ? -69.8 * _loc14_ : (-(_loc3_.width * _loc14_) * 0.5 + (_name == "Zombie_6" ? 33.5 * _loc14_ : 0));
               _customBitmap.y = -(_loc3_.height - getBottomPad(_name)) * _loc15_;
            }
            if((_name == "Zombie_6" || _name == "Zombie_8" || _name == "Zombie_9" || _name == "Zombie_10") && _health != null)
            {
               if(_bossBar == null)
               {
                  _bossBar = new Shape();
                  addChild(_bossBar);
               }
               if(isDead() || _health.hp <= 0)
               {
                  _bossBar.visible = false;
               }
               else
               {
                  _bossBar.visible = true;
                  _bossBar.scaleX = this.scaleX < 0 ? -1 : 1;
                  _bossBar.y = _name == "Zombie_8" ? -132 : (_name == "Zombie_9" ? -124 : (_name == "Zombie_10" ? -74 : -114));
                  if(_lastBossHp != _health.hp)
                  {
                     _lastBossHp = _health.hp;
                     var noShield:Boolean = _name == "Zombie_9" || _name == "Zombie_10";
                     var bw:Number = 76;
                     var bx:Number = -bw * 0.5;
                     var armorRatio:Number = noShield ? 0 : (_health.hp > 1000 ? Math.min(1,(_health.hp - 1000) / Math.max(1,_health.hp_total - 1000)) : 0);
                     var hpRatio:Number = noShield ? Math.min(1,Math.max(0,_health.hp / Math.max(1,_health.hp_total))) : Math.min(1,Math.max(0,_health.hp / 1000));
                     _bossBar.graphics.clear();
                     if(!noShield)
                     {
                        // Armor bar (top, cyan-blue)
                        _bossBar.graphics.beginFill(1118481,0.9);
                        _bossBar.graphics.drawRect(bx - 1,-9,bw + 2,6);
                        _bossBar.graphics.endFill();
                        if(armorRatio > 0)
                        {
                           _bossBar.graphics.beginFill(3394815,1);
                           _bossBar.graphics.drawRect(bx,-8,bw * armorRatio,4);
                           _bossBar.graphics.endFill();
                        }
                     }
                     // Health bar (bottom, red)
                     _bossBar.graphics.beginFill(1118481,0.9);
                     _bossBar.graphics.drawRect(bx - 1,-2,bw + 2,7);
                     _bossBar.graphics.endFill();
                     if(hpRatio > 0)
                     {
                        _bossBar.graphics.beginFill(15609890,1);
                        _bossBar.graphics.drawRect(bx,-1,bw * hpRatio,5);
                        _bossBar.graphics.endFill();
                     }
                  }
               }
            }
            var viewCt:ColorTransform = _view.transform.colorTransform;
            var hasCt:Boolean = viewCt.redMultiplier != 1 || viewCt.greenMultiplier != 1 || viewCt.blueMultiplier != 1 || viewCt.redOffset != 0 || viewCt.greenOffset != 0 || viewCt.blueOffset != 0;
            if(hasCt)
            {
               viewCt.alphaMultiplier = 1;
               _customBitmap.transform.colorTransform = viewCt;
               _lastCtDirty = true;
            }
            else if(_lastCtDirty)
            {
               _customBitmap.transform.colorTransform = IDENTITY_CT;
               _lastCtDirty = false;
            }
            var fMode:int = _isAssassinMarked ? 1 : (_loc11_ ? 2 : (_isSuperCharged ? 3 : 0));
            if(fMode != _lastFilterMode)
            {
               _lastFilterMode = fMode;
               _customBitmap.filters = fMode == 1 ? MARK_FILTERS : (fMode == 2 ? TELEPORT_FILTERS : (fMode == 3 ? CHARGE_FILTERS : EMPTY_FILTERS));
            }
            if(_view.visible)
            {
               _view.visible = false;
            }
         }
         else if(!_view.visible)
         {
            _view.visible = true;
         }
      }
      
      protected function normalEvent() : void
      {
         if(_actionframe.finished)
         {
            if(_state.isStand())
            {
               switch(true)
               {
                  case _state.isCreep():
                     gotoFrame("creep");
                     break;
                  case _state.isSquat():
                     gotoFrame("squat");
                     break;
                  default:
                     gotoFrame("stand");
               }
            }
            if(_state.isFly())
            {
               gotoFrame("fly");
            }
         }
      }
      
      protected function clearEvent() : void
      {
         if(myX > Map2$5D.Width + 50 || myX < -50)
         {
            if(NumberObject.sign(myX) == scaleX)
            {
               deleteMe();
            }
         }
      }
      
      protected function randomshoot(param1:Number, param2:Sprite = null) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Point = null;
         var _loc5_:Array = null;
         var _loc6_:SuperObject = null;
         var _loc7_:TypeBulletInfo = DesignInfoAttack.clone(_name,_actionframe.label,param1);
         var _loc8_:Number = (Math.random() - 0.5) * 40;
         if(null == param2)
         {
            if(null != _mc)
            {
               param2 = _mc;
            }
         }
         if(null != stage)
         {
            if(null != param2)
            {
               if(null != param2["point"])
               {
                  _loc4_ = new Point(param2["point"].x,param2["point"].y);
                  _loc4_ = param2.localToGlobal(_loc4_);
                  _loc4_ = Data.cont_object.globalToLocal(_loc4_);
                  if(_name == "Enemy_5")
                  {
                     _loc4_ = new Point(myX + (_actionframe.label == "c_attack1" ? 14 : 16) * scaleX,myY - (_actionframe.label == "c_attack1" ? 28 : 22));
                  }
                  _loc5_ = findEnemyAction();
                  if(null != _loc5_)
                  {
                     _loc6_ = _loc5_[Math.floor(_loc5_.length * Math.random())];
                     _loc7_.bullet_angle = Math.atan2(_loc6_.myY - myY + _loc8_,_loc6_.myX - myX);
                     _loc7_.attack_enemy = _loc6_;
                     _loc7_.bullet_shooter = this;
                     if(Math.random() < 0.4)
                     {
                     }
                     if(Math.random() < 0.5 && UNIT_SHEETS[_name] == null)
                     {
                        ControlEffect.addEffect(_loc7_.shoot_effect,_loc4_.x,myY + 1,myY - _loc4_.y,scaleX);
                     }
                     if(_loc6_.getState() == "fly")
                     {
                        if(_name == "Enemy_1")
                        {
                           _loc7_.attack_hp *= 1;
                        }
                        else if(_name == "Enemy_2")
                        {
                           _loc7_.attack_hp *= 1.5;
                        }
                        else if(_name == "Enemy_3")
                        {
                           _loc7_.attack_hp *= 2;
                        }
                        else if(_name == "Enemy_15")
                        {
                           ControlEffect.addEffect("特效_烟尘",_loc6_.myX,_loc6_.myY,_loc6_.myZ,scaleX);
                        }
                     }
                     _loc6_.beBeaten(ControlStaticFunction.bulletToAttack(_loc7_));
                     if(_name == "Enemy_11")
                     {
                        spawnSuperChargerBolt(_loc6_);
                     }
                  }
               }
            }
         }
         return _loc3_;
      }

      private function spawnSuperChargerBolt(param1:SuperObject) : void
      {
         if(Data.cont_object == null || param1 == null)
         {
            return;
         }
         var bolt:Shape = new Shape();
         bolt.filters = [new GlowFilter(6745855,0.94,6,6,2.2,1)];
         var sx:Number = myX + 26 * scaleX;
         var sy:Number = myY - 26;
         var tx:Number = param1.x;
         var ty:Number = param1.y - 16;
         var dx:Number = tx - sx;
         var dy:Number = ty - sy;
         var dist:Number = Math.max(1,Math.sqrt(dx * dx + dy * dy));
         var ux:Number = dx / dist;
         var uy:Number = dy / dist;
         var px:Number = -uy;
         var py:Number = ux;
         Data.cont_object.addChild(bolt);
         var step:int = 0;
         var totalSteps:int = 5;
         bolt.addEventListener(Event.ENTER_FRAME,function(e:Event):void
         {
            ++step;
            var tHead:Number = Math.min(1,step / (totalSteps - 1));
            var tTail:Number = Math.max(0,tHead - 0.52);
            var x0:Number = sx + dx * tTail;
            var y0:Number = sy + dy * tTail;
            var x1:Number = sx + dx * tHead;
            var y1:Number = sy + dy * tHead;
            var am:Number = step < totalSteps ? 1 : 0.4;
            bolt.graphics.clear();
            bolt.graphics.beginFill(4505599,0.75 * am);
            bolt.graphics.moveTo(x0,y0);
            bolt.graphics.lineTo(x1 - ux * 4 + px * 2.6,y1 - uy * 4 + py * 2.6);
            bolt.graphics.lineTo(x1,y1);
            bolt.graphics.lineTo(x1 - ux * 4 - px * 2.6,y1 - uy * 4 - py * 2.6);
            bolt.graphics.endFill();
            bolt.graphics.lineStyle(1,16777215,1 * am);
            bolt.graphics.beginFill(10092543,1 * am);
            bolt.graphics.moveTo(x1 + ux * 7,y1 + uy * 7);
            bolt.graphics.lineTo(x1 - ux * 2 + px * 2.2,y1 - uy * 2 + py * 2.2);
            bolt.graphics.lineTo(x1 - ux * 9,y1 - uy * 9);
            bolt.graphics.lineTo(x1 - ux * 2 - px * 2.2,y1 - uy * 2 - py * 2.2);
            bolt.graphics.endFill();
            if(step >= totalSteps)
            {
               bolt.removeEventListener(Event.ENTER_FRAME,arguments.callee);
               if(bolt.parent != null)
               {
                  bolt.parent.removeChild(bolt);
               }
            }
         });
      }
      
      protected function shoot(param1:Number, param2:Sprite = null) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Point = null;
         var _loc5_:Array = null;
         var _loc6_:SuperObject = null;
         var _loc7_:TypeBulletInfo = DesignInfoAttack.clone(_name,_actionframe.label,param1);
         var _loc8_:Number = (Math.random() - 0.5) * 40;
         if(null == param2)
         {
            if(null != _mc)
            {
               param2 = _mc;
            }
         }
         if(null != stage)
         {
            if(null != param2)
            {
               if(null != param2["point"])
               {
                  _loc4_ = new Point(param2["point"].x,param2["point"].y);
                  _loc4_ = param2.localToGlobal(_loc4_);
                  _loc4_ = Data.cont_object.globalToLocal(_loc4_);
                  if(_name == "Enemy_5")
                  {
                     _loc4_ = new Point(myX + (_actionframe.label == "c_attack1" ? 14 : 16) * scaleX,myY - (_actionframe.label == "c_attack1" ? 28 : 22));
                  }
                  _loc5_ = findEnemyAction();
                  if(null != _loc5_)
                  {
                     _loc6_ = _loc5_[Math.floor(_loc5_.length * Math.random())];
                     _loc7_.bullet_angle = Math.atan2(_loc6_.myY - myY + _loc8_,_loc6_.myX - myX);
                     _loc7_.bullet_anglez = param2["point"].rotation * Math.PI / 180;
                     if(-1 == scaleX)
                     {
                        _loc7_.bullet_anglez = 3.14 - _loc7_.bullet_anglez;
                     }
                     _loc7_.attack_enemy = _loc6_;
                     _loc7_.bullet_shooter = this;
                     _loc7_.attack_enemy_item = _enemyitem.slice();
                     Create.CBullet([_loc4_.x,myY,myY - _loc4_.y],_loc7_);
                     if(UNIT_SHEETS[_name] == null)
                     {
                        ControlEffect.addEffect(_loc7_.shoot_effect,_loc4_.x,myY + 1,myY - _loc4_.y,scaleX);
                     }
                  }
                  else if(_name == "Enemy_4" && UNIT_SHEETS[_name] == null)
                  {
                     ControlEffect.addEffect(_loc7_.shoot_effect,_loc4_.x,myY + 1,myY - _loc4_.y,scaleX);
                  }
               }
            }
         }
         return _loc3_;
      }
      
      protected function Jshoot(param1:Number, param2:Sprite = null) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Point = null;
         var _loc5_:Array = null;
         var _loc6_:SuperObject = null;
         var _loc7_:TypeBulletInfo = DesignInfoAttack.clone(_name,_actionframe.label,param1);
         var _loc8_:Number = (Math.random() - 0.5) * 40;
         if(null == param2)
         {
            if(null != _mc)
            {
               param2 = _mc;
            }
         }
         if(null != stage)
         {
            if(null != param2)
            {
               if(null != param2["point"])
               {
                  _loc4_ = new Point(param2["point"].x,param2["point"].y);
                  _loc4_ = param2.localToGlobal(_loc4_);
                  _loc4_ = Data.cont_object.globalToLocal(_loc4_);
                  if(_name == "Enemy_5")
                  {
                     _loc4_ = new Point(myX + (_actionframe.label == "c_attack1" ? 14 : 16) * scaleX,myY - (_actionframe.label == "c_attack1" ? 28 : 22));
                  }
                  _loc5_ = findEnemyAction();
                  if(null != _loc5_)
                  {
                     _loc6_ = _loc5_[Math.floor(_loc5_.length * Math.random())];
                     _loc7_.bullet_angle = Math.atan2(_loc6_.myY - myY + _loc8_,_loc6_.myX - myX);
                     _loc7_.attack_enemy = _loc6_;
                     _loc7_.bullet_shooter = this;
                     if(UNIT_SHEETS[_name] == null)
                     {
                        ControlEffect.addEffect(_loc7_.shoot_effect,_loc4_.x,myY + 1,myY - _loc4_.y,scaleX);
                     }
                     _loc6_.beBeaten(ControlStaticFunction.bulletToAttack(_loc7_));
                     if(_name == "Enemy_11")
                     {
                        spawnSuperChargerBolt(_loc6_);
                     }
                  }
               }
            }
         }
         return _loc3_;
      }
      
      protected function JgotoFrame(param1:String) : void
      {
         _view.gotoAndStop(param1);
      }
      
      protected function lineshoot(param1:Number, param2:Sprite = null) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Point = null;
         var _loc5_:Array = null;
         var _loc6_:SuperObject = null;
         var _loc9_:Number = NaN;
         var _loc7_:TypeBulletInfo = DesignInfoAttack.clone(_name,_actionframe.label,param1);
         var _loc8_:Number = (Math.random() - 0.5) * 80;
         if(null == param2)
         {
            if(null != _mc)
            {
               param2 = _mc;
            }
         }
         if(null != stage)
         {
            if(null != param2)
            {
               if(null != param2["point"])
               {
                  _loc4_ = new Point(param2["point"].x,param2["point"].y);
                  _loc4_ = param2.localToGlobal(_loc4_);
                  _loc4_ = Data.cont_object.globalToLocal(_loc4_);
                  if(_name == "Enemy_5")
                  {
                     _loc4_ = new Point(myX + (_actionframe.label == "c_attack1" ? 14 : 16) * scaleX,myY - (_actionframe.label == "c_attack1" ? 28 : 22));
                  }
                  _loc5_ = findEnemyAction();
                  _loc9_ = Number(param2["point"].rotation);
                  if(null != _loc5_)
                  {
                     _loc6_ = _loc5_[Math.floor(_loc5_.length * Math.random())];
                     _loc7_.bullet_angle = Math.atan2(_loc6_.myY - myY + _loc8_,_loc6_.myX - myX);
                     _loc7_.attack_enemy = _loc6_;
                     _loc7_.bullet_shooter = this;
                     _loc6_.beBeaten(ControlStaticFunction.bulletToAttack(_loc7_));
                  }
                  if(UNIT_SHEETS[_name] == null)
                  {
                     ControlEffect.addEffect(_loc7_.shoot_effect,_loc4_.x,_loc4_.y + myZ,myZ,scaleX);
                  }
                  ControlEffect.addEffect("特效_机枪扫地",_loc4_.x + _postVec.speedX * 30,_loc4_.y + myZ + _loc8_,0,scaleX);
               }
            }
         }
         return _loc3_;
      }
      
      protected function attack(param1:Number = 1) : void
      {
         var _loc4_:SuperObject = null;
         var _loc2_:TypeAttack = DesignInfoAttack.clone(_name,_actionframe.label,param1);
         var _loc3_:Array = findEnemyAction();
         _loc2_.attacker = this;
         for each(_loc4_ in _loc3_)
         {
            _loc4_.beBeaten(_loc2_);
            if((_name == "Enemy_8" || _name == "Enemy_12") && !(_loc4_ is EBuild))
            {
               ControlEffect.addEffect("特效_喷血",_loc4_.myX,_loc4_.myY + 2,_loc4_.myZ + 18,_loc4_.scaleX);
            }
         }
         _loc2_.deleteMe();
      }
      
      protected function findEnemyAction(param1:Number = 0, param2:Number = 0) : Array
      {
         var _loc5_:SuperObject = null;
         var _loc3_:Array = [];
         var _loc4_:Array = ControlStaticFunction.getEnemyRef(_enemyitem);
         if(isInMap())
         {
            for each(_loc5_ in _loc4_)
            {
               if(!_loc5_.isDead())
               {
                  if(!_loc5_.isUnfind())
                  {
                     if(!(!(_loc5_ as EBuild) && _loc5_.myX > 650))
                     {
                        if(Math.abs(_loc5_.myX - myX) <= _lookfar + param1)
                        {
                           if(Math.abs(_loc5_.myY - myY) <= _lockwidth + param2 || _loc5_.isMT())
                           {
                              if(NumberObject.sign(_loc5_.myX - myX) == scaleX)
                              {
                                 if(_loc5_.isInMap())
                                 {
                                    if(_findState == null || _loc5_.isMT() || _findState.indexOf(_loc5_.getState()) != -1)
                                    {
                                       _loc3_.push(_loc5_);
                                       if(!(_loc5_ as EBuild) && !(_loc5_ as ABuild) && _name != "Zombie_8")
                                       {
                                          break;
                                       }
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         if(0 == _loc3_.length)
         {
            return null;
         }
         if(_loc3_.length > 1)
         {
            if(scaleX == 1)
            {
               _loc3_.sortOn(["myX"],[Array.NUMERIC | Array.DESCENDING]);
            }
            else
            {
               _loc3_.sortOn(["myX"],[Array.NUMERIC]);
            }
         }
         return _loc3_;
      }
      
      protected function getFlyEnemy() : Array
      {
         var _loc1_:Array = null;
         var _loc3_:SuperObject = null;
         var _loc2_:Array = ControlStaticFunction.getEnemyRef(_enemyitem);
         if(isInMap())
         {
            for each(_loc3_ in _loc2_)
            {
               if(!_loc3_.isDead())
               {
                  if(!_loc3_.isUnfind())
                  {
                     if(_loc3_.getState() == "fly")
                     {
                        if(!(_loc3_ as EBuild))
                        {
                           if(Math.abs(_loc3_.myX - myX) <= _lookfar)
                           {
                              if(_loc3_.myX <= 650)
                              {
                                 if(!_loc1_)
                                 {
                                    _loc1_ = [_loc3_];
                                 }
                                 else if(_loc1_[0].myX > _loc3_.myX)
                                 {
                                    _loc1_[0] = _loc3_;
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      protected function getLandEnemy() : Array
      {
         var _loc1_:Array = null;
         var _loc3_:SuperObject = null;
         var _loc2_:Array = ControlStaticFunction.getEnemyRef(_enemyitem);
         if(isInMap())
         {
            for each(_loc3_ in _loc2_)
            {
               if(!_loc3_.isDead())
               {
                  if(!_loc3_.isUnfind())
                  {
                     if(_loc3_.getState() != "fly")
                     {
                        if(Math.abs(_loc3_.myX - myX) <= _lookfar)
                        {
                           if(_loc3_.myX <= 650)
                           {
                              if(!_loc1_)
                              {
                                 _loc1_ = [_loc3_];
                              }
                              else if(_loc1_[0].myX > _loc3_.myX)
                              {
                                 _loc1_[0] = _loc3_;
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      override public function beBeaten(param1:TypeAttack) : void
      {
         var label:String = null;
         var attackInfo:TypeAttack = param1;
         super.beBeaten(attackInfo);
         if(!isDead())
         {
            if(_break_list.length > 0)
            {
               if(_health.hp <= _health.hp_total - _health.hp_total / (_break_list.length + 1))
               {
                  label = String(_break_list[_break_list.length - Math.floor(_health.hp / _health.hp_total * _break_list.length + 1)]);
                  if(_actionframe.label != label)
                  {
                     justFrame(label);
                  }
               }
            }
         }
         if(isDead())
         {
            switch(true)
            {
               case _state.isCreep():
                  justFrame("c_die1");
                  break;
               case _state.isSquat():
                  justFrame("q_die1");
                  break;
               default:
                  justFrame("s_die1");
            }
            if(this.parent)
            {
               this.parent.setChildIndex(this,0);
            }
            if(_name != "BuildGun_1" && _name != "BuildGun_2" && _name != "BuildGun_3")
            {
               if(isRobotUnit(_name))
               {
                  return;
               }
               if(_name == "Zombie_5")
               {
                  Data.cont_object.addChildAt(this,0);
                  if(Data.pause)
                  {
                     new CountTime(10,function():*
                     {
                        if(Boolean(_view) && Boolean(_view.mc))
                        {
                           _view.mc.stop();
                        }
                     });
                  }
               }
               _state.isFly() || removeShadow();
               _state.state = _state.M_JUMP;
            }
            else
            {
               if(_name == "BuildGun_1")
               {
                  addEffect("特效_爆炸3",0,0,0);
               }
               else if(_name == "BuildGun_2")
               {
                  addEffect("特效_爆炸3",0,0,0);
               }
               deleteMe();
            }
         }
      }
      
      override public function deleteMe() : void
      {
         super.deleteMe();
      }
      
      protected function findBlockWritePost(param1:Number) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         if(Map2$5D.isWorldInfo(myX + _postVec.speedX * param1,myY + _postVec.speedY * param1,[_map]).getIsAround())
         {
            _loc3_ = myX + _postVec.speedX * param1;
            _loc4_ = myY + _postVec.speedY * param1;
            _loc5_ = 30;
            while(true)
            {
               if(Math.abs(_postVec.speedX) > Math.abs(_postVec.speedY))
               {
                  if(!Map2$5D.isWorldInfo(_loc3_,_loc4_ + _loc5_,[_map]).getIsAround())
                  {
                     _loc4_ += _loc5_;
                     break;
                  }
                  if(!Map2$5D.isWorldInfo(_loc3_,_loc4_ - _loc5_,[_map]).getIsAround())
                  {
                     _loc4_ -= _loc5_;
                     break;
                  }
               }
               else
               {
                  if(!Map2$5D.isWorldInfo(_loc3_ + _loc5_,_loc4_,[_map]).getIsAround())
                  {
                     _loc3_ += _loc5_;
                     break;
                  }
                  if(!Map2$5D.isWorldInfo(_loc3_ - _loc5_,_loc4_,[_map]).getIsAround())
                  {
                     _loc3_ -= _loc5_;
                     break;
                  }
               }
               _loc5_ += 30;
            }
            _postVec.posX = _loc3_;
            _postVec.posY = _loc4_;
            _postVec.temp = Math.atan2(_postVec.posY - myY,_postVec.posX - myX);
            _postVec.speedX = Math.cos(_postVec.temp) * _speed;
            _postVec.speedY = Math.sin(_postVec.temp) * _speed;
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      override public function moveXYZ(param1:Number, param2:Number, param3:Number) : void
      {
         super.moveXYZ(param1,param2,param3);
         shadowEvent();
         if(null != _shadow && hasUnit(_name))
         {
            _shadow.alpha = 0.14;
            _shadow.y = _shadow.myY - _shadow.myZ - 3;
         }
      }
      
      protected function giveProps() : Props
      {
         return null;
      }
   }
}
