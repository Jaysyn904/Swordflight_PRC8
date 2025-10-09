void main()
{
 object oEnter=GetEnteringObject();

 if (GetTag(oEnter)=="zarala001" && GetLocalInt(OBJECT_SELF,"ONCEDONE")==FALSE)
  {
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   AssignCommand(oEnter,SpeakString("How depressing. Everyone here is dead. I'll have to compose a suitable tribute for my fellow caravan defenders."));
  }
}
