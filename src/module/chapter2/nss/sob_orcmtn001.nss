void main()
{
 int nQuest=GetLocalInt(GetModule(),"MMORCQUEST");

 if (nQuest < 2)
  {
   SpeakString("You can see Fort Akhaz in the distance, with a huge force of orcs surrounding it, but it is not yet time to assail them. It would be suicidal to continue in this direction without first doing more to thin out the orc horde.");
  }

 else
  {
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
