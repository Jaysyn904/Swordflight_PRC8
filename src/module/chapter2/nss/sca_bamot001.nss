void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_tmplqst001");
 object oNote=GetObjectByTag("wp_tqnote001");

 CreateItemOnObject("tqpackage001",oPC);
 SetLocalInt(oDoor,"PCTALK",1);
 SetMapPinEnabled(oNote,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
