//Adjust PC's alignment for arguably justifiable theft
void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);

 //Not sure if this is actually necessary in this case
 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && nDone==FALSE)
  {
   if (nGood==ALIGNMENT_GOOD || nLaw==ALIGNMENT_LAWFUL)
    {
     AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
     FloatingTextStringOnCreature("You have stolen back some ill-gotten gains", oPC);
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
