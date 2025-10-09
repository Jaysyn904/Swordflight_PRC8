void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"rajarhead001");
 int nReward=GetJournalQuestExperience("j_rajar");

 if (!GetIsObjectValid(oHead))
  {
   ActionPauseConversation();
   SpeakString("So where's the head?");
  }

 else
  {
   GiveGoldToCreature(oPC,5000);
   GiveXPToCreature(oPC,nReward);
   DestroyObject(oHead);
  }
}
