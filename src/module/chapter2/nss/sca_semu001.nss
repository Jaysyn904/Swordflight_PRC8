void main()
{
 object oPC=GetPCSpeaker();
 string sDeity=GetDeity(oPC);

 if (sDeity=="Talona")
  {
   CreateItemOnObject("nw_it_sparscr411",oPC,3);
   GiveXPToCreature(oPC,10+d10());
  }

 else
  {
   CreateItemOnObject("nw_it_sparscr411",oPC,2);
   GiveXPToCreature(oPC,d10());
  }
}
