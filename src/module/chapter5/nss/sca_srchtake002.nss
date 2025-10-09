void main()
{
 object oPC=GetPCSpeaker();

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 FloatingTextStringOnCreature("You tried to steal something.",oPC);
}
