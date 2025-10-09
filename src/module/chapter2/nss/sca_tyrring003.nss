void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_tyrring");
 object oItem=GetItemPossessedBy(oPC,"tyrringpiece003");

 if (GetIsObjectValid(oItem))
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP/4);
  }

 else
  {
   ActionPauseConversation();
   SpeakString("Where is the ring piece?");
  }
}
