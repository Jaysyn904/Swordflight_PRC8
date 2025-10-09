void main()
{
 object oPC=GetEnteringObject();
 int nStair=GetLocalInt(OBJECT_SELF,"STAIR");
 int nDoor=GetLocalInt(OBJECT_SELF,"DOORWAY");
 string sType;

 if (nStair==TRUE)
  sType="stairway";

 else if (nDoor==TRUE)
  sType="doorway";

 else
  sType="corridor";

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("Collapsed rubble has rendered this "+sType+" impassable."));
  }
}
