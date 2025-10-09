void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");

 if (GetAssociateType(oZar) == ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(OBJECT_SELF,oZar) > 10.0)
    {
     AssignCommand(oZar,JumpToObject(oPC));
    }

 CreateItemOnObject("airsceptre001",oPC);
 FloatingTextStringOnCreature("The strange elemental being greets you differently from what you have become accustomed to. It seems something unusual is afoot.",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"QUESTDONE",TRUE);
}
