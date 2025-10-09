
void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,2+d3());
 CreateItemOnObject("nw_it_msmlmisc12",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
