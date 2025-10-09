void main()
{
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");

 if (nQuest < 5)
  SpeakString("You need to head to the Zekar tower now, not wander aimlessly through the sewers.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
