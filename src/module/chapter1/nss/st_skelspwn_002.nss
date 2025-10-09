//Causes nearby piles of bones to turn into skeletons when PC enters trigger.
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
 object oSkelA=GetNearestObjectByTag("bonepile301");
 object oSkelB=GetNearestObjectByTag("bonepile302");
 object oSkelC=GetNearestObjectByTag("bonepile303");
 location lSkelA=GetLocation(oSkelA);
 location lSkelB=GetLocation(oSkelB);
 location lSkelC=GetLocation(oSkelC);
 effect eSkel=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 int nDone=GetLocalInt(GetArea(oSkelA),"SKELSPWN");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   DelayCommand(0.3,ActionCreate("skelwarrior001", lSkelA, oPC));
   DelayCommand(0.3,ActionCreate("skeleton004", lSkelB, oPC));
   DelayCommand(0.3,ActionCreate("skeleton004", lSkelC, oPC));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eSkel, lSkelA);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eSkel, lSkelB);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eSkel, lSkelC);
   SetLocalInt(GetArea(oSkelA),"SKELSPWN",TRUE);
   SetPlotFlag(oSkelA, FALSE);
   SetPlotFlag(oSkelB, FALSE);
   SetPlotFlag(oSkelC, FALSE);
   DestroyObject(oSkelA, 0.5);
   DestroyObject(oSkelB, 0.5);
   DestroyObject(oSkelC, 0.5);
  }
}
