int StartingConditional()
{
 object oMachineA=GetObjectByTag("contraption001");
 object oMachineB=GetObjectByTag("contraption002");
 object oMachineC=GetObjectByTag("contraption003");
 object oMachineD=GetObjectByTag("contraption004");

 if (GetLocalInt(oMachineA,"PCTALK") < 2)
  return TRUE;

 if (GetLocalInt(oMachineB,"PCTALK") < 2)
  return TRUE;

 if (GetLocalInt(oMachineC,"PCTALK") < 2)
  return TRUE;

 if (GetLocalInt(oMachineD,"PCTALK") < 2)
  return TRUE;

 return FALSE;
}
