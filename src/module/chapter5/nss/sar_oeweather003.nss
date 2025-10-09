void main()
{
 object oPC=GetEnteringObject();
 object oArea=GetObjectByTag("ar_sharpwood002");//OBJECT_SELF;
 int nWeather=GetWeather(oArea);

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(OBJECT_SELF,WEATHER_RAIN);
   SetSkyBox(SKYBOX_GRASS_STORM,OBJECT_SELF);
  }

 else
  {
   SetWeather(OBJECT_SELF,WEATHER_CLEAR);
   SetSkyBox(SKYBOX_GRASS_CLEAR,OBJECT_SELF);
  }

}
