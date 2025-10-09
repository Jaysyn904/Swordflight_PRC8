void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nTake=GetLocalInt(OBJECT_SELF,"GOLDTAKE");

 if (nGold < nTake)
  {
   ActionPauseConversation();
   SpeakString("You do not have sufficient gold.");
  }

 else
  {
   TakeGoldFromCreature(nTake,oPC,TRUE);
   CreateItemOnObject("krakinnkey001",oPC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

}
