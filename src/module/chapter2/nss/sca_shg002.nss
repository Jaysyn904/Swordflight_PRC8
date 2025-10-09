void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"corpseid001");
 int nXP=GetJournalQuestExperience("j_underdockA");

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("Where's this note?");
   ActionPauseConversation();
  }

 else
  {
   GiveXPToCreature(oPC,nXP);
   DestroyObject(oItem);
  }
}
