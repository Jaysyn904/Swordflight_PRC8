//Handles PC influencing Zarala to move closer to his beliefs (Good).

void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 int nZar=GetLocalInt(GetModule(),"ZARINFLUENCE");

 AdjustAlignment(oZar,ALIGNMENT_GOOD,2);
 SetLocalInt(GetModule(),"ZARINFLUENCE",nZar+2);
 GiveXPToCreature(oPC,25);
 FloatingTextStringOnCreature("You have influenced Zarala to move closer to your beliefs.",oPC);
 DelayCommand(1.0,FloatingTextStringOnCreature("Zarala's alignment has shifted 2 points towards good.",oPC));
}
