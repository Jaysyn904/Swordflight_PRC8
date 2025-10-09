void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,60);
 CreateItemOnObject("nw_it_mpotion002",oPC,2); //Cure Serious Wounds potion
 CreateItemOnObject("nw_it_mpotion013",oPC); //Endurance
 CreateItemOnObject("nw_it_mpotion014",oPC); //Cat's Grace
 CreateItemOnObject("nw_it_mpotion015",oPC); //Bull's Strength
 CreateItemOnObject("nw_it_mpotion016",oPC); //Aid
 CreateItemOnObject("nw_it_mpotion009",oPC); //Bless
}
