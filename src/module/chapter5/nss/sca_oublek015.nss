void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"vithead001");
 int nXP=GetJournalQuestExperience("j_vitiare");

 if (!GetIsObjectValid(oHead))
  {
   ActionPauseConversation();
   SpeakString("Where is the head?");
  }

 else
  {
   DestroyObject(oHead);
   GiveGoldToCreature(oPC,5000);
   GiveXPToCreature(oPC,nXP/3);
  }
}
