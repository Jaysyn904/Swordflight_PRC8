void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);
 int nDone=GetLocalInt(oArea,"ONCEDONE");
 object oGrazh=GetObjectByTag("graazha001");
 //effect eResA=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_ACID,3));
 effect eResB=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_COLD,3));
 effect eResC=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_ELECTRICAL,3));
 effect eResD=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_FIRE,3));
 effect eResE=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_SONIC,3));
 effect eResF=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_MAGICAL,2));
 location lBlockA=GetLocation(GetObjectByTag("wp_dragong005"));
 location lBlockB=GetLocation(GetObjectByTag("wp_dragong006"));
 object oEncA=GetObjectByTag("enc_kobold105");
 object oEncB=GetObjectByTag("enc_kobold106");

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN && nSkybox==SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else if (nSkybox != SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
  }

 if (nDone==FALSE)
  {
   //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResA,oGrazh);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResB,oGrazh);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResC,oGrazh);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResD,oGrazh);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResE,oGrazh);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResF,oGrazh);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_stakeblock001",lBlockA);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_stakeblock001",lBlockB);
   SetEncounterActive(TRUE,oEncA);
   SetEncounterActive(TRUE,oEncB);
   SetLocalInt(oArea,"ONCEDONE",TRUE);
  }

}
