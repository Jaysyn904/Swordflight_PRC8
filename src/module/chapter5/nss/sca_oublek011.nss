void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"archead001");
 int nXP=GetJournalQuestExperience("j_BountyE");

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
   SetLocalInt(GetModule(),"DAERRAGH",3);
  }
}
