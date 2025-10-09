void main()
{
 object oPC=GetPCSpeaker();

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
 AssignCommand(oPC,ClearAllActions());
 AssignCommand(oPC,ActionAttack(OBJECT_SELF));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 DelayCommand(2.0,FloatingTextStringOnCreature("Your attack passes through the ghost without effect. It appears you cannot harm him.",oPC));
}
