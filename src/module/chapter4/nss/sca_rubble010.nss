void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 location lDestA=GetLocation(GetObjectByTag("wp_blockskip102"));
 location lDestB=GetLocation(GetObjectByTag("wp_blockskip101"));
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nReward=nXP-nPenalty;

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 GiveXPToCreature(oPC,nReward);
 AssignCommand(oZar,JumpToLocation(lDestB));
 AssignCommand(oPC,JumpToLocation(lDestA));
 FloatingTextStringOnCreature("You easily navigate the waters in elemental form, swimming through a submerged tunnel and coming out on the other side of the rocks.",oPC);
}
