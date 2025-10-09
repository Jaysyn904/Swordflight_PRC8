void main()
{
 object oPC=GetPCSpeaker();
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nGold=GetGold(oPC);
 int nAlign=GetGoodEvilValue(oPC);

 if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("You do not have enought gold.");
  }

 else
  TakeGoldFromCreature(nPrice,oPC,TRUE);

 if (nAlign==100)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
}
