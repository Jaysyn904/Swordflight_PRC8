int StartingConditional()
{
 object oDoor=GetNearestObjectByTag("dr_sewer014");

 if (GetIsOpen(oDoor))
  return TRUE;

 return FALSE;
}
