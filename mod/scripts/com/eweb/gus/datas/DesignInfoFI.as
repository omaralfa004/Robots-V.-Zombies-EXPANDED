package com.eweb.gus.datas
{
   import flash.utils.ByteArray;
   
   public class DesignInfoFI
   {
      
      private static const _goods_1:Object = {"stand":[[[1,Infinity],["playfinished"],null],[1,["addSound"],["SFX_建筑降落2"]],[33,["finishedstop"],null]]};
      
      private static const _goods_2:Object = {"stand":[[[1,Infinity],["playfinished"],null],[1,["addSound"],["SFX_建筑降落2"]],[44,["finishedstop"],null]]};
      
      private static const _goods_3:Object = {"stand":[[[1,Infinity],["playfinished"],null],[1,["addSound"],["SFX_建筑降落2"]],[50,["finishedstop"],null]]};
      
      private static const _goods_4:Object = {"stand":[[[1,Infinity],["playfinished"],null],[1,["addSound"],["SFX_建筑降落2"]],[40,["finishedstop"],null]]};
      
      private static const _goods_7:Object = {"stand":[[[1,Infinity],["playfinished"],null],[1,["addSound"],["SFX_建筑降落2"]],[44,["finishedstop"],null]]};
      
      private static const _goods_6:Object = {"stand":[[[1,Infinity],["playfinished"],null],[1,["addSound"],["SFX_建筑降落2"]],[44,["finishedstop"],null]]};
      
      private static const _commander_1:Object = {
         "s_die1":[[1,["speed"],[[0,0]]],[21,["stopframe"],null]],
         "call":[[[1,Infinity],["playfinished"],null]],
         "command1":[[[1,Infinity],["playfinished"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _born:Object = {
         "skill2":[[[50,Infinity,25],["areashoot"],[400]],[[50,Infinity,25],["addSound"],["SFX_空投炸弹空中发行"]],[150,["finished","ready"],null]],
         "skill4":[[[50,Infinity,25],["areashoot"],[200]],[[50,Infinity,25],["addSound"],["SFX_空投炸弹空中发行"]],[175,["finished","ready"],null]]
      };
      
      private static const _skill:Object = {
         "skill_1":[[1,["skill_1"],[null]],[1,["finished","ready"],null]],
         "skill_2":[[1,["skill_2"],[null]],[1,["finished","ready"],null]],
         "skill_3":[[[1,90,5],["skill_3"],[null]],[[1,90,5],["addSound"],["SFX_空投炸弹空中发行"]],[1,["finished","ready"],null]],
         "skill_4":[[1,["skill_4"],[null]],[1,["addSound"],["SFX_空投炸弹空中发行"]],[1,["finished","ready"],null]]
      };
      
      private static const _plane_1:Object = {
         "fly":[[1,["finished","ready"],null],[1,["addSoundJust"],["SFX_空袭"]],[[70,Infinity,35],["shoot"],[1]],[[76,Infinity,35],["shoot"],[1]],[[82,Infinity,35],["shoot"],[1]],[[88,Infinity,35],["shoot"],[1]]],
         "s_die1":[[1,["isLand"],null],[3,["addEffect"],["特效_爆炸2"]],[3,["deleteMe"],null]]
      };
      
      private static const _enemy_1:Object = {
         "s_attack1":[[23,["finished","ready"],null],[[5,20,5],["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击1"]]],
         "q_attack1":[[21,["finished","ready"],null],[[5,18,5],["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击1"]]],
         "c_attack1":[[23,["finished","ready"],null],[5,["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击1"]]],
         "throw1":[[25,["finished","ready"],null],[19,["shoot"],[1]],[3,["addSound"],["SFX_仍手雷"]]],
         "squat_ready":[[[1,Infinity],["playfinished"],null]],
         "squat_resume":[[[1,Infinity],["playfinished"],null]],
         "creep_ready":[[[1,Infinity],["playfinished"],null]],
         "creep_resume":[[[1,Infinity],["playfinished"],null]],
         "c_die1":[[1,["speed"],[[0,0]]],[15,["stopframe"],null]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_2:Object = {
         "s_attack1":[[23,["finished","ready"],null],[[5,20,5],["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击4"]]],
         "q_attack1":[[21,["finished","ready"],null],[[5,18,5],["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击4"]]],
         "c_attack1":[[23,["finished","ready"],null],[5,["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击4"]]],
         "throw1":[[30,["finished","ready"],null],[13,["shoot"],[1]],[3,["addSound"],["SFX_仍手雷"]]],
         "squat_ready":[[[1,Infinity],["playfinished"],null]],
         "squat_resume":[[[1,Infinity],["playfinished"],null]],
         "creep_ready":[[[1,Infinity],["playfinished"],null]],
         "creep_resume":[[[1,Infinity],["playfinished"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[[57,["stopframe"],null]]
      };
      
      private static const _enemy_3:Object = {
         "s_attack1":[[40,["finished","ready"],null],[[5,40,5],["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击3"]]],
         "q_attack1":[[60,["finished","ready"],null],[[5,60,4],["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击3"]]],
         "c_attack1":[[20,["finished","ready"],null],[5,["randomshoot"],[1]]],
         "throw1":[[30,["finished","ready"],null],[13,["shoot"],[1]],[3,["addSound"],["SFX_仍手雷"]]],
         "squat_ready":[[[1,Infinity],["playfinished"],null]],
         "squat_resume":[[[1,Infinity],["playfinished"],null]],
         "creep_ready":[[[1,Infinity],["playfinished"],null]],
         "creep_resume":[[[1,Infinity],["playfinished"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_4:Object = {
         "s_attack1":[[107,["finished","ready"],null],[[5,100,5],["randomshoot"],[1]],[[5,100,5],["addSound"],["SFX_机枪兵攻击4"]]],
         "c_attack1":[[33,["finished","ready"],null],[[6,21,2],["shoot"],[1]],[[6,10,2],["addSound"],["SFX_飞弹"]]],
         "squat_ready":[[[1,Infinity],["playfinished"],null]],
         "squat_resume":[[[1,Infinity],["playfinished"],null]],
         "creep_ready":[[[1,Infinity],["playfinished"],null]],
         "creep_resume":[[[1,Infinity],["playfinished"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[[35,["stopframe"],null]]
      };
      
      private static const _enemy_5:Object = {
         "s_attack1":[[95,["finished","ready"],null],[8,["shoot"],[1]],[8,["addSound"],["SFX_飞弹"]]],
         "c_attack1":[[95,["finished","ready"],null],[8,["shoot"],[1]],[8,["addSound"],["SFX_飞弹"]]],
         "q_attack1":[[80,["finished","ready"],null],[7,["shoot"],[1]],[7,["addSound"],["SFX_飞弹"]]],
         "squat_ready":[[[1,Infinity],["playfinished"],null]],
         "squat_resume":[[[1,Infinity],["playfinished"],null]],
         "creep_ready":[[[1,Infinity],["playfinished"],null]],
         "creep_resume":[[[1,Infinity],["playfinished"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_6:Object = {
         "s_attack1":[[75,["finished","ready"],null],[[24,51,4],["randomshoot"],[1]],[24,["addSound"],["SFX_机枪兵攻击4"]]],
         "q_attack1":[[64,["finished","ready"],null],[6,["shoot"],[1]],[6,["addSound"],["SFX_火箭炮"]],[[11,64,4],["randomshoot"],[2]],[11,["addSound"],["SFX_机枪兵攻击4"]]],
         "squat_ready":[[[1,Infinity],["playfinished"],null]],
         "squat_resume":[[[1,Infinity],["playfinished"],null]],
         "creep_ready":[[[1,Infinity],["playfinished"],null]],
         "creep_resume":[[[1,Infinity],["playfinished"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_7:Object = {
         "s_attack1":[[104,["finished","ready"],null],[89,["shoot"],[1]],[89,["addSound"],["SFX_迫击炮"]]],
         "c_attack1":[[104,["finished","ready"],null],[89,["shoot"],[1]],[89,["addSound"],["SFX_迫击炮"]]],
         "q_attack1":[[104,["finished","ready"],null],[89,["shoot"],[1]],[89,["addSound"],["SFX_迫击炮"]]],
         "stand_ready":[[[1,Infinity],["playfinished"],null]],
         "stand_resume":[[[1,Infinity],["playfinished"],null]],
         "squat_ready":[[[1,Infinity],["playfinished"],null]],
         "squat_resume":[[[1,Infinity],["playfinished"],null]],
         "creep_ready":[[[1,Infinity],["playfinished"],null]],
         "creep_resume":[[[1,Infinity],["playfinished"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_8:Object = {
         "s_attack1":[[[7,15],["attack"],[1]],[[24,32],["attack"],[1]],[20,["addSound"],["SFX_异能兵攻击",4]],[32,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_10:Object = {
         "s_attack1":[[[7,15],["attack"],[1]],[[24,32],["attack"],[1]],[20,["addSound"],["SFX_异能兵攻击",4]],[32,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_11:Object = {
         "s_attack1":[[20,["finished","ready"],null],[5,["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击1"]]],
         "q_attack1":[[20,["finished","ready"],null],[5,["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击1"]]],
         "c_attack1":[[20,["finished","ready"],null],[5,["randomshoot"],[1]],[5,["addSound"],["SFX_机枪兵攻击1"]]],
         "squat_ready":[[[1,Infinity],["playfinished"],null]],
         "squat_resume":[[[1,Infinity],["playfinished"],null]],
         "creep_ready":[[[1,Infinity],["playfinished"],null]],
         "creep_resume":[[[1,Infinity],["playfinished"],null]],
         "c_die1":[[1,["speed"],[[0,0]]],[15,["stopframe"],null]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_12:Object = {
         "s_attack1":[[[7,15],["attack"],[1]],[20,["addSound"],["SFX_异能兵攻击",4]],[32,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_13:Object = {
         "s_attack1":[[75,["finished","ready"],null],[[5,70,5],["randomshoot"],[1]],[[7,72,5],["randomshoot"],[2]],[[5,70,10],["addSound"],["SFX_机枪兵攻击4"]]],
         "q_attack1":[[64,["finished","ready"],null],[[5,60,5],["randomshoot"],[1]],[[7,62,5],["randomshoot"],[2]],[[5,60,10],["addSound"],["SFX_机枪兵攻击4"]]],
         "squat_ready":[[[1,Infinity],["playfinished"],null]],
         "squat_resume":[[[1,Infinity],["playfinished"],null]],
         "creep_ready":[[[1,Infinity],["playfinished"],null]],
         "creep_resume":[[[1,Infinity],["playfinished"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_14:Object = {
         "s_attack1":[[18,["attack"],[1]],[18,["addSound"],["SFX_异能兵攻击",4]],[32,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _enemy_15:Object = {
         "s_attack1":[[75,["finished","ready"],null],[[6,60,6],["randomshoot"],[1]],[[5,65,5],["randomshoot"],[2]],[[6,60,12],["addSound"],["SFX_机枪兵攻击4"]],[5,["addSound"],["SFX_机枪兵攻击1"]]],
         "squat_ready":[[[1,Infinity],["playfinished"],null]],
         "squat_resume":[[[1,Infinity],["playfinished"],null]],
         "creep_ready":[[[1,Infinity],["playfinished"],null]],
         "creep_resume":[[[1,Infinity],["playfinished"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_1:Object = {
         "s_attack1":[[[13,60,4],["attack"],[1]],[60,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[2,["addSound"],["SFX_僵尸死亡",4]],[25,["stopframe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_2:Object = {
         "s_attack1":[[[1,50,4],["attack"],[1]],[50,["finished","ready"],null],[20,["addSound"],["SFX_僵尸攻击1"]]],
         "move":[[7,["moveToEnemyXYZ"],[[-20,0,0,80]]],[14,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[2,["addSound"],["SFX_僵尸死亡",4]],[27,["deleteMe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_3:Object = {
         "s_attack1":[[[17,37,4],["attack"],[1]],[37,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[2,["addSound"],["SFX_僵尸死亡",4]],[9,["stopframe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_4:Object = {
         "s_attack1":[[17,["attack"],[1]],[36,["attack"],[1]],[40,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[2,["addSound"],["SFX_僵尸死亡",4]],[28,["stopframe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_5:Object = {
         "s_attack1":[[3,["shoot"],[1]],[100,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[2,["addSound"],["SFX_空中击中1"]],[9,["isLand"],null],[17,["stopframe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_7:Object = {
         "s_attack1":[[[13,40,4],["attack"],[1]],[40,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[2,["addSound"],["SFX_空中击中1"]],[9,["isLand"],null],[17,["stopframe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_6:Object = {
         "s_attack1":[[29,["shoot"],[1]],[33,["shoot"],[1]],[37,["shoot"],[1]],[55,["finished","ready"],null]],
         "s_attack2":[[30,["shoot"],[1]],[60,["finished","ready"],null]],
         "s_attack3":[[[6,76],["randomshoot"],[1]],[121,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[9,["isLand"],null],[17,["stopframe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_8:Object = {
         "s_attack1":[[20,["attack"],[1]],[24,["addSound"],["SFX_爆炸"]],[48,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[2,["addSound"],["SFX_僵尸死亡",4]],[36,["stopframe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_9:Object = {
         "s_attack1":[[29,["attack"],[1]],[33,["attack"],[1]],[48,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[2,["addSound"],["SFX_僵尸死亡",4]],[28,["stopframe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_10:Object = {
         "s_attack1":[[14,["attack"],[1]],[14,["addSound"],["SFX_机枪兵攻击4"]],[32,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[2,["addSound"],["SFX_僵尸死亡",4]],[32,["stopframe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _zombie_11:Object = {
         "s_attack1":[[14,["attack"],[1]],[14,["addSound"],["SFX_机枪兵攻击1"]],[32,["finished","ready"],null]],
         "c_die1":[[1,["speed"],[[0,0]]]],
         "q_die1":[[1,["speed"],[[0,0]]]],
         "s_die1":[[1,["speed"],[[0,0]]],[2,["addSound"],["SFX_僵尸死亡",4]],[28,["stopframe"],null]],
         "win":[],
         "lose":[]
      };
      
      private static const _buildgun_1:Object = {
         "s_attack1":[[4,["finished","ready"],null],[1,["Jshoot"],[1]],[4,["JgotoFrame"],["stand"]],[4,["addSound"],["SFX_机枪兵攻击1"]]],
         "s_attack2":[[25,["finished","ready"],null],[10,["shoot"],[1]],[11,["shoot"],[1]],[25,["JgotoFrame"],["stand"]],[1,["addSound"],["SFX_飞弹"]]],
         "break1":[[[1,Infinity,50],["randomshoot"],[1]],[[1,Infinity,51],["randomshoot"],[1]],[[1,Infinity,52],["randomshoot"],[1]],[[1,Infinity,53],["randomshoot"],[1]],[[1,Infinity,54],["randomshoot"],[1]],[[1,Infinity,55],["randomshoot"],[1]]]
      };
      
      private static const _buildgun_2:Object = {"s_attack1":[[99,["finished","ready"],null],[[1,99,3],["shoot"],[1]]]};
      
      private static const _buildgun_3:Object = {
         "s_attack1":[[40,["finished","ready"],null],[11,["shoot"],[1]],[13,["shoot"],[1]]],
         "s_die1":[[1,["addEffect"],[["特效_爆炸A",10,0,-30]]],[2,["addEffect"],[["特效_爆炸2",0,0,-30]]],[3,["addEffect"],[["特效_爆炸A",-10,0,-30]]],[4,["addEffect"],[["特效_爆炸2",10,0,-30]]],[5,["addEffect"],[["特效_爆炸A",0,0,-30]]],[6,["addEffect"],[["特效_爆炸2",0,0,-30]]],[7,["addEffect"],[["特效_爆炸A",10,0,-30]]],[8,["addEffect"],[["特效_爆炸A",10,0,-30]]],[8,["deleteMe"],null]]
      };
      
      private static const _bullet_8:Object = {"stand":[[55,["deleteMe"],null]]};
      
      private static const _bullet_empty:Object = {"stand":[[2,["deleteMe"],null]]};
      
      private static const _bullet_2:Object = {"stand":[[[1,Infinity,2],["addEffect"],["特效_烟尘"]],[1,["finished"],null]]};
      
      private static const _bullet_3:Object = {
         "stand":[],
         "die1":[[1,["deleteMe"],null],[1,["addSmog"],[[0,125]]]]
      };
      
      private static const _bullet_4:Object = {"stand":[[[1,Infinity,2],["addEffect"],["特效_烟尘"]],[50,["moveToEnemy"],[-300]],[51,["changeMoveType"],[4]]]};
      
      private static const _bullet_6:Object = {"stand":[[[1,Infinity,2],["addEffect"],["特效_烟尘"]]]};
       
      
      public function DesignInfoFI()
      {
         super();
      }
      
      public static function cloneData(param1:String) : *
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(DesignInfoFI["_" + param1.toLowerCase()]);
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
   }
}
