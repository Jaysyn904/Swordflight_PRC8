void main()
{
 string sNote=GetLocalString(OBJECT_SELF,"MYNOTE");
 object oNote=GetObjectByTag(sNote);

 SetMapPinEnabled(oNote,1);
}
