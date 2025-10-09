void main()
{
 object oPC=GetPCSpeaker();
 int nRnd=Random(6);
 int nXP=32+d8();

 switch (nRnd)
  {
   case 0:
   CreateItemOnObject("stlnlotus001",oPC,1);
   break;

   case 1:
   CreateItemOnObject("stlnlotus001",oPC,2);
   break;

   case 2:
   CreateItemOnObject("stlnlotus001",oPC,3);
   break;

   case 3:
   CreateItemOnObject("stlnblade001",oPC);
   break;

   case 4:
   CreateItemOnObject("stlnring001",oPC);
   break;

   case 5:
   CreateItemOnObject("stlnnecklace001",oPC);
   break;
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 FloatingTextStringOnCreature("You have stolen some contraband.",oPC);
 GiveXPToCreature(oPC,nXP);
}
