void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_thiefA");
 object oItem=GetItemPossessedBy(oPC,"magiccloth001");

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("Hey! Where is it?");
   ActionPauseConversation();
  }

 else
  {
   SetPlotFlag(oItem,FALSE);
   DestroyObject(oItem);
   GiveGoldToCreature(oPC,600);
   GiveXPToCreature(oPC,nXP);
  }
}
