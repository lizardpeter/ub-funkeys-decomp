package com.mockingbirdgames.document
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import mx.events.PropertyChangeEvent;
   
   public class Resource implements IReadWriteXml, ICloneable, IEventDispatcher
   {
      
      private var _bindingEventDispatcher:EventDispatcher = new EventDispatcher(IEventDispatcher(this));
      
      private var _2018128495thumbSource:String = "";
      
      private var _102727412label:String = "";
      
      private var _1724546052description:String = "";
      
      private var _3552281tags:String = "";
      
      private var _3355id:String = Document.getUniqueId();
      
      public function Resource()
      {
         super();
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return _bindingEventDispatcher.dispatchEvent(param1);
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
         if(thumbSource)
         {
            param1.thumbSource = thumbSource;
         }
         if(tags)
         {
            param1.tags = tags;
         }
         if(description)
         {
            param1.description = description;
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
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         _bindingEventDispatcher.addEventListener(param1,param2,param3,param4,param5);
      }
      
      [Bindable(event="propertyChange")]
      public function get thumbSource() : String
      {
         return this._2018128495thumbSource;
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return _bindingEventDispatcher.hasEventListener(param1);
      }
      
      [Bindable(event="propertyChange")]
      public function get tags() : String
      {
         return this._3552281tags;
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
         else if("@id" in param1)
         {
            id = param1.@id;
         }
         if("label" in param1)
         {
            label = param1.label[0];
         }
         else if("@label" in param1)
         {
            label = param1.@label;
         }
         if("thumbSource" in param1)
         {
            thumbSource = param1.thumbSource[0];
         }
         else if("@thumbSource" in param1)
         {
            thumbSource = param1.@thumbSource;
         }
         if("tags" in param1)
         {
            tags = param1.tags[0];
         }
         else if("@tags" in param1)
         {
            tags = param1.@tags;
         }
         if("description" in param1)
         {
            description = param1.description[0];
         }
         else if("@description" in param1)
         {
            description = param1.@description;
         }
      }
      
      public function hasTag(param1:String) : Boolean
      {
         return tags.split(" ").indexOf(param1) != -1;
      }
      
      public function set thumbSource(param1:String) : void
      {
         var _loc2_:Object = this._2018128495thumbSource;
         if(_loc2_ !== param1)
         {
            this._2018128495thumbSource = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"thumbSource",_loc2_,param1));
         }
      }
      
      public function clone() : Object
      {
         var _loc1_:Resource = new Resource();
         var _loc2_:XML = <resource/>;
         writeToXml(_loc2_);
         _loc1_.readFromXml(_loc2_);
         return _loc1_;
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
      
      public function set tags(param1:String) : void
      {
         var _loc2_:Object = this._3552281tags;
         if(_loc2_ !== param1)
         {
            this._3552281tags = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tags",_loc2_,param1));
         }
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
      
      public function set description(param1:String) : void
      {
         var _loc2_:Object = this._1724546052description;
         if(_loc2_ !== param1)
         {
            this._1724546052description = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"description",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get description() : String
      {
         return this._1724546052description;
      }
   }
}

