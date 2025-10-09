void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 int nXP=GetLocalInt(OBJECT_SELF,"XPREWARD");
 object oItem=GetItemPossessedBy(oPC,sItem);
 int nAlign=GetGoodEvilValue(oPC);

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Where is the ring?");
  }

 else
  {
   DestroyObject(oItem);
   AdjustAlignment(oPC,ALIGNMENT_GOOD,2);

   if (nAlign==100)
    GiveXPToCreature(oPC,10+nXP);

   else
    GiveXPToCreature(oPC,nXP);
  }
}
