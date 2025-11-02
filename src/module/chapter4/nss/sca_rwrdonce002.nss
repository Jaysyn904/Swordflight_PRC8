void main()
{
 object oPC=GetPCSpeaker();
 int nReward=GetLocalInt(OBJECT_SELF,"MYXP");
 int nCount=GetLocalInt(OBJECT_SELF,"CONVCOUNT");

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",nCount);
}
