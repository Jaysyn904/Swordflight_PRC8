void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 int nRewardA=GetLocalInt(oSelf,"GOLDREWARD");
 int nRewardB=nRewardA/10;

 GiveXPToCreature(oPC,60);
 SetLocalInt(oSelf,"GOLDREWARD",nRewardA+nRewardB);
}
