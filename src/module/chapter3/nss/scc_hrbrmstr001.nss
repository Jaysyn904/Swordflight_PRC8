int StartingConditional()
{
 object oEncA=GetObjectByTag("enc_garg101");
 object oEncB=GetObjectByTag("enc_garg102");

 if (GetEncounterActive(oEncA))
  return FALSE;

 if (GetEncounterActive(oEncB))
  return FALSE;

 return TRUE;
}
