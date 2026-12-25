package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.easing.Transitions;
   import com.boostworthy.animation.management.types.abstract.Animation;
   import flash.display.DisplayObject;
   import flash.filters.BlurFilter;
   import flash.utils.getTimer;
   
   public class BlurAnimation extends Animation
   {
      
      public static const PROPERTY:String = "filters.BlurFilter.blurX, filters.BlurFilter.blurY";
      
      protected static const DEFAULT_BLUR_X:Number = 0;
      
      protected static const DEFAULT_BLUR_Y:Number = 0;
      
      protected static const DEFAULT_QUALITY:Number = 3;
      
      protected var m_nStartTime:Number;
      
      protected var m_aFilters:Array;
      
      protected var m_fncTransition:Function;
      
      protected var m_objBlur:BlurFilter;
      
      protected var m_nStartValueX:Number;
      
      protected var m_nStartValueY:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nChangeValueX:Number;
      
      protected var m_nTargetValueX:Number;
      
      protected var m_nTargetValueY:Number;
      
      protected var m_nChangeValueY:Number;
      
      public function BlurAnimation(param1:DisplayObject, param2:Number, param3:Number, param4:Number, param5:Number, param6:String, param7:uint)
      {
         var _loc8_:Number = NaN;
         super(param1,PROPERTY,param7);
         m_nTargetValueX = param2;
         m_nTargetValueY = param3;
         m_nDuration = param5;
         m_aFilters = new Array();
         if(m_objTarget.filters.length)
         {
            _loc8_ = 0;
            while(_loc8_ < m_objTarget.filters.length)
            {
               if(m_objTarget.filters[_loc8_] is BlurFilter)
               {
                  m_objBlur = m_objTarget.filters[_loc8_].clone();
               }
               else
               {
                  m_aFilters.push(m_objTarget.filters[_loc8_]);
               }
               _loc8_++;
            }
         }
         else
         {
            m_objBlur = new BlurFilter(DEFAULT_BLUR_X,DEFAULT_BLUR_Y,param4);
         }
         m_fncTransition = Transitions[param6];
         m_nStartValueX = m_objBlur.blurX;
         m_nStartValueY = m_objBlur.blurY;
         m_nChangeValueX = m_nTargetValueX - m_nStartValueX;
         m_nChangeValueY = m_nTargetValueY - m_nStartValueY;
         m_nStartTime = getTimer();
      }
      
      override public function render() : Boolean
      {
         var _loc2_:Array = null;
         var _loc1_:Number = getTimer() - m_nStartTime;
         if(_loc1_ < m_nDuration)
         {
            _loc2_ = m_aFilters.concat();
            m_objBlur.blurX = m_fncTransition(_loc1_,m_nStartValueX,m_nChangeValueX,m_nDuration);
            m_objBlur.blurY = m_fncTransition(_loc1_,m_nStartValueY,m_nChangeValueY,m_nDuration);
            _loc2_.push(m_objBlur);
            m_objTarget.filters = _loc2_;
            return true;
         }
         m_objBlur.blurX = m_nTargetValueX;
         m_objBlur.blurY = m_nTargetValueY;
         m_aFilters.push(m_objBlur);
         m_objTarget.filters = m_aFilters;
         return false;
      }
   }
}

