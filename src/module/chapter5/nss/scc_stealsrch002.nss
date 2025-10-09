int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nMurder=GetLocalInt(oArea,"MURDER");

 if (nMurder > 0)
  return TRUE;

 return FALSE;
}
