class XMLSender
{
   function XMLSender()
   {
      this.m_net_layer = null;
      this.m_src_id = 0;
      this.m_handle = "";
      this.m_board_id = "0";
   }
   function Initialize(net_layer, src_id, handle) /*: 5 3 2 4 */
   {
      this.m_net_layer = net_layer;
      this.m_src_id = src_id;
      this.m_handle = handle;
   }
   function SetBoardID(board_id)
   {
      this.m_board_id = String(board_id);
   }
   function SEND_Message(msg)
   {
      _global.echo("SEND_Message : " + msg + ", current time = " + getTimer(), 1);
      this.m_net_layer.SendToServer(msg, null, this.m_src_id, null, null, this.m_handle);
   }
   function SEND_JoinGame()
   {
      this.SEND_Message("<jn/>");
   }
   function SEND_JoinGameRTT(rtt)
   {
      this.SEND_Message("<jn v=\"" + rtt.toString() + "\"/>");
   }
   function SEND_Ping()
   {
      this.SEND_Message("<ping/>");
   }
   function SEND_RTT(rtt)
   {
      this.SEND_Message("<rtt b=\"" + this.m_board_id + "\" v=\"" + String(rtt) + "\"/>");
   }
   function SEND_Block()
   {
      this.SEND_Message("<bl b=\"" + this.m_board_id + "\"/>");
   }
   function SEND_Unblock()
   {
      this.SEND_Message("<ul b=\"" + this.m_board_id + "\"/>");
   }
   function SEND_Punch(x, dx) /*: 4 3 2 */
   {
      this.SEND_Message("<_pu b=\"" + this.m_board_id + "\" x=\"" + String(x) + "\" dx=\"" + String(dx) + "\"/>");
   }
   function SEND_Kick(x, dx) /*: 4 3 2 */
   {
      this.SEND_Message("<_ki b=\"" + this.m_board_id + "\" x=\"" + String(x) + "\" dx=\"" + String(dx) + "\"/>");
   }
   function SEND_HeadButt(x, dx) /*: 4 3 2 */
   {
      this.SEND_Message("<_hb b=\"" + this.m_board_id + "\" x=\"" + String(x) + "\" dx=\"" + String(dx) + "\"/>");
   }
   function SEND_ExtendedPunch(x, dx, extP) /*: 5 3 2 4 */
   {
      this.SEND_Message("<_ep b=\"" + this.m_board_id + "\" x=\"" + String(x) + "\" dx=\"" + String(dx) + "\"extP=\"" + String(extP) + "\"/>");
   }
   function SEND_JumpKick(x, dx) /*: 4 3 2 */
   {
      this.SEND_Message("<_jk b=\"" + this.m_board_id + "\" x=\"" + String(x) + "\" dx=\"" + String(dx) + "\"/>");
   }
   function SEND_Move(x, direction)
   {
      this.SEND_Message("<_mv b=\"" + this.m_board_id + "\" x=\"" + String(x) + "\" d=\"" + String(direction) + "\"/>");
   }
   function SEND_SoftReconciliation(x, y) /*: 4 3 2 */
   {
      this.SEND_Message("<_sr b=\"" + this.m_board_id + "\" x=\"" + String(x) + "\" y=\"" + String(y) + "\"/>");
   }
   function SEND_Stop(x)
   {
      this.SEND_Message("<_st b=\"" + this.m_board_id + "\" x=\"" + String(x) + "\"/>");
   }
   function SEND_Jump(x)
   {
      this.SEND_Message("<_jm b=\"" + this.m_board_id + "\" x=\"" + String(x) + "\"/>");
   }
   function SEND_SpecialAction(id, x, category_id, action_id) /*: 6 2 4 3 5 */
   {
      this.SEND_Message("<_sa b=\"" + this.m_board_id + "\" id=\"" + String(id) + "\" x=\"" + String(x) + "\" cid=\"" + String(category_id) + "\" aid=\"" + String(action_id) + "\"/>");
   }
   function SEND_Hit(id)
   {
      this.SEND_Message("<_ht b=\"" + this.m_board_id + "\" id=\"" + String(id) + "\"/>");
   }
   function SEND_HealthReduction(reduction)
   {
      this.SEND_Message("<_hr b=\"" + this.m_board_id + "\" v=\"" + String(reduction) + "\"/>");
   }
   function SEND_Score(nScore)
   {
      _global.echos("SEND_Score:: <_scr b=\"" + this.m_board_id + "\" v=\"" + String(nScore) + "\"/>");
      this.SEND_Message("<_scr b=\"" + this.m_board_id + "\" v=\"" + String(nScore) + "\"/>");
   }
}
