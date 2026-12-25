package com.mockingbirdgames.tags
{
   public class Tag
   {
      
      private var _propertyValues:Object = {};
      
      public function Tag()
      {
         super();
      }
      
      protected function get propertyValues() : Object
      {
         return _propertyValues;
      }
      
      public function setPropertyValue(param1:String, param2:String) : void
      {
         propertyValues[param1] = param2;
      }
      
      public function dispose() : void
      {
      }
   }
}

