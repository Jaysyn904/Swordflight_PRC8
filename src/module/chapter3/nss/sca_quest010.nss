void main()
{
 location lDrac=GetLocation(GetObjectByTag("wp_valkpt005"));
 object oZar=GetObjectByTag("zarala001");
 object oZarpt=GetObjectByTag("wp_vlightning002");

 ActionPauseConversation();
 AssignCommand(oZar,JumpToObject(oZarpt));
 CreateObject(OBJECT_TYPE_CREATURE,"krakach001",lDrac);
 SetLocalFloat(GetModule(),"MAINQUEST",3.3);
 DelayCommand(3.5,ActionResumeConversation());
}
