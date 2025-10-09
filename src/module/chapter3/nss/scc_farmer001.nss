int StartingConditional()
{
 object oEnc=GetObjectByTag("enc_orc101");

 if (GetEncounterActive(oEnc))
  return FALSE;

 return TRUE;
}
