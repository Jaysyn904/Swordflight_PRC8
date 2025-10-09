#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 float fSet=GetLocalFloat(oSelf,"MYOFFSET");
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

 SetLocalInt(oSelf,"PCHERE",TRUE);
 DelayCommand(5.0,ExecuteScript("s_fire001",oSelf));

 if (nDone==FALSE)
  {
   TLChangeAreaGroundTilesEx(oSelf,X2_TL_GROUNDTILE_LAVA,fSet);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
