void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetGoodEvilValue(oPC);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 CreateItemOnObject("evilarmor005",oPC);
 GiveXPToCreature(oPC,50);
}
