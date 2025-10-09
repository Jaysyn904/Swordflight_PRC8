void main()
{
object oPC=GetEnteringObject();

if (GetIsPC(oPC))
 {
  SetLocalInt(GetArea(OBJECT_SELF),"INVAULT",TRUE);
 }
}
