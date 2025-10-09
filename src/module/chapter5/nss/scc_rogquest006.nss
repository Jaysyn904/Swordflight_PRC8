int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nSet=GetLocalInt(oArea,"EVADEOFF");

 if (nSet==TRUE)
  return TRUE;

 return FALSE;
}
