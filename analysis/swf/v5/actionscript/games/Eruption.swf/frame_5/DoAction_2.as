alphaFrame = 0;
onEnterFrame = function()
{
   switch(alphaFrame)
   {
      case 0:
         b0.volcan.gotoAndPlay(2);
         alphaFrame++;
         return;
      case 4:
         b3.volcan.gotoAndPlay(2);
         alphaFrame++;
         return;
      case 8:
         b4.volcan.gotoAndPlay(2);
         alphaFrame++;
         return;
      case 16:
         b6.volcan.gotoAndPlay(2);
         alphaFrame++;
         return;
      case 20:
         b7.volcan.gotoAndPlay(2);
         alphaFrame++;
         return;
      case 24:
         b5.volcan.gotoAndPlay(2);
         alphaFrame++;
         return;
      case 28:
         b2.volcan.gotoAndPlay(2);
         alphaFrame++;
         return;
      case 32:
         b1.volcan.gotoAndPlay(2);
         alphaFrame++;
         onEnterFrame = null;
         return;
      default:
         alphaFrame++;
         return;
   }
};
