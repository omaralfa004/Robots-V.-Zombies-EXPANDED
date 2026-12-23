package com.eweb.gus.datas
{
   import com.eweb.gus.supers.Goods;
   import com.eweb.gus.uis.uipanels.UI_INFO;

   public class Language
   {
      
      public static const language:String = "cn";
      
      private static const skill_1_title_en:String = "Defense Barrier";
      
      private static const skill_1_doc_en:String = "Construct defense barrier to prevent zombies";
      
      private static const skill_1_title:String = "防御堡垒";
      
      private static const skill_1_doc:String = "\t建造一个屏障阻止敌人通过";
      
      private static const skill_2_title_en:String = "Air Support";
      
      private static const skill_2_doc_en:String = "Summon air force to attack zombies";
      
      private static const skill_2_title:String = "空军支援";
      
      private static const skill_2_doc:String = "\t召唤空军进行地面打击";
      
      private static const skill_3_title_en:String = "Missile Attack";
      
      private static const skill_3_doc_en:String = "Use missile for ground combat";
      
      private static const skill_3_title:String = "导弹袭击";
      
      private static const skill_3_doc:String = "\t使用导弹对地面进行打击";
      
      private static const skill_4_title_en:String = "Holy Lightning";
      
      private static const skill_4_doc_en:String = "Use Holy Lightning to hit enemy heavily";
      
      private static const skill_4_title:String = "异能光束";
      
      private static const skill_4_doc:String = "\t牵引异能光束重创敌人";
      
      private static const enemy_1_title_en:String = "Machine Gunner";
      
      private static const enemy_1_doc_en:String = "Move fast and capable of shooting air force";
      
      private static const enemy_1_title:String = "机枪兵";
      
      private static const enemy_1_doc:String = "\t移动迅速可以射击空中，伤害和生命值低";
      
      private static const enemy_2_title_en:String = "Shield Soldier";
      
      private static const enemy_2_doc_en:String = "High defense power, slow movement speed";
      
      private static const enemy_2_title:String = "盾牌兵";
      
      private static const enemy_2_doc:String = "\t坚固的盾牌提高防御力，移动速度缓慢";
      
      private static const enemy_3_title_en:String = "Goliath";
      
      private static const enemy_3_doc_en:String = "Strong attack power, slow movement speed, anti-air enemy";
      
      private static const enemy_3_title:String = "重型机枪兵";
      
      private static const enemy_3_doc:String = "\t火力强劲可以射击空中，移动速度缓慢";
      
      private static const enemy_4_title_en:String = "Missile Vehicle";
      
      private static const enemy_4_doc_en:String = "King of the anti-air attack power, but expensive";
      
      private static const enemy_4_title:String = "导弹车";
      
      private static const enemy_4_doc:String = "\t绝对的空中制霸，强大的火力输出，造价高昂";
      
      private static const enemy_5_title_en:String = "Anti-air Infantry";
      
      private static const enemy_5_doc_en:String = "Strong attack power against air force, long attack range";
      
      private static const enemy_5_title:String = "防空步兵";
      
      private static const enemy_5_doc:String = "\t强大的对空能力，攻击距离远";
      
      private static const enemy_6_title_en:String = "Tank";
      
      private static const enemy_6_doc_en:String = "Great defense and attack power, but quite expensive";
      
      private static const enemy_6_title:String = "坦克";
      
      private static const enemy_6_doc:String = "\t强力的防御力和不俗的范围伤害，造价高昂";
      
      private static const enemy_7_title_en:String = "Mortar Soldier";
      
      private static const enemy_7_doc_en:String = "Long range attack power, slow movement speed";
      
      private static const enemy_7_title:String = "迫击炮兵";
      
      private static const enemy_7_doc:String = "\t超远程的距离和范围伤害，移动速度缓慢";
      
      private static const enemy_8_title_en:String = "Blade Soldier";
      
      private static const enemy_8_doc_en:String = "Rapid movement speed with solid armor";
      
      private static const enemy_8_title:String = "异能兵";
      
      private static const enemy_8_doc:String = "\t坚实的护甲和迅捷的移动速度，攻击力很低";
      
      private static const enemy_9_title_en:String = "Unkown Army";
      
      private static const enemy_9_doc_en:String = "Maybe it is general, soldier, or even spy? What do you want?";
      
      private static const enemy_9_title:String = "未知兵种";
      
      private static const enemy_9_doc:String = "\t也许是将军,也许是小兵,更有可能是间谍?你想要什么呢?";
      
      private static const item_1_title_en:String = "Light Arms Queue";
      
      private static const item_1_doc_en:String = "Blade Soldier, Machine Gunner, Shield Soldier";
      
      private static const item_1_title:String = "步兵队列";
      
      private static const item_1_doc:String = "\t异能兵,机枪兵,盾牌兵";
      
      private static const item_2_title_en:String = "Heavy Arms Queue";
      
      private static const item_2_doc_en:String = "Goliath, Anti-air Infantry, Mortar Soldier";
      
      private static const item_2_title:String = "重兵队列";
      
      private static const item_2_doc:String = "\t重型机枪兵,防空步兵,迫击炮兵";
      
      private static const item_3_title_en:String = "War Chariot Queue";
      
      private static const item_3_doc_en:String = "Missile Vehicle, Tank";
      
      private static const item_3_title:String = "战车队列";
      
      private static const item_3_doc:String = "   导弹车,坦克";
      
      private static const _jenemy_1_title_en:String = "Defense Corps I";
      
      private static const _jenemy_1_doc_en:String = "Blade Soldier x <b>4</b>";
      
      private static const _jenemy_1_title:String = "初级防御兵团";
      
      private static const _jenemy_1_doc:String = "\t异能兵 x <b>4</b>";
      
      private static const _jenemy_2_title_en:String = "Defense Corps II";
      
      private static const _jenemy_2_doc_en:String = "Blade Soldier x <b>3</b> \n Shield Soldier x <b>3</b>";
      
      private static const _jenemy_2_title:String = "中级防御兵团2";
      
      private static const _jenemy_2_doc:String = "\t异能兵 x <b>3</b> \n 盾牌兵 x <b>3</b>";
      
      private static const _jenemy_3_title_en:String = "Defense Corps III";
      
      private static const _jenemy_3_doc_en:String = "Shield Soldier x <b>3</b> \n Goliath x <b>4</b>";
      
      private static const _jenemy_3_title:String = "高级防御兵团";
      
      private static const _jenemy_3_doc:String = "\t盾牌兵 x <b>3</b> \n 重型机枪兵 x <b>4</b>";
      
      private static const _jenemy_4_title_en:String = "Mixed Corps I";
      
      private static const _jenemy_4_doc_en:String = "Machine Gunner x <b>3</b> \n Shield Soldier x <b>2</b>";
      
      private static const _jenemy_4_title:String = "初级混合兵团";
      
      private static const _jenemy_4_doc:String = "\t机枪兵 x <b>3</b> \n 盾牌兵 x <b>2</b>";
      
      private static const _jenemy_5_title_en:String = "Mixed Corps II";
      
      private static const _jenemy_5_doc_en:String = "Goliath x <b>3</b> \n Mortar Soldier x <b>3</b>";
      
      private static const _jenemy_5_title:String = "中级混合兵团";
      
      private static const _jenemy_5_doc:String = "\t重型机枪兵 x <b>3</b> \n 迫击炮兵 x <b>3</b>";
      
      private static const _jenemy_6_title_en:String = "Mixed Corps III";
      
      private static const _jenemy_6_doc_en:String = "Shield Soldier x <b>4</b> \n Mortar Soldier x <b>2</b> \n Tank x <b>1</b>";
      
      private static const _jenemy_6_title:String = "高级混合兵团";
      
      private static const _jenemy_6_doc:String = "\t盾牌兵 x <b>4</b> \n 迫击炮兵 x <b>2</b> \n 坦克 x <b>1</b>";
      
      private static const _jenemy_7_title_en:String = "Anti-air Corps I";
      
      private static const _jenemy_7_doc_en:String = "Anti-air Infantry x <b>3</b>";
      
      private static const _jenemy_7_title:String = "初级防空兵团";
      
      private static const _jenemy_7_doc:String = "\t防空步兵 x <b>3</b>";
      
      private static const _jenemy_8_title_en:String = "Anti-air Corps II";
      
      private static const _jenemy_8_doc_en:String = "Missile Vehicle x <b>2</b>";
      
      private static const _jenemy_8_title:String = "中级防空兵团";
      
      private static const _jenemy_8_doc:String = "\t导弹车 x <b>2</b>";
      
      private static const _jenemy_9_title_en:String = "Anti-air Corps III";
      
      private static const _jenemy_9_doc_en:String = "Anti-air Infantry x <b>3</b> \n Missile Vehicle x <b>3</b>";
      
      private static const _jenemy_9_title:String = "高级防空兵团";
      
      private static const _jenemy_9_doc:String = "\t防空步兵 x <b>3</b> \n 导弹车 x <b>3</b>";
      
      private static const olck_1_title_en:String = "Heavy Arms Units";
      
      private static const olck_1_doc_en:String = "Heavy Arms Factory needs to be built to train heavy arms units";
      
      private static const olck_1_title:String = "重型兵";
      
      private static const olck_1_doc:String = "训练重型兵需要建造重型兵工厂";
      
      private static const olck_2_title_en:String = "Mechanized Corps";
      
      private static const olck_2_doc_en:String = "War Chariot Factory needs to be built to manufacture mechanized corps";
      
      private static const olck_2_title:String = "机械兵团";
      
      private static const olck_2_doc:String = "制造机械兵团需要建造战车工厂";
      
      private static const olck_3_title_en:String = "High-tech Skills";
      
      private static const olck_3_doc_en:String = "S&T Museum needs to be built to provide high-tech skills";
      
      private static const olck_3_title:String = "高科技技能";
      
      private static const olck_3_doc:String = "使用高科技技能需要建造科技馆";
      
      private static const buy_0_title_en:String = "Light Arms Factory";
      
      private static const buy_0_doc_en:String = "Train Blade Soldier, Machine Gunner, Shield Soldier";
      
      private static const buy_0_title:String = "轻型兵工厂";
      
      private static const buy_0_doc:String = "训练异能兵,机枪兵,盾牌兵";
      
      private static const buy_1_title_en:String = "Heavy Arms Factory";
      
      private static const buy_1_doc_en:String = "Train Goliath, Anti-air Infantry, Mortar Soldier";
      
      private static const buy_1_title:String = "重型兵工厂";
      
      private static const buy_1_doc:String = "训练重型机枪兵,防空步兵,迫击炮兵";
      
      private static const buy_2_title_en:String = "War Chariot Factory";
      
      private static const buy_2_doc_en:String = "Manufacture Missile Vehicle, Tank";
      
      private static const buy_2_title:String = "战车工厂";
      
      private static const buy_2_doc:String = "制造导弹车,坦克";
      
      private static const buy_3_title_en:String = "S&T Museum";
      
      private static const buy_3_doc_en:String = "Provide High-tech Skills";
      
      private static const buy_3_title:String = "科技馆";
      
      private static const buy_3_doc:String = "使用防御堡垒,空军支援,导弹袭击,异能光束技能";
      
      private static const buy_4_title_en:String = "Howitzer Fort";
      
      private static const buy_4_doc_en:String = "Launch howitzer to cause regional damage";
      
      private static const buy_4_title:String = "榴弹炮台";
      
      private static const buy_4_doc:String = "发射榴弹造成区域伤害";
      
      private static const buy_5_title_en:String = "Flame Fort";
      
      private static const buy_5_doc_en:String = "Jet flame to cause regional damage";
      
      private static const buy_5_title:String = "火焰炮台";
      
      private static const buy_5_doc:String = "喷射火焰造成区域伤害";
      
      private static const mine_1_title_en:String = "Mine";
      
      private static const mine_1_doc_en:String = "Mining to provide more money";
      
      private static const mine_1_title:String = "矿石采集场";
      
      private static const mine_1_doc:String = "提供更多的金钱来源";
      
      private static const mine_2_title_en:String = "Mine";
      
      private static const mine_2_doc_en:String = "Mining to provide more money";
      
      private static const mine_2_title:String = "矿石采集场";
      
      private static const mine_2_doc:String = "提供更多的金钱来源";
      
      private static const mine_3_title_en:String = "Mine";
      
      private static const mine_3_doc_en:String = "Mining to provide more money";
      
      private static const mine_3_title:String = "矿石采集场";
      
      private static const mine_3_doc:String = "提供更多的金钱来源";
      
      private static const mine_4_title_en:String = "Mine";
      
      private static const mine_4_doc_en:String = "Mining to provide more money";
      
      private static const mine_4_title:String = "矿石采集场";
      
      private static const mine_4_doc:String = "提供更多的金钱来源";
      
      private static const buy_6_title_en:String = "Experimental Arms Factory";
      
      private static const buy_6_doc_en:String = "Unlocks Suicide Bomber, Super Charger, Assassin and Mobile Fortress";
      
      private static const olck_7_title_en:String = "Experimental Arms Factory";
      
      private static const olck_7_doc_en:String = "Construct Experimental Arms Factory to unlock";
      
      private static const enemy_10_title_en:String = "Suicide Bomber";
      
      private static const enemy_10_doc_en:String = "Runs at Blade Soldier speed. Explodes like a Missile Attack bomb when hit";
      
      private static const enemy_11_title_en:String = "Super Charger";
      
      private static const enemy_11_doc_en:String = "On arrival, every robot attacks 2x faster for 3.5 seconds";
      
      private static const enemy_12_title_en:String = "Assassin";
      
      private static const enemy_12_doc_en:String = "Mark zombies (4 pts; heavies alone). Hunts them, then kneels as decoy";
      
      private static const enemy_13_title_en:String = "Mobile Fortress";
      
      private static const enemy_13_doc_en:String = "Deploys a drone barrier and fires twin guns. Needs Experimental Factory";
      
      private static const enemy_14_title_en:String = "Axe Vanguard";
      
      private static const enemy_14_doc_en:String = "Heavy melee vanguard that cleaves zombies. Needs Heavy Arms Factory";
      
      private static const enemy_15_title_en:String = "Vehicle Platoon";
      
      private static const enemy_15_doc_en:String = "Armored truck that deploys 3 troops on death. Needs War Chariot Factory";
      
      private static const skill_5_title_en:String = "Mine Surge";
      
      private static const skill_5_doc_en:String = "Every mine pays double for its next 2 payouts";
      
      private static const nomoney:String = "缺少资源";
      
      private static const nomoney_en:String = "LACK OF RESOURCES";
      
      private static const easy:String = "简单";
      
      private static const easy_en:String = "Easy";
      
      private static const normal:String = "普通";
      
      private static const normal_en:String = "Normal";
      
      private static const hard:String = "困难";
      
      private static const hard_en:String = "Hard";
       
      
      public function Language()
      {
         super();
      }
      
      public static function getText(param1:String) : String
      {
         var _loc2_:String = null;
         switch(language)
         {
            case "cn":
               _loc2_ = String(Language[param1.toLowerCase() + "_en"]);
               break;
            case "en":
               _loc2_ = String(Language[param1.toLowerCase() + "_en"]);
         }
         return _loc2_;
      }
      
      private static function getMineObj(param1:String) : Goods
      {
         if(param1 != null && param1.indexOf("mine_") == 0 && UI_INFO.value != null)
         {
            return UI_INFO.value.getMineGoods(int(param1.substr(param1.lastIndexOf("_") + 1)));
         }
         return null;
      }
      
      public static function getTitle(param1:String) : String
      {
         var _loc2_:String = null;
         var mineObj:Goods = getMineObj(param1);
         if(mineObj != null)
         {
            if(!Level.hasAddedContent())
            {
               return "Mining to provide more money ($50/yield).";
            }
            if(mineObj.isTurbo)
            {
               _loc2_ = "Turbo Mine";
            }
            else if(mineObj.canUpgradeTurbo())
            {
               _loc2_ = "Mine (Turbo Ready)";
            }
            else if(Goods.allMinesBuilt())
            {
               _loc2_ = "Mine (Max Turbo)";
            }
            else
            {
               _loc2_ = "Mine";
            }
            return _loc2_ + getMoneyValue(param1) + getPOPValue(param1);
         }
         switch(language)
         {
            case "cn":
               _loc2_ = String(Language[param1.toLowerCase() + "_title_en"]) + getMoneyValue(param1) + getPOPValue(param1);
               break;
            case "en":
               _loc2_ = String(Language[param1.toLowerCase() + "_title_en"]) + getMoneyValue(param1) + getPOPValue(param1);
         }
         return _loc2_;
      }
      
      private static function getMoneyValue(param1:String) : String
      {
         var _loc2_:Number = NaN;
         if(param1.search("enemy") != -1)
         {
            _loc2_ = Level.getEnemyMoney(int(String(param1).substr(String(param1).lastIndexOf("_") + 1)));
            if(_loc2_ > Data.gameInfo.money.getValue())
            {
               return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FF0000\'>" + "$:" + _loc2_ + "</FONT>";
            }
            return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FFFFFF\'>" + "$:" + _loc2_ + "</FONT>";
         }
         if(param1.search("_JENEMY_") != -1)
         {
            if(JLineupDatas._checkMoney(param1) > Data.gameInfo.xp.getValue())
            {
               return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FF0000\'>" + "XP:" + JLineupDatas._checkMoney(param1) + "</FONT>";
            }
            return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FFFFFF\'>" + "XP:" + JLineupDatas._checkMoney(param1) + "</FONT>";
         }
         if(param1.search("skill_") != -1)
         {
            _loc2_ = Level.getSkillXP(int(String(param1).substr(String(param1).lastIndexOf("_") + 1)));
            if(_loc2_ > Data.gameInfo.xp.getValue())
            {
               return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FF0000\'>" + "XP:" + _loc2_ + "</FONT>";
            }
            return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FFFFFF\'>" + "XP:" + _loc2_ + "</FONT>";
         }
         if(param1.search("buy_") != -1)
         {
            _loc2_ = Number(Level.getBuildInfo(int(String(param1).substr(String(param1).lastIndexOf("_") + 1)))[0]);
            if(_loc2_ > Data.gameInfo.money.getValue())
            {
               return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FF0000\'>" + "$:" + _loc2_ + "</FONT>";
            }
            return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FFFFFF\'>" + "$:" + _loc2_ + "</FONT>";
         }
         if(param1.search("mine_") != -1)
         {
            var mineObj:Goods = getMineObj(param1);
            if(mineObj != null)
            {
               if(!Level.hasAddedContent())
               {
                  return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#66FF99\'>Built ($50/yield)</FONT>";
               }
               if(mineObj.isTurbo)
               {
                  return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#CC88FF\'>ACTIVE ($75/yield)</FONT>";
               }
               if(mineObj.canUpgradeTurbo())
               {
                  _loc2_ = Goods.TURBO_COST;
                  if(_loc2_ > Data.gameInfo.money.getValue())
                  {
                     return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FF0000\'>Upgrade $:" + _loc2_ + "</FONT>";
                  }
                  return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FFFFFF\'>Upgrade $:" + _loc2_ + "</FONT>";
               }
               if(Goods.allMinesBuilt())
               {
                  return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#AAAAAA\'>Max Turbo (2/2)</FONT>";
               }
               return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#66FF99\'>Built ($50/yield)</FONT>";
            }
            _loc2_ = Level.getMineCost(int(String(param1).substr(String(param1).lastIndexOf("_") + 1)));
            if(_loc2_ > Data.gameInfo.money.getValue())
            {
               return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FF0000\'>" + "$:" + _loc2_ + "</FONT>";
            }
            return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FFFFFF\'>" + "$:" + _loc2_ + "</FONT>";
         }
         if(param1.search("item_") != -1)
         {
            switch(param1)
            {
               case "item_1":
                  return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FFFFFF\'>" + "$:" + 230 + "</FONT>";
               case "item_2":
                  return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FFFFFF\'>" + "$:" + 550 + "</FONT>";
               case "item_3":
                  return "\n<FONT FACE=\'Times New Roman\' SIZE=\'12\' COLOR=\'#FFFFFF\'>" + "$:" + 550 + "</FONT>";
            }
         }
         return "";
      }
      
      private static function getPOPValue(param1:String) : String
      {
         return "";
      }
      
      public static function getDoc(param1:String) : String
      {
         var _loc2_:String = null;
         var mineObj:Goods = getMineObj(param1);
         if(mineObj != null)
         {
            if(!Level.hasAddedContent())
            {
               return "Mining to provide more money ($50/yield).";
            }
            if(mineObj.isTurbo)
            {
               return "Upgraded to Turbo: Produces $75 per yield (+$25 bonus).";
            }
            if(mineObj.canUpgradeTurbo())
            {
               return "Turbo Upgrade Available: Click mine to boost yield to $75 (+$25). " + (Goods.TURBO_MAX - Goods.turboCount()) + "/" + Goods.TURBO_MAX + " slots left.";
            }
            if(Goods.allMinesBuilt())
            {
               return "Turbo limit reached (2/2 Turbo mines active on field).";
            }
            return "Mining to provide more money ($50/yield). Build all 4 mines to unlock Turbo.";
         }
         switch(language)
         {
            case "cn":
               _loc2_ = String(Language[param1.toLowerCase() + "_doc_en"]);
               break;
            case "en":
               _loc2_ = String(Language[param1.toLowerCase() + "_doc_en"]);
         }
         return _loc2_;
      }
      
      public static function getCost(param1:String) : Number
      {
         return 200;
      }
   }
}
