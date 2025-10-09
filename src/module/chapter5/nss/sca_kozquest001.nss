void main()
{
 object oPC=GetPCSpeaker();
 object oKoz=GetItemPossessedBy(oPC,"kozahidol001");
 int nXP=GetJournalQuestExperience("j_kozquest");

 if (!GetIsObjectValid(oKoz))
  {
   ActionPauseConversation();
   SpeakString("What did you do with the idol?");
  }

 else
  {
   DestroyObject(oKoz);
   GiveXPToCreature(oPC,nXP);
  }
}
