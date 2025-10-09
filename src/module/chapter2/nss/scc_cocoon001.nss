int StartingConditional()
{
 object oEnc=GetNearestObjectByTag("enc_spider001");

 if (GetEncounterActive(oEnc))
  return TRUE;

 return FALSE;
}
