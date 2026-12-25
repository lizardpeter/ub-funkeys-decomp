package com.mockingbirdgames.document
{
   import mx.events.PropertyChangeEvent;
   
   public class TextResource extends Resource
   {
      
      private var _3148879font:String;
      
      private var _954925063message:String;
      
      private var _94842723color:uint;
      
      private var _1026963764underline:Boolean = false;
      
      private var _1178781136italic:Boolean = false;
      
      private var _3029637bold:Boolean = false;
      
      private var _3530753size:int;
      
      public function TextResource()
      {
         super();
      }
      
      [Bindable(event="propertyChange")]
      public function get size() : int
      {
         return this._3530753size;
      }
      
      public function set size(param1:int) : void
      {
         var _loc2_:Object = this._3530753size;
         if(_loc2_ !== param1)
         {
            this._3530753size = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"size",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bold() : Boolean
      {
         return this._3029637bold;
      }
      
      public function set color(param1:uint) : void
      {
         var _loc2_:Object = this._94842723color;
         if(_loc2_ !== param1)
         {
            this._94842723color = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"color",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get message() : String
      {
         return this._954925063message;
      }
      
      public function set bold(param1:Boolean) : void
      {
         var _loc2_:Object = this._3029637bold;
         if(_loc2_ !== param1)
         {
            this._3029637bold = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bold",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get font() : String
      {
         return this._3148879font;
      }
      
      [Bindable(event="propertyChange")]
      public function get underline() : Boolean
      {
         return this._1026963764underline;
      }
      
      public function set message(param1:String) : void
      {
         var _loc2_:Object = this._954925063message;
         if(_loc2_ !== param1)
         {
            this._954925063message = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"message",_loc2_,param1));
         }
      }
      
      public function set underline(param1:Boolean) : void
      {
         var _loc2_:Object = this._1026963764underline;
         if(_loc2_ !== param1)
         {
            this._1026963764underline = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"underline",_loc2_,param1));
         }
      }
      
      public function set font(param1:String) : void
      {
         var _loc2_:Object = this._3148879font;
         if(_loc2_ !== param1)
         {
            this._3148879font = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"font",_loc2_,param1));
         }
      }
      
      public function set italic(param1:Boolean) : void
      {
         var _loc2_:Object = this._1178781136italic;
         if(_loc2_ !== param1)
         {
            this._1178781136italic = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"italic",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get color() : uint
      {
         return this._94842723color;
      }
      
      override public function clone() : Object
      {
         var _loc1_:TextResource = new TextResource();
         var _loc2_:XML = <text/>;
         writeToXml(_loc2_);
         _loc1_.readFromXml(_loc2_);
         return _loc1_;
      }
      
      override public function readFromXml(param1:XML) : void
      {
         super.readFromXml(param1);
         if("message" in param1)
         {
            message = param1.message[0];
         }
         if("font" in param1)
         {
            font = param1.font[0];
         }
         if("size" in param1)
         {
            size = Number(param1.size[0]);
         }
         if("color" in param1)
         {
            color = Number(param1.color[0]);
         }
         if("bold" in param1)
         {
            bold = param1.bold[0].toString().toLowerCase() == "true";
         }
         if("italic" in param1)
         {
            italic = param1.italic[0].toString().toLowerCase() == "true";
         }
         if("underline" in param1)
         {
            underline = param1.underline[0].toString().toLowerCase() == "true";
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get italic() : Boolean
      {
         return this._1178781136italic;
      }
      
      override public function writeToXml(param1:XML) : void
      {
         super.writeToXml(param1);
         if(message)
         {
            param1.message = message;
         }
         if(font)
         {
            param1.font = font;
         }
         if(size)
         {
            param1.size = size;
         }
         if(color)
         {
            param1.color = color;
         }
         param1.bold = bold ? "true" : "false";
         param1.italic = italic ? "true" : "false";
         param1.underline = underline ? "true" : "false";
      }
   }
}

