void main()
{
 object oPC=GetPCSpeaker();
 object oHenchA=GetObjectByTag("zarala001");
 object oNoob=GetObjectByTag("noober001");
 object oMoveA=GetObjectByTag("wp_introspwn001");

 if (GetAssociateType(oHenchA) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oHenchA) > 10.0)
    {
     AssignCommand(oHenchA,JumpToObject(oPC));
    }

 ActionPauseConversation();
 AssignCommand(oNoob,ActionMoveToObject(oMoveA));
 DelayCommand(3.0,ActionResumeConversation());
}
