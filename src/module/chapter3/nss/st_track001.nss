//pl_tracksx001
void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oTrack=GetNearestObjectByTag("pl_tracksx001");
 location lTrack=GetLocation(oTrack);

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lTrack);
 AssignCommand(oPC,SpeakString("You notice some tracks on the ground here."));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
