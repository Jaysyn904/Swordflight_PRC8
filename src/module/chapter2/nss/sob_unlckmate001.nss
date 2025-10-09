void main()
{
 string sTagA=GetTag(OBJECT_SELF);
 int nLength=GetStringLength(sTagA);
 string sTagB=GetStringLeft(sTagA,nLength-3);
 object oMate=GetObjectByTag(sTagB+"101");

 SetLocked(oMate,FALSE);
}
