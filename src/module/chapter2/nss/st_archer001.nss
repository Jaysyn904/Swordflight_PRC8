void main()
{
 object oEnter=GetEnteringObject();
 string sTag=GetTag(oEnter);
 object oOrcA=GetObjectByTag("bborcwar104");
 object oOrcB=GetObjectByTag("bborcwar204");
 object oJumpA=GetObjectByTag("wp_archerjump001");
 object oJumpB=GetObjectByTag("wp_archerjump002");
 object oMoveA=GetObjectByTag("wp_archermove001");
 object oMoveB=GetObjectByTag("wp_archermove002");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 if (GetObjectType(oEnter)==OBJECT_TYPE_CREATURE) //(GetIsPC(oEnter) || sTag=="hrangarak001" || sTag=="gunkruzelle001")
  {
   AssignCommand(oOrcA,JumpToObject(oJumpA));
   AssignCommand(oOrcB,JumpToObject(oJumpB));
   DelayCommand(1.5,AssignCommand(oOrcA,ActionMoveToObject(oMoveA)));
   DelayCommand(1.5,AssignCommand(oOrcB,ActionMoveToObject(oMoveB)));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
