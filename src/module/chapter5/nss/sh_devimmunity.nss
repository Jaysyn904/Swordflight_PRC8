//::///////////////////////////////////////////////
//:: Name Devastating Immunity
//:: FileName sh_devimmunity
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
Well, this is another method to get Devastating Critical Immunity. It uses Immortality so NPC will be immune to any other instant death effect as well. So this is useable only for bosses, who had immunity to every such effect.

Install:
1) Import my ERF file to your module.
2) Give your NPC Immortality.
3) Set up NPC's OnDamaged script to sh_devimmunity .
4) Done.

Note: It is possible to remake this immunity in way it don't break other instant death effect as Wail of Banshees, but it needs change to every death spell script.
I'll planing this so keep waiting!
*/
//:://////////////////////////////////////////////
//:: Created By: ShaDoOoW
//:: Created On: 2008-7-18
//:://////////////////////////////////////////////


void main()
{
 object oSelf = OBJECT_SELF;

 if(GetCurrentHitPoints(oSelf) == 1 && GetTotalDamageDealt() > 0)
  {
   SetImmortal(oSelf,FALSE);
   AssignCommand(GetLastDamager(oSelf),ApplyEffectToObject(DURATION_TYPE_INSTANT,SupernaturalEffect(EffectDeath()),oSelf));
  }

 else
  {
   ExecuteScript("nw_c2_default6",oSelf);
  }
}
