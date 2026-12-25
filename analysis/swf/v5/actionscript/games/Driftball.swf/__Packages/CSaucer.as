class CSaucer extends CComponent
{
   var _name;
   var _parent;
   var _x;
   var _y;
   var mcCheckArea;
   var mcLaunchVector;
   var blnSaveDirection = false;
   var blnUseLaunchVector = true;
   var launchSpeed = 7;
   var releaseWeaken = 0.6;
   var blnTimeoutRelease = false;
   var timeOut = 8500;
   var maxSpeed = 7;
   var blnAllowKnockOut = false;
   var prevVX = null;
   var prevVY = null;
   var lockedObj = null;
   var blnCheck = true;
   var blnHitCheck = true;
   var refreshTimeout = 800;
   var blnAllow = true;
   function CSaucer()
   {
      super();
      this._parent.arrComponents.push(this);
      this._parent.arrComponentTypes.push("Saucer");
      this._parent.arrSaucers.push(this);
      this.mcLaunchVector._visible = false;
      this.mcCheckArea._visible = false;
   }
   function activate(obj)
   {
      this._parent.addScore(this,this.activateScore * this.scoreMultiplier);
      if(!this.blnAllow)
      {
         return undefined;
      }
      if(Math.sqrt(obj.vX * obj.vX + obj.vY * obj.vY) > this.maxSpeed)
      {
         return undefined;
      }
      this.blnAllow = false;
      this.prevVX = obj.vX;
      this.prevVY = obj.vY;
      obj.vX = 0;
      obj.vY = 0;
      obj.x = this._x;
      obj.y = this._y;
      this.lockedObj = obj;
      if(this.blnTimeoutRelease)
      {
         _global.setTimeout(this,"release",this.timeOut);
      }
      obj.blnLockMovement = true;
      obj.blnLockGravity = true;
      obj.blnAllowCollis = this.blnAllowKnockOut;
      this._parent[this._name + "Hit"](obj);
   }
   function release()
   {
      if(this.lockedObj == null)
      {
         return undefined;
      }
      if(this.blnSaveDirection)
      {
         this.lockedObj.vX = (- this.prevVX) * this.releaseWeaken;
         this.lockedObj.vY = (- this.prevVY) * this.releaseWeaken;
      }
      else if(this.blnUseLaunchVector)
      {
         this.lockedObj.vX = Math.sin(this.mcLaunchVector._rotation / 180 * 3.141592653589793) * this.launchSpeed;
         this.lockedObj.vY = (- Math.cos(this.mcLaunchVector._rotation / 180 * 3.141592653589793)) * this.launchSpeed;
      }
      this._parent[this._name + "Release"](this.lockedObj);
      this.lockedObj.blnLockMovement = false;
      this.lockedObj.blnLockGravity = false;
      this.lockedObj.blnAllowCollis = true;
      this._parent[this._name + "Release"](this.lockedObj);
      this.lockedObj = null;
      _global.setTimeout(this,"refresh",this.refreshTimeout);
   }
   function refresh()
   {
      this.blnAllow = true;
   }
}
