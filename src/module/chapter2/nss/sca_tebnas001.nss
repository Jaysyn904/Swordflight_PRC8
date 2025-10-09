void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,50);
 CreateItemOnObject("nw_it_mpotion012",oPC,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
