var mes_fmt = this.mes_txt.getTextFormat();
this.mes_fmt.font = "DefFont";
this.mes_txt.setTextFormat(this.mes_fmt);
this.mes_txt.setNewTextFormat(this.mes_fmt);
this.mes_txt.embedFonts = true;
this.mes_txt.text = this._parent.mes_str.toUpperCase();
var _fmt = this.mes_txt.getTextFormat();
for(var i = _fmt.size; i >= 8; i--)
{
   if(this.mes_txt.textHeight > this.mes_txt._height - 4)
   {
      _fmt.size--;
      this.mes_txt.setTextFormat(_fmt);
   }
   else
   {
      break;
   }
}
var y = this.mes_txt._y;
var h = this.mes_txt._height;
var th = this.mes_txt.textHeight;
this.mes_txt._y = y + (h - th) / 2;
