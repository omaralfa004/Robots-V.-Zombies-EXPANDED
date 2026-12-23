package com.eweb.gus.datas
{
   import flash.utils.ByteArray;
   
   public class DesignInfoAttribute
   {
      
      private static const _build_1:Object = {
         "healthobject":{"hp":1200},
         "MT":true
      };
      
      private static const _enemy_1:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":1.6,
         "lookfar":150,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":8}
      };
      
      private static const _enemy_2:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":1,
         "lookfar":100,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":38}
      };
      
      private static const _enemy_3:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":1.79,
         "lookfar":150,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":55}
      };
      
      private static const _enemy_4:Object = {
         "attackinfo":[["c_attack2","stand",20,0.8],["s_attack1","stand",20,0.4]],
         "speed":1.45,
         "lookfar":200,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":30}
      };
      
      private static const _enemy_5:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8],["c_attack1","creep",20,0.8]],
         "speed":1,
         "lookfar":300,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":10}
      };
      
      private static const _enemy_6:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":1.35,
         "lookfar":150,
         "isMoveY":false,
         "findState":["stand","walk"],
         "healthobject":{"hp":60}
      };
      
      private static const _enemy_7:Object = {
         "attackinfo":[["q_attack1","stand",20,0.8],["q_attack1","creep",20,0.8]],
         "speed":0.8,
         "lookfar":270,
         "isMoveY":false,
         "findState":["stand","walk"],
         "healthobject":{"hp":8}
      };
      
      private static const _enemy_8:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":2.5,
         "attackNum":2 * Data.enemyInfo.getAttackMul(),
         "attackTotoFrame":40,
         "lookfar":20,
         "isMoveY":true,
         "findState":["stand","walk"],
         "lockwidth":10,
         "healthobject":{"hp":45}
      };
      
      private static const _enemy_10:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":2.5,
         "lookfar":20,
         "isMoveY":true,
         "findState":["stand","walk"],
         "lockwidth":10,
         "healthobject":{"hp":45}
      };
      
      private static const _enemy_11:Object = {
         "attackinfo":[["s_attack1","stand",4,1]],
         "speed":1.6,
         "lookfar":150,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":15}
      };
      
      private static const _enemy_12:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":6,
         "lookfar":20,
         "isMoveY":true,
         "isUnfind":true,
         "findState":["stand","fly","walk"],
         "lockwidth":10,
         "healthobject":{"hp":45}
      };
      
      private static const _enemy_13:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":1.35,
         "lookfar":170,
         "isMoveY":false,
         "findState":["stand","walk"],
         "healthobject":{"hp":120}
      };
      
      private static const _enemy_14:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":1.4,
         "lookfar":28,
         "lockwidth":14,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":70}
      };
      
      private static const _enemy_15:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":1.95,
         "lookfar":125,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":55}
      };
      
      private static const _zombie_1:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.5,
         "attackNum":1 * Data.enemyInfo.getAttackMul(),
         "attackTotoFrame":60,
         "lookfar":20,
         "lockwidth":10,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":14}
      };
      
      private static const _zombie_2:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.72,
         "lookfar":20,
         "lockwidth":10,
         "moveAble":true,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":22}
      };
      
      private static const _zombie_3:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.85,
         "lookfar":20,
         "lockwidth":10,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":65}
      };
      
      private static const _zombie_4:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.9,
         "lookfar":20,
         "lockwidth":10,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":260}
      };
      
      private static const _zombie_5:Object = {
         "attackinfo":[["s_attack1","fly",20,0.8]],
         "speed":0.55,
         "lookfar":20,
         "lockwidth":10,
         "walkAble":false,
         "flyAble":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":40}
      };
      
      private static const _zombie_7:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.85,
         "lookfar":20,
         "lockwidth":10,
         "walkAble":false,
         "flyAble":true,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":35}
      };
      
      private static const _zombie_6:Object = {
         "attackinfo":[["s_attack1","stand",20,0.3],["s_attack2","stand",20,0.6],["s_attack3","stand",20,1]],
         "speed":0.2,
         "lookfar":200,
         "findState":["stand","walk"],
         "healthobject":{
            "hp":6000,
            "experience":2
         }
      };
      
      private static const _zombie_8:Object = {
         "attackinfo":[["s_attack1","stand",20,1]],
         "speed":0.35,
         "lookfar":65,
         "lockwidth":45,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{
            "hp":3000,
            "experience":2
         }
      };
      
      private static const _zombie_9:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.9,
         "lookfar":28,
         "lockwidth":16,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":1000}
      };
      
      private static const _zombie_10:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.65,
         "lookfar":40,
         "lockwidth":20,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":1500}
      };
      
      private static const _zombie_11:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.75,
         "lookfar":40,
         "lockwidth":14,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":45}
      };
      
      private static const _buildgun_1:Object = {
         "attackinfo":[["s_attack1","fly",20,0.8],["s_attack2","fly",20,0.8]],
         "lookfar":300,
         "lockwidth":300,
         "findState":["stand","walk"],
         "isUnfind":true,
         "healthobject":{"hp":1}
      };
      
      private static const _buildgun_2:Object = {
         "attackinfo":[["s_attack1","fly",0,1]],
         "lookfar":50,
         "lockwidth":5000,
         "isUnfind":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":1}
      };
      
      private static const _buildgun_3:Object = {
         "attackinfo":[["s_attack1","fly",20,0.8]],
         "lookfar":50,
         "lockwidth":5000,
         "MT":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":500}
      };
       
      
      public function DesignInfoAttribute()
      {
         super();
      }
      
      private static const _origOverrides:Object = {
         "enemy_2":{"lookfar":150,"hp":10},
         "enemy_3":{"hp":40},
         "enemy_4":{"hp":15},
         "enemy_6":{"hp":25},
         "zombie_1":{"hp":10},
         "zombie_2":{"speed":0.6,"hp":15},
         "zombie_3":{"hp":50},
         "zombie_4":{"hp":300}
      };
      
      public static function cloneData(param1:String) : *
      {
         var _loc2_:ByteArray = new ByteArray();
         var key:String = param1.toLowerCase();
         _loc2_.writeObject(DesignInfoAttribute["_" + key]);
         _loc2_.position = 0;
         var obj:Object = _loc2_.readObject();
         if(!Level.hasAddedContent() && _origOverrides[key] != null)
         {
            var ov:Object = _origOverrides[key];
            if(ov.lookfar != null)
            {
               obj.lookfar = ov.lookfar;
            }
            if(ov.speed != null)
            {
               obj.speed = ov.speed;
            }
            if(ov.hp != null)
            {
               obj.healthobject.hp = ov.hp;
            }
         }
         return obj;
      }
   }
}
