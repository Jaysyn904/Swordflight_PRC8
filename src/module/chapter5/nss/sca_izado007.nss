void main()
{
 object oPC=GetPCSpeaker();
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nGold=GetGold(oPC);
 int nXP=GetJournalQuestExperience("j_candlekeep");

 if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("You do not have enought gold.");
  }

 else
  {
   TakeGoldFromCreature(nPrice,oPC,TRUE);
   SetLocalFloat(GetModule(),"MAINQUEST",2.2);
   SendMessageToPC(oPC,"You have given Izado 750000 gold, a crucial step in his plan to get you to Candlekeep.");
   GiveXPToCreature(oPC,nXP/3);
  }
}
