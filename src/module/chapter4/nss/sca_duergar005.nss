void main()
{
 object oPC=GetPCSpeaker();
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nGold=GetGold(oPC);
 object oAnvil=GetNearestObjectByTag("pl_cftanvil001");

 if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("You do not have enought gold.");
  }

 else
  {
   TakeGoldFromCreature(nPrice,oPC,TRUE);
   SetLocalInt(oAnvil,"PCTALK",1);
  }
}
