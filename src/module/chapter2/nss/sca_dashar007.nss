void main()
{
 object oPC=GetPCSpeaker();
 int nReward=GetJournalQuestExperience("j_dthshdw");
 int nBounty=GetLocalInt(GetModule(),"BOUNTYHUNT")+1;

 if (GetTag(OBJECT_SELF)=="dashar001")
    GiveGoldToCreature(oPC,1200);

   else
    GiveGoldToCreature(oPC,600);

 GiveXPToCreature(oPC,nReward/2);

 if (nBounty==3)
    {
     SendMessageToPC(oPC,"You are gaining quite a reputation as a bounty hunter.");
     GiveXPToCreature(oPC,150);
    }

 SetLocalInt(GetModule(),"BOUNTYHUNT",nBounty);
}
