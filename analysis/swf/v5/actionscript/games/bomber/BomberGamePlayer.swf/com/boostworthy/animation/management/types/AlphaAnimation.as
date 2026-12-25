package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.easing.Transitions;
   import com.boostworthy.animation.management.types.abstract.Animation;
   import flash.display.DisplayObject;
   import flash.utils.getTimer;
   
   public class AlphaAnimation extends Animation
   {
      
      public static const PROPERTY:String = "alpha";
      
      protected var m_nTargetValue:Number;
      
      protected var m_nChangeValue:Number;
      
      protected var m_nStartValue:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nStartTime:Number;
      
      protected var m_fncTransition:Function;
      
      public function AlphaAnimation(param1:DisplayObject, param2:Number, param3:Number, param4:String, param5:uint)
      {
         super(param1,PROPERTY,param5);
         m_nTargetValue = param2;
         m_nDuration = param3;
         m_fncTransition = Transitions[param4];
         m_nStartValue = m_objTarget.alpha;
         m_nChangeValue = m_nTargetValue - m_nStartValue;
         m_objTarget.visible = true;
         m_nStartTime = getTimer();
      }
      
      override public function render() : Boolean
      {
         var _loc1_:Number = getTimer() - m_nStartTime;
         if(_loc1_ < m_nDuration)
         {
            m_objTarget.alpha = m_fncTransition(_loc1_,m_nStartValue,m_nChangeValue,m_nDuration);
            return true;
         }
         m_objTarget.alpha = m_nTargetValue;
         if(!m_nTargetValue)
         {
            m_objTarget.visible = false;
         }
         return false;
      }
   }
}

