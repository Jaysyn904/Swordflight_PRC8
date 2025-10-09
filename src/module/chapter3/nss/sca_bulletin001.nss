void main()
{
 object oNote=GetObjectByTag("wp_thorl001");
 object oThorl=GetObjectByTag("thorl001");

 SetMapPinEnabled(oNote,1);
 SetLocalInt(oThorl,"PCTALK",2);
}
