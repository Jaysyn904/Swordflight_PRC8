int StartingConditional()
{
 object oEncA=GetObjectByTag("enc_giantfire101");
 object oEncB=GetObjectByTag("enc_giantfire102");

 if (GetEncounterActive(oEncA))
  return FALSE;

 if (GetEncounterActive(oEncB))
  return FALSE;

 return TRUE;
}
