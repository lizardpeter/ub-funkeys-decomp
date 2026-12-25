package org.puremvc.as3.utilities.startupmanager.interfaces
{
   import org.puremvc.as3.utilities.startupmanager.model.StartupResourceProxy;
   
   public interface IResourceList
   {
      
      function addResources(param1:Array) : void;
      
      function get expectedNumberOfResources() : int;
      
      function get length() : int;
      
      function get progressPercentage() : Number;
      
      function getResourceViaStartupProxyName(param1:String) : StartupResourceProxy;
      
      function get resourceList() : Array;
      
      function forceClose() : void;
      
      function keepOpen() : void;
      
      function initialize() : void;
      
      function getResources() : Array;
      
      function isOpen() : Boolean;
      
      function copy() : IResourceList;
      
      function isClosed() : Boolean;
      
      function isOkToClose() : Boolean;
      
      function close() : void;
      
      function set expectedNumberOfResources(param1:int) : void;
      
      function getItemAt(param1:int) : Object;
      
      function addResource(param1:Object) : void;
      
      function contains(param1:Object) : Boolean;
   }
}

