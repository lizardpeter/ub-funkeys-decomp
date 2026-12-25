package org.puremvc.as3.utilities.startupmanager.interfaces
{
   public interface IRetryParameters
   {
      
      function get timeout() : Number;
      
      function get maxRetries() : int;
      
      function get retryInterval() : Number;
   }
}

