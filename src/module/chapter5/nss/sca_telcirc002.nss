void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sTag=GetTag(GetArea(OBJECT_SELF));
 string sID=GetStringLeft(sTag,10);

 if (sID=="ar_dragons")
  SetLocalInt(GetModule(),"TELACTIVED",FALSE);

 else
  SetLocalInt(GetModule(),"TELACTIVEB",FALSE);

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,"You experiment with the device a bit.");
   GiveXPToCreature(oPC,40+d10());
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
