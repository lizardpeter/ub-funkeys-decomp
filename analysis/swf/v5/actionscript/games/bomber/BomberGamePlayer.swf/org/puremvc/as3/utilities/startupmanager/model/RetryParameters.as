package org.puremvc.as3.utilities.startupmanager.model
{
   import org.puremvc.as3.utilities.startupmanager.interfaces.IRetryParameters;
   
   public class RetryParameters implements IRetryParameters
   {
      
      protected var _maxRetries:int = 0;
      
      protected var _timeout:Number = 0;
      
      protected const NEGATIVE_ARG_MSG:String = ": Negative argument, illegal";
      
      protected var _retryInterval:Number = 0;
      
      public function RetryParameters(param1:int = 0, param2:Number = 0, param3:Number = 0)
      {
         super();
         if(param1 < 0 || param2 < 0 || param3 < 0)
         {
            throw Error(NEGATIVE_ARG_MSG);
         }
         this._maxRetries = param1;
         this._retryInterval = param2;
         this._timeout = param3;
      }
      
      public function get timeout() : Number
      {
         return _timeout;
      }
      
      public function get retryInterval() : Number
      {
         return _retryInterval;
      }
      
      public function get maxRetries() : int
      {
         return _maxRetries;
      }
   }
}

