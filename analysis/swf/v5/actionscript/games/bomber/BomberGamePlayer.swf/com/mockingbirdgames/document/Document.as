package com.mockingbirdgames.document
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import mx.events.PropertyChangeEvent;
   import mx.utils.UIDUtil;
   
   public class Document implements IReadWriteXml, ICloneable, IEventDispatcher
   {
      
      private var _110371416title:String = "";
      
      private var _1406328437author:String = "";
      
      private var _3355id:String = "";
      
      private var _bindingEventDispatcher:EventDispatcher = new EventDispatcher(IEventDispatcher(this));
      
      public function Document()
      {
         super();
      }
      
      public static function getUniqueId() : String
      {
         return "uid-" + UIDUtil.createUID();
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return _bindingEventDispatcher.dispatchEvent(param1);
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return _bindingEventDispatcher.willTrigger(param1);
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         _bindingEventDispatcher.removeEventListener(param1,param2,param3);
      }
      
      [Bindable(event="propertyChange")]
      public function get author() : String
      {
         return this._1406328437author;
      }
      
      public function writeToXml(param1:XML) : void
      {
         if(id)
         {
            param1.id = id;
         }
         if(title)
         {
            param1.title = title;
         }
         if(author)
         {
            param1.author = author;
         }
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         _bindingEventDispatcher.addEventListener(param1,param2,param3,param4,param5);
      }
      
      public function set author(param1:String) : void
      {
         var _loc2_:Object = this._1406328437author;
         if(_loc2_ !== param1)
         {
            this._1406328437author = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"author",_loc2_,param1));
         }
      }
      
      public function readFromXml(param1:XML) : void
      {
         if("id" in param1)
         {
            id = param1.id[0];
         }
         if("title" in param1)
         {
            title = param1.title[0];
         }
         if("author" in param1)
         {
            author = param1.author[0];
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get title() : String
      {
         return this._110371416title;
      }
      
      [Bindable(event="propertyChange")]
      public function get id() : String
      {
         return this._3355id;
      }
      
      public function clone() : Object
      {
         var _loc1_:Document = new Document();
         var _loc2_:XML = <document/>;
         writeToXml(_loc2_);
         _loc1_.readFromXml(_loc2_);
         return _loc1_;
      }
      
      public function set title(param1:String) : void
      {
         var _loc2_:Object = this._110371416title;
         if(_loc2_ !== param1)
         {
            this._110371416title = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"title",_loc2_,param1));
         }
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return _bindingEventDispatcher.hasEventListener(param1);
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
   }
}

