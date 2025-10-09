void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold < 1875)
  {
   ActionPauseConversation();
   SpeakString("You do not have sufficient gold.");
  }

 else
  {
   TakeGoldFromCreature(1875,oPC,TRUE); //750
  }

}
