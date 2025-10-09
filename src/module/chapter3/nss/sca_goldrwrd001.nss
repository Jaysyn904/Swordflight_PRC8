void main()
{
 object oPC=GetPCSpeaker();
 int nReward=GetLocalInt(OBJECT_SELF,"GOLDREWARD");

 GiveGoldToCreature(oPC,nReward);
}
