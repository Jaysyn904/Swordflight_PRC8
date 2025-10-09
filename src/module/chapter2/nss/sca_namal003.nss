void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_undersea");
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");
 object oItem=GetItemPossessedBy(oPC,"tablet001");

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Where is this tablet?");
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,nGold);
  }
}
