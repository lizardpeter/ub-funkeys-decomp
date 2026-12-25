package com.boostworthy.animation.management.types.abstract
{
   import com.boostworthy.animation.rendering.IRenderable;
   
   public interface IAnimation extends IRenderable
   {
      
      function get method() : uint;
      
      function get target() : Object;
      
      function get property() : String;
   }
}

