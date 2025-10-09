void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetXP(oPC);
 location lSpwnA=GetLocation(GetNearestObjectByTag("wp_celspwn001"));
 location lSpwnB=GetLocation(GetNearestObjectByTag("wp_celspwn002"));
 location lSpwnC=GetLocation(GetNearestObjectByTag("wp_celspwn003"));
 location lSpwnD=GetLocation(GetNearestObjectByTag("wp_celspwn004"));

 PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
 CreateObject(OBJECT_TYPE_CREATURE,"elemwater004",lSpwnA,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"elemwater004",lSpwnB,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"elemwater004",lSpwnC,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"elemwater004",lSpwnD,TRUE);
 SpeakString("Hostile elementals burst forth from the surrounding pools!");

 if (GetLocalInt(OBJECT_SELF,"REWARDDONE")==FALSE)
  {
   GiveXPToCreature(oPC,25);
  }

 else
  {
   SetXP(oPC,nXP-150);
   SendMessageToPC(oPC,"You failed to stick with your earlier prudence.");
  }

 DelayCommand(1.0,PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
