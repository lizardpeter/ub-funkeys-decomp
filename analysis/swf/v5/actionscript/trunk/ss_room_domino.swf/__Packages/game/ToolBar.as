class game.ToolBar extends MovieClip
{
   var m_pCurrentActionButton;
   var m_pCurrentBKGButton;
   var m_pCurrentSequenceButton;
   var stg_mcActionHL;
   var stg_mcBack0;
   var stg_mcBack1;
   var stg_mcBack2;
   var stg_mcBack3;
   var stg_mcDelete;
   var stg_mcHome;
   var stg_mcRotate;
   var stg_mcSeq0;
   var stg_mcSeq1;
   var stg_mcSeq2;
   var stg_mcSeq3;
   var stg_mcSeq4;
   var stg_mcSeq5;
   var stg_mcSwap;
   var stg_mcTileHL;
   function ToolBar()
   {
      super();
   }
   function onInitialize()
   {
      trace("PANEL " + this._parent.setHintMessage);
      this.stg_mcSeq0.onInitialize(1,0,true);
      this.stg_mcSeq1.onInitialize(1,1,false);
      this.stg_mcSeq2.onInitialize(1,2,false);
      this.stg_mcSeq3.onInitialize(1,3,false);
      this.stg_mcSeq4.onInitialize(1,4,false);
      this.stg_mcSeq5.onInitialize(1,5,false);
      this.m_pCurrentSequenceButton = this.stg_mcSeq0;
      this.changeSequenceType(0,this.stg_mcSeq0._x,this.stg_mcSeq0._y);
      this.stg_mcSwap.onInitialize(2,0,false);
      this.stg_mcRotate.onInitialize(2,1,true);
      this.stg_mcDelete.onInitialize(2,2,false);
      this.stg_mcHome.onInitialize(2,3,false);
      this.m_pCurrentActionButton = this.stg_mcRotate;
      this.changeActionType(1,this.stg_mcRotate._x,this.stg_mcRotate._y);
      this.stg_mcBack0.onInitialize(3,0,true);
      this.stg_mcBack1.onInitialize(3,1,false);
      this.stg_mcBack2.onInitialize(3,2,false);
      this.stg_mcBack3.onInitialize(3,3,false);
      this.m_pCurrentBKGButton = this.stg_mcBack0;
   }
   function changeSequenceType(nSequenceType, nXPos, nYPos)
   {
      this.stg_mcTileHL._x = nXPos;
      this.stg_mcTileHL._y = nYPos;
      game.SequenceManager.getInstance().setSequenceType(nSequenceType);
   }
   function changeActionType(nActionType, nXPos, nYPos)
   {
      this.stg_mcActionHL._x = nXPos;
      this.stg_mcActionHL._y = nYPos;
      game.SequenceManager.getInstance().setActionType(nActionType);
   }
   function modeButtonResponse(nMode, nModeType, pModeButton)
   {
      if(nMode == 1)
      {
         this.m_pCurrentSequenceButton.onReset();
         this.changeSequenceType(nModeType,pModeButton._x,pModeButton._y);
         this.m_pCurrentSequenceButton = pModeButton;
      }
      else if(nMode == 2)
      {
         this.m_pCurrentActionButton.onReset();
         this.changeActionType(nModeType,pModeButton._x,pModeButton._y);
         this.m_pCurrentActionButton = pModeButton;
      }
      else if(nMode == 3)
      {
         this.m_pCurrentBKGButton.onReset();
         this._parent.changeBackground(nModeType);
         this.m_pCurrentBKGButton = pModeButton;
      }
   }
   function modeButtonRollOut()
   {
      this._parent.setHintMessage("");
   }
   function modeButtonRollOver(nMode, nModeType)
   {
      if(nMode == 1)
      {
         switch(nModeType)
         {
            case 0:
               this._parent.setHintMessage("ss_domino_hint_up");
               break;
            case 1:
               this._parent.setHintMessage("ss_domino_hint_right");
               break;
            case 2:
               this._parent.setHintMessage("ss_domino_hint_left");
               break;
            case 3:
               this._parent.setHintMessage("ss_domino_hint_leftright");
               break;
            case 4:
               this._parent.setHintMessage("ss_domino_hint_inta");
               break;
            case 5:
               this._parent.setHintMessage("ss_domino_hint_intb");
         }
      }
      else if(nMode == 2)
      {
         switch(nModeType)
         {
            case 0:
               this._parent.setHintMessage("ss_domino_hint_swap");
               break;
            case 1:
               this._parent.setHintMessage("ss_domino_hint_rotate");
               break;
            case 2:
               this._parent.setHintMessage("ss_domino_hint_delete");
               break;
            case 3:
               this._parent.setHintMessage("ss_domino_hint_sp");
         }
      }
      else if(nMode == 3)
      {
         switch(nModeType)
         {
            case 0:
               this._parent.setHintMessage("");
               break;
            case 1:
               this._parent.setHintMessage("");
               break;
            case 2:
               this._parent.setHintMessage("");
               break;
            case 3:
               this._parent.setHintMessage("");
            default:
               return;
         }
      }
   }
}
