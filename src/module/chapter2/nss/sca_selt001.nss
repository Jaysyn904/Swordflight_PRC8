void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 location lMoveA=GetLocation(GetObjectByTag("wp_seltquest001"));
 location lMoveB=GetLocation(GetObjectByTag("wp_seltquest002"));
 location lMoveC=GetLocation(GetObjectByTag("wp_seltquest003"));
 location lMoveD=GetLocation(GetObjectByTag("wp_seltquest004"));
 int nRnd=d2();
 object oVandal=CreateObject(OBJECT_TYPE_CREATURE,"vandalmonk001",lMoveA);

 SetLocalInt(oMod,"SELTDIR",nRnd);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 FadeToBlack(oPC,FADE_SPEED_FAST);
 AssignCommand(oPC,SetCameraFacing(350.0,2.0,75.0));
 ActionPauseConversation();
 AssignCommand(oVandal,ActionMoveToLocation(lMoveB));
 AssignCommand(oVandal,ActionMoveToLocation(lMoveC));
 DelayCommand(2.0,FadeFromBlack(oPC,FADE_SPEED_SLOW));
 DelayCommand(8.0,ActionResumeConversation());
}
