package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.easing.Transitions;
   import com.boostworthy.animation.management.types.abstract.Animation;
   import flash.display.DisplayObject;
   import flash.filters.BitmapFilter;
   import flash.utils.getTimer;
   
   public class FilterAnimation extends Animation
   {
      
      protected var m_nTargetValue:Number;
      
      protected var m_nChangeValue:Number;
      
      protected var m_nStartValue:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nStartTime:Number;
      
      protected var m_objFilter:Class;
      
      protected var m_fncTransition:Function;
      
      public function FilterAnimation(param1:DisplayObject, param2:Class, param3:String, param4:Number, param5:Number, param6:String, param7:uint)
      {
         super(param1,param3,param7);
         m_nTargetValue = param4;
         m_nDuration = param5;
         m_objFilter = param2;
         var _loc8_:int = int(m_objTarget.filters.length);
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_)
         {
            if(m_objTarget.filters[_loc9_] is m_objFilter)
            {
               m_nStartValue = m_objTarget.filters[_loc9_][m_strProperty];
            }
            _loc9_++;
         }
         if(isNaN(m_nStartValue))
         {
            throw new Error("ERROR -> FilterAnimation :: Constructor :: An invalid filter and/or filter property was specified.");
         }
         m_fncTransition = Transitions[param6];
         m_nChangeValue = m_nTargetValue - m_nStartValue;
         m_nStartTime = getTimer();
      }
      
      protected function updateTargetFliter(param1:Number) : void
      {
         var _loc2_:Array = getFilters();
         var _loc3_:BitmapFilter = getTargetFilter();
         _loc3_[m_strProperty] = param1;
         _loc2_.push(_loc3_);
         m_objTarget.filters = _loc2_;
      }
      
      protected function getFilters() : Array
      {
         var _loc1_:Array = new Array();
         var _loc2_:int = int(m_objTarget.filters.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(!(m_objTarget.filters[_loc3_] is m_objFilter))
            {
               _loc1_.push(m_objTarget.filters[_loc3_]);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      override public function render() : Boolean
      {
         var _loc1_:Number = getTimer() - m_nStartTime;
         if(_loc1_ < m_nDuration)
         {
            updateTargetFliter(m_fncTransition(_loc1_,m_nStartValue,m_nChangeValue,m_nDuration));
            return true;
         }
         updateTargetFliter(m_nTargetValue);
         return false;
      }
      
      protected function getTargetFilter() : BitmapFilter
      {
         var _loc1_:int = int(m_objTarget.filters.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            if(m_objTarget.filters[_loc2_] is m_objFilter)
            {
               return m_objTarget.filters[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
   }
}

