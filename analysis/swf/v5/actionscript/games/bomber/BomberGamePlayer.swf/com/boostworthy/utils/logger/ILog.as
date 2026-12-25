package com.boostworthy.utils.logger
{
   public interface ILog
   {
      
      function getName() : String;
      
      function setLevel(param1:uint) : void;
      
      function debug(param1:String) : void;
      
      function severe(param1:String) : void;
      
      function getLevel() : uint;
      
      function warning(param1:String) : void;
      
      function info(param1:String) : void;
   }
}

