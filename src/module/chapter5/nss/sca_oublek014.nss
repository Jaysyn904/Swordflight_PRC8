void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"grazhead001");
 int nXP=GetJournalQuestExperience("j_bountyA");

 if (!GetIsObjectValid(oHead))
  {
   ActionPauseConversation();
   SpeakString("Where is the head?");
  }

 else
  {
   DestroyObject(oHead);
   AddJournalQuestEntry("j_bountyA",4,oPC);
   GiveGoldToCreature(oPC,30000);
   GiveXPToCreature(oPC,nXP);
  }
}
