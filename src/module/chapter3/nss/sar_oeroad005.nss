void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nDone=GetLocalInt(oArea,"ENTERDONE");
 object oAsn=GetObjectByTag("assassin801");

 if (!GetIsPC(oPC))
  return;

 int nLevel=GetHitDice(oPC);
 int nReward=2000/nLevel;

 if (GetWeather(oArea)==WEATHER_RAIN && GetSkyBox(oArea)==SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else if (GetSkyBox(oArea) != SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nReward);
   SendMessageToPC(oPC,"You have traveled to a new area, making progress on your quest.");
   SignalEvent(oAsn,EventUserDefined(100));
   SetLocalInt(oArea,"ENTERDONE",TRUE);
  }
}
