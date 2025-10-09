void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nRnd=Random(6)+1;
 int nXP=d10()+25;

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

 CreateItemOnObject("vigrune001",oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(oArea,"BATREWARDDONE",TRUE);
}
