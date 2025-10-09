void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sItem);
 int nAlign=GetGoodEvilValue(oPC);

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Where is it?");
  }

 else
  {
   DestroyObject(oItem);

   if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_EVIL)
    AdjustAlignment(oPC,ALIGNMENT_GOOD,2);

   else
    AdjustAlignment(oPC,ALIGNMENT_GOOD,1);

   if (nAlign==100)
    {
     GiveXPToCreature(oPC,5);
     SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment.");
    }
  }
}
