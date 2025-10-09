void main()
{
 object oDoor=GetObjectByTag("dr_wrinn011");
 object oNote=GetObjectByTag("wp_innroom002");

 SetPlotFlag(oDoor,FALSE);
 SetLockKeyRequired(oDoor,FALSE);
 SetLocalInt(oDoor,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetMapPinEnabled(oNote,1);
}
