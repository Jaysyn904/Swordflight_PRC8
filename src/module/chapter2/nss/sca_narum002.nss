void main()
{
 object oPC=GetPCSpeaker();

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 GiveXPToCreature(oPC,25);
 GiveGoldToCreature(oPC,150+d12());
 SetLocalInt(OBJECT_SELF,"PCTALK",5);
}
