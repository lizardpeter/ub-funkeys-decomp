if(this.pressUp)
{
   mcSlider._y = mcSlider._y - numStep < minSliderY ? minSliderY : mcSlider._y - numStep;
}
else if(this.pressDown)
{
   mcSlider._y = mcSlider._y + numStep > maxSliderY ? maxSliderY : mcSlider._y + numStep;
}
if(oldPosition != mcSlider._y)
{
   _parent.strRules.scroll = Math.ceil((mcSlider._y - minSliderY) / (scrollHeight / _parent.strRules.maxscroll));
   oldPosition = mcSlider._y;
}
