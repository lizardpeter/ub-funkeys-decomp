package com.mockingbirdgames.document
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import mx.events.PropertyChangeEvent;
   
   public class TweakableProperty implements IReadWriteXml, IEventDispatcher
   {
      
      private var _bindingEventDispatcher:EventDispatcher = new EventDispatcher(IEventDispatcher(this));
      
      private var _1140076541tooltip:String = "";
      
      private var _2095699501playerOnly:Boolean = false;
      
      private var _102727412label:String = "";
      
      private var _3373707name:String = "";
      
      private var _659125328defaultValue:String = "";
      
      private var _1307827859editor:String = "textInput";
      
      private var _108280125range:String = "";
      
      public function TweakableProperty()
      {
         super();
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return _bindingEventDispatcher.dispatchEvent(param1);
      }
      
      [Bindable(event="propertyChange")]
      public function get tooltip() : String
      {
         return this._1140076541tooltip;
      }
      
      public function writeToXml(param1:XML) : void
      {
         if(name)
         {
            param1.@name = name;
         }
         if(label)
         {
            param1.@label = label;
         }
         if(tooltip)
         {
            param1.@tooltip = tooltip;
         }
         if(editor)
         {
            param1.@editor = editor;
         }
         if(range)
         {
            param1.@range = range;
         }
         if(defaultValue)
         {
            param1.@defaultValue = defaultValue;
         }
         param1.@playerOnly = playerOnly ? "true" : "false";
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return _bindingEventDispatcher.hasEventListener(param1);
      }
      
      [Bindable(event="propertyChange")]
      public function get name() : String
      {
         return this._3373707name;
      }
      
      public function set tooltip(param1:String) : void
      {
         var _loc2_:Object = this._1140076541tooltip;
         if(_loc2_ !== param1)
         {
            this._1140076541tooltip = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tooltip",_loc2_,param1));
         }
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         _bindingEventDispatcher.removeEventListener(param1,param2,param3);
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         _bindingEventDispatcher.addEventListener(param1,param2,param3,param4,param5);
      }
      
      public function set name(param1:String) : void
      {
         var _loc2_:Object = this._3373707name;
         if(_loc2_ !== param1)
         {
            this._3373707name = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"name",_loc2_,param1));
         }
      }
      
      public function readFromXml(param1:XML) : void
      {
         if("@name" in param1)
         {
            name = param1.@name[0];
         }
         if("@id" in param1)
         {
            name = param1.@id[0];
         }
         if("@label" in param1)
         {
            label = param1.@label[0];
         }
         if("@tooltip" in param1)
         {
            tooltip = param1.@tooltip[0];
         }
         if("@editor" in param1)
         {
            editor = param1.@editor[0];
         }
         if("@range" in param1)
         {
            range = param1.@range[0];
         }
         if("@defaultValue" in param1)
         {
            defaultValue = param1.@defaultValue[0];
         }
         if("@playerOnly" in param1)
         {
            playerOnly = String(param1.@playerOnly).toLowerCase() == "true";
         }
      }
      
      public function set editor(param1:String) : void
      {
         var _loc2_:Object = this._1307827859editor;
         if(_loc2_ !== param1)
         {
            this._1307827859editor = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"editor",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get range() : String
      {
         return this._108280125range;
      }
      
      public function set playerOnly(param1:Boolean) : void
      {
         var _loc2_:Object = this._2095699501playerOnly;
         if(_loc2_ !== param1)
         {
            this._2095699501playerOnly = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playerOnly",_loc2_,param1));
         }
      }
      
      public function set defaultValue(param1:String) : void
      {
         var _loc2_:Object = this._659125328defaultValue;
         if(_loc2_ !== param1)
         {
            this._659125328defaultValue = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"defaultValue",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get editor() : String
      {
         return this._1307827859editor;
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
      
      [Bindable(event="propertyChange")]
      public function get defaultValue() : String
      {
         return this._659125328defaultValue;
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return _bindingEventDispatcher.willTrigger(param1);
      }
      
      public function set range(param1:String) : void
      {
         var _loc2_:Object = this._108280125range;
         if(_loc2_ !== param1)
         {
            this._108280125range = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"range",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get label() : String
      {
         return this._102727412label;
      }
      
      [Bindable(event="propertyChange")]
      public function get playerOnly() : Boolean
      {
         return this._2095699501playerOnly;
      }
   }
}

