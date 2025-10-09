void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);
 int nDone=GetLocalInt(oArea,"ONCEDONE");
 object oTrkn=GetObjectByTag("tarakon001");
 effect eResA=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_ACID,3));
 //effect eResB=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_COLD,3));
 effect eResC=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_ELECTRICAL,3));
 effect eResD=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_FIRE,1));
 effect eResE=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_SONIC,3));
 effect eResF=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_MAGICAL,2));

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

 if (nDone==FALSE)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResA,oTrkn);
  //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResB,oTrkn);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResC,oTrkn);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResD,oTrkn);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResE,oTrkn);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResF,oTrkn);
   SetLocalInt(oArea,"ONCEDONE",TRUE);
  }

}
