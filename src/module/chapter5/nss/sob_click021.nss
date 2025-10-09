void main()
{
 object oPC=GetClickingObject();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (!GetIsPC(oPC))
  return;

 else
  {
   if (fQuest==1.8)
    {
     SpeakString("You need to find and slay Moguz in a timely fashion, while preventing his exit from the dead magic zone. It would not do to leave at this time.");
    }

   else
    ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
