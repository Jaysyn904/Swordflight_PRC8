int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nSet=GetLocalInt(oArea,"GOLEMOFF");

 if (nSet==FALSE)
  return TRUE;

 return FALSE;
}
