package com.boostworthy.animation.management.types.abstract
{
   public class Animation implements IAnimation
   {
      
      protected var m_objTarget:Object;
      
      protected var m_uRenderMethod:uint;
      
      protected var m_strProperty:String;
      
      public function Animation(param1:Object, param2:String, param3:uint)
      {
         super();
         m_objTarget = param1;
         m_strProperty = param2;
         m_uRenderMethod = param3;
      }
      
      public function get method() : uint
      {
         return m_uRenderMethod;
      }
      
      public function get property() : String
      {
         return m_strProperty;
      }
      
      public function get target() : Object
      {
         return m_objTarget;
      }
      
      public function render() : Boolean
      {
         return false;
      }
   }
}

