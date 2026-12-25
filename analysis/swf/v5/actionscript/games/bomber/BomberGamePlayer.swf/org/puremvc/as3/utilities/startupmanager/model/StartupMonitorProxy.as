package org.puremvc.as3.utilities.startupmanager.model
{
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import org.puremvc.as3.utilities.startupmanager.StartupManager;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IResourceList;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IRetryParameters;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IRetryPolicy;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IStartupProxy;
   
   public class StartupMonitorProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "StartupMonitorProxy";
      
      public static const LOADING_PROGRESS:String = StartupManager.LOADING_PROGRESS;
      
      public static const LOADING_COMPLETE:String = StartupManager.LOADING_COMPLETE;
      
      public static const LOADING_FINISHED_INCOMPLETE:String = StartupManager.LOADING_FINISHED_INCOMPLETE;
      
      public static const RETRYING_LOAD_RESOURCE:String = StartupManager.RETRYING_LOAD_RESOURCE;
      
      public static const LOAD_RESOURCE_TIMED_OUT:String = StartupManager.LOAD_RESOURCE_TIMED_OUT;
      
      public static const CALL_OUT_OF_SYNC_IGNORED:String = StartupManager.CALL_OUT_OF_SYNC_IGNORED;
      
      public static const WAITING_FOR_MORE_RESOURCES:String = StartupManager.WAITING_FOR_MORE_RESOURCES;
      
      private var loadingCommenced:Boolean = false;
      
      private var _defaultRetryPolicy:IRetryPolicy;
      
      protected const UNKNOWN_PROXY_MSG:String = ": not a known Application Resource Proxy";
      
      public var waitingForMoreResourcesNotificationName:String = "smWaitingForMoreResources";
      
      protected var _jobId:String = "";
      
      protected const INVALID_RESOURCES_MSG:String = ": Invalid set of resources, check dependencies";
      
      private var _failedResourcesThisTry:Array = new Array();
      
      private var _loadedResources:Array = new Array();
      
      private var loadingActive:Boolean = false;
      
      protected const INVALID_RESET_MSG:String = ": StartupMonitorProxy does not allow reset at this time";
      
      public function StartupMonitorProxy(param1:IResourceList = null)
      {
         super(NAME,param1 ? param1 : new ResourceList());
         initializeMonitor();
      }
      
      public function get defaultRetryPolicy() : IRetryPolicy
      {
         return _defaultRetryPolicy;
      }
      
      public function addResources(param1:Array) : void
      {
         if(resourceList.isOpen())
         {
            resourceList.addResources(param1);
            if(loadingCommenced)
            {
               loadResourcesAfterAddingMoreResources();
            }
         }
         else
         {
            doSendNotification(CALL_OUT_OF_SYNC_IGNORED);
         }
      }
      
      protected function findSRProxyByAppProxyName(param1:String) : StartupResourceProxy
      {
         var _loc3_:StartupResourceProxy = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.resourceList.length)
         {
            _loc3_ = this.resourceList.getItemAt(_loc2_) as StartupResourceProxy;
            if(_loc3_.appResourceProxyName() == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function reConfigureAllRetryPolicies(param1:IRetryParameters) : void
      {
         var _loc2_:int = 0;
         var _loc3_:StartupResourceProxy = null;
         if(!loadingActive)
         {
            _loc2_ = 0;
            while(_loc2_ < this.resourceList.length)
            {
               _loc3_ = this.resourceList.getItemAt(_loc2_) as StartupResourceProxy;
               if(!_loc3_.isLoaded() && Boolean(_loc3_.retryPolicy))
               {
                  _loc3_.retryPolicy.reConfigure(param1);
               }
               _loc2_++;
            }
         }
      }
      
      private function finishThisTry(param1:String) : void
      {
         loadingActive = false;
         doSendNotification(param1);
      }
      
      public function isOkToReset() : Boolean
      {
         return !loadingActive;
      }
      
      private function doLoadResources() : void
      {
         var _loc2_:StartupResourceProxy = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.resourceList.length)
         {
            _loc2_ = this.resourceList.getItemAt(_loc1_) as StartupResourceProxy;
            if(_loc2_.isOkToLoad())
            {
               _loc2_.setStatusToLoading();
               _loc2_.startLoad();
            }
            _loc1_++;
         }
      }
      
      private function closeRequiresOnResourceProxies() : void
      {
         var _loc2_:StartupResourceProxy = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.resourceList.length)
         {
            _loc2_ = this.resourceList.getItemAt(_loc1_) as StartupResourceProxy;
            _loc2_.closeRequires();
            _loc1_++;
         }
      }
      
      private function doResourceLoaded(param1:String) : void
      {
         var _loc2_:StartupResourceProxy = findSRProxyByAppProxyName(param1);
         if(_loc2_ == null)
         {
            throw Error(param1 + UNKNOWN_PROXY_MSG);
         }
         if(_loc2_.isOkToSetLoaded())
         {
            _loc2_.setStatusToLoaded();
            loadedResources.push(_loc2_);
            sendProgressNotification();
            if(allResourcesLoaded())
            {
               if(resourceList.isClosed())
               {
                  finishThisTry(LOADING_COMPLETE);
               }
               else
               {
                  finishThisTry(waitingForMoreResourcesNotificationName);
               }
            }
            else if(isLoadingFinished())
            {
               finishThisTry(LOADING_FINISHED_INCOMPLETE);
            }
            else
            {
               this.doLoadResources();
            }
         }
      }
      
      protected function get loadedResources() : Array
      {
         return _loadedResources;
      }
      
      public function getResourceViaStartupProxyName(param1:String) : StartupResourceProxy
      {
         return this.resourceList.getResourceViaStartupProxyName(param1);
      }
      
      public function allResourcesLoaded() : Boolean
      {
         return loadedResources.length >= resourceList.length;
      }
      
      public function getFailedResourcesThisTry() : Array
      {
         return _failedResourcesThisTry.concat();
      }
      
      internal function resourceHasBeenTimedOut(param1:StartupResourceProxy) : void
      {
         doSendNotification(StartupMonitorProxy.LOAD_RESOURCE_TIMED_OUT,param1.appResourceProxyName());
         failedResourcesThisTry.push(param1);
         if(isLoadingFinished())
         {
            finishThisTry(LOADING_FINISHED_INCOMPLETE);
         }
      }
      
      protected function initializeMonitor() : void
      {
         resourceList.initialize();
         _defaultRetryPolicy = new RetryPolicy(new RetryParameters(0,0,300));
         _loadedResources.length = 0;
         _failedResourcesThisTry.length = 0;
         loadingActive = false;
         loadingCommenced = false;
         jobId = "";
      }
      
      private function loadResourcesAfterAddingMoreResources() : void
      {
         if(!isLoadResourcesFeasible())
         {
            throw Error(INVALID_RESOURCES_MSG);
         }
         loadingActive = true;
         closeRequiresOnResourceProxies();
         doLoadResources();
      }
      
      public function resourceLoaded(param1:String) : void
      {
         if(!loadingActive)
         {
            doSendNotification(CALL_OUT_OF_SYNC_IGNORED,param1);
         }
         else
         {
            doResourceLoaded(param1);
         }
      }
      
      protected function get failedResourcesThisTry() : Array
      {
         return _failedResourcesThisTry;
      }
      
      public function tryToCompleteLoadResources() : void
      {
         if(loadingActive)
         {
            doSendNotification(CALL_OUT_OF_SYNC_IGNORED);
         }
         else
         {
            loadingActive = true;
            doTryToCompleteLoadResources();
         }
      }
      
      public function get jobId() : String
      {
         return _jobId;
      }
      
      private function doTryToCompleteLoadResources() : void
      {
         _failedResourcesThisTry = new Array();
         resetResourceProxies();
         doLoadResources();
      }
      
      protected function doSendNotification(param1:String, param2:Object = null) : void
      {
         sendNotification(param1,param2,jobId);
      }
      
      public function getResourceList() : IResourceList
      {
         return resourceList.copy();
      }
      
      protected function isLoadingFinished() : Boolean
      {
         var _loc2_:StartupResourceProxy = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.resourceList.length)
         {
            _loc2_ = this.resourceList.getItemAt(_loc1_) as StartupResourceProxy;
            if(loadedResources.indexOf(_loc2_) < 0)
            {
               if(failedResourcesThisTry.indexOf(_loc2_) < 0)
               {
                  if(_loc2_.isLoading() || _loc2_.isOkToLoad())
                  {
                     return false;
                  }
               }
            }
            _loc1_++;
         }
         return true;
      }
      
      protected function get resourceList() : IResourceList
      {
         return data as IResourceList;
      }
      
      public function addResource(param1:StartupResourceProxy) : void
      {
         if(resourceList.isOpen())
         {
            resourceList.addResource(param1);
            if(loadingCommenced)
            {
               loadResourcesAfterAddingMoreResources();
            }
         }
         else
         {
            doSendNotification(CALL_OUT_OF_SYNC_IGNORED);
         }
      }
      
      public function addResourceViaStartupProxy(param1:IStartupProxy) : void
      {
         var _loc2_:StartupResourceProxy = new StartupResourceProxy("",param1);
         addResource(_loc2_);
      }
      
      private function doResourceFailed(param1:String, param2:Boolean) : void
      {
         var _loc3_:StartupResourceProxy = findSRProxyByAppProxyName(param1);
         if(_loc3_ == null)
         {
            throw Error(param1 + UNKNOWN_PROXY_MSG);
         }
         if(_loc3_.isOkToSetFailed())
         {
            _loc3_.setStatusToFailed();
            if(param2 && _loc3_.isOkToRetry())
            {
               _loc3_.setStatusToLoading();
               _loc3_.startRetry();
               doSendNotification(StartupMonitorProxy.RETRYING_LOAD_RESOURCE,_loc3_.appResourceProxyName());
            }
            else
            {
               failedResourcesThisTry.push(_loc3_);
               if(isLoadingFinished())
               {
                  finishThisTry(LOADING_FINISHED_INCOMPLETE);
               }
            }
         }
      }
      
      public function isActive() : Boolean
      {
         return loadingActive;
      }
      
      public function set expectedNumberOfResources(param1:int) : void
      {
         resourceList.expectedNumberOfResources = param1;
      }
      
      public function keepResourceListOpen() : void
      {
         resourceList.keepOpen();
      }
      
      public function reset() : void
      {
         if(isOkToReset())
         {
            initializeMonitor();
            return;
         }
         throw Error(INVALID_RESET_MSG);
      }
      
      public function loadResources() : void
      {
         if(loadingActive)
         {
            doSendNotification(CALL_OUT_OF_SYNC_IGNORED);
         }
         else
         {
            if(!isLoadResourcesFeasible())
            {
               throw Error(INVALID_RESOURCES_MSG);
            }
            loadingCommenced = true;
            loadingActive = true;
            if(resourceList.isOkToClose())
            {
               resourceList.close();
            }
            closeRequiresOnResourceProxies();
            doLoadResources();
         }
      }
      
      public function sendProgressNotification() : void
      {
         doSendNotification(LOADING_PROGRESS,resourceList.progressPercentage);
      }
      
      public function closeResourceList() : void
      {
         resourceList.forceClose();
         sendProgressNotification();
         if(allResourcesLoaded())
         {
            finishThisTry(LOADING_COMPLETE);
         }
      }
      
      private function resetResourceProxies() : void
      {
         var _loc2_:StartupResourceProxy = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.resourceList.length)
         {
            _loc2_ = this.resourceList.getItemAt(_loc1_) as StartupResourceProxy;
            if(loadedResources.indexOf(_loc2_) < 0)
            {
               if(_loc2_.isOkToReset())
               {
                  _loc2_.reset();
               }
            }
            _loc1_++;
         }
      }
      
      public function getLoadedResources() : Array
      {
         return _loadedResources.concat();
      }
      
      public function resourceFailed(param1:String, param2:Boolean = true) : void
      {
         if(!loadingActive)
         {
            doSendNotification(CALL_OUT_OF_SYNC_IGNORED,param1);
         }
         else
         {
            doResourceFailed(param1,param2);
         }
      }
      
      public function set jobId(param1:String) : void
      {
         if(!loadingActive)
         {
            _jobId = param1;
         }
      }
      
      protected function isLoadResourcesFeasible() : Boolean
      {
         if(resourceList.length == 0)
         {
            return false;
         }
         if(isLoadingFinished())
         {
            return false;
         }
         return true;
      }
      
      public function set defaultRetryPolicy(param1:IRetryPolicy) : void
      {
         _defaultRetryPolicy = param1;
      }
      
      public function addResourcesViaStartupProxy(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            addResourceViaStartupProxy(param1[_loc2_] as IStartupProxy);
            _loc2_++;
         }
      }
   }
}

