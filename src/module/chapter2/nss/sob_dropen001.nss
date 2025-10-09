void main()
{
 string sTag=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetObjectByTag(sTag);

 SetLocked(oDoor,FALSE);
}
