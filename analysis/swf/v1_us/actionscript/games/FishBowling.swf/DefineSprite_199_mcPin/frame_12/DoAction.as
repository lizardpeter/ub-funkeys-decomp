if(Number(this._name) >= 1 && Number(this._name) <= 4)
{
   this.onEnterFrame = function()
   {
      this._y += 2;
   };
   this.layer--;
}
