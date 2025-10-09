void main()
{
 int nQuest=GetLocalInt(GetModule(),"GOBLINQUEST");

 if (nQuest < 1)
  {
   SpeakString("You should make sure all goblins in the village have been dealt with before going further.");
  }

 else
  {
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
