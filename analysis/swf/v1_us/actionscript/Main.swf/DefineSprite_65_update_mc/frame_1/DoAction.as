function updateLoader(__percent)
{
   if(!this.loading._visible)
   {
      this.loading._visible = true;
   }
   this.loading.line._xscale = __percent;
   this.loading.percent_txt.text = __percent.toString() + "%";
}
function hideLoader()
{
   this.loading._visible = false;
}
this.back_btn.useHandCursor = false;
updateLoader(0);
hideLoader();
