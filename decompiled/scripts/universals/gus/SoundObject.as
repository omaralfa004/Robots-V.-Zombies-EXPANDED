package universals.gus
{
   import flash.events.Event;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundMixer;
   import flash.media.SoundTransform;
   
   public class SoundObject
   {
      
      protected static var soundClass:Array = [];
      
      protected static var soundChannelStopData:Array = [];
      
      protected static var soundChannel:Array;
      
      protected static var sound_total:int = 10;
      
      protected static var sound_index:int = 0;
      
      protected static var sound_holds:int = 2;
      
      protected static var sound:Array;
      
      protected static var sound_volume:SoundTransform = new SoundTransform();
      
      protected static var musicChannelStopData:Array = [];
      
      protected static var musicChannel:Array;
      
      protected static var music_total:int = 1;
      
      protected static var music_index:int = 0;
      
      protected static var music:Array;
      
      protected static var music_volume:SoundTransform = new SoundTransform();
      
      protected static var actionSound:Sound;
      
      protected static var actionSoundChannel:SoundChannel;
      
      public static var finished:Boolean = true;
       
      
      public function SoundObject()
      {
         super();
      }
      
      public static function clear() : Boolean
      {
         var _loc1_:Boolean = false;
         stopMusic();
         stopSound();
         soundChannelStopData = [];
         soundChannel = null;
         musicChannelStopData = [];
         musicChannel = null;
         return _loc1_;
      }
      
      public static function playSound(param1:String, param2:Number = 0, param3:Boolean = false) : Boolean
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(!soundChannel)
         {
            creatSound();
         }
         var _loc4_:int;
         if((_loc4_ = index_result(soundChannel,param1,0)) < 0)
         {
            if((_loc4_ = index_result(soundClass,param1,0)) >= 0)
            {
               _loc5_ = 1;
               while(_loc5_ <= sound_holds)
               {
                  if(soundChannel[sound_index][_loc5_])
                  {
                     soundChannel[sound_index][_loc5_].stop();
                  }
                  soundChannel[sound_index][_loc5_] = null;
                  _loc5_++;
               }
               sound[sound_index] = new soundClass[_loc4_][1]();
               if(Math.round(sound[sound_index].length * 100) / 100 != Math.round(param2 * 100) / 100)
               {
                  soundChannel[sound_index][0] = soundClass[_loc4_][0];
                  soundChannel[sound_index][1] = sound[sound_index].play(param2);
                  if(soundChannel[sound_index][1])
                  {
                     soundChannel[sound_index][1].soundTransform = sound_volume;
                  }
                  setSoundIndex();
                  return true;
               }
               soundChannel[sound_index][0] = null;
               sound[sound_index] = null;
               return false;
            }
         }
         else
         {
            _loc6_ = 0;
            _loc7_ = 1;
            _loc8_ = 0;
            if(param3)
            {
               _loc5_ = 1;
               while(_loc5_ <= sound_holds)
               {
                  if(soundChannel[_loc4_][_loc5_])
                  {
                     soundChannel[_loc4_][_loc5_].stop();
                  }
                  _loc5_++;
               }
            }
            _loc6_ = index_result(soundClass,param1,0);
            sound[_loc4_] = new soundClass[_loc6_][1]();
            if(Math.round(sound[_loc4_].length * 100) / 100 >= Math.round(param2 * 100) / 100)
            {
               _loc5_ = 1;
               while(_loc5_ <= sound_holds)
               {
                  if(!soundChannel[_loc4_][_loc5_])
                  {
                     soundChannel[_loc4_][_loc5_] = sound[_loc4_].play(param2);
                     if(soundChannel[_loc4_][_loc5_])
                     {
                        soundChannel[_loc4_][_loc5_].soundTransform = sound_volume;
                     }
                     return true;
                  }
                  if(_loc8_ < soundChannel[_loc4_][_loc5_].position)
                  {
                     _loc8_ = int(soundChannel[_loc4_][_loc5_].position);
                     _loc7_ = _loc5_;
                  }
                  _loc5_++;
               }
               soundChannel[_loc4_][_loc7_].stop();
               soundChannel[_loc4_][_loc7_] = sound[_loc4_].play(param2);
               if(soundChannel[_loc4_][_loc7_])
               {
                  soundChannel[_loc4_][_loc7_].soundTransform = sound_volume;
               }
               return true;
            }
            _loc5_ = 0;
            while(_loc5_ <= sound_holds)
            {
               soundChannel[_loc4_][_loc5_] = null;
               _loc5_++;
            }
            sound[_loc4_] = null;
         }
         return false;
      }
      
      public static function soundvolume(param1:Number = 1, param2:Number = 0) : Boolean
      {
         if(param1 <= 1 && param1 >= 0)
         {
            if(sound_volume.volume != param1)
            {
               sound_volume = new SoundTransform(param1,param2);
               soundvalume_change();
            }
            return true;
         }
         return false;
      }
      
      public static function getSoundVolume() : Number
      {
         return sound_volume.volume;
      }
      
      protected static function soundvalume_change() : Boolean
      {
         var _loc2_:int = 0;
         if(!soundChannel)
         {
            creatSound();
            return false;
         }
         var _loc1_:int = 0;
         while(_loc1_ < soundChannel.length)
         {
            _loc2_ = 1;
            while(_loc2_ <= sound_holds)
            {
               if(soundChannel[_loc1_][_loc2_] is SoundChannel)
               {
                  soundChannel[_loc1_][_loc2_].soundTransform = sound_volume;
               }
               _loc2_++;
            }
            _loc1_++;
         }
         return true;
      }
      
      protected static function soundEvent(param1:Event) : void
      {
         var _loc3_:int = 0;
         param1.target.removeEventListener(Event.SOUND_COMPLETE,soundEvent);
         var _loc2_:int = 0;
         while(_loc2_ < soundChannel.length)
         {
            _loc3_ = 1;
            while(_loc3_ <= sound_holds)
            {
               if(musicChannel[_loc2_][_loc3_] == param1.target)
               {
                  playMusic(musicChannel[_loc2_][_loc3_]);
               }
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      public static function stopSound() : Boolean
      {
         var _loc2_:int = 0;
         creatSoundStop();
         if(!soundChannel)
         {
            return false;
         }
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < soundChannel.length)
         {
            _loc2_ = 1;
            while(_loc2_ <= sound_holds)
            {
               if(soundChannel[_loc1_][_loc2_] is SoundChannel && soundChannel[_loc1_][_loc2_].position != 0)
               {
                  soundChannelStopData[_loc1_][0] = soundChannel[_loc1_][0];
                  soundChannelStopData[_loc1_][_loc2_] = soundChannel[_loc1_][_loc2_].position;
                  soundChannel[_loc1_][_loc2_].stop();
               }
               soundChannel[_loc1_][_loc2_] = null;
               _loc2_++;
            }
            soundChannel[_loc1_][0] = null;
            _loc1_++;
         }
         SoundMixer.stopAll();
         return true;
      }
      
      public static function resumeSound() : Boolean
      {
         var _loc2_:int = 0;
         if(!soundChannel)
         {
            return false;
         }
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < soundChannelStopData.length)
         {
            _loc2_ = 1;
            while(_loc2_ <= sound_holds)
            {
               if(soundChannelStopData[_loc1_][_loc2_] != null)
               {
                  playSound(soundChannelStopData[_loc1_][0],soundChannelStopData[_loc1_][_loc2_] + 200);
                  soundChannelStopData[_loc1_][_loc2_] = null;
               }
               _loc2_++;
            }
            soundChannelStopData[_loc1_][0] = null;
            _loc1_++;
         }
         return true;
      }
      
      private static function creatSound() : void
      {
         soundChannel = [];
         sound = [];
         var _loc1_:int = 0;
         while(_loc1_ < sound_total)
         {
            soundChannel.push([null,null,null]);
            sound.push(null);
            _loc1_++;
         }
      }
      
      private static function creatSoundStop() : void
      {
         soundChannelStopData = [];
         var _loc1_:int = 0;
         while(_loc1_ < sound_total)
         {
            soundChannelStopData.push([null,null,null]);
            _loc1_++;
         }
      }
      
      public static function playMusic(param1:String, param2:Number = 0, param3:Boolean = true) : Boolean
      {
         if(!musicChannel)
         {
            creatMusic();
         }
         var _loc4_:int;
         if((_loc4_ = SoundObject.index_result(musicChannel,param1,0)) < 0)
         {
            if((_loc4_ = SoundObject.index_result(soundClass,param1,0)) >= 0)
            {
               music[music_index] = new soundClass[_loc4_][1]();
               if(musicChannel[music_index][1])
               {
                  musicChannel[music_index][1].stop();
               }
               musicChannel[music_index][0] = soundClass[_loc4_][0];
               musicChannel[music_index][1] = music[music_index].play(param2);
               if(musicChannel[music_index][1])
               {
                  musicChannel[music_index][1].soundTransform = music_volume;
               }
               musicChannel[music_index][1].addEventListener(Event.SOUND_COMPLETE,musicEvent);
               setMusicIndex();
               return true;
            }
            return false;
         }
         if(param3)
         {
            musicChannel[_loc4_][1].stop();
            musicChannel[_loc4_][1] = music[_loc4_].play(param2);
            if(musicChannel[_loc4_][1])
            {
               musicChannel[_loc4_][1].soundTransform = music_volume;
            }
            musicChannel[_loc4_][1].addEventListener(Event.SOUND_COMPLETE,musicEvent);
         }
         return true;
      }
      
      public static function musicvolume(param1:Number = 1, param2:Number = 0) : Boolean
      {
         if(param1 <= 1 && param1 >= 0)
         {
            if(music_volume.volume != param1)
            {
               music_volume = new SoundTransform(param1,param2);
               musicvalume_change();
            }
            return true;
         }
         return false;
      }
      
      public static function getMusicVolume() : Number
      {
         return music_volume.volume;
      }
      
      private static function musicvalume_change() : Boolean
      {
         if(!musicChannel)
         {
            creatMusic();
            return false;
         }
         var _loc1_:int = 0;
         while(_loc1_ < musicChannel.length)
         {
            if(musicChannel[_loc1_][1] is SoundChannel)
            {
               musicChannel[_loc1_][1].soundTransform = music_volume;
            }
            _loc1_++;
         }
         return true;
      }
      
      private static function musicEvent(param1:Event) : void
      {
         param1.target.removeEventListener(Event.SOUND_COMPLETE,musicEvent);
         var _loc2_:int = 0;
         while(_loc2_ < musicChannel.length)
         {
            if(musicChannel[_loc2_][1] == param1.target)
            {
               playMusic(musicChannel[_loc2_][0],0,true);
            }
            _loc2_++;
         }
      }
      
      public static function stopMusic() : Boolean
      {
         if(!musicChannel)
         {
            return false;
         }
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < musicChannel.length)
         {
            if(musicChannel[_loc1_][1] is SoundChannel && musicChannel[_loc1_][1].position != 0)
            {
               musicChannelStopData[_loc1_][0] = musicChannel[_loc1_][0];
               musicChannelStopData[_loc1_][1] = musicChannel[_loc1_][1].position;
               musicChannel[_loc1_][1].removeEventListener(Event.SOUND_COMPLETE,musicEvent);
               musicChannel[_loc1_][1].stop();
            }
            _loc1_++;
         }
         return true;
      }
      
      public static function getMusic() : Array
      {
         return music;
      }
      
      public static function resumeMusic() : Boolean
      {
         if(!musicChannel)
         {
            return false;
         }
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < musicChannelStopData.length)
         {
            if(musicChannelStopData[_loc1_][1] != null)
            {
               SoundObject.playMusic(musicChannelStopData[_loc1_][0],musicChannelStopData[_loc1_][1],true);
               musicChannelStopData[_loc1_][1] = null;
               musicChannelStopData[_loc1_][0] = null;
            }
            _loc1_++;
         }
         return true;
      }
      
      private static function creatMusic() : void
      {
         musicChannel = [];
         music = [];
         var _loc1_:int = 0;
         while(_loc1_ < music_total)
         {
            musicChannel.push([null,null]);
            musicChannelStopData.push([null,null]);
            music.push(null);
            _loc1_++;
         }
      }
      
      public static function completeSound(param1:Class) : Boolean
      {
         finished = false;
         actionSound = new param1();
         actionSoundChannel = actionSound.play();
         actionSoundChannel.addEventListener(Event.SOUND_COMPLETE,completeHD);
         return true;
      }
      
      private static function completeHD(param1:Event) : void
      {
         actionSoundChannel.removeEventListener(Event.SOUND_COMPLETE,completeHD);
         finished = true;
      }
      
      public static function pushSounds(... rest) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < rest.length)
         {
            pushSound(rest[_loc2_][0],rest[_loc2_][1],false);
            _loc2_++;
         }
      }
      
      public static function pushSound(param1:String, param2:Class, param3:Boolean = true) : void
      {
         soundClass.push([param1,param2]);
         if(param3)
         {
            SoundObject.playSound(param1);
         }
      }
      
      protected static function index_result(param1:Array, param2:String, ... rest) : int
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(!each_type(rest,"number"))
         {
            return -2;
         }
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            _loc6_ = 0;
            if(_loc6_ >= rest.length)
            {
               if(param1[_loc5_] == param2)
               {
                  return _loc5_;
               }
            }
            else if(_loc6_ == rest.length - 1)
            {
               if(_loc4_[rest[_loc6_]] == param2)
               {
                  return _loc5_;
               }
            }
            else
            {
               if(!(_loc4_ is Array))
               {
                  return -3;
               }
               _loc4_ = _loc4_[rest[_loc6_]];
            }
            _loc5_++;
         }
         return -1;
      }
      
      private static function each_type(param1:Array, param2:String) : Boolean
      {
         var _loc3_:int = 0;
         while(_loc3_ < param1.lengt)
         {
            if(typeof param1[_loc3_] != param2)
            {
               return false;
            }
            _loc3_++;
         }
         return Boolean(param1.length);
      }
      
      private static function setSoundIndex() : void
      {
         sound_index += 1;
         if(sound_index >= sound_total)
         {
            sound_index = 0;
         }
      }
      
      private static function setMusicIndex() : void
      {
         music_index += 1;
         if(music_index >= music_total)
         {
            music_index = 0;
         }
      }
   }
}
