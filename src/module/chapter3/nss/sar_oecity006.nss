//Set Weather
void main()
{
 object oPC=GetEnteringObject();
 object oBaseArea=GetObjectByTag("ar_zazspur001");
 object oSelf=OBJECT_SELF;
 int nWeather=GetWeather(oBaseArea);
 int nSkybox=GetSkyBox(oSelf);

 if (!GetIsPC(oPC))
  return;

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
}
