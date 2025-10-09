int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nInfo=GetLocalInt(oArea,"INFODONE");

 if (nInfo==1)
  return TRUE;

 return FALSE;
}
