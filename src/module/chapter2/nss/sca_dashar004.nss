void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("guardnote001",oPC);
 CreateItemOnObject("grdglmrod001",oPC);
 CreateItemOnObject("trueseegem001",oPC);
 SetMapPinEnabled(GetObjectByTag("wp_tgdoornote001"),1);
 SetLocalInt(OBJECT_SELF,"RNOTE",FALSE);
}
