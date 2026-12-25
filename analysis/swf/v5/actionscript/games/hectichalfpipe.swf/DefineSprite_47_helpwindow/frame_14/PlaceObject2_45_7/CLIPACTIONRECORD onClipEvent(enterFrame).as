onClipEvent(enterFrame){
   if(this.pressUp)
   {
      mcSlider._y = mcSlider._y - numStep >= minSliderY ? mcSlider._y - numStep : minSliderY;
   }
   else if(this.pressDown)
   {
      mcSlider._y = mcSlider._y + numStep <= maxSliderY ? mcSlider._y + numStep : maxSliderY;
   }
   if(oldPosition != mcSlider._y)
   {
      _parent.strRules.scroll = Math.ceil((mcSlider._y - minSliderY) / (scrollHeight / _parent.strRules.maxscroll));
      oldPosition = mcSlider._y;
   }
}
