//Create some minor gems on the creature as loot.

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oSelf=OBJECT_SELF;
 int nRnd=Random(100)+1;
 object oGem;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRnd > 99)
   {
    oGem=CreateItemOnObject("nw_wswmdg004"); //Ice Talon
    SetDroppableFlag(oGem,TRUE);
   }

  else if (nRnd > 95)
   {
    oGem=CreateItemOnObject("nw_it_gem005"); //Diamond
    SetDroppableFlag(oGem,TRUE);
   }

  else if (nRnd > 88)
   {
    oGem=CreateItemOnObject("nw_it_gem008"); //Sapphire
    SetDroppableFlag(oGem,TRUE);
   }

  else if (nRnd > 74)
   {
    oGem=CreateItemOnObject("x1_it_msmlmisc01"); //Coldstone
    SetDroppableFlag(oGem,TRUE);
   }

 }
}
