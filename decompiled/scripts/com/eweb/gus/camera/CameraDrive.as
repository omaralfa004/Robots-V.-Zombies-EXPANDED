package com.eweb.gus.camera
{
   import flash.geom.Rectangle;
   
   public class CameraDrive
   {
       
      
      private var _value:Array;
      
      private var _Level_1_2:Array;
      
      private var _Level_1_3:Array;
      
      private var _Level_1_7:Array;
      
      private var _Level_2_1:Array;
      
      private var _Level_2_2:Array;
      
      private var _Level_2_3:Array;
      
      private var _Level_2_4:Array;
      
      private var _Level_2_5:Array;
      
      private var _Level_2_6:Array;
      
      private var _Level_3_4:Array;
      
      private var _Level_3_5:Array;
      
      private var _Level_3_6:Array;
      
      private var _Level_3_7:Array;
      
      private var _Level_4_1:Array;
      
      private var _Level_4_3:Array;
      
      private var _Level_4_4:Array;
      
      private var _Level_4_5:Array;
      
      private var _Level_4_6:Array;
      
      private var _Level_4_7:Array;
      
      private var _Level_5_2:Array;
      
      private var _Level_5_3:Array;
      
      private var _Level_5_4:Array;
      
      private var _Level_5_6:Array;
      
      private var _Level_5_7:Array;
      
      private var _Level_5_8:Array;
      
      private var _Level_5_9:Array;
      
      public function CameraDrive(param1:String)
      {
         var mapname:String = param1;
         _Level_1_2 = [[new Rectangle(148,534,758,1398),new Rectangle(-2,164.10000000000002,1057,1861.9),[1]],[new Rectangle(50,-123,856,656),new Rectangle(-149,-184,1123.1,898),[2]]];
         _Level_1_3 = [[new Rectangle(2339.55,915.1,1549.45,178.9),new Rectangle(2209,801.5,3258,417.5),[4]]];
         _Level_1_7 = [[new Rectangle(2513,889,4768,160),new Rectangle(2208,781,5112,403),[8]],[new Rectangle(1374,1101,1912,431),new Rectangle(1219,781,2204,810),[9]],[new Rectangle(1374,53,423,1224),new Rectangle(1216,-21,642,1606),[10]],[new Rectangle(-2,473,850,243),new Rectangle(-2,386,1223,403),[11]],[new Rectangle(608,80,766,227),new Rectangle(608,-14,1288,427),[15]],[new Rectangle(701,297,410,491),new Rectangle(608,-36,613,826),[16]]];
         _Level_2_1 = [[new Rectangle(0,113,3107,175),new Rectangle(0,0,3572,400),[1],false],[new Rectangle(4272,66,1183,270),new Rectangle(4245,0,1227,400),[2],false],[new Rectangle(3107,240,1204,295),new Rectangle(2831,-12,1767,611),[3],false]];
         _Level_2_2 = [[new Rectangle(1,549,2027,225),new Rectangle(1,399,2431,400),[1],false],[new Rectangle(2030,258,301,473),new Rectangle(1824,-10,662,806),[2],false],[new Rectangle(1974,63,1355,197),new Rectangle(1824,-6,1867,407),[3],false],[new Rectangle(3330,63,318,266),new Rectangle(3036,0,612,725),[4],false],[new Rectangle(2342,356,980.5,380),new Rectangle(2266,316,1461,529),[5],false],[new Rectangle(3323,542.1,324,603),new Rectangle(2994,500.1,660,712),[6],false],[new Rectangle(696,949.1,2627,130),new Rectangle(609,799.1,3064,407),[7],false]];
         _Level_2_3 = [[new Rectangle(1048,953,2416,137),new Rectangle(1045,793,2522,423),[1]],[new Rectangle(3189,377,690,576),new Rectangle(3072,269,896,949),[2]],[new Rectangle(2542,399,647,294),new Rectangle(2261,269,1822,447),[3]],[new Rectangle(-12,495,2554,199),new Rectangle(-26,401,3225,400),[4]]];
         _Level_2_4 = [[new Rectangle(27,1721,2621,179),new Rectangle(-20,1600,3059,400),[3]],[new Rectangle(2651,1563,388,344),new Rectangle(2431,1249,609,751),[4]],[new Rectangle(1612,1342,1375,220),new Rectangle(1216,1249,1824,400),[5]],[new Rectangle(1217,87,395,1480),new Rectangle(1217,-62,608,1709),[6]]];
         _Level_2_5 = [[new Rectangle(1262,61,517,1096),new Rectangle(1216,-101,608,1457),[1]],[new Rectangle(1778,888,1216,657),new Rectangle(1217,800,1851,887),[2]],[new Rectangle(-3,1661,2581,272),new Rectangle(-24,1597,3064,407),[3]]];
         _Level_2_6 = [[new Rectangle(0,150,727,789),new Rectangle(0,0,1184,996),[1]],[new Rectangle(728,151,455,998),new Rectangle(576,2,608,1998),[2]],[new Rectangle(605.75,1315.1,426,332),new Rectangle(576.75,1148.1,1215,558),[3]],[new Rectangle(1030.75,1485.1,675,255),new Rectangle(956.75,1364.1,834,636),[4]],[new Rectangle(1036.75,1740.1,2565,150),new Rectangle(956.75,1600.1,2658,400),[5]]];
         _Level_3_4 = [[new Rectangle(2152,1714,509.3499999999999,281),new Rectangle(1823,1619,1218,422),[4],false],[new Rectangle(1,2080,2659,219),new Rectangle(-43,2000,3082,407),[5],false],[new Rectangle(2659,483,380,1903),new Rectangle(2352,465,801,1933),[8],false],[new Rectangle(1824,6,329,1853),new Rectangle(1824,0,646,2009),[9],false],[new Rectangle(1850,86,1118,247),new Rectangle(1824,-4,1276,473),[10],false],[new Rectangle(2154,1196,505,224),new Rectangle(1826,1118,1213,400),[11],false],[new Rectangle(2153,673,506,239),new Rectangle(1827,602,1212,400),[12],false]];
         _Level_3_5 = [[new Rectangle(43,195,2891,1586),new Rectangle(3,139,2995,1738),[1],false]];
         _Level_3_6 = [[new Rectangle(1873,398,384,1079),new Rectangle(1649,86,608,1486),[2],false],[new Rectangle(441,1148,1432,228),new Rectangle(65,1076,2192,400),[3],false],[new Rectangle(1827,182,1055,214),new Rectangle(1649,86,1344,440),[4],false],[new Rectangle(96,1051,346,324),new Rectangle(65,968,750,509),[5],false]];
         _Level_3_7 = [[new Rectangle(19,836,996,266),new Rectangle(3,504,1211,690),[1],false],[new Rectangle(6,427,608,401),new Rectangle(2,28,850,868),[2],false],[new Rectangle(3,120,608,305),new Rectangle(0,70,611,530),[3],false]];
         _Level_4_1 = [[new Rectangle(167,152,277,1610),new Rectangle(0,2,608,1999),[1],false],[new Rectangle(2.75,1762.6000000000001,3221,148),new Rectangle(-0.25,1599.6000000000001,3831,406),[2],false],[new Rectangle(3114.75,1275.6000000000001,1113,673),new Rectangle(3040.75,1200.6000000000001,1218,812),[3],false]];
         _Level_4_3 = [[new Rectangle(122,103,313,528),new Rectangle(0,0,608,1097),[1]],[new Rectangle(36,747,744,412),new Rectangle(0,708,1133,484),[2]],[new Rectangle(2012,153,526,100),new Rectangle(1800,3,1241,404),[3]],[new Rectangle(2542,17,385,576),new Rectangle(2387,-8,672,626),[4]]];
         _Level_4_4 = [[new Rectangle(192,150,1861,307),new Rectangle(606,0,1825,471),[1],false],[new Rectangle(2052,150,378,588),new Rectangle(1822,2,608,941),[2],false],[new Rectangle(461,739,1938,135),new Rectangle(0,543,2340,416),[3],false],[new Rectangle(1,617,460,520),new Rectangle(1,544,608,882),[4],false],[new Rectangle(7,1137,2409,142),new Rectangle(1,958,2430,400),[5],false]];
         _Level_4_5 = [[new Rectangle(0,41,2700,1061),new Rectangle(0,0,3360,1127),[1],false],[new Rectangle(2703,105,655,244),new Rectangle(2326,4,1032,400),[2],false]];
         _Level_4_6 = [[new Rectangle(0,150,2399,100),new Rectangle(0,0,2432,400),[1],false]];
         _Level_4_7 = [[new Rectangle(0,70,1205,706),new Rectangle(0,0,1215,797),[1],false]];
         _Level_5_2 = [[new Rectangle(57,75,6813,237),new Rectangle(-20,-3,7542,404),[19]],[new Rectangle(80,238,418,553),new Rectangle(-35,-28,645,969),[20]]];
         _Level_5_3 = [[new Rectangle(-80,924.55,1452.6000000000001,164.55),new Rectangle(-80,800,2172.6,400),[1],false],[new Rectangle(2100.15,165.1,599,182),new Rectangle(1913.15,-0.9000000000000004,1119,481),[3],false],[new Rectangle(2700.15,151.1,2706,193),new Rectangle(2305.15,-1.9,3460,403),[5],false]];
         _Level_5_4 = [[new Rectangle(0,150,1061,100),new Rectangle(0,0,1061,400),[1],false]];
         _Level_5_6 = [[new Rectangle(87,76,2347,278),new Rectangle(-29,-11,2463,404),[1]],[new Rectangle(514,393,1842,159),new Rectangle(-28,275,2446,524),[2]],[new Rectangle(-94,553,2019,150),new Rectangle(-27,397,2471,405),[3]]];
         _Level_5_7 = [[new Rectangle(133,150,376,590),new Rectangle(0,0,608,797),[1]],[new Rectangle(611,1288,2015,212),new Rectangle(611,1199,2448,409),[2]],[new Rectangle(2626,798,344,788),new Rectangle(2431,399,614,1200),[3]],[new Rectangle(508,483,2463,221),new Rectangle(0,399,3040,400),[4]]];
         _Level_5_8 = [[new Rectangle(65,46,474,317),new Rectangle(-14,-9,639,409),[1]]];
         _Level_5_9 = [[new Rectangle(4700,102.9,2434,204),new Rectangle(4200.65,-16.1,3327,418),[1]],[new Rectangle(1.65,2106.9,1869,175),new Rectangle(-36.35,1997.9,2594,400),[2]]];
         super();
         try
         {
            _value = this["_" + mapname];
         }
         catch(e:ReferenceError)
         {
            _value = [];
         }
      }
      
      public function getValue() : Array
      {
         return _value;
      }
   }
}
