void main()
{
 object oGish=GetNearestObjectByTag("Gidishnak01");
 object oPer=GetNearestObjectByTag("Peroibo01");

 AssignCommand(oGish,SetFacing(8.0));
 AssignCommand(oPer,SetFacing(188.0));
}
