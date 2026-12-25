class CBallEmitter extends CComponent
{
   var _name;
   var _parent;
   var _x;
   var _y;
   var curBall;
   var mcMarking;
   function CBallEmitter()
   {
      super();
      this._parent.arrComponents.push(this);
      this._parent.arrComponentTypes.push("BallEmitter");
      this._parent.arrBallEmitters.push(this);
      this.mcMarking._visible = false;
   }
   function generateBall()
   {
      var i = 0;
      while(i < this._parent.arrBalls.length)
      {
         if(this._parent.arrBalls[i].x == this._x && this._parent.arrBalls[i].y == this._y)
         {
            return undefined;
         }
         i++;
      }
      with(this._parent)
      {
         ballCnt++;
         attachMovie("mcBall","mcBall" + ballCnt,_parent.getNextHighestDepth());
         var thisBall = eval("mcBall" + ballCnt);
         arrBalls.push(thisBall);
         thisBall.swapDepths(yObjDepth - 10 + arrBalls.length);
         thisBall.x = this._x;
         thisBall.y = this._y;
         thisBall.oldX = thisBall.x + 0.01;
         thisBall.oldY = thisBall.y + 0.01;
         thisBall._x = thisBall.x;
         thisBall._y = thisBall.y;
         thisBall.vX = 0;
         thisBall.vY = 0;
         thisBall.blnLockMovement = true;
         thisBall.blnLockGravity = true;
         thisBall._visible = false;
         this.curBall = thisBall;
         thisBall.blnAllowCollis = true;
         thisBall.location = "table";
         _parent.moveBall(thisBall);
      }
      this._parent[this._name + "Generate"](thisBall);
   }
}
