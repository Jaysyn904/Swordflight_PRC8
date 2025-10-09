void main()
{
 object oPC=GetPCSpeaker();
 object oNote=GetObjectByTag("wp_rsinn001");

 CreateItemOnObject("rsinnkey001",oPC);
 SetMapPinEnabled(oNote,1);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
