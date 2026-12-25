giftdepth = _root.gift.getDepth();
sackdepth = _root.depthhigh.getDepth();
if(giftdepth < sackdepth)
{
   trace("SWAP DEPTHS FOR SACK:" + giftdepth + ", " + sackdepth);
   _root.gift.swapDepths(_root.depthhigh);
}
