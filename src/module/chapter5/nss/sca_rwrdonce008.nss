void main()
{
 object oPC=GetPCSpeaker();
 int nReward=80;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE2");

 if (nDone==TRUE)
  return;

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);
}
