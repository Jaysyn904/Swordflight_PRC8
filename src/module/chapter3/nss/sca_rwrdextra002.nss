void main()
{
 object oPC=GetPCSpeaker();
 int nBase=GetLocalInt(OBJECT_SELF,"GOLDREWARD");
 int nBonus=nBase/4;
 int nReward=nBase+nBonus;

 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"GOLDREWARD",nReward);
}
