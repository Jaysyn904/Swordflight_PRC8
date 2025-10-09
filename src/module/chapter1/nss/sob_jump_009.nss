void main()
{
 object oPC=GetClickingObject();
 object oJump=GetObjectByTag("DST_sewerdoor002");
 object oBunglo=GetObjectByTag("bofmer002");
 object oBJump=GetObjectByTag("bunglopt003");
 int nFollow=GetLocalInt(oBunglo,"FOLLOW");

 if (GetIsInCombat(oPC))
  {
   FloatingTextStringOnCreature("You should resolve any combat before leaving the area.",oPC);
  }

 else if (GetIsPossessedFamiliar(oPC))
  {
   FloatingTextStringOnCreature("A good familiar should not abandon his master in the sewers.",oPC);
  }

 else
  {
   AssignCommand(oPC,JumpToObject(oJump));

   if (!GetIsDead(oBunglo) && nFollow==1)
    {
     SetLocalInt(oBunglo,"FOLLOW",2);
     AssignCommand(oBunglo,ClearAllActions());
     AssignCommand(oBunglo,ActionJumpToObject(oBJump));
     DelayCommand(4.0,SignalEvent(oBunglo,EventUserDefined(100)));
    }
  }
}
