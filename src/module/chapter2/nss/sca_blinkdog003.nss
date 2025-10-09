void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_animalship");
 int nXP=GetJournalQuestExperience("j_animalship");
 object oRod=GetItemPossessedBy(oPC,"dogrod001");

 if (!GetIsObjectValid(oRod))
  {
   ActionPauseConversation();
   SpeakString("Where is the rod?");
   return;
  }

 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,300);
 DestroyObject(oRod);
}
