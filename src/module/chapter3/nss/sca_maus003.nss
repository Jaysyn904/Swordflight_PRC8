void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nXP=GetJournalQuestExperience("j_celestial");
 object oGem=GetItemPossessedBy(oPC,"roguestone001");

 if (!GetIsObjectValid(oGem))
  {
   ActionPauseConversation();
   SpeakString("Where is the Stone?");
  }

 else
  {
   DestroyObject(oGem);
   GiveGoldToCreature(oPC,nGold);
   GiveXPToCreature(oPC,nXP/3);
   SetLocalInt(OBJECT_SELF,"PCTALK",5);
  }

}
