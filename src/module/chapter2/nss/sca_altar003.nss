void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetGoodEvilValue(oPC);
 int nXP=25;

 if (nAlign==100)
  {
   nXP=35;
  }

 AdjustAlignment(oPC,ALIGNMENT_GOOD,2);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
