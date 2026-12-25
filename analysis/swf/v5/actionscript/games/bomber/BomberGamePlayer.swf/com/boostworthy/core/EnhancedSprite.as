package com.boostworthy.core
{
   import com.boostworthy.geom.ColorMatrix;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.ColorMatrixFilter;
   
   public class EnhancedSprite extends Sprite implements IColorable, IDisposable
   {
      
      protected var m_objColorMatrix:ColorMatrix;
      
      public function EnhancedSprite()
      {
         super();
         init();
      }
      
      protected function init() : void
      {
         m_objColorMatrix = new ColorMatrix();
         m_objColorMatrix.addEventListener(Event.CHANGE,onColorMatrixChange);
      }
      
      protected function onColorMatrixChange(param1:Event) : void
      {
         applyColorMatrix();
      }
      
      public function dispose() : void
      {
         m_objColorMatrix.removeEventListener(Event.CHANGE,onColorMatrixChange);
         m_objColorMatrix = null;
         filters = new Array();
      }
      
      public function get colorMatrix() : ColorMatrix
      {
         return m_objColorMatrix;
      }
      
      protected function applyColorMatrix() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = new Array();
         var _loc2_:int = int(filters.length);
         if(_loc2_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               if(!(filters[_loc3_] is ColorMatrixFilter))
               {
                  _loc1_.push(filters[_loc3_]);
               }
               _loc3_++;
            }
         }
         _loc1_.push(new ColorMatrixFilter(m_objColorMatrix.valueOf()));
         filters = _loc1_;
      }
   }
}

