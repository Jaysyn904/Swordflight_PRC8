void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,80); //60
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
