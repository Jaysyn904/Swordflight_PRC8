void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 ActionPauseConversation();
 AssignCommand(oPC,PlayAnimation(ANIMATION_LOOPING_MEDITATE,1.0,6.0));
 GiveXPToCreature(oPC,nXP);
 DelayCommand(3.0,ActionResumeConversation());
}
