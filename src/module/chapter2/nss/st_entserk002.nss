void main()
{
object oPC=GetExitingObject();

if (GetIsPC(oPC))
 {
  SetLocalInt(GetArea(OBJECT_SELF),"INVAULT",FALSE);
 }
}
