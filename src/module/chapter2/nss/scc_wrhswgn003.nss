int StartingConditional()
{
 int nCheck=GetLocalInt(OBJECT_SELF,"DIRECT");

 if (nCheck==TRUE)
  return TRUE;

 return FALSE;
}
