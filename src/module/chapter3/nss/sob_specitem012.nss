void main()
{
 object oSelf=OBJECT_SELF;
 int nReady=GetLocalInt(oSelf,"READY");
 int nRndA=Random(2)+1;
 int nSkip=0;

 if (nReady==FALSE)
  return;

 if (d4()==4)
  CreateItemOnObject("nw_it_mpotion015",oSelf,nRndA); //Bull's Strength Potion

 else
  nSkip=nSkip+1;

 if (d4()==4)
  CreateItemOnObject("nw_it_mpotion014",oSelf,nRndA); //Cat's Grace

 else
  nSkip=nSkip+1;

 if (d4()==4)
  CreateItemOnObject("nw_it_mpotion013",oSelf,nRndA); //Endurance

 else
  nSkip=nSkip+1;

 if (d4()==4)
  CreateItemOnObject("nw_it_mpotion017",oSelf,nRndA); //Fox's Cunning

 else
  nSkip=nSkip+1;

 if (d4()==4)
  CreateItemOnObject("nw_it_mpotion018",oSelf,nRndA); //Owl's Wisdom

 else
  nSkip=nSkip+1;

 if (d4()==4)
  CreateItemOnObject("nw_it_mpotion010",oSelf,nRndA); //Eagle's Splendor

 else
  nSkip=nSkip+1;

 if (d4()==4)
  CreateItemOnObject("dthwardpot001",oSelf,nRndA); //Death Ward

 else
  nSkip=nSkip+1;

 if (d4()==4)
  CreateItemOnObject("freedompot001",oSelf,nRndA); //Freedom

 else
  nSkip=nSkip+1;

 if (d4()==4)
  CreateItemOnObject("lmndblnkpot001",oSelf,nRndA); //Lesser Mind Blank

 else
  nSkip=nSkip+1;

 if (d4()==4)
  CreateItemOnObject("hastepot001",oSelf,nRndA); //Enhanced Haste

 else
  nSkip=nSkip+1;

 if (nSkip==10)
  {
   CreateItemOnObject("nw_it_mpotion009",oSelf,nRndA); //Bless
   CreateItemOnObject("nw_it_mpotion016",oSelf,nRndA); //Aid
  }

 SetLocalInt(oSelf,"READY",FALSE);
}
