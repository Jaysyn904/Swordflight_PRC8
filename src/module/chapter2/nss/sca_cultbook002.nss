void main()
{
 object oPC=GetPCSpeaker();
 object oBook=GetItemPossessedBy(oPC,"cultbook001");
 int nXP=GetJournalQuestExperience("j_cultbook");

 if (!GetIsObjectValid(oBook))
  {
   ActionPauseConversation();
   SpeakString("Where is the book?");
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
  }

 else
  {
   DestroyObject(oBook);
   GiveXPToCreature(oPC,nXP);
  }
}
