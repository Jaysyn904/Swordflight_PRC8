void main()
{
 object oGuard=GetNearestObjectByTag("carguard001");
 object oCap=GetNearestObjectByTag("cartash001");

 ActionPauseConversation();
 AssignCommand(oGuard,ClearAllActions());
 AssignCommand(oGuard,ActionMoveToObject(oCap,TRUE));
 DelayCommand(4.0,ActionResumeConversation());
}
