void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 object oHorse=GetNearestObjectByTag("horsemount103");
 int nCount=GetLocalInt(OBJECT_SELF,"HORSECOUNT")+1;

 if (nGold < 1000)
  {
   ActionPauseConversation();
   SpeakString("It seems you lack sufficient gold.");
  }

 else
  {
   if (nCount==4)
    SetLocalInt(OBJECT_SELF,"PCTALK",1);

   TakeGoldFromCreature(1000,oPC,TRUE);
   DeleteLocalInt(oHorse,"X3_HORSE_NOT_RIDEABLE_OWNER");
   SetLocalInt(OBJECT_SELF,"HORSETHREE",TRUE);
   SetLocalInt(OBJECT_SELF,"HORSECOUNT",nCount);
   SetPlotFlag(oHorse,FALSE);
  }
}
