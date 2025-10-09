int StartingConditional()
{
 int nBack=GetLocalInt(OBJECT_SELF,"BACKCHECK");

 if (nBack==TRUE)
  return TRUE;

 return FALSE;
}
