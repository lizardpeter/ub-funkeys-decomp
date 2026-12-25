function rollOverObject()
{
   this._btn.addHint(this.zone_mc.message_cl.getMsgById("dis_chemistry_set_over"));
}
function clickOnObject()
{
   if(arrTubes.length < 2)
   {
      for(var i = 1; i < 6; i++)
      {
         arrTubes[i] = eval("tube" + i);
      }
   }
   var n = this.zone_mc.grid_mc.getNodeAt({x: 149, y: 100});
   if(n.x == this.bitty_mc.node.x && n.y == this.bitty_mc.node.y)
   {
      this.startDistraction();
   }
   else if(this.zone_mc.grid_mc.isNodeFree(n))
   {
      this.bitty_mc.walkToNode(n);
      this.bitty_mc.addEvent({node: n, owner: this, method: "startDistraction", arg: null});
   }
}
function startDistraction() /*: 4 */
{
   this.user_cls.addDistractionStats("chemistry");
   zone_mc.root.toolBar_mc.showMessage(zone_mc.message_cl.getMsgById("dis_chemistry_set_click"));
   this.bitty_mc.addAction({name: "rotateTo", arg: "right_up"});
   if(!nNum || mcOldTube._currentframe == 1)
   {
      this.bubble_sfx.playSound(1);
      nNum = 1 + random(arrTubes.length - 1);
      arrTubes[nNum].gotoAndPlay(2);
      mcOldTube = arrTubes[nNum];
      arrTubes.splice(nNum, 1);
   }
}
function stopDistraction() /*: 4 */
{
   this.bitty_mc.addAction({name: "rotateTo", arg: "stop"});
}
function playIt()
{
   mcArrow.play();
}
function stopIt()
{
   mcArrow.gotoAndStop(1);
}
this.zone_mc = this._parent._parent;
this.bitty_mc = this.zone_mc.bitty_mc;
this.user_cls = this.zone_mc.user_cls;
var arrTubes = new Array();
var nNum;
var mcOldTube;
this.bubble_sfx = this.attachMovie("soundfx_mc", "bubble_sfx", this.getNextHighestDepth());
this.bubble_sfx.init("bubble");
this.zone_mc.addSFXSound(this.bubble_sfx);
stopIt();
