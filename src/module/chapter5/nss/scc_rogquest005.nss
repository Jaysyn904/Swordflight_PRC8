int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nSet=GetLocalInt(oArea,"EVADEOFF");

 if (nSet==FALSE)
  return TRUE;

 return FALSE;
}
