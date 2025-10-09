void main()
{
 object oPC=GetPCSpeaker();

 CreateItemOnObject("nw_it_mpotion002",oPC,3);  //Cure Serious Wounds
 CreateItemOnObject("nw_it_mpotion005",oPC,3);  //Barkskin
 GiveXPToCreature(oPC,75);
}
