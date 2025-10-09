void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
