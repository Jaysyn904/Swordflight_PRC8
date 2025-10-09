//Causes piles of bones to turn into skeleton archers when PC enters trigger.
//Bioware's "nw_o2_skeleton" formed the basis for this script.

//#include "nw_i0_generic"

void ActionCreate(string sCreature, location lLoc, object oTarget)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
 //DetermineCombatRound(oTarget);
}

void main()
{
 object oPC=GetEnteringObject();
 object oSkelA=GetNearestObjectByTag("bonepile101");
 object oSkelB=GetNearestObjectByTag("bonepile102");
 location lSkelA=GetLocation(oSkelA);
 location lSkelB=GetLocation(oSkelB);
 effect eSkel=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 int nDone=GetLocalInt(GetArea(oSkelA),"SKELSPWN");


 if (GetIsPC(oPC) && nDone==FALSE)
  {
   DelayCommand(0.3,ActionCreate("skeleton004", lSkelA, oPC));
   DelayCommand(0.3,ActionCreate("skeleton004", lSkelB, oPC));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eSkel, lSkelA);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eSkel, lSkelB);
   SetLocalInt(GetArea(oSkelA),"SKELSPWN",TRUE);
   SetPlotFlag(oSkelA, FALSE);
   SetPlotFlag(oSkelB, FALSE);
   DestroyObject(oSkelA, 0.5);
   DestroyObject(oSkelB, 0.5);
  }
}
