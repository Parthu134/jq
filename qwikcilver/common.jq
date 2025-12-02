def success:
    (.code==200 and .status=="success"); 

def error:
    if (.code // null) !="success" then 
    {
        message: ((.code // "")|tostring) + " " + (.status // ""),
        description:
        if (.response|type)=="array" then 
            (.response|map(tostring)|join("\n"))
        else
            (.response // ""|tostring)
        end
    }
    else
        null
    end;    
    
def optional(key; val):
    if val==null or val=="" then 
        {}  
    else    
        {(key):val}     
    end;