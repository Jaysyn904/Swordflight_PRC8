void main()
{
 object oDoor=GetObjectByTag("dr_cmnrhome029");
 object oNote=GetObjectByTag("wp_bsmntnote001");

 SetMapPinEnabled(oNote,1);
 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
