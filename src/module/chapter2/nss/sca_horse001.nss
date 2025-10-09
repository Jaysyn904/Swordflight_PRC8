void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"sugar001");

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("Sugar?");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,50);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
