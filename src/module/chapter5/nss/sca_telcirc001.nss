void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sTag=GetTag(GetArea(OBJECT_SELF));
 string sID=GetStringLeft(sTag,10);

 if (sID=="ar_dragons")
  SetLocalInt(GetModule(),"TELACTIVED",TRUE);

 else
  SetLocalInt(GetModule(),"TELACTIVEB",TRUE);

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,150);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
