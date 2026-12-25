stop();
var mes_str = this._parent.getMessageById("mg_henchman_no_money");
this.setMessage(!(mes_str == "" || mes_str == null) ? mes_str : "You do not have enough coins to play.");
