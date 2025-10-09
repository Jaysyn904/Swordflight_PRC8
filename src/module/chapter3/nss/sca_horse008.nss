void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 object oHorseA=GetNearestObjectByTag("horsemount108");
 object oHorseB=GetNearestObjectByTag("horsemount109");

 if (nGold < 500)
  {
   ActionPauseConversation();
   SpeakString("It seems you lack sufficient gold.");
  }


 else
  {
   TakeGoldFromCreature(500,oPC,TRUE);
   DeleteLocalInt(oHorseA,"X3_HORSE_NOT_RIDEABLE_OWNER");
   DeleteLocalInt(oHorseB,"X3_HORSE_NOT_RIDEABLE_OWNER");
   SetPlotFlag(oHorseA,FALSE);
   SetPlotFlag(oHorseB,FALSE);
   SetLocalInt(OBJECT_SELF,"ACTIVEHORSE",TRUE);
  }
}
