void main()
{
 object oPC=GetPCSpeaker();
 location lDest=GetLocation(GetObjectByTag("wp_thorl006"));
 string sArea=GetTag(GetArea(oPC));
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 object oMod=GetModule();
 int nCount=GetLocalInt(oMod,"RNDAMBUSH");
 location lAmbush;
 int nRnd=d10()+nCount;
 int nTime=Random(5)+5;

 if (nDir==1)
  lAmbush=GetLocation(GetObjectByTag("wp_rndfarmS004"));

 else if (nDir==2)
  lAmbush=GetLocation(GetObjectByTag("wp_rndfarmW004"));

 else if (nDir==3)
  lAmbush=GetLocation(GetObjectByTag("wp_rndfarmE004"));

 else if (nDir==4)
  lAmbush=GetLocation(GetObjectByTag("wp_rndfarmN004"));

 if (nRnd < 6 && sArea != "ar_rndfarm004")
  {
   AssignCommand(oPC,JumpToLocation(lAmbush));

   if (nCount < 4)
    SetLocalInt(oMod,"RNDAMBUSH",nCount+1);
  }

 else
  {
   SetTime(GetTimeHour(),GetTimeMinute()+nTime,GetTimeSecond(),GetTimeMillisecond());
   AssignCommand(oPC,JumpToLocation(lDest));
  }
}
