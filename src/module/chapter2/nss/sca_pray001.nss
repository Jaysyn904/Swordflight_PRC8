//Praying Animation
void main()
{
 object oPC=GetPCSpeaker();

 AssignCommand(oPC, ActionPlayAnimation(ANIMATION_LOOPING_MEDITATE, 1.0, 5.5));

 if (GetIsObjectValid(oPC))
  DelayCommand(6.0,ExecuteScript("sca_pray001",OBJECT_SELF));
}
