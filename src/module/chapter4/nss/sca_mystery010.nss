void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold < 999)
  {
   ActionPauseConversation();
   SpeakString("You do not have sufficient gold.");
  }

 else
  {
   TakeGoldFromCreature(999,oPC,TRUE);
   CreateItemOnObject("poisonpot001",oPC,2);
   CreateItemOnObject("poisonpot002",oPC,2);
   CreateItemOnObject("healundead001",oPC,1);
   SetLocalInt(OBJECT_SELF,"POTIONSOLD",TRUE);
  }
}
