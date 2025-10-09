void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetGoodEvilValue(oPC);
 int nBonus=(100-nAlign)/2;

 ExecuteScript("s_summon002",oPC);
 GiveXPToCreature(oPC,25+nBonus);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,3);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
