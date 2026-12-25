class game.Peg extends MovieClip
{
   var _cDM;
   var nRadius;
   var nX;
   var nY;
   var sAnimation;
   var sType;
   var bLvlEndCount = false;
   var bHited = false;
   function Peg()
   {
      super();
      this._cDM = game.DataManager.getInstance();
      this._x *= 1.7;
      this._y *= 1.3;
      this.nX = this._x;
      this.nY = this._y;
   }
   function hited()
   {
      this.bHited = true;
      this.gotoAndStop(this.sAnimation);
   }
   function init()
   {
      if(this._cDM._oPegTypes[this.sType] == undefined)
      {
         this._cDM._oPegTypes[this.sType] = 0;
      }
      this._cDM._oPegTypes[this.sType]++;
   }
   function removeThis()
   {
      this.removeMovieClip();
   }
   function playHitSound()
   {
      if(this.sType == "bluePeg")
      {
         game.MainRadica.getInstance()._cSoundManager._sndPegHitStart();
      }
      else if(this.sType == "greenPeg")
      {
         game.MainRadica.getInstance()._cSoundManager._sndPegHitSpecialStart();
      }
   }
   function playExplodeSound()
   {
      if(this.sType == "bluePeg")
      {
         game.MainRadica.getInstance()._cSoundManager._sndPegExplode00Start();
      }
      else if(this.sType == "greenPeg")
      {
         game.MainRadica.getInstance()._cSoundManager._sndPegExplodeSpecialStart();
      }
   }
   function setPegSize(nSize)
   {
      this._width = nSize * 2;
      this._height = nSize * 2;
      this.nRadius = Math.ceil(nSize / 3);
   }
}
