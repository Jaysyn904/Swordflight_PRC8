void main()
{
 object oPC=GetEnteringObject();
 object oBaseArea=GetObjectByTag("ar_xnorthroad004");
 int nWeather=GetWeather(oBaseArea);
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ENTERDONE");

 if (!GetIsPC(oPC))
  return;

 int nLevel=GetHitDice(oPC);
 int nReward=2000/nLevel;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(oSelf,WEATHER_RAIN);
   SetSkyBox(SKYBOX_GRASS_STORM,oSelf);
  }

 else
  {
   SetWeather(oSelf,WEATHER_CLEAR);
   SetSkyBox(SKYBOX_GRASS_CLEAR,oSelf);
  }

 /*if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nReward);
   SendMessageToPC(oPC,"You have traveled to a new area, making progress on your quest.");
   SetLocalInt(oSelf,"ENTERDONE",TRUE);
  }*/
}
