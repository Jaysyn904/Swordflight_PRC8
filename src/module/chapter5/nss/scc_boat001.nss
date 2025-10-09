int StartingConditional()
{
 object oArea=GetObjectByTag("ar_darkcavern005"); //GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"BOATDONEONCE");

 if (nDone==TRUE)
  return TRUE;

 return FALSE;
}
