package org.puremvc.as3.utilities.startupmanager.model
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IRetryPolicy;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IStartupProxy;
   
   public class StartupResourceProxy extends Proxy implements IProxy
   {
      
      private static const EMPTY:int = 1;
      
      private static const LOADING:int = 2;
      
      private static const TIMED_OUT:int = 3;
      
      private static const FAILED:int = 4;
      
      private static const LOADED:int = 5;
      
      private var loadingStartTime:Number = 0;
      
      private var _requires:Array;
      
      private var requiresAreClosed:Boolean = false;
      
      private var _monitor:StartupMonitorProxy;
      
      private var timeoutTimer:Timer;
      
      private var status:int;
      
      private var _retryPolicy:IRetryPolicy;
      
      private var retryTimer:Timer;
      
      private var _appResourceProxy:IStartupProxy;
      
      public function StartupResourceProxy(param1:String, param2:IStartupProxy)
      {
         super(param1);
         this._appResourceProxy = param2;
         this.status = EMPTY;
         this.requires = new Array();
      }
      
      public function get retryPolicy() : IRetryPolicy
      {
         if(_retryPolicy == null)
         {
            _retryPolicy = monitor.defaultRetryPolicy.copy();
         }
         return _retryPolicy;
      }
      
      internal function setStatusToLoaded() : void
      {
         status = LOADED;
         resetTimeoutTimer();
      }
      
      private function resetRetryTimer() : void
      {
         if(retryTimer != null)
         {
            retryTimer.reset();
         }
      }
      
      internal function closeRequires() : void
      {
         requiresAreClosed = true;
      }
      
      public function isFailed() : Boolean
      {
         return status == FAILED;
      }
      
      private function monitorIsNotActive() : Boolean
      {
         return !(monitor && monitor.isActive());
      }
      
      public function appResourceProxyName() : String
      {
         return _appResourceProxy.getProxyName();
      }
      
      internal function isOkToLoad() : Boolean
      {
         if(status != EMPTY)
         {
            return false;
         }
         var _loc1_:int = 0;
         while(_loc1_ < requires.length)
         {
            if(!(requires[_loc1_] as StartupResourceProxy).isLoaded())
            {
               return false;
            }
            _loc1_++;
         }
         return true;
      }
      
      public function isLoaded() : Boolean
      {
         return status == LOADED;
      }
      
      private function startTimeoutTimer() : void
      {
         timeoutTimer.addEventListener(TimerEvent.TIMER,timedOut);
         timeoutTimer.start();
      }
      
      internal function setStatusToTimedOut() : void
      {
         status = TIMED_OUT;
         resetTimeoutTimer();
         retryPolicy.setToTimedOut();
      }
      
      internal function isOkToSetFailed() : Boolean
      {
         return status == LOADING;
      }
      
      private function timedOut(param1:TimerEvent) : void
      {
         setStatusToTimedOut();
         monitor.resourceHasBeenTimedOut(this);
      }
      
      public function set requires(param1:Array) : void
      {
         if(!requiresAreClosed)
         {
            _requires = param1;
         }
      }
      
      internal function isOkToReset() : Boolean
      {
         return !(status == LOADING || status == LOADED);
      }
      
      internal function isOkToSetLoaded() : Boolean
      {
         return status == LOADING;
      }
      
      public function get appResourceProxy() : IStartupProxy
      {
         return _appResourceProxy;
      }
      
      public function isTimedOut() : Boolean
      {
         return status == TIMED_OUT;
      }
      
      private function resetTimeoutTimer() : void
      {
         if(timeoutTimer != null)
         {
            timeoutTimer.reset();
         }
      }
      
      private function startLoadOnTimerEvent(param1:TimerEvent) : void
      {
         resetRetryTimer();
         startLoad();
      }
      
      internal function isOkToRetry() : Boolean
      {
         if(status != FAILED)
         {
            return false;
         }
         return retryPolicy.isOkToRetry();
      }
      
      internal function startLoad() : void
      {
         if(retryPolicy.isTimeoutApplicable())
         {
            timeoutTimer = retryPolicy.getTimeoutTimer();
            if(timeoutTimer)
            {
               startTimeoutTimer();
            }
         }
         loadingStartTime = new Date().time;
         appResourceProxy.load();
      }
      
      private function get monitor() : StartupMonitorProxy
      {
         if(_monitor == null)
         {
            _monitor = facade.retrieveProxy(StartupMonitorProxy.NAME) as StartupMonitorProxy;
         }
         return _monitor;
      }
      
      internal function setStatusToFailed() : void
      {
         status = FAILED;
         resetTimeoutTimer();
         retryPolicy.addFailure(new Date().time - loadingStartTime);
      }
      
      internal function setStatusToLoading() : void
      {
         status = LOADING;
      }
      
      public function get requires() : Array
      {
         return _requires;
      }
      
      public function getLoadingStartTime() : Number
      {
         return loadingStartTime;
      }
      
      internal function reset() : void
      {
         status = EMPTY;
         retryPolicy.reset();
      }
      
      public function set retryPolicy(param1:IRetryPolicy) : void
      {
         if(monitorIsNotActive())
         {
            _retryPolicy = param1;
         }
      }
      
      internal function startRetry() : void
      {
         retryTimer = retryPolicy.getRetryTimer();
         if(retryTimer)
         {
            startRetryTimer();
         }
         else
         {
            startLoad();
         }
      }
      
      public function isLoading() : Boolean
      {
         return status == LOADING;
      }
      
      private function startRetryTimer() : void
      {
         retryTimer.addEventListener(TimerEvent.TIMER,startLoadOnTimerEvent);
         retryTimer.start();
      }
   }
}

