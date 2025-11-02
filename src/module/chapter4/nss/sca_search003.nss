void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nRnd=Random(6)+1;
 int nXP=(200/nLevel)+20+d6();

 switch (nRnd)
  {
   case 1:
   CreateItemOnObject("nw_it_mneck013",oPC);
   break;

   case 2:
   CreateItemOnObject("nw_it_mneck017",oPC);
   break;

   case 3:
   CreateItemOnObject("nw_it_mring033",oPC);
   break;

   case 4:
   CreateItemOnObject("nw_it_mneck009",oPC);
   break;

   case 5:
   CreateItemOnObject("nw_it_mring015",oPC);
   break;

   case 6:
   CreateItemOnObject("glitnklace002",oPC);
   break;
  }

 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
