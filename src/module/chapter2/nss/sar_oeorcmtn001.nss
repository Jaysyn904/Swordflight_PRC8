void main()
{
 object oPC=GetEnteringObject();
 object oBaseArea=GetObjectByTag("xorcmtn002");
 object oSelf=OBJECT_SELF;
 int nWeather=GetWeather(oBaseArea);

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(oSelf,WEATHER_RAIN);
  }

 else
  {
   SetWeather(oSelf,WEATHER_CLEAR);
  }

 int nQuest=GetLocalInt(GetModule(),"ORCQUEST");
 int nDone=GetLocalInt(oSelf,"ONCEDONE");

 if (nDone==FALSE && nQuest > 2)
  {
   //AmbientSoundChangeDay(oSelf,50);
   //AmbientSoundChangeNight(oSelf,54);
   MusicBackgroundChangeDay(oSelf,TRACK_HOTU_HELLFROZEOVER);
   MusicBackgroundChangeNight(oSelf,TRACK_HOTU_HELLFROZEOVER);
   MusicBattleChange(oSelf,TRACK_HOTU_BATTLE_HELL);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
