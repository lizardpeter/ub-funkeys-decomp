class com.potapenko.Flashout extends Object
{
   var object;
   static var task = new Object();
   function Flashout(object)
   {
      super();
      this.object = object;
   }
   static function log(text)
   {
      var _loc2_;
      asyncLog("default_log",text);
   }
   static function info(text)
   {
      asyncLog("info_log",text);
   }
   static function warning(text)
   {
      asyncLog("warning_log",text);
   }
   static function debug(text)
   {
      asyncLog("debug_log",text);
   }
   static function error(text)
   {
      asyncLog("error_log",text);
   }
   static function serverIn(text)
   {
      asyncLog("server_in_log",text);
   }
   static function serverOut(text)
   {
      asyncLog("server_out_log",text);
   }
   function generateToString(className, ignoreFields)
   {
      if(className == undefined)
      {
         className = "ClassName";
      }
      if(!ignoreFields)
      {
         ignoreFields = new Array();
      }
      var _loc7_ = this.object.__proto__;
      this.object.__proto__ = undefined;
      var _loc4_ = new Array();
      _loc4_.push(className + "{");
      var _loc2_;
      var _loc3_;
      for(var _loc6_ in this.object)
      {
         if(indexOf(ignoreFields,_loc6_) == -1)
         {
            _loc2_ = "";
            _loc3_ = this.object[_loc6_];
            if(typeof _loc3_ == "string")
            {
               _loc2_ = "\"";
            }
            _loc4_.push(_loc6_ + "=" + _loc2_ + _loc3_ + _loc2_);
            _loc4_.push(", ");
         }
      }
      if(_loc4_.length != 1)
      {
         _loc4_.pop();
         _loc4_.push("");
      }
      _loc4_.push("};");
      this.object.__proto__ = _loc7_;
      return _loc4_.join("");
   }
   static function indexOf(array, searched)
   {
      if(array == undefined)
      {
         return -1;
      }
      var _loc1_ = 0;
      while(_loc1_ < array.length)
      {
         if(searched == array[_loc1_])
         {
            return _loc1_;
         }
         _loc1_ = _loc1_ + 1;
      }
      return -1;
   }
   static function asyncLog(command, text)
   {
      if(!task.haveTask)
      {
         task.queue = new Array();
         task.haveTask = true;
         var taskObj = task;
         var interval;
         interval = setInterval(function()
         {
            clearInterval(interval);
            taskObj.haveTask = false;
            var _loc2_;
            var _loc3_ = taskObj.queue.length;
            var _loc1_ = 0;
            while(_loc1_ < _loc3_)
            {
               _loc2_ = taskObj.queue[_loc1_];
               fscommand(_loc2_.command,_loc2_.text);
               _loc1_ = _loc1_ + 1;
            }
            taskObj.queue = new Array();
         }
         ,0);
      }
      var _loc4_ = new Object();
      _loc4_.command = command;
      _loc4_.text = text;
      task.queue.push(_loc4_);
   }
}
