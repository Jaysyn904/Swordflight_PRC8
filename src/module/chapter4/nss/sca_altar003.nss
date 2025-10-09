void main()
{
 object oPC=GetPCSpeaker();
 object oStain=GetObjectByTag("pl_altarstain101");
 int nAlign=GetGoodEvilValue(oPC);

 if (nAlign==100)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);

 DestroyObject(oStain);
 GiveXPToCreature(oPC,50);
}
