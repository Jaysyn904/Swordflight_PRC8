int StartingConditional()
{
 object oEncA=GetObjectByTag("enc_crazygolem101");
 object oEncB=GetObjectByTag("enc_crazygolem102");
 object oEncC=GetObjectByTag("enc_crazygolem103");

 if (GetEncounterActive(oEncA))
  return FALSE;

 if (GetEncounterActive(oEncB))
  return FALSE;

 if (GetEncounterActive(oEncC))
  return FALSE;

 return TRUE;
}
