void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(GetPCSpeaker());

 if (nGold >= 8)
  {
   CreateItemOnObject("ssroom001",oPC);
   TakeGoldFromCreature(8,oPC,TRUE);
   SetLocalInt(OBJECT_SELF,"ROOM",1);
  }

 else
  {
   ActionPauseConversation();
   ActionSpeakString("Er, where is the gold? I can't give you the key until you pay.");
  }
}
