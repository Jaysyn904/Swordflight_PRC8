void main()
{
 object oPC=GetEnteringObject();
 object oBaseArea=GetObjectByTag("mirforest001");
 object oSelf=OBJECT_SELF;
 int nWeather=GetWeather(oBaseArea);
 int nQuest=GetLocalInt(GetModule(),"GOBLINQUEST");
 int nDone=GetLocalInt(oSelf,"ONCEDONE");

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

 if (nDone==FALSE && nQuest > 1)
  {
   AmbientSoundChangeDay(oSelf,50);
   AmbientSoundChangeNight(oSelf,54);
   MusicBackgroundChangeDay(oSelf,TRACK_FORESTDAY2);
   MusicBackgroundChangeNight(oSelf,TRACK_FORESTNIGHT);
   MusicBattleChange(oSelf,TRACK_BATTLE_FOREST2);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
