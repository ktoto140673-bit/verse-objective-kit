using { /Verse.org/Simulation }

objective_status := enum:
    Pending
    Active
    Complete

objective_record := class:
    Id : string
    var Status : objective_status = objective_status.Pending

objective_tracker := class:
    var Records : [string]objective_record = map{}

    Register(Id : string) : logic =
        if (Records[Id]):
            return false
        if (set Records[Id] = objective_record{Id := Id}):
            return true
        return false

    Activate(Id : string) : logic =
        if (Record := Records[Id], Record.Status = objective_status.Pending):
            set Record.Status = objective_status.Active
            return true
        return false

    Complete(Id : string) : logic =
        if (Record := Records[Id], Record.Status = objective_status.Active):
            set Record.Status = objective_status.Complete
            return true
        return false

    GetStatus(Id : string) : ?objective_status =
        if (Record := Records[Id]):
            return option{Record.Status}
        return false
