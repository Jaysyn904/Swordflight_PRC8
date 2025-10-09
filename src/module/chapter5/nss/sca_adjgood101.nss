void main()
{
 object oPC = GetPCSpeaker();
 int nAlign=GetGoodEvilValue(oPC);

 if (nAlign==100)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
