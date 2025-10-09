void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_thiefB");
 object oItem=GetItemPossessedBy(oPC,"templecup001");

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("Hey! Where is it?");
   ActionPauseConversation();
  }

 else
  {
   SetPlotFlag(oItem,FALSE);
   DestroyObject(oItem);
   GiveGoldToCreature(oPC,2400);
   GiveXPToCreature(oPC,nXP);
  }
}
