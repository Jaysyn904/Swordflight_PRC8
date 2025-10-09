void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==TRUE)
  return;

 GiveXPToCreature(oPC,150);
 SendMessageToPC(oPC,"You have passed the test of speed.");
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
