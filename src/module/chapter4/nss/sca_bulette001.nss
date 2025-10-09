void main()
{
 object oPC=GetPCSpeaker();
 int nXP=30+d6();

 GiveXPToCreature(oPC,nXP);
 CreateItemOnObject("nw_it_gem005",oPC);
 CreateItemOnObject("nw_it_gem009",oPC);
 CreateItemOnObject("nw_it_gem008",oPC,d3());
 CreateItemOnObject("nw_it_gem010",oPC,d3());
}
