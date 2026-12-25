package com.mockingbirdgames.document
{
   import mx.utils.ObjectProxy;
   
   public class TagInstance extends Instance
   {
      
      private var _propertyValues:ObjectProxy = new ObjectProxy();
      
      public function TagInstance(param1:TagResource = null)
      {
         var _loc2_:TweakableProperty = null;
         super();
         if(param1)
         {
            resourceId = param1.id;
            for each(_loc2_ in param1.properties)
            {
               propertyValues[_loc2_.name] = _loc2_.defaultValue;
            }
         }
      }
      
      override public function writeToXml(param1:XML) : void
      {
         var _loc2_:String = null;
         var _loc3_:XML = null;
         super.writeToXml(param1);
         for(_loc2_ in propertyValues)
         {
            _loc3_ = <property name={_loc2_} value={propertyValues[_loc2_]}/>;
            param1.appendChild(_loc3_);
         }
      }
      
      override public function readFromXml(param1:XML) : void
      {
         var _loc2_:XML = null;
         super.readFromXml(param1);
         for each(_loc2_ in param1.property)
         {
            if("@name" in _loc2_ && "@value" in _loc2_)
            {
               propertyValues[_loc2_.@name[0]] = String(_loc2_.@value[0]);
            }
         }
      }
      
      public function get propertyValues() : ObjectProxy
      {
         return _propertyValues;
      }
   }
}

