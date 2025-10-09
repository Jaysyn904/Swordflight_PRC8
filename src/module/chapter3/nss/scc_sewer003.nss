int StartingConditional()
{
 object oMachine=GetNearestObjectByTag("pl_swrmachine001");
 object oEncA=GetNearestObjectByTag("enc_otyugh101");
 object oEncB=GetNearestObjectByTag("enc_otyugh102");

 if (GetLocalInt(oMachine,"FIX")==1)
  return FALSE;

 if (GetEncounterActive(oEncA))
  return FALSE;

 if (GetEncounterActive(oEncB))
  return FALSE;

 return TRUE;
}
