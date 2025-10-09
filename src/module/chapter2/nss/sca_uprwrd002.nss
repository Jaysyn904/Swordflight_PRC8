void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 int nRewardA=GetLocalInt(oSelf,"GOLDREWARD");
 int nRewardB=nRewardA/5;

 GiveXPToCreature(oPC,40);
 SetLocalInt(oSelf,"GOLDREWARD",nRewardA+nRewardB);
}
