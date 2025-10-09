void main()
{
 object oPC=GetPCSpeaker();
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE2");
 int nGold=GetGold(oPC);
 int nAlign=GetGoodEvilValue(oPC);

 if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("You do not have enought gold.");
  }

 else
  TakeGoldFromCreature(nPrice,oPC,TRUE);
}
