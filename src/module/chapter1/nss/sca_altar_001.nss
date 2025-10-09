void main()
{
 object oPC=GetPCSpeaker();

 AdjustAlignment(oPC,ALIGNMENT_GOOD,2);
 GiveXPToCreature(oPC,15);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
