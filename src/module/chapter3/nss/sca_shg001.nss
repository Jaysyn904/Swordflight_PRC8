void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"notearanea001");
 int nXP=GetJournalQuestExperience("j_underdockB");

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("Where's this note?");
   ActionPauseConversation();
  }

 else
  {
   GiveGoldToCreature(oPC,250);
   GiveXPToCreature(oPC,nXP);
   DestroyObject(oItem);
  }
}
