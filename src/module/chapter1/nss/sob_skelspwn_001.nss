//Causes piles of bones to turn into a skeleton when event signaled.
//Bioware's "nw_o2_skeleton" formed the basis for this script.

//#include "nw_i0_generic"

void ActionCreate(string sCreature, location lLoc, object oTarget)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
 //DetermineCombatRound(oTarget); (This doesn't seem to work properly)
}

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oPC=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);
 string sCritter;
 int nSkelnum=GetLocalInt(OBJECT_SELF,"SKELNUM");
 effect eSkel=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 location lSelf=GetLocation(OBJECT_SELF);

 switch (nSkelnum)
  {
   case 1:
   sCritter="skelwarrior001";
   break;

   case 2:
   sCritter="skelmage001";
   break;

   case 3:
   sCritter="skelpriest001";
   break;

   case 4:
   sCritter="skeleton004";
   break;

   case 5:
   sCritter="skeleton001";
   break;
  }

 if (nUser==100)
  {
   DelayCommand(0.3,ActionCreate(sCritter,lSelf,oPC));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eSkel, lSelf);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF,0.5);
  }
}
