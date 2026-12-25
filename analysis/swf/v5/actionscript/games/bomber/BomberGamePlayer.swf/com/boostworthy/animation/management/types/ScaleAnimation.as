package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.easing.Transitions;
   import com.boostworthy.animation.management.types.abstract.Animation;
   import flash.display.DisplayObject;
   import flash.utils.getTimer;
   
   public class ScaleAnimation extends Animation
   {
      
      public static const PROPERTY:String = "scaleX, scaleY";
      
      protected var m_nStartTime:Number;
      
      protected var m_fncTransition:Function;
      
      protected var m_nStartValueX:Number;
      
      protected var m_nStartValueY:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nChangeValueX:Number;
      
      protected var m_nTargetValueX:Number;
      
      protected var m_nTargetValueY:Number;
      
      protected var m_nChangeValueY:Number;
      
      public function ScaleAnimation(param1:DisplayObject, param2:Number, param3:Number, param4:Number, param5:String, param6:uint)
      {
         super(param1,PROPERTY,param6);
         m_nTargetValueX = param2;
         m_nTargetValueY = param3;
         m_nDuration = param4;
         m_fncTransition = Transitions[param5];
         m_nStartValueX = m_objTarget.scaleX;
         m_nStartValueY = m_objTarget.scaleY;
         m_nChangeValueX = m_nTargetValueX - m_nStartValueX;
         m_nChangeValueY = m_nTargetValueY - m_nStartValueY;
         m_nStartTime = getTimer();
      }
      
      override public function render() : Boolean
      {
         var _loc1_:Number = getTimer() - m_nStartTime;
         if(_loc1_ < m_nDuration)
         {
            m_objTarget.scaleX = m_fncTransition(_loc1_,m_nStartValueX,m_nChangeValueX,m_nDuration);
            m_objTarget.scaleY = m_fncTransition(_loc1_,m_nStartValueY,m_nChangeValueY,m_nDuration);
            return true;
         }
         m_objTarget.scaleX = m_nTargetValueX;
         m_objTarget.scaleY = m_nTargetValueY;
         return false;
      }
   }
}

