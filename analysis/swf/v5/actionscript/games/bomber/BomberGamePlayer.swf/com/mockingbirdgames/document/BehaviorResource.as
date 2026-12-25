package com.mockingbirdgames.document
{
   public class BehaviorResource extends TagResource
   {
      
      public function BehaviorResource()
      {
         super();
      }
      
      override public function clone() : Object
      {
         var _loc1_:BehaviorResource = new BehaviorResource();
         var _loc2_:XML = <behavior/>;
         writeToXml(_loc2_);
         _loc1_.readFromXml(_loc2_);
         return _loc1_;
      }
   }
}

