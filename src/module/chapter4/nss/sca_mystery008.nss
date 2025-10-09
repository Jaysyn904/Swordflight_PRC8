void main()
{
 object oPC=GetPCSpeaker();
 object oOrbA=GetItemPossessedBy(oPC,"xerxorb001");
 object oOrbB=GetItemPossessedBy(OBJECT_SELF,"xerxorb001");
 int nGold=2475+d100();
 int nXP=GetJournalQuestExperience("j_orbmerch");

 if (!GetIsObjectValid(oOrbA))
  {
   SpeakString("Hey, where's the orb?");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oOrbA);
   SetPickpocketableFlag(oOrbB,TRUE);
   AddJournalQuestEntry("j_orbmerch",10,oPC);
   GiveGoldToCreature(oPC,nGold);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }
}
