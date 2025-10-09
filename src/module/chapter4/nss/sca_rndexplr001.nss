void main()
{
 object oPC=GetPCSpeaker();
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 string sArea=GetTag(GetArea(oPC));
 string sID=GetStringRight(sArea,1);
 int nID=StringToInt(sID);
 int nRnd=Random(5)+1;
 object oJump;

 if (GetStringLeft(sArea,10)=="ar_rndcave")
  {
   if (nID==nRnd)  //&& sArea != "darkclmprt201")
    {
     nRnd=nRnd+1;
    }

   if (nRnd > 5)
    {
     nRnd=Random(4)+1;
    }
   }

 string sRnd=IntToString(nRnd);

 if (nDir==1)
  {
   oJump=GetObjectByTag("wp_rnddarkS00"+sRnd);
  }

 else if (nDir==2)
  {
   oJump=GetObjectByTag("wp_rnddarkW00"+sRnd);
  }

 else if (nDir==3)
  {
   oJump=GetObjectByTag("wp_rnddarkN00"+sRnd);
  }

 else if (nDir==4)
  {
   oJump=GetObjectByTag("wp_rnddarkE00"+sRnd);
  }

 SetLocalInt(GetModule(),"RNDCHECKA",FALSE);
 AssignCommand(oPC,JumpToObject(oJump));
 DelayCommand(3.0,FloatingTextStringOnCreature("You wander about the Underdark, eventually coming to this cave.",oPC));
}
