package org.puremvc.as3.utilities.startupmanager.interfaces
{
   import flash.utils.Timer;
   
   public interface IRetryPolicy
   {
      
      function isTimedOut() : Boolean;
      
      function getFailedTimeAccumulated() : Number;
      
      function getRetryParameters() : IRetryParameters;
      
      function isOkToRetry() : Boolean;
      
      function addFailure(param1:Number) : void;
      
      function reset() : void;
      
      function getTimeoutTimer() : Timer;
      
      function reConfigure(param1:IRetryParameters) : void;
      
      function setToTimedOut() : void;
      
      function copy() : IRetryPolicy;
      
      function isTimeoutApplicable() : Boolean;
      
      function getRetryTimer() : Timer;
      
      function getFailedCount() : int;
   }
}

