void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_gnomearm");
 object oItem=GetItemPossessedBy(oPC,"schnabarm001");

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("Where is my arm?");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP);
   CreateItemOnObject("stealthshield003",oPC);
  }
}
