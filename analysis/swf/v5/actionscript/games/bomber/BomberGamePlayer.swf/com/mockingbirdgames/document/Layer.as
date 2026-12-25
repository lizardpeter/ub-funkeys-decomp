package com.mockingbirdgames.document
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import mx.events.PropertyChangeEvent;
   
   public class Layer implements IReadWriteXml, IEventDispatcher
   {
      
      private var _102727412label:String = "";
      
      private var _3355id:String = "";
      
      private var _bindingEventDispatcher:EventDispatcher = new EventDispatcher(IEventDispatcher(this));
      
      private var _1448668777backgroundResourceId:String = "";
      
      public function Layer()
      {
         super();
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return _bindingEventDispatcher.dispatchEvent(param1);
      }
      
      [Bindable(event="propertyChange")]
      public function get label() : String
      {
         return this._102727412label;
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
      
      [Bindable(event="propertyChange")]
      public function get backgroundResourceId() : String
      {
         return this._1448668777backgroundResourceId;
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
         if("label" in param1)
         {
            label = param1.label[0];
         }
         if("backgroundResourceId" in param1)
         {
            backgroundResourceId = param1.backgroundResourceId[0];
         }
      }
      
      public function set label(param1:String) : void
      {
         var _loc2_:Object = this._102727412label;
         if(_loc2_ !== param1)
         {
            this._102727412label = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"label",_loc2_,param1));
         }
      }
      
      public function set backgroundResourceId(param1:String) : void
      {
         var _loc2_:Object = this._1448668777backgroundResourceId;
         if(_loc2_ !== param1)
         {
            this._1448668777backgroundResourceId = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundResourceId",_loc2_,param1));
         }
      }
      
      public function writeToXml(param1:XML) : void
      {
         if(id)
         {
            param1.id = id;
         }
         if(label)
         {
            param1.label = label;
         }
         if(backgroundResourceId)
         {
            param1.backgroundResourceId = backgroundResourceId;
         }
      }
   }
}

