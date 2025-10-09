int StartingConditional()
{
 object oMaster=GetObjectByTag("specacolyte001");

 if (GetIsDead(oMaster))
  return FALSE;

 if (GetIsObjectValid(oMaster))
  return TRUE;

 return FALSE;
}
