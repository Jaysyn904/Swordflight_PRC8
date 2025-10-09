void main()
{
 object oPC=GetExitingObject();
 int nStage=GetLocalInt(OBJECT_SELF,"STAGE");
 object oIram=GetObjectByTag("iram001");

 if (!GetIsPC(oPC))
  return;

 if (nStage==1)
  {
   AssignCommand(oIram,SpeakString("What are you doing? I said you were to remain motionless there! Perhaps you should just leave, since it seems you are not really interested in accepting my instruction."));
   SetLocalInt(oIram,"PCTALK",4);
   SetLocalInt(OBJECT_SELF,"STAGE",0);
  }
}
