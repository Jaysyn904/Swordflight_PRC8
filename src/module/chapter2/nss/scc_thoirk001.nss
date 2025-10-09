int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oAdamantineA=GetItemPossessedBy(oPC,"adamantine001");
 object oMithralA=GetItemPossessedBy(oPC,"mithral001");
 object oAdamantineB=GetItemPossessedBy(oPC,"x2_it_cmat_adam");
 object oMithralB=GetItemPossessedBy(oPC,"x2_it_cmat_mith");
 object oAdamantineC=GetItemPossessedBy(oPC,"NW_IT_MSMLMISC16");

 if (GetIsObjectValid(oAdamantineA))
  return TRUE;

 if (GetIsObjectValid(oMithralA))
  return TRUE;

 if (GetIsObjectValid(oAdamantineB))
  return TRUE;

 if (GetIsObjectValid(oMithralB))
  return TRUE;

 if (GetIsObjectValid(oAdamantineC))
  return TRUE;

 return FALSE;
}
