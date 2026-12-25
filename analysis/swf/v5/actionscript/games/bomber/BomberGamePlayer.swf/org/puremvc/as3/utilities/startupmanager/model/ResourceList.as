package org.puremvc.as3.utilities.startupmanager.model
{
   import org.puremvc.as3.utilities.startupmanager.interfaces.IResourceList;
   
   public class ResourceList implements IResourceList
   {
      
      private static const OPEN:int = 1;
      
      private static const CLOSED:int = 2;
      
      protected var _status:int = 1;
      
      protected var _toBeKeptOpen:Boolean = false;
      
      protected var _resources:Array = new Array();
      
      protected var _expectedNumberOfResources:int = 0;
      
      public function ResourceList()
      {
         super();
         initializeResourceList();
      }
      
      protected function numberOfLoadedResources() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < _resources.length)
         {
            if((_resources[_loc2_] as StartupResourceProxy).isLoaded())
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function contains(param1:Object) : Boolean
      {
         return _resources.indexOf(param1) >= 0;
      }
      
      protected function initializeResourceList() : void
      {
         _resources.length = 0;
         _status = OPEN;
         _toBeKeptOpen = false;
         _expectedNumberOfResources = 0;
      }
      
      public function addResources(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(_status == OPEN)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.length)
            {
               _resources.push(param1[_loc2_]);
               _loc2_++;
            }
         }
      }
      
      public function getResources() : Array
      {
         return _resources.concat();
      }
      
      public function getResourceViaStartupProxyName(param1:String) : StartupResourceProxy
      {
         var _loc2_:int = 0;
         while(_loc2_ < _resources.length)
         {
            if((_resources[_loc2_] as StartupResourceProxy).appResourceProxyName() == param1)
            {
               return _resources[_loc2_] as StartupResourceProxy;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function initialize() : void
      {
         initializeResourceList();
      }
      
      public function forceClose() : void
      {
         _status = CLOSED;
         _toBeKeptOpen = false;
      }
      
      public function addResource(param1:Object) : void
      {
         if(_status == OPEN)
         {
            _resources.push(param1);
         }
      }
      
      public function set expectedNumberOfResources(param1:int) : void
      {
         _expectedNumberOfResources = param1;
      }
      
      public function isOpen() : Boolean
      {
         return _status == OPEN;
      }
      
      public function getItemAt(param1:int) : Object
      {
         return _resources[param1];
      }
      
      public function get resourceList() : Array
      {
         return getResources();
      }
      
      public function get progressPercentage() : Number
      {
         if(expectedNumberOfResources > 0)
         {
            return numberOfLoadedResources() * 100 / expectedNumberOfResources;
         }
         return 0;
      }
      
      public function get length() : int
      {
         return _resources.length;
      }
      
      public function keepOpen() : void
      {
         if(_status == OPEN)
         {
            _toBeKeptOpen = true;
         }
      }
      
      public function get expectedNumberOfResources() : int
      {
         if(isOpen() && _expectedNumberOfResources > _resources.length)
         {
            return _expectedNumberOfResources;
         }
         return _resources.length;
      }
      
      public function copy() : IResourceList
      {
         var _loc1_:ResourceList = new ResourceList();
         _loc1_._resources = this._resources.concat();
         _loc1_._status = this._status;
         _loc1_._toBeKeptOpen = this._toBeKeptOpen;
         _loc1_._expectedNumberOfResources = this._expectedNumberOfResources;
         return _loc1_;
      }
      
      public function isClosed() : Boolean
      {
         return _status == CLOSED;
      }
      
      public function isOkToClose() : Boolean
      {
         return _toBeKeptOpen ? false : true;
      }
      
      public function close() : void
      {
         if(isOkToClose())
         {
            _status = CLOSED;
         }
      }
   }
}

