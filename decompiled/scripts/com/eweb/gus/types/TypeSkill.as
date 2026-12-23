package com.eweb.gus.types
{
   import com.eweb.gus.datas.Language;
   import universals.gus.ArrayObject;
   
   public class TypeSkill extends TypeSuper
   {
       
      
      public var py_throwAble1:Boolean;
      
      public var py_throwAble1_Title:String = "投掷手雷";
      
      public var py_throwAble1_Doc:String = "训练士兵投掷手雷";
      
      public var py_throwAble1_Title_en:String = "Throw Grenades";
      
      public var py_throwAble1_Doc_en:String = "Train soldiers to throw grenades";
      
      public var py_addSpeedAble1:Boolean;
      
      public var py_addSpeedAble1_Title:String = "速度提升 I";
      
      public var py_addSpeedAble1_Doc:String = "增加部队移动速度 \n等级1：初步增加移动速度";
      
      public var py_addSpeedAble1_Title_en:String = "Speed Upgrade I";
      
      public var py_addSpeedAble1_Doc_en:String = "Increase the speed of troop movements \tLevel1：Initial increase in speed";
      
      public var py_addSpeedAble2:Boolean;
      
      public var py_addSpeedAble2_Title:String = "速度提升 II";
      
      public var py_addSpeedAble2_Doc:String = "增加部队移动速度 \n等级2：大幅增加移动速度";
      
      public var py_addSpeedAble2_Title_en:String = "Speed Upgrade II";
      
      public var py_addSpeedAble2_Doc_en:String = "Increase the speed of troop movements \tLevel2：Large increase in speed";
      
      public var py_addSpeedAble3:Boolean;
      
      public var py_addSpeedAble3_Title:String = "速度提升 III";
      
      public var py_addSpeedAble3_Doc:String = "增加部队移动速度 \n等级3：强力增加移动速度";
      
      public var py_addSpeedAble3_Title_en:String = "Speed Upgrade III";
      
      public var py_addSpeedAble3_Doc_en:String = "Increase the speed of troop movements \tLevel3：Significant increase in speed";
      
      public var py_addAttackAble1:Boolean;
      
      public var py_addAttackAble1_Title:String = "火力加强 I";
      
      public var py_addAttackAble1_Doc:String = "增加部队攻击力 \n等级1：初步增加攻击力";
      
      public var py_addAttackAble1_Title_en:String = "Damage Upgrade I";
      
      public var py_addAttackAble1_Doc_en:String = "Increase the power of army\'s attack \tLevel1：Initial increase in damage power.";
      
      public var py_addAttackAble2:Boolean;
      
      public var py_addAttackAble2_Title:String = "火力加强 II";
      
      public var py_addAttackAble2_Doc:String = "增加部队攻击力 \n等级2：大幅增加攻击力";
      
      public var py_addAttackAble2_Title_en:String = "Damage Upgrade II";
      
      public var py_addAttackAble2_Doc_en:String = "Increase the power of army\'s attack \tLevel2：Large increase in damage power.";
      
      public var py_addAttackAble3:Boolean;
      
      public var py_addAttackAble3_Title:String = "火力加强 III";
      
      public var py_addAttackAble3_Doc:String = "增加部队攻击力 \n等级3：强力增加攻击力";
      
      public var py_addAttackAble3_Title_en:String = "Damage Upgrade III";
      
      public var py_addAttackAble3_Doc_en:String = "Increase the power of army\'s attack \tLevel2：Significant increase in damage power.";
      
      public var py_addAttackLong1:Boolean;
      
      public var py_addAttackLong1_Title:String = "射程加强 I";
      
      public var py_addAttackLong1_Doc:String = "增加射击距离 \n等级1：精准武器射程";
      
      public var py_addAttackLong1_Title_en:String = "Range Upgrade I";
      
      public var py_addAttackLong1_Doc_en:String = "Increase the distance of shooting \tLevel1：Precise shooting range";
      
      public var py_addAttackLong2:Boolean;
      
      public var py_addAttackLong2_Title:String = "射程加强 II";
      
      public var py_addAttackLong2_Doc:String = "增加射击距离 \n等级2：强化火药推进";
      
      public var py_addAttackLong2_Title_en:String = "Range Upgrade II";
      
      public var py_addAttackLong2_Doc_en:String = "Increase the distance of shooting \tLevel2：Reinforce gunpowder";
      
      public var py_addAttackStandard1:Boolean;
      
      public var py_addAttackStandard1_Title:String = "精准加强 I";
      
      public var py_addAttackStandard1_Doc:String = "训练部队射击精准度 \n等级1：训练士兵射击精准";
      
      public var py_addAttackStandard1_Title_en:String = "Precision Upgrade I";
      
      public var py_addAttackStandard1_Doc_en:String = "Train the shooting precision of troops \tLevel1：Train troops to shoot more accurately";
      
      public var py_addAttackStandard2:Boolean;
      
      public var py_addAttackStandard2_Title:String = "精准加强 II";
      
      public var py_addAttackStandard2_Doc:String = "训练部队射击精准度 \n等级2：加强武器准星";
      
      public var py_addAttackStandard2_Title_en:String = "Precision Upgrade II";
      
      public var py_addAttackStandard2_Doc_en:String = "Train the shooting precision of troops \tLevel2：Increase the accuracy of weapons";
      
      public var py_subTankCD1:Boolean;
      
      public var py_subTankCD1_Title:String = "降低冷却";
      
      public var py_subTankCD1_Doc:String = "降低技能释放时间";
      
      public var py_subTankCD1_Title_en:String = "Reduce Time";
      
      public var py_subTankCD1_Doc_en:String = "Reduce the time of skills release";
      
      public var ia_fireAble1:Boolean;
      
      public const ia_fireAble1_Title:String = "鼓舞士气 I";
      
      public const ia_fireAble1_Doc:String = "聚集附近士兵进行突击 \n等级1：初步提升攻击力";
      
      public const ia_fireAble1_Title_en:String = "Boost Morale I";
      
      public const ia_fireAble1_Doc_en:String = "Gather soldiers around to launch an assault \tLevel1：Initial increase in Damage";
      
      public var ia_fireAble2:Boolean;
      
      public const ia_fireAble2_Title:String = "鼓舞士气 II";
      
      public const ia_fireAble2_Doc:String = "聚集附近士兵进行突击 \n等级2：大幅提升攻击力";
      
      public const ia_fireAble2_Title_en:String = "Boost Morale II";
      
      public const ia_fireAble2_Doc_en:String = "Gather soldiers around to launch an assault \tLevel2：Large increase in Damage";
      
      public var ia_fireAble3:Boolean;
      
      public const ia_fireAble3_Title:String = "鼓舞士气 III";
      
      public const ia_fireAble3_Doc:String = "聚集附近士兵进行突击 \n等级3：强力提升攻击力";
      
      public const ia_fireAble3_Title_en:String = "Boost Morale III";
      
      public const ia_fireAble3_Doc_en:String = "Gather soldiers around to launch an assault \tLevel3：Significant increase in Damage";
      
      public var ia_planeAble1:Boolean;
      
      public const ia_planeAble1_Title:String = "空袭支援 I";
      
      public const ia_planeAble1_Doc:String = "召唤空军支援 \n等级1：召唤直升机单体";
      
      public const ia_planeAble1_Title_en:String = "Air Support I";
      
      public const ia_planeAble1_Doc_en:String = "Summon air force for support \tLevel1：Summon helicopter monomer";
      
      public var ia_planeAble2:Boolean;
      
      public const ia_planeAble2_Title:String = "空袭支援 II";
      
      public const ia_planeAble2_Doc:String = "召唤空军支援 \n等级2：召唤空军支援小队";
      
      public const ia_planeAble2_Title_en:String = "Air Support II";
      
      public const ia_planeAble2_Doc_en:String = "Summon air force for support \tLevel2：Summon helicopter Squad";
      
      public var ia_planeAble3:Boolean;
      
      public const ia_planeAble3_Title:String = "空袭支援 III";
      
      public const ia_planeAble3_Doc:String = "召唤空军支援 \n等级3：召唤空军支援总队";
      
      public const ia_planeAble3_Title_en:String = "Air Support III";
      
      public const ia_planeAble3_Doc_en:String = "Summon air force for support \tLevel3：Summon helicopter Corps";
      
      public var ia_bombardmentAble1:Boolean;
      
      public const ia_bombardmentAble1_Title:String = "炮兵支援 I";
      
      public const ia_bombardmentAble1_Doc:String = "召唤破击炮支援 \n等级1：召唤迫击炮小队";
      
      public const ia_bombardmentAble1_Title_en:String = "Artillery Support I";
      
      public const ia_bombardmentAble1_Doc_en:String = "Summon mortar force for support \tLevel1：Summon Mortar Squad";
      
      public var ia_bombardmentAble2:Boolean;
      
      public const ia_bombardmentAble2_Title:String = "炮兵支援 II";
      
      public const ia_bombardmentAble2_Doc:String = "召唤破击炮支援 \n等级2：召唤迫击炮连队";
      
      public const ia_bombardmentAble2_Title_en:String = "Artillery Support II";
      
      public const ia_bombardmentAble2_Doc_en:String = "Summon mortar force for support \tLevel1：Summon Mortar Regiment";
      
      public var ia_bombardmentAble3:Boolean;
      
      public const ia_bombardmentAble3_Title:String = "炮兵支援 III";
      
      public const ia_bombardmentAble3_Doc:String = "召唤破击炮支援 \n等级3：召唤迫击炮军团";
      
      public const ia_bombardmentAble3_Title_en:String = "Artillery Support III";
      
      public const ia_bombardmentAble3_Doc_en:String = "Summon mortar force for support \tLevel1：Summon Mortar Corps";
      
      public var ia_smogAble1:Boolean;
      
      public const ia_smogAble1_Title:String = "战术烟雾 I";
      
      public const ia_smogAble1_Doc:String = "降低区域内士兵的能见度 \n等级1：初步降低移动速度";
      
      public const ia_smogAble1_Title_en:String = "Smoke Tactics I";
      
      public const ia_smogAble1_Doc_en:String = "Reduce the visibility of the region \tLevel1：Initial decrease in speed of movement";
      
      public var ia_smogAble2:Boolean;
      
      public const ia_smogAble2_Title:String = "战术烟雾 II";
      
      public const ia_smogAble2_Doc:String = "降低区域内士兵的能见度 \n等级2：大幅降低移动速度";
      
      public const ia_smogAble2_Title_en:String = "Smoke Tactics II";
      
      public const ia_smogAble2_Doc_en:String = "Reduce the visibility of the region \tLevel2：Large decrease in speed of movement";
      
      public var ia_smogAble3:Boolean;
      
      public const ia_smogAble3_Title:String = "战术烟雾 III";
      
      public const ia_smogAble3_Doc:String = "降低区域内士兵的能见度 \n等级3：严重降低移动速度";
      
      public const ia_smogAble3_Title_en:String = "Smoke Tactics III";
      
      public const ia_smogAble3_Doc_en:String = "Reduce the visibility of the region \tLevel3：Significant decrease in speed of movement";
      
      public var level:Number = 1;
      
      public var skillpoint:Number = 0;
      
      public var experience:Number = 0;
      
      public var experience_total:Number = 25;
      
      private const _skillinfo:Array = [["py_addAttackAble1",2,[]],["py_addAttackAble2",3,["py_addAttackAble1"]],["py_addAttackAble3",5,["py_addAttackAble2"]],["py_addAttackLong1",2,[]],["py_addAttackLong2",3,["py_addAttackLong1"]],["py_addAttackStandard1",2,[]],["py_addAttackStandard2",3,["py_addAttackStandard1"]],["py_addSpeedAble1",2,[]],["py_addSpeedAble2",3,["py_addSpeedAble1"]],["py_addSpeedAble3",5,["py_addSpeedAble2"]],["py_throwAble1",5,[]],["py_subTankCD1",5,["py_addAttackStandard2","py_addSpeedAble3","py_addAttackLong2"]],["ia_bombardmentAble1",2,[]],["ia_bombardmentAble2",3,["ia_bombardmentAble1"]],["ia_bombardmentAble3",5,["ia_bombardmentAble2","ia_planeAble2"]],["ia_fireAble1",2,[]],["ia_fireAble2",3,["ia_fireAble1"]],["ia_fireAble3",5,["ia_fireAble2","ia_smogAble2"]],["ia_planeAble1",2,[]],["ia_planeAble2",3,["ia_planeAble1"]],["ia_planeAble3",5,["ia_planeAble2","ia_smogAble2"]],["ia_smogAble1",2,[]],["ia_smogAble2",3,["ia_smogAble1"]],["ia_smogAble3",5,["ia_smogAble2"]]];
      
      public function TypeSkill(param1:Object = null)
      {
         super(param1);
      }
      
      public function getIsSelect(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Number = ArrayObject.isIndex(_skillinfo,param1,0);
         return _loc3_ != -1 && Boolean(this[param1]);
      }
      
      public function getIsHasPoint(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Number = ArrayObject.isIndex(_skillinfo,param1,0);
         return _loc3_ != -1;
      }
      
      public function getIsCanAdd(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc4_:String = null;
         var _loc3_:Number = ArrayObject.isIndex(_skillinfo,param1,0);
         if(_loc3_ != -1)
         {
            if(!this[param1])
            {
               _loc2_ = true;
               for each(_loc4_ in _skillinfo[_loc3_][2])
               {
                  if(!this[_loc4_])
                  {
                     _loc2_ = false;
                     break;
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public function getIsCostPoint(param1:String) : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = ArrayObject.isIndex(_skillinfo,param1,0);
         return Number(_skillinfo[_loc3_][1]);
      }
      
      public function getSkilTitle(param1:String) : String
      {
         var _loc2_:String = null;
         switch(Language.language)
         {
            case "cn":
               _loc2_ = String(this[param1 + "_Title"]);
               break;
            case "en":
               _loc2_ = String(this[param1 + "_Title_en"]);
         }
         return _loc2_;
      }
      
      public function getSkilDoc(param1:String) : String
      {
         var _loc2_:String = String(this[param1 + ""]);
         switch(Language.language)
         {
            case "cn":
               _loc2_ = String(this[param1 + "_Doc"]);
               break;
            case "en":
               _loc2_ = String(this[param1 + "_Doc_en"]);
         }
         return _loc2_;
      }
      
      public function getPlaneTotal() : Number
      {
         var _loc1_:Number = NaN;
         switch(true)
         {
            case ia_planeAble3:
               _loc1_ = 3;
               break;
            case ia_planeAble2:
               _loc1_ = 2;
               break;
            case ia_planeAble1:
               _loc1_ = 1;
         }
         return _loc1_;
      }
      
      public function getBronSmog() : Number
      {
         var _loc1_:Number = 0;
         switch(true)
         {
            case ia_smogAble3:
               _loc1_ = 3;
               break;
            case ia_smogAble2:
               _loc1_ = 2;
               break;
            case ia_smogAble1:
               _loc1_ = 1;
         }
         return _loc1_;
      }
      
      public function getBronBomb() : Number
      {
         var _loc1_:Number = 0;
         switch(true)
         {
            case ia_bombardmentAble3:
               _loc1_ = 3;
               break;
            case ia_bombardmentAble2:
               _loc1_ = 2;
               break;
            case ia_bombardmentAble1:
               _loc1_ = 1;
         }
         return _loc1_;
      }
      
      public function getAttackLong() : Number
      {
         var _loc1_:Number = 1;
         switch(true)
         {
            case py_addAttackLong2:
               _loc1_ = 1.1;
               break;
            case py_addAttackLong1:
               _loc1_ = 1.05;
         }
         return _loc1_;
      }
      
      public function getResumeMul() : Number
      {
         var _loc1_:Number = 1;
         switch(true)
         {
            case py_subTankCD1:
               _loc1_ = 0.5;
         }
         return _loc1_;
      }
      
      public function getChangeTimeMul() : Number
      {
         var _loc1_:Number = 1;
         switch(true)
         {
            case ia_fireAble3:
               _loc1_ = 2;
               break;
            case ia_fireAble2:
               _loc1_ = 1.5;
               break;
            case ia_fireAble1:
               _loc1_ = 1;
         }
         return _loc1_;
      }
      
      public function getAttackMul() : Number
      {
         var _loc1_:Number = 1;
         switch(true)
         {
            case py_addAttackAble3:
               _loc1_ = 1.5;
               break;
            case py_addAttackAble2:
               _loc1_ = 1.4;
               break;
            case py_addAttackAble1:
               _loc1_ = 1.2;
         }
         return _loc1_;
      }
      
      public function getSpeedMul() : Number
      {
         var _loc1_:Number = 1;
         switch(true)
         {
            case py_addSpeedAble3:
               _loc1_ = 1.5;
               break;
            case py_addSpeedAble2:
               _loc1_ = 1.3;
               break;
            case py_addSpeedAble1:
               _loc1_ = 1.2;
         }
         return _loc1_;
      }
      
      public function getCommanderSkill() : Array
      {
         var _loc1_:Array = [];
         if(ia_fireAble1)
         {
            _loc1_.push("skill_1");
         }
         if(ia_smogAble1)
         {
            _loc1_.push("skill_2");
         }
         if(ia_planeAble1)
         {
            _loc1_.push("skill_3");
         }
         if(ia_bombardmentAble1)
         {
            _loc1_.push("skill_4");
         }
         return _loc1_;
      }
   }
}
