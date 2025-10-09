int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nRepair=GetLocalInt(GetModule(),"CONTRAPTION");
 object oPartA=GetItemPossessedBy(oPC,"machinepart001");
 object oPartB=GetItemPossessedBy(oPC,"machinepart002");
 object oPartC=GetItemPossessedBy(oPC,"machinepart003");

 if (nRepair < 2)
  return FALSE;

 if (GetIsObjectValid(oPartA))
  return TRUE;

 if (GetIsObjectValid(oPartB))
  return TRUE;

 if (GetIsObjectValid(oPartC))
  return TRUE;

 return FALSE;
}
