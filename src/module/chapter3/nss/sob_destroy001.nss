//1)drops craft components (as per x2_o2_dead or x2_door_death)
//2)adjusts alignment of destroying PC
//Place in OnDeath slot of a placeable or door
#include "x2_inc_compon"

void main()
{
     craft_drop_placeable();
     object oPC=GetLastKiller();
     string sArea=GetTag(GetArea(OBJECT_SELF));
     int nAsc=GetAssociateType(oPC);
     int nVandal=GetLocalInt(GetModule(),"WRVANDAL")+1;

     if (nAsc != ASSOCIATE_TYPE_NONE)
     {
     //The master is responsible for the actions of his associates.
      oPC=GetMaster(oPC);
     }

     //Take note if PC destroys property in the Winsome Repose Inn to open possibility of paying for damages
     if (GetIsPC(oPC) && GetStringLeft(sArea,8)=="ar_wrinn")
      {
       SetCustomToken(66114,IntToString((nVandal)*50));
       SetLocalInt(GetModule(),"WRVANDAL",nVandal);

       if (GetAlignmentGoodEvil(oPC)!=ALIGNMENT_EVIL)
        {
         AddJournalQuestEntry("j_restitution",1,oPC);
        }
      }

     if (GetIsPC(oPC) && GetAlignmentLawChaos(oPC)==ALIGNMENT_LAWFUL)
      {
       AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
      }

     if (GetIsPC(oPC) && GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
     {
      AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
      FloatingTextStringOnCreature("You have vandalized something.",oPC);
     }

     else if (GetIsPC(oPC))
     {
      AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
      FloatingTextStringOnCreature("You have vandalized something.",oPC);
     }

   //Have guards react to vandalism that they notice
     if (GetIsPC(oPC) && GetArea(oPC)==GetArea(OBJECT_SELF))
      {
       SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);
       SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);
      }

}
