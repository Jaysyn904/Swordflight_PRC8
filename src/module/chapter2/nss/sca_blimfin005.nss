void main()
{
 object oPC=GetPCSpeaker();

 if (GetGold(oPC) < 200)
  {
   SpeakString("Where is the gold? You don't have enough.");
   ActionPauseConversation();
  }

 else
  {
   TakeGoldFromCreature(200,oPC,TRUE);
   CreateItemOnObject("qrztsupply001",oPC);
   DestroyObject(GetItemPossessedBy(oPC,"qrztlist001"));
  }
}
