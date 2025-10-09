void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sItem);
 int nXP=GetLocalInt(OBJECT_SELF,"XPREWARD");
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Where is it?");
  }

 else
  {
   DestroyObject(oItem);

   if (nXP > 0)
    GiveXPToCreature(oPC,nXP);

   if (nGold > 0)
    GiveGoldToCreature(oPC,nGold);
  }
}
