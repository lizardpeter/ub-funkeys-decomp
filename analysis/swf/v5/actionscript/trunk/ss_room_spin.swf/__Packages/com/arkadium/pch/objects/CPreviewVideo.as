class com.arkadium.pch.objects.CPreviewVideo extends com.arkadium.pch.core.CBase
{
   var dispatchEvent;
   var stop;
   static var CONST_ON_ANIMATION_END = "onAnimationEnd";
   function CPreviewVideo()
   {
      super();
      this.stop();
   }
   function onAnimationComplete()
   {
      this.dispatchEvent({type:CONST_ON_ANIMATION_END});
   }
}
