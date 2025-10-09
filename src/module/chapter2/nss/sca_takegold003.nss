void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold < 1000)
  {
   ActionPauseConversation();
   SpeakString("You do not have sufficient gold.");
  }

 else
  {
   TakeGoldFromCreature(1000,oPC,TRUE);
  }

}
