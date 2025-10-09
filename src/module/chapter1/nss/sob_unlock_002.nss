//Gives PC experience for picking a lock.
//Also adjusts his alignment for illegitimate breaking and entering.

void main()
{
 object oPC=GetLastUnlocked();
 float fXP=IntToFloat(GetLockUnlockDC(OBJECT_SELF))/3;
 int nXP=FloatToInt(fXP);
 int nObj=GetObjectType(OBJECT_SELF);
 string sObj;

 switch (nObj)
  {
   case OBJECT_TYPE_DOOR:
    sObj="a place where you have no business.";
    break;
   case OBJECT_TYPE_PLACEABLE:
    sObj="something with which you have no business.";
    break;
  }


 if (GetIsPC(oPC))
  {
   GiveXPToCreature(oPC,nXP);
  }

 if (GetIsPC(oPC) && GetAlignmentLawChaos(oPC)==ALIGNMENT_LAWFUL)
     {
      AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
      FloatingTextStringOnCreature("You break into "+sObj,oPC);
     }
}
