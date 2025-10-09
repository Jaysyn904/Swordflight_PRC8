void main()
{
 object oPC=GetPCSpeaker();
 int nReward=80;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE2");

 if (nDone==TRUE)
  nReward=35;

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
