void main()
{
 object oPC=GetPCSpeaker();

 if (GetGold(oPC) >= 5)
  {
   TakeGoldFromCreature(5,oPC,TRUE);
  }

 else
  {
   ActionPauseConversation();
   SpeakString("Where's the gold? What's going on here?");
  }
}
