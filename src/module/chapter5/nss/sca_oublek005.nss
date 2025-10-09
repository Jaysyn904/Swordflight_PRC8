void main()
{
 object oPC=GetPCSpeaker();
 object oNote=GetObjectByTag("wp_arcquest001");

 CreateItemOnObject("arckey001",oPC);
 SetMapPinEnabled(oNote,1);
 SetLocalInt(GetModule(),"DAERRAGH",1);
}
