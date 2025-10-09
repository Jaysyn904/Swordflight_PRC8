void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");

 GiveXPToCreature(oPC,60);
 SetLocalInt(OBJECT_SELF,"GOLDREWARD",nGold+2000);
}
