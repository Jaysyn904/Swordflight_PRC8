void main()
{
 object oPC=GetEnteringObject();
 object oArea=GetObjectByTag("ar_sharpwood002");//OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_abyssD");
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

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

 if (nQuest==3)
  {
   if (nDone==FALSE)
    {
     if (nAlign==ALIGNMENT_GOOD)
      AdjustAlignment(oPC,ALIGNMENT_EVIL,3);

     else if (nAlign==ALIGNMENT_NEUTRAL)
       AdjustAlignment(oPC,ALIGNMENT_EVIL,2);

     else
      AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

    SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   }

   else
    AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

   DelayCommand(4.0,FloatingTextStringOnCreature("You irresponsibly left a portal to the Abyss open when you had the power to close it.",oPC));
  }

}
