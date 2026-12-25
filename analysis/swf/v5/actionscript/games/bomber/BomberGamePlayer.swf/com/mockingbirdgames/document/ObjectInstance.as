package com.mockingbirdgames.document
{
   import mx.events.PropertyChangeEvent;
   
   public class ObjectInstance extends Instance
   {
      
      private var _908189617scaleY:Number = 1;
      
      private var _95472323depth:Number = 0;
      
      private var _120x:Number = 0;
      
      private var _40300674rotation:Number = 0;
      
      private var _533884535playerFocus:Boolean = false;
      
      private var _121y:Number = 0;
      
      private var _41955764layerId:String;
      
      private var _908189618scaleX:Number = 1;
      
      public function ObjectInstance()
      {
         super();
      }
      
      public function set y(param1:Number) : void
      {
         var _loc2_:Object = this._121y;
         if(_loc2_ !== param1)
         {
            this._121y = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"y",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get depth() : Number
      {
         return this._95472323depth;
      }
      
      public function set rotation(param1:Number) : void
      {
         var _loc2_:Object = this._40300674rotation;
         if(_loc2_ !== param1)
         {
            this._40300674rotation = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rotation",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get layerId() : String
      {
         return this._41955764layerId;
      }
      
      public function set depth(param1:Number) : void
      {
         var _loc2_:Object = this._95472323depth;
         if(_loc2_ !== param1)
         {
            this._95472323depth = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"depth",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get scaleX() : Number
      {
         return this._908189618scaleX;
      }
      
      [Bindable(event="propertyChange")]
      public function get scaleY() : Number
      {
         return this._908189617scaleY;
      }
      
      override public function readFromXml(param1:XML) : void
      {
         super.readFromXml(param1);
         if("playerFocus" in param1)
         {
            playerFocus = param1.playerFocus[0].toString().toLowerCase() == "true";
         }
         if("x" in param1)
         {
            x = Number(param1.x[0]);
         }
         if("y" in param1)
         {
            y = Number(param1.y[0]);
         }
         if("rotation" in param1)
         {
            rotation = Number(param1.rotation[0]);
         }
         if("scaleX" in param1)
         {
            scaleX = Number(param1.scaleX[0]);
         }
         if("scaleY" in param1)
         {
            scaleY = Number(param1.scaleY[0]);
         }
         if("layerId" in param1)
         {
            layerId = param1.layerId[0];
         }
         if("depth" in param1)
         {
            depth = Number(param1.depth[0]);
         }
      }
      
      public function set layerId(param1:String) : void
      {
         var _loc2_:Object = this._41955764layerId;
         if(_loc2_ !== param1)
         {
            this._41955764layerId = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"layerId",_loc2_,param1));
         }
      }
      
      public function set scaleX(param1:Number) : void
      {
         var _loc2_:Object = this._908189618scaleX;
         if(_loc2_ !== param1)
         {
            this._908189618scaleX = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scaleX",_loc2_,param1));
         }
      }
      
      public function set scaleY(param1:Number) : void
      {
         var _loc2_:Object = this._908189617scaleY;
         if(_loc2_ !== param1)
         {
            this._908189617scaleY = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scaleY",_loc2_,param1));
         }
      }
      
      public function set playerFocus(param1:Boolean) : void
      {
         var _loc2_:Object = this._533884535playerFocus;
         if(_loc2_ !== param1)
         {
            this._533884535playerFocus = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playerFocus",_loc2_,param1));
         }
      }
      
      public function set x(param1:Number) : void
      {
         var _loc2_:Object = this._120x;
         if(_loc2_ !== param1)
         {
            this._120x = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"x",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get playerFocus() : Boolean
      {
         return this._533884535playerFocus;
      }
      
      [Bindable(event="propertyChange")]
      public function get x() : Number
      {
         return this._120x;
      }
      
      [Bindable(event="propertyChange")]
      public function get y() : Number
      {
         return this._121y;
      }
      
      override public function writeToXml(param1:XML) : void
      {
         super.writeToXml(param1);
         param1.playerFocus = playerFocus ? "true" : "false";
         if(x)
         {
            param1.x = x;
         }
         if(y)
         {
            param1.y = y;
         }
         if(rotation)
         {
            param1.rotation = rotation;
         }
         if(scaleX)
         {
            param1.scaleX = scaleX;
         }
         if(scaleY)
         {
            param1.scaleY = scaleY;
         }
         if(layerId)
         {
            param1.layerId = layerId;
         }
         if(depth)
         {
            param1.depth = depth;
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rotation() : Number
      {
         return this._40300674rotation;
      }
   }
}

