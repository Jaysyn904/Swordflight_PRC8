void main()
{
 object oPC=GetPCSpeaker();
 object oSeed=GetItemPossessedBy(oPC,"desertseed001");
 int nXP=GetJournalQuestExperience("j_seed");

 if (!GetIsObjectValid(oSeed))
  {
   ActionPauseConversation();
   SpeakString("Where are the seeds?");
  }

 else
  {
   DestroyObject(oSeed);
   GiveXPToCreature(oPC,nXP);
   CreateItemOnObject("halfrune001",oPC);
  }
}
