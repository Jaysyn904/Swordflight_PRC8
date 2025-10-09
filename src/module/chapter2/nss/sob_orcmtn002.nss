void main()
{
 int nQuest=GetLocalInt(GetModule(),"MMORCQUEST");

 if (nQuest < 1)
  {
   SpeakString("You should speak with the messenger from Fort Akhaz before going further.");
  }

 else
  {
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
