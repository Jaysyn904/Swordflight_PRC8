void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,120); //60
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
