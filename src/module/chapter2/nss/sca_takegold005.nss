//Special - take a quantity of gold indicated by variable on speaker.
void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nTake=GetLocalInt(OBJECT_SELF,"GOLDTAKE2");

 if (nGold < nTake)
  {
   ActionPauseConversation();
   SpeakString("You do not have sufficient gold.");
  }

 else
  {
   TakeGoldFromCreature(nTake,oPC,TRUE);
  }

}
