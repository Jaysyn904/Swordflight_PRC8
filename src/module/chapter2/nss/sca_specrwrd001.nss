void main()
{
 object oPC=GetPCSpeaker();
 int nRwrd=32+d8();

 GiveXPToCreature(oPC,nRwrd);
 GiveGoldToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
