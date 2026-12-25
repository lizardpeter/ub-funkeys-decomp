package com.mockingbirdgames.events
{
   import flash.events.Event;
   
   public class SceneEvent extends Event
   {
      
      public static const START:String = "sceneStart";
      
      public static const STOP:String = "sceneStop";
      
      public static const PAUSE:String = "scenePause";
      
      public static const RESUME:String = "sceneResume";
      
      public function SceneEvent(param1:String)
      {
         super(param1);
      }
      
      override public function toString() : String
      {
         return formatToString("SceneEvent","type");
      }
      
      override public function clone() : Event
      {
         return new SceneEvent(type);
      }
   }
}

