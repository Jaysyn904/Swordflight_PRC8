int StartingConditional()
{
 object oDoor=GetNearestObjectByTag("dr_rsinn009");

 if (GetIsOpen(oDoor))
  return TRUE;

 return FALSE;
}
