#include "x0_i0_spells"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=GetObjectByTag("ar_sharpwood002");//OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);
 object oWolf=GetObjectByTag("wolfstatue001");
 effect ePetr=SupernaturalEffect(EffectPetrify());
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oPort=GetObjectByTag("pl_vehllvr005");
 int nPort=GetLocalInt(oPort,"PORTAL");
 int nDoneB=GetLocalInt(oPort,"ONCEDONE2");
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(OBJECT_SELF,WEATHER_RAIN);
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else //if (nWeather==WEATHER_CLEAR)
  {
   SetWeather(OBJECT_SELF,WEATHER_CLEAR);
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
  }

 if (nDone==FALSE)
  {
   SetListening(oWolf,TRUE);
   SetListenPattern(oWolf,"**(F|f)(R|r)(I|i)(E|e)(N|n)(D|d) (O|o)(F|f) (W|w)(O|o)(L|l)(V|v)(E|e)(S|s)**",100);
   //ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePetr,oWolf);
   //DelayCommand(0.5,SetPlotFlag(oWolf,TRUE));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 if (!GetHasEffect(EFFECT_TYPE_PETRIFY,oWolf))
  {
   SetPlotFlag(oWolf,FALSE);
   DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePetr,oWolf));
   DelayCommand(0.5,SetPlotFlag(oWolf,TRUE));
  }

 if (nPort==TRUE)
  {
   if (nDoneB==FALSE)
    {
     if (nAlign==ALIGNMENT_GOOD)
      AdjustAlignment(oPC,ALIGNMENT_EVIL,3);

     else if (nAlign==ALIGNMENT_NEUTRAL)
       AdjustAlignment(oPC,ALIGNMENT_EVIL,2);

     else
      AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

    DelayCommand(4.0,FloatingTextStringOnCreature("You irresponsibly left a portal to the Abyss open when you had the power to close it.",oPC));
    SetLocalInt(oPort,"ONCEDONE2",TRUE);
   }

   //else
    //AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

   //DelayCommand(4.0,FloatingTextStringOnCreature("You irresponsibly left a portal to the Abyss open when you had the power to close it.",oPC));
  }
}
