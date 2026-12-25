package org.puremvc.as3.utilities.startupmanager.controller
{
   public class FailureInfo
   {
      
      private var _proxyName:String;
      
      private var _allowRetry:Boolean;
      
      public function FailureInfo(param1:String, param2:Boolean = true)
      {
         super();
         this._proxyName = param1;
         this._allowRetry = param2;
      }
      
      public function get proxyName() : String
      {
         return _proxyName;
      }
      
      public function get allowRetry() : Boolean
      {
         return _allowRetry;
      }
   }
}

