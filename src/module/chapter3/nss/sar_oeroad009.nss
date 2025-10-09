void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 object oMod=GetModule();
 int nDone=GetLocalInt(oArea,"ENTERDONE");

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
   if (GetLocalInt(oMod,"DWARFBOOKQUEST") > 0)
    SetMapPinEnabled(GetObjectByTag("wp_dwarfpath001"),1);

   if (GetLocalInt(oMod,"GNOMEBOOKQUEST") > 0)
    SetMapPinEnabled(GetObjectByTag("wp_gnomepath001"),1);

   if (GetLocalInt(oMod,"HALFLINGBOOKQUEST") > 0)
    SetMapPinEnabled(GetObjectByTag("wp_halfpath001"),1);

   GiveXPToCreature(oPC,nReward);
   SendMessageToPC(oPC,"You have traveled to a new area, making progress on your quest.");
   SetLocalInt(oArea,"ENTERDONE",TRUE);
  }
}
