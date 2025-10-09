void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nDone=GetLocalInt(oArea,"ENTERDONE");
 object oCocoon=GetObjectByTag("cocoon103");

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
   SetLocalInt(oArea,"ENTERDONE",TRUE);

   if (GetLocalInt(GetModule(),"ELFBOOKQUEST") > 0)
    SetLocalString(oCocoon,"MYSPAWN","drow102");

   else if (GetLocalInt(GetModule(),"HUMANBOOKQUEST") > 0)
    SetLocalString(oCocoon,"MYSPAWN","bandit009");
  }
}
