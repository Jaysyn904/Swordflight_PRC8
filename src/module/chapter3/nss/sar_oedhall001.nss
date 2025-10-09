#include "prc_inc_racial"

void main()
{
 object oPC=GetEnteringObject();
 int nRace=MyPRCGetRacialType(oPC);
 int nXP=GetJournalQuestExperience("j_swrtrs");
 int nLevel=GetHitDice(oPC);
 int nReward=(nXP*5)/nLevel;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oGolA=GetObjectByTag("dgolem101");
 object oGolB=GetObjectByTag("dgolem102");
 object oGolC=GetObjectByTag("dgolem103");
 object oGolD=GetObjectByTag("dgolem104");
 object oGolE=GetObjectByTag("dgolem105");
 object oGolF=GetObjectByTag("dgolem106");
 /*int nGhostA=GetLocalInt(OBJECT_SELF,"DGHOST101");
 int nGhostB=GetLocalInt(OBJECT_SELF,"DGHOST102");
 int nGhostC=GetLocalInt(OBJECT_SELF,"DGHOST103");
 int nGhostD=GetLocalInt(OBJECT_SELF,"DGHOST104");
 int nGhostE=GetLocalInt(OBJECT_SELF,"DGHOST105");
 int nGhostF=GetLocalInt(OBJECT_SELF,"DGHOST106");
 int nGhostG=GetLocalInt(OBJECT_SELF,"DGHOST107");
 int nGhostH=GetLocalInt(OBJECT_SELF,"DGHOST108");
 location lGhostA=GetLocation(GetObjectByTag("wp_dwarfbone101"));
 location lGhostB=GetLocation(GetObjectByTag("wp_dwarfbone102"));
 location lGhostC=GetLocation(GetObjectByTag("wp_dwarfbone103"));
 location lGhostD=GetLocation(GetObjectByTag("wp_dwarfbone104"));
 location lGhostE=GetLocation(GetObjectByTag("wp_dwarfbone105"));
 location lGhostF=GetLocation(GetObjectByTag("wp_dwarfbone106"));
 location lGhostG=GetLocation(GetObjectByTag("wp_dwarfbone107"));
 location lGhostH=GetLocation(GetObjectByTag("wp_dwarfbone108"));*/

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   AddJournalQuestEntry("j_swrtrs",2,oPC);
   SendMessageToPC(oPC,"You explorations have brought you to an interesting new area.");
   GiveXPToCreature(oPC,nReward);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (nRace==RACIAL_TYPE_DWARF)
    {
     SetIsTemporaryFriend(oPC,oGolA);
     SetIsTemporaryFriend(oPC,oGolB);
     SetIsTemporaryFriend(oPC,oGolC);
     SetIsTemporaryFriend(oPC,oGolD);
     SetIsTemporaryFriend(oPC,oGolE);
     SetIsTemporaryFriend(oPC,oGolF);
    }
  }


   /*if (nGhostA==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostA,FALSE,"dwarfghost101");
     SetLocalInt(OBJECT_SELF,"DGHOST101",1);
    }

   if (nGhostB==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostB,FALSE,"dwarfghost102");
     SetLocalInt(OBJECT_SELF,"DGHOST102",1);
    }

   if (nGhostC==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostC,FALSE,"dwarfghost103");
     SetLocalInt(OBJECT_SELF,"DGHOST103",1);
    }

   if (nGhostD==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostD,FALSE,"dwarfghost104");
     SetLocalInt(OBJECT_SELF,"DGHOST104",1);
    }

   if (nGhostE==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostE,FALSE,"dwarfghost105");
     SetLocalInt(OBJECT_SELF,"DGHOST105",1);
    }

   if (nGhostF==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostF,FALSE,"dwarfghost106");
     SetLocalInt(OBJECT_SELF,"DGHOST106",1);
    }

   if (nGhostG==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostG,FALSE,"dwarfghost107");
     SetLocalInt(OBJECT_SELF,"DGHOST107",1);
    }

   if (nGhostH==0)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"dwarfghost001",lGhostH,FALSE,"dwarfghost108");
     SetLocalInt(OBJECT_SELF,"DGHOST108",1);
    }*/

}
