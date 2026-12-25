package com.boostworthy.events
{
   import flash.events.Event;
   
   public class AnimationEvent extends Event
   {
      
      public static const START:String = "animationStart";
      
      public static const CHANGE:String = "animationChange";
      
      public static const STOP:String = "animationStop";
      
      public static const FINISH:String = "animationFinish";
      
      protected var m_strProperty:String;
      
      protected var m_objTarget:Object;
      
      public function AnimationEvent(param1:String, param2:Object = null, param3:String = "")
      {
         super(param1);
         m_objTarget = param2;
         m_strProperty = param3;
      }
      
      public function get animTarget() : Object
      {
         return m_objTarget;
      }
      
      public function get animProperty() : String
      {
         return m_strProperty;
      }
   }
}

