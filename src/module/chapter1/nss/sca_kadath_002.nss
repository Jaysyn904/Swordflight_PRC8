void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC, 30);
 CreateItemOnObject("nw_it_mpotion001", oPC, 1);
 CreateItemOnObject("nw_it_mpotion020", oPC, 1);
 CreateItemOnObject("nw_it_mpotion009", oPC, 1);
 CreateItemOnObject("nw_it_mpotion016", oPC, 1);
 CreateItemOnObject("nw_it_mpotion019", oPC, 1);
}
