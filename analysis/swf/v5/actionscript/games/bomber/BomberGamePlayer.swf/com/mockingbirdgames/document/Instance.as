package com.mockingbirdgames.document
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import mx.events.PropertyChangeEvent;
   
   public class Instance implements IReadWriteXml, IEventDispatcher
   {
      
      private var _1345650231resourceId:String = "";
      
      private var _3355id:String = Document.getUniqueId();
      
      private var _bindingEventDispatcher:EventDispatcher = new EventDispatcher(IEventDispatcher(this));
      
      public function Instance()
      {
         super();
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return _bindingEventDispatcher.dispatchEvent(param1);
      }
      
      public function set id(param1:String) : void
      {
         var _loc2_:Object = this._3355id;
         if(_loc2_ !== param1)
         {
            this._3355id = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"id",_loc2_,param1));
         }
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return _bindingEventDispatcher.willTrigger(param1);
      }
      
      [Bindable(event="propertyChange")]
      public function get resourceId() : String
      {
         return this._1345650231resourceId;
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         _bindingEventDispatcher.removeEventListener(param1,param2,param3);
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return _bindingEventDispatcher.hasEventListener(param1);
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         _bindingEventDispatcher.addEventListener(param1,param2,param3,param4,param5);
      }
      
      public function set resourceId(param1:String) : void
      {
         var _loc2_:Object = this._1345650231resourceId;
         if(_loc2_ !== param1)
         {
            this._1345650231resourceId = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resourceId",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get id() : String
      {
         return this._3355id;
      }
      
      public function readFromXml(param1:XML) : void
      {
         if("id" in param1)
         {
            id = param1.id[0];
         }
         if("resourceId" in param1)
         {
            resourceId = param1.resourceId[0];
         }
      }
      
      public function writeToXml(param1:XML) : void
      {
         if(id)
         {
            param1.id = id;
         }
         if(resourceId)
         {
            param1.resourceId = resourceId;
         }
      }
   }
}

