void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nTake=GetLocalInt(OBJECT_SELF,"GOLDTAKE");

 if (nGold < 200)
  {
   ActionPauseConversation();
   SpeakString("You do not have sufficient gold.");
  }

 else
  {
   TakeGoldFromCreature(nTake,oPC,TRUE);
   GiveXPToCreature(oPC,48);
  }
}
