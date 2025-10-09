//User-Defined Event for Displacer Beast
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nConceal=GetLocalInt(OBJECT_SELF,"CONCEALNUM");
 effect eConceal = EffectConcealment(nConceal, MISS_CHANCE_TYPE_NORMAL);
 eConceal = ExtraordinaryEffect(eConceal);
 int nRnd=Random(10)+1;
 int nDone=GetLocalInt(GetModule(),"DHIDEDONE");
 object oArea=GetArea(OBJECT_SELF);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eConceal,OBJECT_SELF);

   if (nDone==FALSE)
    {
     object oHide=CreateItemOnObject("displacehide001");
     SetDroppableFlag(oHide,TRUE);
     SetLocalInt(GetModule(),"DHIDEDONE",TRUE);
    }

   else if (nRnd > 7)
    {
     object oHide=CreateItemOnObject("displacehide001");
     SetDroppableFlag(oHide,TRUE);
    }
  }
}
