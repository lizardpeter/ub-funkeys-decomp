class com.arkadium.pch.objects.CPreviewVideo extends com.arkadium.pch.core.CBase
{
   static var CONST_ON_ANIMATION_END = "onAnimationEnd";
   function CPreviewVideo()
   {
      super();
      this.stop();
   }
   function onAnimationComplete() /*: 3 */
   {
      this.dispatchEvent({type: com.arkadium.pch.objects.CPreviewVideo.CONST_ON_ANIMATION_END});
   }
}
