//Special OnDeath script for Asabi eggs.

//#include "x2_inc_compon"

void main()
{
     //craft_drop_placeable();
     object oPC=GetLastKiller();
     string sArea=GetTag(GetArea(OBJECT_SELF));
     int nAsc=GetAssociateType(oPC);
     object oAsabi=GetNearestObjectByTag("asabi008");

     if (nAsc != ASSOCIATE_TYPE_NONE)
     {
     //The master is responsible for the actions of his associates.
      oPC=GetMaster(oPC);
     }

     if (GetIsPC(oPC) && GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
     {
      AdjustAlignment(oPC,ALIGNMENT_EVIL,4);
      FloatingTextStringOnCreature("You have killed some baby asabi in their eggs.",oPC);
     }

     else if (GetIsPC(oPC))
     {
      AdjustAlignment(oPC,ALIGNMENT_EVIL,3);
      FloatingTextStringOnCreature("You have killed some baby asabi in their eggs.",oPC);
     }

   //Give PC small reward
     GiveXPToCreature(oPC,5);

   //Have Asabi react to the destruction

     if (GetIsObjectValid(oAsabi))
      {
       AdjustReputation(oPC,oAsabi,-100);
      }

     if (GetIsPC(oPC) && GetArea(oPC)==GetArea(OBJECT_SELF))
      {
       SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);
       SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);
      }

}
