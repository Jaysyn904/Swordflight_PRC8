int StartingConditional()
{
 object oSkel=GetNearestObjectByTag("skelgladiator001");
 object oDrop=GetNearestObjectByTag("stonedrop001");
 float fDistance=GetDistanceBetween(oSkel,oDrop);

 if (!GetIsDead(oSkel) && fDistance < 4.0)
  return TRUE;

 return FALSE;
}
