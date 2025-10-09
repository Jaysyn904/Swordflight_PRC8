void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nEvil=100-nAlign;

 if (nAlign==ALIGNMENT_GOOD)
  AdjustAlignment(oPC,ALIGNMENT_EVIL,7);

 else if (nAlign==ALIGNMENT_NEUTRAL)
  AdjustAlignment(oPC,ALIGNMENT_EVIL,5);

 else
  AdjustAlignment(oPC,ALIGNMENT_EVIL,2);

 CreateItemOnObject("evilstaff001",oPC);
 GiveXPToCreature(oPC,25+nEvil);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
