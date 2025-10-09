void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetGoodEvilValue(oPC);
 int nXP=25;

 AdjustAlignment(oPC,ALIGNMENT_GOOD,2);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 if (nAlign==100)
  {
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment: ");
   GiveXPToCreature(oPC,6);
  }
}
