package com.mockingbirdgames.funkeysapp.model.vo
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import mx.events.PropertyChangeEvent;
   
   public class SceneSizeVO implements IEventDispatcher
   {
      
      private var _bindingEventDispatcher:EventDispatcher = new EventDispatcher(IEventDispatcher(this));
      
      private var _102727412label:String;
      
      private var _1221029593height:Number;
      
      private var _113126854width:Number;
      
      private var _3355id:String;
      
      public function SceneSizeVO(param1:String = "", param2:Number = 0, param3:Number = 0, param4:String = null)
      {
         super();
         this.id = param1;
         this.width = param2;
         this.height = param3;
         if(param4)
         {
            this.label = param4;
         }
         else
         {
            param4 = "Size: " + param2 + " x " + param3;
         }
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
      
      [Bindable(event="propertyChange")]
      public function get width() : Number
      {
         return this._113126854width;
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         _bindingEventDispatcher.removeEventListener(param1,param2,param3);
      }
      
      public function set width(param1:Number) : void
      {
         var _loc2_:Object = this._113126854width;
         if(_loc2_ !== param1)
         {
            this._113126854width = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"width",_loc2_,param1));
         }
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         _bindingEventDispatcher.addEventListener(param1,param2,param3,param4,param5);
      }
      
      public function set height(param1:Number) : void
      {
         var _loc2_:Object = this._1221029593height;
         if(_loc2_ !== param1)
         {
            this._1221029593height = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"height",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get id() : String
      {
         return this._3355id;
      }
      
      [Bindable(event="propertyChange")]
      public function get height() : Number
      {
         return this._1221029593height;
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
      
      public function set id(param1:String) : void
      {
         var _loc2_:Object = this._3355id;
         if(_loc2_ !== param1)
         {
            this._3355id = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"id",_loc2_,param1));
         }
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return _bindingEventDispatcher.hasEventListener(param1);
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return _bindingEventDispatcher.willTrigger(param1);
      }
   }
}

