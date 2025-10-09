void main()
{
 object oPC=GetPCSpeaker();
 object oBook=GetItemPossessedBy(oPC,"bgbook003");
 int nXP=GetJournalQuestExperience("j_bgbook");

 if (!GetIsObjectValid(oBook))
  {
   SpeakString("Where is the book?");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oBook);
   GiveXPToCreature(oPC,nXP);
  }
}
