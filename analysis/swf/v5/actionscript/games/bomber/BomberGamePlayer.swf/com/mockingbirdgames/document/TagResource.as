package com.mockingbirdgames.document
{
   import mx.collections.ArrayCollection;
   import mx.events.PropertyChangeEvent;
   
   public class TagResource extends Resource
   {
      
      private var _1111948120sourceCode:XML = <sourceCode/>;
      
      private var _properties:ArrayCollection = new ArrayCollection();
      
      public function TagResource()
      {
         super();
      }
      
      [Bindable(event="propertyChange")]
      public function get sourceCode() : XML
      {
         return this._1111948120sourceCode;
      }
      
      public function set sourceCode(param1:XML) : void
      {
         var _loc2_:Object = this._1111948120sourceCode;
         if(_loc2_ !== param1)
         {
            this._1111948120sourceCode = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sourceCode",_loc2_,param1));
         }
      }
      
      public function get properties() : ArrayCollection
      {
         return _properties;
      }
      
      override public function writeToXml(param1:XML) : void
      {
         var _loc2_:TweakableProperty = null;
         var _loc3_:XML = null;
         super.writeToXml(param1);
         for each(_loc2_ in properties)
         {
            _loc3_ = <property/>;
            _loc2_.writeToXml(_loc3_);
            param1.appendChild(_loc3_);
         }
         if(sourceCode)
         {
            param1.sourceCode = sourceCode.copy();
         }
      }
      
      override public function readFromXml(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:TweakableProperty = null;
         super.readFromXml(param1);
         for each(_loc2_ in param1.property)
         {
            _loc3_ = new TweakableProperty();
            _loc3_.readFromXml(_loc2_);
            properties.addItem(_loc3_);
         }
         if("sourceCode" in param1)
         {
            sourceCode = XML(param1.sourceCode[0]).copy();
         }
      }
      
      override public function clone() : Object
      {
         var _loc1_:TagResource = new TagResource();
         var _loc2_:XML = <tag/>;
         writeToXml(_loc2_);
         _loc1_.readFromXml(_loc2_);
         return _loc1_;
      }
   }
}

