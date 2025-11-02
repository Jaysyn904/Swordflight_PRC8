void main()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (fQuest==2.2)
  SpeakString("You should probably make sure you have done everything necessary here before going on.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
