stop();
if(this._parent.enabled == "1")
{
   this.door_btn.enabled = true;
   this.gotoAndStop("enabled");
}
else
{
   this.door_btn.enabled = false;
   this.gotoAndStop("disabled");
}
