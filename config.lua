Config = {
    Debug = false,       -- true registers the admin test commands /koraped and /korapedmale
    Tails = true,        -- false turns off the tail props and their loop
    TailScan = 500,      -- ms between checks of who needs a tail
    TailRange = 80.0,    -- tails are only spawned for players this close
    Peds = {
        {
            Command = 'koraped',
            Model = `kora_ped`,
            TailModel = `kora_tail`, TailDict = 'kora_tail',
            Offset = vector3(0.0608, -0.1358, 0.0),  -- tail root from the pelvis bone
            NoLegIk = true,  -- her thigh/shin ratio makes leg IK snap the knee 9-15 degrees
        },
        {
            Command = 'korapedmale',
            Model = `kora_ped_male`,
            TailModel = `kora_tail_male`, TailDict = 'kora_tail_male',
            Offset = vector3(0.0150, -0.1150, -0.0050),
        },
    },
}
