void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC, 10);
 CreateItemOnObject("nw_it_mpotion001", oPC, 1);
 CreateItemOnObject("nw_it_mpotion020", oPC, 1);
}
