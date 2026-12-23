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
         "attackinfo":[["s_attack1","stand",20,0.8],["q_attack1","squat",20,0.8]],
         "speed":1.6,
         "lookfar":150,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":8}
      };
      
      private static const _enemy_2:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8],["q_attack1","squat",20,0.8]],
         "speed":1,
         "lookfar":150,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":10}
      };
      
      private static const _enemy_3:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8],["q_attack1","squat",20,0.8]],
         "speed":1.79,
         "lookfar":150,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":40}
      };
      
      private static const _enemy_4:Object = {
         "attackinfo":[["c_attack2","stand",20,0.8],["s_attack1","stand",20,0.4]],
         "speed":1.45,
         "lookfar":200,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":15}
      };
      
      private static const _enemy_5:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8],["q_attack1","squat",20,0.8],["c_attack1","creep",20,0.8]],
         "speed":1,
         "lookfar":300,
         "isMoveY":false,
         "findState":["stand","fly","walk"],
         "healthobject":{"hp":10}
      };
      
      private static const _enemy_6:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8],["q_attack1","squat",20,0.8]],
         "speed":1.35,
         "lookfar":150,
         "isMoveY":false,
         "findState":["stand","walk"],
         "healthobject":{"hp":25}
      };
      
      private static const _enemy_7:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8],["q_attack1","squat",20,0.8],["c_attack1","creep",20,0.8]],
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
      
      private static const _zombie_1:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.5,
         "attackNum":1 * Data.enemyInfo.getAttackMul(),
         "attackTotoFrame":60,
         "lookfar":20,
         "lockwidth":10,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":10}
      };
      
      private static const _zombie_2:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.6,
         "lookfar":20,
         "lockwidth":10,
         "moveAble":true,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":15}
      };
      
      private static const _zombie_3:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.85,
         "lookfar":20,
         "lockwidth":10,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":50}
      };
      
      private static const _zombie_4:Object = {
         "attackinfo":[["s_attack1","stand",20,0.8]],
         "speed":0.9,
         "lookfar":20,
         "lockwidth":10,
         "isMoveY":true,
         "findState":["stand","walk"],
         "healthobject":{"hp":300}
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
      
      public static function cloneData(param1:String) : *
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(DesignInfoAttribute["_" + param1.toLowerCase()]);
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
   }
}
