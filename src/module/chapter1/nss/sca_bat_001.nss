void main()
{
 object oPC=GetPCSpeaker();
 int nRnd=Random(2);

 GiveXPToCreature(oPC,25);

 switch (nRnd)
  {
   case 0:
   CreateItemOnObject("nw_it_gem007",oPC,2);
   CreateItemOnObject("nw_it_gem014",oPC,2);
   break;

   case 1:
   CreateItemOnObject("nw_it_gem007",oPC,1);
   CreateItemOnObject("nw_it_gem015",oPC,1);
   break;
  }
}
