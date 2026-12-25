class game.SequenceCamera extends MovieClip
{
   var stg_btDown;
   var stg_btLeft;
   var stg_btRight;
   var stg_btUp;
   var stg_mcMagnifier;
   function SequenceCamera()
   {
      super();
      this.stg_btUp.onPress = function()
      {
         this._parent.moveVertical(true);
      };
      this.stg_btDown.onPress = function()
      {
         this._parent.moveVertical(false);
      };
      this.stg_btLeft.onPress = function()
      {
         this._parent.moveHorizontal(true);
      };
      this.stg_btRight.onPress = function()
      {
         this._parent.moveHorizontal(false);
      };
   }
   function moveHorizontal(bLeft)
   {
      this.stg_mcMagnifier.stg_mcSequenceGrid.moveHorizontal(bLeft);
   }
   function moveVertical(bUp)
   {
      this.stg_mcMagnifier.stg_mcSequenceGrid.moveVertical(bUp);
   }
   function onInitialize()
   {
      this.stg_mcMagnifier.stg_mcSequenceGrid.onInitialize();
   }
   function showPlayMode(bShow)
   {
      this.stg_btUp._visible = !bShow;
      this.stg_btDown._visible = !bShow;
      this.stg_btLeft._visible = !bShow;
      this.stg_btRight._visible = !bShow;
      this.stg_mcMagnifier.stg_mcSequenceGrid.showPlayMode(bShow);
   }
   function startLoadSequence()
   {
      this.stg_btUp._visible = false;
      this.stg_btDown._visible = false;
      this.stg_btLeft._visible = false;
      this.stg_btRight._visible = false;
      this.stg_mcMagnifier.stg_mcSequenceGrid.startLoadSequence();
   }
   function endLoadSequence()
   {
      this.stg_mcMagnifier.stg_mcSequenceGrid.endLoadSequence();
   }
   function startSequence()
   {
      this.stg_mcMagnifier.stg_mcSequenceGrid.startSequence();
   }
   function resetSequence()
   {
      this.stg_mcMagnifier.stg_mcSequenceGrid.resetSequence();
   }
   function clearSequence()
   {
      this.stg_mcMagnifier.stg_mcSequenceGrid.clearSequence();
   }
   function saveSequence()
   {
      return this.stg_mcMagnifier.stg_mcSequenceGrid.saveSequenceData();
   }
   function loadSequence(sSquenceData)
   {
      this.stg_mcMagnifier.stg_mcSequenceGrid.loadSequenceData(sSquenceData);
   }
   function changeBackground(nBackground)
   {
      this.stg_mcMagnifier.stg_mcSequenceGrid.changeBackground(nBackground);
   }
}
