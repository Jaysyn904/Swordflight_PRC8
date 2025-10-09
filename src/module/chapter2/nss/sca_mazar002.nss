void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_mazar001");

 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 GiveXPToCreature(oPC,30+d10());
}
