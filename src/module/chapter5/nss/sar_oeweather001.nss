void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);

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

}
