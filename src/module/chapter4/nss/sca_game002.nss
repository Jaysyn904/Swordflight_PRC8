void main()
{
 object oPC=GetPCSpeaker();
 int nFine=GetHitDice(oPC)*100;
 int nGold=GetGold(GetPCSpeaker());

 if (nGold >= nFine)
  {
   TakeGoldFromCreature(nFine, oPC, TRUE);
   SetCutsceneMode(oPC,FALSE);
   //SetCommandable(TRUE,oPC);
  }

 else
  {
   PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"You do not have enough gold and so cannot continue the game.");
  }
}
