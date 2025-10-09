void main()
{
 object oPC=GetEnteringObject();
 int nStair=GetLocalInt(OBJECT_SELF,"STAIR");
 string sType;

 if (nStair==TRUE)
  sType="stairway";

 else
  sType="corridor";

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("Collapsed rubble has rendered this "+sType+" impassable."));
  }
}
