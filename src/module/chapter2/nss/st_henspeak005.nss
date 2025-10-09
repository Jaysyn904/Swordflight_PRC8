void main()
{
 object oPC=GetEnteringObject();
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");


 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oKel,SpeakString("An odd place, this, with natural and worked caves running together. I wonder if it is something the aranea are in the process of constructing, or an old ruin they discovered and occupied?"));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsObjectValid(oBar) && !GetIsDead(oBar)&& GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN)
    {
     DelayCommand(3.0,AssignCommand(oBar,SpeakString("Stonework looks human-made to me, so my guess is it's an old ruin.")));
    }
  }

 else if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oChel,SpeakString("Strange place, here, with natural and worked caves running together. Wonder if it's something the aranea are building, or an old ruin they found and took over?"));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsObjectValid(oBar) && !GetIsDead(oBar)&& GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN)
    {
     DelayCommand(3.0,AssignCommand(oBar,SpeakString("Stonework looks human-made to me, so my guess is it's an old ruin.")));
    }
  }
}
