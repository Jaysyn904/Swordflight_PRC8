void main()
{
object oPC=GetEnteringObject();
object oArea=GetObjectByTag("ShiftingSands003");
int nRnd=d2();

if (GetIsPC(oPC) && GetLocalInt(oArea,"ZATPLOT") < 1)
 {
  SignalEvent(oArea,EventUserDefined(101));
  SetLocalInt(oArea,"ZATPLOT",1);
 }
}
