void main()
{
 object oPC=GetClickingObject();
 object oMod=GetModule();
 //int nBig=GetLocalInt(GetModule(),"BIGQUEST");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),3));
 //object oMoveA=GetObjectByTag("wp_zmaze001");
 //object oMoveB=GetObjectByTag("wp_zmaze002");
 object oMoveC=GetObjectByTag("wp_zmaze004");
 object oMoveD=GetObjectByTag("wp_zmaze005");
 object oMoveE=GetObjectByTag("wp_zmaze006");
 object oMoveF=GetObjectByTag("wp_zmaze007");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zorak");
 int nBig=GetLocalInt(GetModule(),"BIGQUEST");

 if (nQuest < 2)
  SpeakString("You should speak with Zorak before proceeding further.");

 else if (nID==267)
  ExecuteScript("s_transition001",OBJECT_SELF);
  //AssignCommand(oPC,JumpToObject(oMoveA));

 else if (nID==268)
  ExecuteScript("s_transition001",OBJECT_SELF);
  //AssignCommand(oPC,JumpToObject(oMoveB));

 else if (nID==269)
  ExecuteScript("s_transition001",OBJECT_SELF);

 else if (nID==270)
  ExecuteScript("s_transition001",OBJECT_SELF);

 else if (nID==266 && nBig==TRUE)
  AssignCommand(oPC,JumpToObject(oMoveC));

 else if (nID==266)
  AssignCommand(oPC,JumpToObject(oMoveE));

 else if (nID==265 && nBig==TRUE)
  AssignCommand(oPC,JumpToObject(oMoveD));

 else if (nID==265)
  AssignCommand(oPC,JumpToObject(oMoveF));
}
