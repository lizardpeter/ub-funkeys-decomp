class gs.plugins.VolumePlugin extends gs.plugins.TweenPlugin
{
   static var VERSION = 1.01;
   static var API = 1;
   function VolumePlugin()
   {
      super();
      this.propName = "volume";
      this.overwriteProps = ["volume"];
   }
   function onInitTween($target, $value, $tween)
   {
      if(isNaN($value) || typeof $target != "movieclip" && !($target instanceof Sound))
      {
         return false;
      }
      this._sound = typeof $target == "movieclip" ? new Sound($target) : <Sound>($target);
      this.volume = this._sound.getVolume();
      this.addTween(this, "volume", this.volume, $value, "volume");
      return true;
   }
   function set changeFactor($n)
   {
      this.updateTweens($n);
      this._sound.setVolume(this.volume);
   }
}
