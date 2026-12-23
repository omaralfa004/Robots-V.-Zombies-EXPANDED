package com.eweb.gus.types
{
   public class TypeState extends TypeSuper
   {
       
      
      public var isDead:Boolean;
      
      public var state:String = "stand";
      
      public var normlstate:String;
      
      public const M_STAND:String = "stand";
      
      public const M_WALK:String = "walk";
      
      public const M_RUN:String = "run";
      
      public const M_JUMP:String = "jump";
      
      public const M_FLY:String = "fly";
      
      public const N_NORMAL:String = "normal";
      
      public const N_SQUAT:String = "squat";
      
      public const N_CREEP:String = "creep";
      
      public function TypeState(param1:Object = null)
      {
         normlstate = N_NORMAL;
         super(param1);
      }
      
      public function isSquat() : Boolean
      {
         return normlstate == N_SQUAT;
      }
      
      public function isCreep() : Boolean
      {
         return normlstate == N_CREEP;
      }
      
      public function isWalk() : Boolean
      {
         return state == M_WALK;
      }
      
      public function isRun() : Boolean
      {
         return state == M_RUN;
      }
      
      public function isJump() : Boolean
      {
         return state == M_JUMP;
      }
      
      public function isStand() : Boolean
      {
         return state == M_STAND;
      }
      
      public function isFly() : Boolean
      {
         return state == M_FLY;
      }
   }
}
