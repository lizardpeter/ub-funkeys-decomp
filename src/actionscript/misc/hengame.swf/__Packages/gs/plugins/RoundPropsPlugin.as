class gs.plugins.RoundPropsPlugin extends gs.plugins.TweenPlugin
{
   static var VERSION = 1;
   static var API = 1;
   function RoundPropsPlugin()
   {
      super();
      this.propName = "roundProps";
      this.overwriteProps = [];
      this.round = true;
   }
   function add($object, $propName, $start, $change) /*: 6 5 2 3 4 */
   {
      this.addTween($object, $propName, $start, $start + $change, $propName);
      this.overwriteProps[this.overwriteProps.length] = $propName;
   }
}
