int StartingConditional()
{
 object oEncA=GetObjectByTag("enc_mirgiant101");
 object oEncB=GetObjectByTag("enc_mirgoblin101");
 object oEncC=GetObjectByTag("enc_mirgoblin102");
 object oEncD=GetObjectByTag("enc_mirgoblin103");
 object oEncE=GetObjectByTag("enc_mirgoblin104");
 object oEncF=GetObjectByTag("enc_mirgoblin105");
 object oEncG=GetObjectByTag("enc_mirgoblin106");
 object oEncH=GetObjectByTag("enc_mirgoblin107");
 object oEncI=GetObjectByTag("enc_mirgoblin108");
 object oEncJ=GetObjectByTag("enc_mirgoblin109");

 if (GetEncounterActive(oEncA))
  return FALSE;

 if (GetEncounterActive(oEncB))
  return FALSE;

 if (GetEncounterActive(oEncC))
  return FALSE;

 if (GetEncounterActive(oEncD))
  return FALSE;

 if (GetEncounterActive(oEncE))
  return FALSE;

 if (GetEncounterActive(oEncF))
  return FALSE;

 if (GetEncounterActive(oEncG))
  return FALSE;

 if (GetEncounterActive(oEncH))
  return FALSE;

 if (GetEncounterActive(oEncI))
  return FALSE;

 if (GetEncounterActive(oEncJ))
  return FALSE;

 return TRUE;
}
