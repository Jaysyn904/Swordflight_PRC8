void main()
{
 object oPC=GetExitingObject();

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(OBJECT_SELF,"PCHERE",FALSE);
}
