void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"monkhead001");
 int nXP=GetJournalQuestExperience("j_BountyG");

 if (!GetIsObjectValid(oHead))
  {
   ActionPauseConversation();
   SpeakString("Where is the head?");
  }

 else
  {
   DestroyObject(oHead);
   GiveGoldToCreature(oPC,20000);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(GetModule(),"LAGURON",3);
  }
}
