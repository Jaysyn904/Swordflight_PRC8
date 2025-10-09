int StartingConditional()
{
 int nOcc=GetLocalInt(OBJECT_SELF,"OCCUPIED");

 if (nOcc==TRUE)
  return TRUE;

 return FALSE;
}
