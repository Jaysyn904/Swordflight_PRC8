void main()
{
 object oPC=GetPCSpeaker();
 object oNote=GetObjectByTag("wp_kozquest002");

 SetMapPinEnabled(oNote,1);
 GiveXPToCreature(oPC,50);
}
