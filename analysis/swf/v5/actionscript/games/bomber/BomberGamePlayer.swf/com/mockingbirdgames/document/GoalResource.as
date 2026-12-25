package com.mockingbirdgames.document
{
   public class GoalResource extends TagResource
   {
      
      public function GoalResource()
      {
         super();
      }
      
      override public function clone() : Object
      {
         var _loc1_:GoalResource = new GoalResource();
         var _loc2_:XML = <goal/>;
         writeToXml(_loc2_);
         _loc1_.readFromXml(_loc2_);
         return _loc1_;
      }
   }
}

