//::///////////////////////////////////////////////
//:: Name x2_def_spellcast
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
    Default On Spell Cast At script
*/
//:://////////////////////////////////////////////
//:: Created By: Keith Warner
//:: Created On: June 11/03
//:://////////////////////////////////////////////

void main()
{

    //--------------------------------------------------------------------------
    // GZ: 2003-10-16
    // Make Plot Creatures Ignore Attacks
    //--------------------------------------------------------------------------
    if (GetPlotFlag(OBJECT_SELF))
    {
        return;
    }

    object oPC=GetLastSpellCaster();

    if (GetLastSpell() == SPELL_RAISE_DEAD || GetLastSpell()  == SPELL_RESURRECTION && GetIsDead(OBJECT_SELF))
     {
      if (GetLocalInt(OBJECT_SELF,"RAISED") < 1 && GetIsPC(oPC))
       {
        SendMessageToPC(oPC,"You have raised a fallen adventurer.");
        GiveXPToCreature(oPC,60+d10(4));
        SetLocalInt(OBJECT_SELF,"RAISED",1);
       }
     }

    else
    //--------------------------------------------------------------------------
    // Execute old NWN default AI code
    //--------------------------------------------------------------------------
    ExecuteScript("sk_spllcst001", OBJECT_SELF);
}
