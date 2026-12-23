package com.oaxoa.fx
{
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.TimerEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class Lightning extends Sprite
   {
       
      
      private const SMOOTH_COLOR:uint = 8421504;
      
      private var holder:Sprite;
      
      private var sbd:BitmapData;
      
      private var bbd:BitmapData;
      
      private var soffs:Array;
      
      private var boffs:Array;
      
      private var glow:GlowFilter;
      
      public var lifeSpan:Number;
      
      private var lifeTimer:Timer;
      
      public var startX:Number;
      
      public var startY:Number;
      
      public var endX:Number;
      
      public var endY:Number;
      
      public var len:Number;
      
      public var multi:Number;
      
      public var multi2:Number;
      
      public var _steps:uint;
      
      public var stepEvery:Number;
      
      private var seed1:uint;
      
      private var seed2:uint;
      
      public var smooth:Sprite;
      
      public var childrenSmooth:Sprite;
      
      public var childrenArray:Array;
      
      public var _smoothPercentage:uint = 50;
      
      public var _childrenSmoothPercentage:uint;
      
      public var _color:uint;
      
      private var generation:uint;
      
      private var _childrenMaxGenerations:uint = 3;
      
      private var _childrenProbability:Number = 0.025;
      
      private var _childrenProbabilityDecay:Number = 0;
      
      private var _childrenMaxCount:uint = 4;
      
      private var _childrenMaxCountDecay:Number = 0.5;
      
      private var _childrenLengthDecay:Number = 0;
      
      private var _childrenAngleVariation:Number = 60;
      
      private var _childrenLifeSpanMin:Number = 0;
      
      private var _childrenLifeSpanMax:Number = 0;
      
      private var _childrenDetachedEnd:Boolean = false;
      
      private var _maxLength:Number = 0;
      
      private var _maxLengthVary:Number = 0;
      
      public var _isVisible:Boolean = true;
      
      public var _alphaFade:Boolean = true;
      
      public var parentInstance:Lightning;
      
      private var _thickness:Number;
      
      private var _thicknessDecay:Number;
      
      private var initialized:Boolean = false;
      
      private var _wavelength:Number = 0.3;
      
      private var _amplitude:Number = 0.5;
      
      private var _speed:Number = 1;
      
      private var calculatedWavelength:Number;
      
      private var calculatedSpeed:Number;
      
      public var alphaFadeType:String;
      
      public var thicknessFadeType:String;
      
      private var position:Number = 0;
      
      private var absolutePosition:Number = 1;
      
      private var dx:Number;
      
      private var dy:Number;
      
      private var soff:Number;
      
      private var soffx:Number;
      
      private var soffy:Number;
      
      private var boff:Number;
      
      private var boffx:Number;
      
      private var boffy:Number;
      
      private var angle:Number;
      
      private var tx:Number;
      
      private var ty:Number;
      
      public var myY:Number;
      
      public var myX:Number;
      
      public var myZ:Number;
      
      public function Lightning(param1:uint = 16777215, param2:Number = 2, param3:uint = 0)
      {
         childrenArray = [];
         super();
         mouseEnabled = false;
         _color = param1;
         _thickness = param2;
         alphaFadeType = LightningFadeType.GENERATION;
         thicknessFadeType = LightningFadeType.NONE;
         generation = param3;
         if(generation == 0)
         {
            init();
         }
      }
      
      private function init() : void
      {
         randomizeSeeds();
         if(lifeSpan > 0)
         {
            startLifeTimer();
         }
         multi2 = 0.03;
         holder = new Sprite();
         holder.mouseEnabled = false;
         startX = 50;
         startY = 200;
         endX = 50;
         endY = 600;
         stepEvery = 4;
         _steps = 50;
         sbd = new BitmapData(_steps,1,false);
         bbd = new BitmapData(_steps,1,false);
         soffs = [new Point(0,0),new Point(0,0)];
         boffs = [new Point(0,0),new Point(0,0)];
         if(generation == 0)
         {
            smooth = new Sprite();
            childrenSmooth = new Sprite();
            smoothPercentage = 50;
            childrenSmoothPercentage = 50;
         }
         else
         {
            smooth = childrenSmooth = parentInstance.childrenSmooth;
         }
         steps = 100;
         childrenLengthDecay = 0.5;
         addChild(holder);
         initialized = true;
      }
      
      private function randomizeSeeds() : void
      {
         seed1 = Math.random() * 100;
         seed2 = Math.random() * 100;
      }
      
      public function set steps(param1:uint) : void
      {
         if(param1 < 2)
         {
            param1 = 2;
         }
         if(param1 > 2880)
         {
            param1 = 2880;
         }
         _steps = param1;
         sbd = new BitmapData(_steps,1,false);
         bbd = new BitmapData(_steps,1,false);
         if(generation == 0)
         {
            smoothPercentage = smoothPercentage;
         }
      }
      
      public function get steps() : uint
      {
         return _steps;
      }
      
      public function startLifeTimer() : void
      {
         lifeTimer = new Timer(lifeSpan * 1000,1);
         lifeTimer.start();
         lifeTimer.addEventListener(TimerEvent.TIMER,onTimer);
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         kill();
      }
      
      public function kill() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:Lightning = null;
         var _loc3_:Object = null;
         killAllChildren();
         if(lifeTimer)
         {
            lifeTimer.removeEventListener(TimerEvent.TIMER,kill);
            lifeTimer.stop();
         }
         if(parentInstance != null)
         {
            _loc1_ = 0;
            _loc2_ = this.parent as Lightning;
            for each(_loc3_ in _loc2_.childrenArray)
            {
               if(_loc3_.instance == this)
               {
                  _loc2_.childrenArray.splice(_loc1_,1);
               }
               _loc1_++;
            }
         }
         this.parent.removeChild(this);
         delete global[this];
      }
      
      public function killAllChildren() : void
      {
         var _loc1_:Lightning = null;
         while(childrenArray.length > 0)
         {
            _loc1_ = childrenArray[0].instance;
            _loc1_.kill();
         }
      }
      
      public function generateChild(param1:uint = 1, param2:Boolean = false) : void
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:Number = NaN;
         var _loc8_:Lightning = null;
         if(generation < childrenMaxGenerations && childrenArray.length < childrenMaxCount)
         {
            _loc3_ = steps * childrenLengthDecay;
            if(_loc3_ >= 2)
            {
               _loc4_ = 0;
               while(_loc4_ < param1)
               {
                  _loc5_ = Math.random() * steps;
                  _loc6_ = Math.random() * steps;
                  while(_loc6_ == _loc5_)
                  {
                     _loc6_ = Math.random() * steps;
                  }
                  _loc7_ = Math.random() * childrenAngleVariation - childrenAngleVariation / 2;
                  (_loc8_ = new Lightning(color,thickness,generation + 1)).parentInstance = this;
                  _loc8_.lifeSpan = Math.random() * (childrenLifeSpanMax - childrenLifeSpanMin) + childrenLifeSpanMin;
                  _loc8_.position = 1 - _loc5_ / steps;
                  _loc8_.absolutePosition = absolutePosition * _loc8_.position;
                  _loc8_.alphaFadeType = alphaFadeType;
                  _loc8_.thicknessFadeType = thicknessFadeType;
                  if(alphaFadeType == LightningFadeType.GENERATION)
                  {
                     _loc8_.alpha = 1 - 1 / (childrenMaxGenerations + 1) * _loc8_.generation;
                  }
                  if(thicknessFadeType == LightningFadeType.GENERATION)
                  {
                     _loc8_.thickness = thickness - thickness / (childrenMaxGenerations + 1) * _loc8_.generation;
                  }
                  _loc8_.childrenMaxGenerations = childrenMaxGenerations;
                  _loc8_.childrenMaxCount = childrenMaxCount * (1 - childrenMaxCountDecay);
                  _loc8_.childrenProbability = childrenProbability * (1 - childrenProbabilityDecay);
                  _loc8_.childrenProbabilityDecay = childrenProbabilityDecay;
                  _loc8_.childrenLengthDecay = childrenLengthDecay;
                  _loc8_.childrenDetachedEnd = childrenDetachedEnd;
                  _loc8_.wavelength = wavelength;
                  _loc8_.amplitude = amplitude;
                  _loc8_.speed = speed;
                  _loc8_.init();
                  childrenArray.push({
                     "instance":_loc8_,
                     "startStep":_loc5_,
                     "endStep":_loc6_,
                     "detachedEnd":childrenDetachedEnd,
                     "childAngle":_loc7_
                  });
                  addChild(_loc8_);
                  _loc8_.steps = steps * (1 - childrenLengthDecay);
                  if(param2)
                  {
                     _loc8_.generateChild(param1,true);
                  }
                  _loc4_++;
               }
            }
         }
      }
      
      public function update() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Object = null;
         var _loc3_:Matrix = null;
         var _loc4_:Number = NaN;
         if(initialized)
         {
            dx = endX - startX;
            dy = endY - startY;
            len = Math.sqrt(dx * dx + dy * dy);
            soffs[0].x += steps / 100 * speed;
            soffs[0].y += steps / 100 * speed;
            sbd.perlinNoise(steps / 20,steps / 20,1,seed1,false,true,7,true,soffs);
            calculatedWavelength = steps * wavelength;
            calculatedSpeed = calculatedWavelength * 0.1 * speed;
            boffs[0].x -= calculatedSpeed;
            boffs[0].y += calculatedSpeed;
            bbd.perlinNoise(calculatedWavelength,calculatedWavelength,1,seed2,false,true,7,true,boffs);
            if(smoothPercentage > 0)
            {
               _loc3_ = new Matrix();
               _loc3_.scale(steps / smooth.width,1);
               bbd.draw(smooth,_loc3_);
            }
            if(parentInstance != null)
            {
               isVisible = parentInstance.isVisible;
            }
            else if(maxLength == 0)
            {
               isVisible = true;
            }
            else
            {
               if(len <= maxLength)
               {
                  _loc4_ = 1;
               }
               else if(len > maxLength + maxLengthVary)
               {
                  _loc4_ = 0;
               }
               else
               {
                  _loc4_ = 1 - (len - maxLength) / maxLengthVary;
               }
               isVisible = Math.random() < _loc4_ ? true : false;
            }
            _loc1_ = Math.random();
            if(_loc1_ < childrenProbability)
            {
               generateChild();
            }
            if(isVisible)
            {
               render();
            }
            for each(_loc2_ in childrenArray)
            {
               _loc2_.instance.update();
            }
         }
      }
      
      public function render() : void
      {
         var _loc1_:Object = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         holder.graphics.clear();
         holder.graphics.lineStyle(thickness,_color);
         angle = Math.atan2(endY - startY,endX - startX);
         var _loc2_:uint = 0;
         while(_loc2_ < steps)
         {
            _loc3_ = 1 / steps * (steps - _loc2_);
            _loc4_ = 1;
            _loc5_ = thickness;
            if(alphaFadeType == LightningFadeType.TIP_TO_END)
            {
               _loc4_ = absolutePosition * _loc3_;
            }
            if(thicknessFadeType == LightningFadeType.TIP_TO_END)
            {
               _loc5_ = thickness * (absolutePosition * _loc3_);
            }
            if(alphaFadeType == LightningFadeType.TIP_TO_END || thicknessFadeType == LightningFadeType.TIP_TO_END)
            {
               holder.graphics.lineStyle(int(_loc5_),_color,_loc4_);
            }
            soff = (sbd.getPixel(_loc2_,0) - 8421504) / 16777215 * len * multi2;
            soffx = Math.sin(angle) * soff;
            soffy = Math.cos(angle) * soff;
            boff = (bbd.getPixel(_loc2_,0) - 8421504) / 16777215 * len * amplitude;
            boffx = Math.sin(angle) * boff;
            boffy = Math.cos(angle) * boff;
            tx = startX + dx / (steps - 1) * _loc2_ + soffx + boffx;
            ty = startY + dy / (steps - 1) * _loc2_ - soffy - boffy;
            if(_loc2_ == 0)
            {
               holder.graphics.moveTo(tx,ty);
            }
            holder.graphics.lineTo(tx,ty);
            for each(_loc1_ in childrenArray)
            {
               if(_loc1_.startStep == _loc2_)
               {
                  _loc1_.instance.startX = tx;
                  _loc1_.instance.startY = ty;
               }
               if(_loc1_.detachedEnd)
               {
                  _loc6_ = angle + _loc1_.childAngle / 180 * Math.PI;
                  _loc7_ = len * childrenLengthDecay;
                  _loc1_.instance.endX = _loc1_.instance.startX + Math.cos(_loc6_) * _loc7_;
                  _loc1_.instance.endY = _loc1_.instance.startY + Math.sin(_loc6_) * _loc7_;
               }
               else if(_loc1_.endStep == _loc2_)
               {
                  _loc1_.instance.endX = tx;
                  _loc1_.instance.endY = ty;
               }
            }
            _loc2_++;
         }
      }
      
      public function killSurplus() : void
      {
         var _loc1_:Lightning = null;
         while(childrenArray.length > childrenMaxCount)
         {
            _loc1_ = childrenArray[childrenArray.length - 1].instance;
            _loc1_.kill();
         }
      }
      
      public function set smoothPercentage(param1:Number) : void
      {
         var _loc2_:Matrix = null;
         var _loc3_:uint = 0;
         if(smooth)
         {
            _smoothPercentage = param1;
            _loc2_ = new Matrix();
            _loc2_.createGradientBox(steps,1);
            _loc3_ = _smoothPercentage / 100 * 128;
            smooth.graphics.clear();
            smooth.graphics.beginGradientFill("linear",[SMOOTH_COLOR,SMOOTH_COLOR,SMOOTH_COLOR,SMOOTH_COLOR],[1,0,0,1],[0,_loc3_,255 - _loc3_,255],_loc2_);
            smooth.graphics.drawRect(0,0,steps,1);
            smooth.graphics.endFill();
         }
      }
      
      public function set childrenSmoothPercentage(param1:Number) : void
      {
         _childrenSmoothPercentage = param1;
         var _loc2_:Matrix = new Matrix();
         _loc2_.createGradientBox(steps,1);
         var _loc3_:uint = _childrenSmoothPercentage / 100 * 128;
         childrenSmooth.graphics.clear();
         childrenSmooth.graphics.beginGradientFill("linear",[SMOOTH_COLOR,SMOOTH_COLOR,SMOOTH_COLOR,SMOOTH_COLOR],[1,0,0,1],[0,_loc3_,255 - _loc3_,255],_loc2_);
         childrenSmooth.graphics.drawRect(0,0,steps,1);
         childrenSmooth.graphics.endFill();
      }
      
      public function get smoothPercentage() : Number
      {
         return _smoothPercentage;
      }
      
      public function get childrenSmoothPercentage() : Number
      {
         return _childrenSmoothPercentage;
      }
      
      public function set color(param1:uint) : void
      {
         var _loc2_:Object = null;
         _color = param1;
         glow.color = param1;
         holder.filters = [glow];
         for each(_loc2_ in childrenArray)
         {
            _loc2_.instance.color = param1;
         }
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function set childrenProbability(param1:Number) : void
      {
         if(param1 > 1)
         {
            param1 = 1;
         }
         else if(param1 < 0)
         {
            param1 = 0;
         }
         _childrenProbability = param1;
      }
      
      public function get childrenProbability() : Number
      {
         return _childrenProbability;
      }
      
      public function set childrenProbabilityDecay(param1:Number) : void
      {
         if(param1 > 1)
         {
            param1 = 1;
         }
         else if(param1 < 0)
         {
            param1 = 0;
         }
         _childrenProbabilityDecay = param1;
      }
      
      public function get childrenProbabilityDecay() : Number
      {
         return _childrenProbabilityDecay;
      }
      
      public function set maxLength(param1:Number) : void
      {
         _maxLength = param1;
      }
      
      public function get maxLength() : Number
      {
         return _maxLength;
      }
      
      public function set maxLengthVary(param1:Number) : void
      {
         _maxLengthVary = param1;
      }
      
      public function get maxLengthVary() : Number
      {
         return _maxLengthVary;
      }
      
      public function set thickness(param1:Number) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         _thickness = param1;
      }
      
      public function get thickness() : Number
      {
         return _thickness;
      }
      
      public function set thicknessDecay(param1:Number) : void
      {
         if(param1 > 1)
         {
            param1 = 1;
         }
         else if(param1 < 0)
         {
            param1 = 0;
         }
         _thicknessDecay = param1;
      }
      
      public function get thicknessDecay() : Number
      {
         return _thicknessDecay;
      }
      
      public function set childrenLengthDecay(param1:Number) : void
      {
         if(param1 > 1)
         {
            param1 = 1;
         }
         else if(param1 < 0)
         {
            param1 = 0;
         }
         _childrenLengthDecay = param1;
      }
      
      public function get childrenLengthDecay() : Number
      {
         return _childrenLengthDecay;
      }
      
      public function set childrenMaxGenerations(param1:uint) : void
      {
         _childrenMaxGenerations = param1;
         killSurplus();
      }
      
      public function get childrenMaxGenerations() : uint
      {
         return _childrenMaxGenerations;
      }
      
      public function set childrenMaxCount(param1:uint) : void
      {
         _childrenMaxCount = param1;
         killSurplus();
      }
      
      public function get childrenMaxCount() : uint
      {
         return _childrenMaxCount;
      }
      
      public function set childrenMaxCountDecay(param1:Number) : void
      {
         if(param1 > 1)
         {
            param1 = 1;
         }
         else if(param1 < 0)
         {
            param1 = 0;
         }
         _childrenMaxCountDecay = param1;
      }
      
      public function get childrenMaxCountDecay() : Number
      {
         return _childrenMaxCountDecay;
      }
      
      public function set childrenAngleVariation(param1:Number) : void
      {
         var _loc2_:Object = null;
         _childrenAngleVariation = param1;
         for each(_loc2_ in childrenArray)
         {
            _loc2_.childAngle = Math.random() * param1 - param1 / 2;
            _loc2_.instance.childrenAngleVariation = param1;
         }
      }
      
      public function get childrenAngleVariation() : Number
      {
         return _childrenAngleVariation;
      }
      
      public function set childrenLifeSpanMin(param1:Number) : void
      {
         _childrenLifeSpanMin = param1;
      }
      
      public function get childrenLifeSpanMin() : Number
      {
         return _childrenLifeSpanMin;
      }
      
      public function set childrenLifeSpanMax(param1:Number) : void
      {
         _childrenLifeSpanMax = param1;
      }
      
      public function get childrenLifeSpanMax() : Number
      {
         return _childrenLifeSpanMax;
      }
      
      public function set childrenDetachedEnd(param1:Boolean) : void
      {
         _childrenDetachedEnd = param1;
      }
      
      public function get childrenDetachedEnd() : Boolean
      {
         return _childrenDetachedEnd;
      }
      
      public function set wavelength(param1:Number) : void
      {
         var _loc2_:Object = null;
         _wavelength = param1;
         for each(_loc2_ in childrenArray)
         {
            _loc2_.instance.wavelength = param1;
         }
      }
      
      public function get wavelength() : Number
      {
         return _wavelength;
      }
      
      public function set amplitude(param1:Number) : void
      {
         var _loc2_:Object = null;
         _amplitude = param1;
         for each(_loc2_ in childrenArray)
         {
            _loc2_.instance.amplitude = param1;
         }
      }
      
      public function get amplitude() : Number
      {
         return _amplitude;
      }
      
      public function set speed(param1:Number) : void
      {
         var _loc2_:Object = null;
         _speed = param1;
         for each(_loc2_ in childrenArray)
         {
            _loc2_.instance.speed = param1;
         }
      }
      
      public function get speed() : Number
      {
         return _speed;
      }
      
      public function set isVisible(param1:Boolean) : void
      {
         _isVisible = visible = param1;
      }
      
      public function get isVisible() : Boolean
      {
         return _isVisible;
      }
   }
}
