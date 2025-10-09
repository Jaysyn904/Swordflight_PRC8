int StartingConditional()
{
 object oArea=GetArea(GetObjectByTag("wp_sewertrap101"));

 if (GetLocalInt(oArea,"RATTRAP") == 2)
  return TRUE;

 return FALSE;
}
