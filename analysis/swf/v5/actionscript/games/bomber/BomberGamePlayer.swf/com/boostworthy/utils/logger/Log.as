package com.boostworthy.utils.logger
{
   public class Log implements ILog
   {
      
      protected var m_strName:String;
      
      protected var m_uLevel:uint;
      
      public function Log(param1:String, param2:uint)
      {
         super();
         init(param1,param2);
      }
      
      protected function output(param1:String, param2:uint) : void
      {
         if(!(m_uLevel & LogLevel.OFF) && m_uLevel >= param2)
         {
            trace(createOutputMessage(param1,param2));
         }
      }
      
      public function getName() : String
      {
         return m_strName;
      }
      
      public function setLevel(param1:uint) : void
      {
         m_uLevel = param1;
      }
      
      protected function createOutputMessage(param1:String, param2:uint) : String
      {
         return m_strName + " (" + getLevelName(param2) + ") :: " + param1 + "\n";
      }
      
      public function getLevel() : uint
      {
         return m_uLevel;
      }
      
      protected function init(param1:String, param2:uint) : void
      {
         m_strName = param1;
         m_uLevel = param2;
      }
      
      protected function getLevelName(param1:uint) : String
      {
         switch(param1)
         {
            case LogLevel.OFF:
               return "OFF";
            case LogLevel.SEVERE:
               return "SEVERE";
            case LogLevel.WARNING:
               return "WARNING";
            case LogLevel.INFO:
               return "INFO";
            case LogLevel.DEBUG:
               return "DEBUG";
            default:
               return "";
         }
      }
      
      public function debug(param1:String) : void
      {
         output(param1,LogLevel.DEBUG);
      }
      
      public function severe(param1:String) : void
      {
         output(param1,LogLevel.SEVERE);
      }
      
      public function warning(param1:String) : void
      {
         output(param1,LogLevel.WARNING);
      }
      
      public function info(param1:String) : void
      {
         output(param1,LogLevel.INFO);
      }
   }
}

