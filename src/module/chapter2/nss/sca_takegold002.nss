void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold < 750)
  {
   ActionPauseConversation();
   SpeakString("You do not have sufficient gold.");
  }

 else
  {
   TakeGoldFromCreature(750,oPC,TRUE);
  }

}
