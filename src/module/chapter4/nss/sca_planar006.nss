void main()
{
 object oPC=GetPCSpeaker();
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nGold=GetGold(oPC);
 int nAlign=GetGoodEvilValue(oPC);

 /*if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("You do not have enought gold.");
  }

 else
  {
   TakeGoldFromCreature(nPrice,oPC,TRUE);*/
   CreateItemOnObject("planarkey002",oPC);
   AddJournalQuestEntry("j_planarA",1,oPC);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
   SendMessageToPC(oPC,"You are preparing to attack the forces of good:");
   AdjustAlignment(oPC,ALIGNMENT_EVIL,2);

   if (nAlign==0)
    {
     GiveXPToCreature(oPC,6);
     SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
    }
  //}
}
