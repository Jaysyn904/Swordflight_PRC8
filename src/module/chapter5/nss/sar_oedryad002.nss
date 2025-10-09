void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nEvil=GetLocalInt(GetModule(),"KOZEVIL");
 object oSpwn=GetObjectByTag("wp_kozquest006");
 location lSpwn=GetLocation(oSpwn);
 object oEncA=GetObjectByTag("enc_talos101");
 object oEncB=GetObjectByTag("enc_talos102");
 object oEncC=GetObjectByTag("enc_talos103");
 object oEncD=GetObjectByTag("enc_talos104");
 object oEncE=GetObjectByTag("enc_celestial101");
 object oEncF=GetObjectByTag("enc_celestial102");
 object oEncG=GetObjectByTag("enc_celestial103");
 object oEncH=GetObjectByTag("enc_celestial104");
 object oEncI=GetObjectByTag("enc_celestial105");
 object oEncJ=GetObjectByTag("enc_celestial106");
 object oCultA=GetObjectByTag("cultist104");
 object oCultB=GetObjectByTag("cultist105");
 object oCultC=GetObjectByTag("cultist106");
 object oCultD=GetObjectByTag("cultist107");
 object oCultE=GetObjectByTag("cultist108");
 object oCultF=GetObjectByTag("cultist109");
 object oCultG=GetObjectByTag("cultist110");



 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (nEvil==TRUE)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oCultA);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oCultB);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oCultC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oCultD);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oCultE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oCultF);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oCultG);
   SetEncounterActive(TRUE,oEncE);
   SetEncounterActive(TRUE,oEncF);
   SetEncounterActive(TRUE,oEncG);
   SetEncounterActive(TRUE,oEncH);
   SetEncounterActive(TRUE,oEncI);
   SetEncounterActive(TRUE,oEncJ);
   DelayCommand(3.3,ActionCreate("deva002",lSpwn));
  }

 else
  {
   AdjustReputation(oPC,oCultA,-100);
   SetEncounterActive(TRUE,oEncA);
   SetEncounterActive(TRUE,oEncB);
   SetEncounterActive(TRUE,oEncC);
   SetEncounterActive(TRUE,oEncD);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
