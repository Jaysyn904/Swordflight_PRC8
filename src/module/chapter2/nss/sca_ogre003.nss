void main()
{
 object oPC=GetPCSpeaker();
 object oGem=GetItemPossessedBy(OBJECT_SELF,"NW_IT_GEM005");
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");
 object oPieA=GetItemPossessedBy(oPC,"snack002");
 object oPieB=GetItemPossessedBy(oPC,"DessertPie");

 if (!GetIsObjectValid(oPieA) && !GetIsObjectValid(oPieB))
  {
   SpeakString("Where pie?");
   ActionPauseConversation();
  }

 else
  {
   if (GetIsObjectValid(oPieA))
    DestroyObject(oPieA);

   else
    DestroyObject(oPieB);

   GiveXPToCreature(oPC,50);
   ActionGiveItem(oGem,oPC);
  }
}
