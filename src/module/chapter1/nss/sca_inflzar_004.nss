//Handles PC influencing Zarala to move closer to his beliefs.

void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 int nZar=GetLocalInt(GetModule(),"ZARINFLUENCE");

 AdjustAlignment(oZar,ALIGNMENT_EVIL,3);
 SetLocalInt(GetModule(),"ZARINFLUENCE",nZar-3);
 GiveXPToCreature(oPC,30);
 FloatingTextStringOnCreature("You have influenced Zarala to move closer to your beliefs.",oPC);
 DelayCommand(1.0,FloatingTextStringOnCreature("Zarala's alignment has shifted 3 points towards evil.",oPC));
}
