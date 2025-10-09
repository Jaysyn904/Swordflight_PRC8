void main()
{
 object oPC=GetPCSpeaker();

 if (GetGold(oPC) >= 25)
  {
   TakeGoldFromCreature(25,oPC,TRUE);
  }

 else
  {
   ActionPauseConversation();
   SpeakString("Where's the gold? What are ye tryin' to pull, here?");
  }
}
