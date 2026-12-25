package org.puremvc.as3.utilities.startupmanager.model
{
   import flash.utils.Timer;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IRetryParameters;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IRetryPolicy;
   
   public class RetryPolicy implements IRetryPolicy
   {
      
      protected var failedCount:int = 0;
      
      protected var timedOut:Boolean = false;
      
      protected var retryParameters:IRetryParameters;
      
      protected var failedTimeAccumulated:Number = 0;
      
      public function RetryPolicy(param1:IRetryParameters)
      {
         super();
         this.retryParameters = param1;
      }
      
      public function get maxRetries() : int
      {
         return retryParameters.maxRetries;
      }
      
      public function getRetryParameters() : IRetryParameters
      {
         return retryParameters;
      }
      
      public function getFailedTimeAccumulated() : Number
      {
         return failedTimeAccumulated;
      }
      
      public function reConfigure(param1:IRetryParameters) : void
      {
         this.retryParameters = param1;
         reset();
      }
      
      public function get retryInterval() : Number
      {
         return retryParameters.retryInterval;
      }
      
      public function reset() : void
      {
         failedCount = 0;
         failedTimeAccumulated = 0;
         timedOut = false;
      }
      
      public function getRetryTimer() : Timer
      {
         if(retryInterval > 0)
         {
            return new Timer(retryInterval * 1000,1);
         }
         return null;
      }
      
      public function getTimeoutTimer() : Timer
      {
         if(!isTimeoutApplicable() || timedOut)
         {
            return null;
         }
         return new Timer((timeout - failedTimeAccumulated) * 1000,1);
      }
      
      public function getFailedCount() : int
      {
         return failedCount;
      }
      
      public function isTimeoutApplicable() : Boolean
      {
         return retryParameters.timeout > 0;
      }
      
      public function get timeout() : Number
      {
         return retryParameters.timeout;
      }
      
      public function isOkToRetry() : Boolean
      {
         return !timedOut && failedCount > 0 && failedCount <= maxRetries;
      }
      
      public function isTimedOut() : Boolean
      {
         return timedOut;
      }
      
      public function addFailure(param1:Number) : void
      {
         var _loc3_:int = int(failedCount + 1);
         failedCount = _loc3_;
         failedTimeAccumulated += param1 / 1000;
         if(isTimeoutApplicable() && failedTimeAccumulated >= timeout)
         {
            setToTimedOut();
         }
      }
      
      public function setToTimedOut() : void
      {
         timedOut = true;
      }
      
      public function copy() : IRetryPolicy
      {
         return new RetryPolicy(retryParameters);
      }
   }
}

