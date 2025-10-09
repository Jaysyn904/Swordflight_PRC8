#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);
 int nDone=GetLocalInt(oArea,"ONCEDONE");
 float fSet=GetLocalFloat(oArea,"MYOFFSET");

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN && nSkybox==SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else if (nSkybox != SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
  }

 if (nDone==FALSE)
  {
   TLChangeAreaGroundTilesEx(oArea,X2_TL_GROUNDTILE_WATER,fSet);
   SetLocalInt(oArea,"ONCEDONE",TRUE);
  }
}
