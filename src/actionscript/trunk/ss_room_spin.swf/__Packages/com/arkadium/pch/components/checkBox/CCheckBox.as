class com.arkadium.pch.components.checkBox.CCheckBox extends com.arkadium.pch.core.CBase
{
   static var CONST_ON_CHECKED = "onBoxChecked";
   function CCheckBox()
   {
      super();
      this.checked = false;
      this.onRelease = mx.utils.Delegate.create(this, this.onMeRelease);
   }
   function setChecked(value)
   {
      this.checked = value;
      this.changeVisuzalization();
   }
   function onMeRelease() /*: 3 */
   {
      this.checked = !this.checked;
      this.changeVisuzalization();
      this.dispatchEvent({type: com.arkadium.pch.components.checkBox.CCheckBox.CONST_ON_CHECKED});
   }
   function changeVisuzalization()
   {
      if(this.checked)
      {
         this.gotoAndStop(2);
      }
      else
      {
         this.gotoAndStop(1);
      }
   }
   function isChecked()
   {
      return this.checked;
   }
}
