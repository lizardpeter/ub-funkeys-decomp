giftdepth = _root.gift.getDepth();
sackdepth = _root.depth3.getDepth();
if(giftdepth < sackdepth)
{
   trace("SWAP DEPTHS FOR SACK:" + giftdepth + ", " + sackdepth);
   _root.gift.swapDepths(_root.depth3);
}
giftinner.gotoAndPlay(random(19) + 1);
stop();
