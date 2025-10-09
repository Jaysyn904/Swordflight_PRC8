void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_vitiare");
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nGold=GetGold(oPC);

 if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("You do not have enought gold.");
  }

 else
  {
   TakeGoldFromCreature(nPrice,oPC);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
   AddJournalQuestEntry("j_vitiare",6,oPC);
   SendMessageToPC(oPC,"You have learned the location of Vitiare's hideout.");
   GiveXPToCreature(oPC,nXP/3);
  }
}
