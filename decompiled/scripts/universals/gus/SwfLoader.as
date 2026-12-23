package universals.gus
{
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.ProgressEvent;
   import flash.net.URLRequest;
   import flash.text.TextField;
   import flash.utils.getDefinitionByName;
   
   public class SwfLoader extends EventDispatcher
   {
      
      private static var _isFile:String = "*/*";
      
      private static var _isPercent:Number = 0;
      
      private static var _event_result:SwfLoader;
      
      private static var _text:TextField = new TextField();
      
      private static var _complete_name_array:Array = [];
      
      private static var _url_array:Array = [];
      
      private static var _complete_load_array:Array = [];
      
      private static var _isLoad:Boolean = false;
      
      private static var _currentNum:int;
      
      private static var _totalNum:int;
      
      private static var _reNum:int;
      
      private static var _index:Number = NaN;
       
      
      private var _url:Array;
      
      public function SwfLoader(... rest)
      {
         super();
         _event_result = this;
         _url = rest;
         init();
      }
      
      private static function loadeSource() : void
      {
         if(_url_array.length > 0)
         {
            _complete_load_array.push(new Loader());
            _currentNum = _complete_load_array.length - 1;
            _complete_load_array[_currentNum].contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,progressHandler);
            _complete_load_array[_currentNum].contentLoaderInfo.addEventListener(Event.COMPLETE,completeHandler);
            _complete_load_array[_currentNum].load(new URLRequest(_url_array[0]));
         }
         else
         {
            _isLoad = false;
            _event_result.dispatchEvent(new Event(DefinedEvent.LOAD_ALL_COMPLETE));
         }
      }
      
      private static function progressHandler(param1:ProgressEvent) : void
      {
         _isFile = _currentNum + 1 + "/" + _totalNum;
         _isPercent = Math.round(param1.bytesLoaded / param1.bytesTotal * 100);
         _text.text = _isFile + "    " + _isPercent + " %";
      }
      
      private static function completeHandler(param1:Event) : void
      {
         _complete_load_array[_currentNum].contentLoaderInfo.removeEventListener(ProgressEvent.PROGRESS,progressHandler);
         _complete_load_array[_currentNum].contentLoaderInfo.removeEventListener(Event.COMPLETE,completeHandler);
         _complete_name_array.push(_url_array.shift());
         loadeSource();
      }
      
      public static function getViewObjectByName(param1:String) : Class
      {
         var viewname:String = param1;
         var result:Class = null;
         try
         {
            if(isNaN(_index))
            {
               _index = -1;
               result = getDefinitionByName(viewname) as Class;
            }
            else
            {
               result = _complete_load_array[_index].contentLoaderInfo.applicationDomain.getDefinition(viewname) as Class;
            }
         }
         catch(error:ReferenceError)
         {
            ++_index;
            if(_index < _complete_load_array.length)
            {
               result = getViewObjectByName(viewname);
            }
         }
         _index = NaN;
         return result;
      }
      
      public static function get isLoad() : Boolean
      {
         return _isLoad;
      }
      
      public static function get text() : TextField
      {
         return _text;
      }
      
      public static function set text(param1:TextField) : void
      {
         if(null != param1)
         {
            param1 = _text;
         }
      }
      
      public static function get isFile() : String
      {
         return _isFile;
      }
      
      public static function get isPercent() : Number
      {
         return _isPercent;
      }
      
      public static function getLoadByURL(param1:String) : Loader
      {
         var _loc2_:int = _complete_name_array.indexOf(param1);
         return _complete_load_array[_loc2_];
      }
      
      private function init() : void
      {
         var _loc2_:String = null;
         var _loc1_:Boolean = false;
         for each(_loc2_ in _url)
         {
            if(_url_array.indexOf(_loc2_) == -1 && _complete_name_array.indexOf(_loc2_) == -1)
            {
               _url_array.push(_loc2_);
               _loc1_ = true;
            }
         }
         _totalNum = _url_array.length + _complete_name_array.length;
         if(!_isLoad)
         {
            if(_loc1_)
            {
               _isLoad = true;
               loadeSource();
            }
         }
      }
   }
}
