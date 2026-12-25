class com.potapenko.Flashout extends Object
{
   static var task = new Object();
   function Flashout(object)
   {
      super();
      this.object = object;
   }
   static function log(text)
   {
      var _loc2_ = undefined;
      com.potapenko.Flashout.asyncLog("default_log", text);
   }
   static function info(text)
   {
      com.potapenko.Flashout.asyncLog("info_log", text);
   }
   static function warning(text)
   {
      com.potapenko.Flashout.asyncLog("warning_log", text);
   }
   static function debug(text)
   {
      com.potapenko.Flashout.asyncLog("debug_log", text);
   }
   static function error(text)
   {
      com.potapenko.Flashout.asyncLog("error_log", text);
   }
   static function serverIn(text)
   {
      com.potapenko.Flashout.asyncLog("server_in_log", text);
   }
   static function serverOut(text)
   {
      com.potapenko.Flashout.asyncLog("server_out_log", text);
   }
   function generateToString(className, ignoreFields) /*: 9 8 5 */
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
      for(var _loc6_ in this.object)
      {
         if(com.potapenko.Flashout.indexOf(ignoreFields, _loc6_) == -1)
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
      for(var _loc1_ = 0; _loc1_ < array.length; _loc1_++)
      {
         if(searched == array[_loc1_])
         {
            return _loc1_;
         }
      }
      return -1;
   }
   static function asyncLog(command, text) /*: 7 6 5 */
   {
      if(!com.potapenko.Flashout.task.haveTask)
      {
         com.potapenko.Flashout.task.queue = new Array();
         com.potapenko.Flashout.task.haveTask = true;
         var taskObj = com.potapenko.Flashout.task;
         var interval;
         interval = setInterval(function()
         {
            clearInterval(interval);
            taskObj.haveTask = false;
            var _loc2_ = undefined;
            var _loc3_ = taskObj.queue.length;
            for(var _loc1_ = 0; _loc1_ < _loc3_; _loc1_++)
            {
               _loc2_ = taskObj.queue[_loc1_];
               fscommand(_loc2_.command, _loc2_.text);
            }
            taskObj.queue = new Array();
         }, 0);
      }
      var _loc4_ = new Object();
      _loc4_.command = command;
      _loc4_.text = text;
      com.potapenko.Flashout.task.queue.push(_loc4_);
   }
}
