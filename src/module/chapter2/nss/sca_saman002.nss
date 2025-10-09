void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_saman");
 object oItem=GetItemPossessedBy(oPC,"certificate001");

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Where is the certificate?");
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP*2);
   GiveGoldToCreature(oPC,350);
  }
}
