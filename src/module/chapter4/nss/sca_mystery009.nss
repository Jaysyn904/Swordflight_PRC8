void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold < 24999)
  {
   ActionPauseConversation();
   SpeakString("You do not have sufficient gold.");
  }

 else
  {
   TakeGoldFromCreature(24999,oPC,TRUE);
   CreateItemOnObject("iceswordx001",oPC);
   SetLocalInt(OBJECT_SELF,"SWORDSOLD",TRUE);
  }
}
