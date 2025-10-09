void main()
{
 object oPC=GetPCSpeaker();
 location lSelf=GetLocation(OBJECT_SELF);
 string sTag=GetLocalString(OBJECT_SELF,"MYSPAWN");
 int nHostile=GetLocalInt(OBJECT_SELF,"HOSTILE");
 int nXP=GetLocalInt(OBJECT_SELF,"MYREWARD");

 CreateObject(OBJECT_TYPE_CREATURE,sTag,lSelf);
 GiveXPToCreature(oPC,nXP);

 if (nHostile==TRUE)
  FloatingTextStringOnCreature("You cut the webbing away. Unfortunately, the occupant released is not friendly.",oPC);

 else
  FloatingTextStringOnCreature("You cut the webbing away, releasing the occupant.",oPC);

 SetPlotFlag(OBJECT_SELF,FALSE);
 DestroyObject(OBJECT_SELF,0.5);
}
