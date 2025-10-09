void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold < 1250)
  {
   ActionPauseConversation();
   SpeakString("You do not have sufficient gold.");
  }

 else
  {
   TakeGoldFromCreature(1250,oPC,TRUE); //500
  }

}
