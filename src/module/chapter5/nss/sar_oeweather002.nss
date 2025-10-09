void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_SNOW && nSkybox==SKYBOX_WINTER_CLEAR)
  {
   SetSkyBox(SKYBOX_ICY,oArea);
  }

 else if (nSkybox != SKYBOX_WINTER_CLEAR)
  {
   SetSkyBox(SKYBOX_WINTER_CLEAR,oArea);
  }

}
