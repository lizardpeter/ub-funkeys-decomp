function Background()
{
   layer1Depth = _parent._parent._parent.layer1Depth;
   layer2Depth = _parent._parent._parent.layer2Depth;
   layer3Depth = _parent._parent._parent.layer3Depth;
   layer4Depth = _parent._parent._parent.layer4Depth;
   layer1StartingHight = layer1_stg._y;
   layer2StartingHight = layer2_stg._y;
   layer3StartingHight = layer3_stg._y;
   layer4StartingHight = layer4_stg._y;
}
function setDisplay(num)
{
   var _loc2_ = _parent._parent._parent.startBackgroundMove - num;
   layer1_stg._y = layer1StartingHight + _loc2_ / layer1Depth;
   layer2_stg._y = layer2StartingHight + _loc2_ / layer2Depth;
   layer3_stg._y = layer3StartingHight + _loc2_ / layer3Depth;
   layer4_stg._y = layer4StartingHight + _loc2_ / layer4Depth;
   displaySetBln = false;
}
function resetDisplay()
{
   if(!displaySetBln)
   {
      displaySetBln = true;
      layer1_stg._y = layer1StartingHight;
      layer2_stg._y = layer2StartingHight;
      layer3_stg._y = layer3StartingHight;
      layer4_stg._y = layer4StartingHight;
   }
}
var layer1_stg;
var layer2_stg;
var layer3_stg;
var layer4_stg;
var layer1Depth;
var layer2Depth;
var layer3Depth;
var layer4Depth;
var layer1StartingHight;
var layer2StartingHight;
var layer3StartingHight;
var layer4StartingHight;
var displaySetBln;
onEnterFrame = function()
{
   if(this.getBytesLoaded() == this.getBytesTotal())
   {
      Background();
      delete onEnterFrame;
   }
};
stop();
