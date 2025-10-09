void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 object oBaseArea=GetObjectByTag("ar_cania001");
 int nWeather=GetWeather(oBaseArea);

  if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_SNOW)
  {
   SetWeather(oSelf,WEATHER_SNOW);
  }

 else
  {
   SetWeather(oSelf,WEATHER_CLEAR);
  }
}
