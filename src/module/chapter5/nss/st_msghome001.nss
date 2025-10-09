void main()
{
 object oEnter=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetTag(oEnter) != "zarala001")
  return;

 if (nDone==TRUE)
  return;

 switch (d2())
  {
   case 1:
   DelayCommand(4.0,AssignCommand(oEnter,SpeakString("This is just an ordinary home. I don't think there's really any reason for us to be here.")));
   break;

   case 2:
   DelayCommand(4.0,AssignCommand(oEnter,SpeakString("What are we doing here, anyway? Surely we don't have time to explore every house in the city?")));
   break;
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
