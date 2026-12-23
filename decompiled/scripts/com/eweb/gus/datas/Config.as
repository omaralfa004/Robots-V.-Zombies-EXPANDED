package com.eweb.gus.datas
{
   import flash.display.Sprite;
   import flash.display.Stage;
   
   public class Config
   {
      
      public static const version:String = "2011.02.25.pm.4";
      
      public static const LANGUAGE:String = "en";
      
      public static const TESTING:Number = 0;
      
      public static var QUICKTESTING:Boolean = false;
      
      public static const quality:String = "medium";
      
      public static const sound_volume:Number = 1;
      
      public static const music_volume:Number = 1;
      
      public static const key_W_code:int = 87;
      
      public static const key_S_code:int = 83;
      
      public static const key_A_code:int = 65;
      
      public static const key_D_code:int = 68;
      
      public static const key_P_code:int = 80;
      
      public static const key_TAB_code:int = 9;
      
      public static const keyCode:Array = [["A",65],["B",66],["C",67],["D",68],["E",69],["F",70],["G",71],["H",72],["I",73],["J",74],["K",75],["L",76],["M",77],["N",78],["O",79],["P",80],["Q",81],["R",82],["S",83],["T",84],["U",85],["V",86],["W",87],["X",88],["Y",89],["Z",90],["0",48],["1",49],["2",50],["3",51],["4",52],["5",53],["6",54],["7",55],["8",56],["9",57],["NUMBER 0",96],["NUMBER 1",97],["NUMBER 2",98],["NUMBER 3",99],["NUMBER 4",100],["NUMBER 5",101],["NUMBER 6",102],["NUMBER 7",103],["NUMBER 8",104],["NUMBER 9",105],["*",106],["+",107],["-",109],[".",110],["/",111],["F1",112],["F2",113],["F3",114],["F4",115],["F5",116],["F6",117],["F7",118],["F8",119],["F9",120],["F10",121],["F11",122],["F12",123],["BACKSPACE",8],["TAB",9],["ENTER",13],["SHIFT",16],["CONTROL",17],["CAPS LOCK",20],["ESC",27],["SPACE",32],["PAGE UP",33],["PAGE DOWN",34],["END",35],["HOME",36],["←",37],["↑",38],["→",39],["↓",40],["INSERT",45],["DELETE",46],["NUM LOCK",144],["SCRLK",145],["PAUSE/BREAK",19],["; :",186],["= +",187],["- _",189],["/ ?",191],["` ~",192],["[ {",219],[" |",220],["] }",221],["” ’",222],[", <",188],[". >",190]];
      
      public static var stage:Stage;
      
      public static var document:Sprite;
      
      public static var frameRate:int = 35;
      
      public static const USE_SKILL_TITLE:Language = new Language();
      
      public static const DIFFICULTY_EASY:String = "easy";
      
      public static const DIFFICULTY_NORMAL:String = "normal";
      
      public static const DIFFICULTY_HARD:String = "hard";
      
      public static const URL_ENEMY:String = "assets/Enemy.swf";
      
      public static const URL_ALLIED:String = "assets/Allied.swf";
      
      public static const URL_UI:String = "assets/UI-CN.swf";
      
      public static const URL_MAP:String = "assets/Map.swf";
      
      public static const URL_GOODS:String = "assets/Goods.swf";
      
      public static const CAMER_SPEED:Number = 50;
       
      
      public function Config()
      {
         super();
      }
   }
}
