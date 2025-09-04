---------------------------------------------------------------------------------------------------
-- /me

-- Global configuration
Config = {
    language = 'en',
    color = { r = 230, g = 230, b = 230, a = 255 }, -- Text color
    font = 0, -- Text font
    time = 5000, -- Duration to display the text (in ms)
    scale = 0.5, -- Text scale
    dist = 250, -- Min. distance to draw 
}

-- Languages available
Languages = {
    ['en'] = {
        commandName = 'me',
        commandDescription = 'Display an action above your head.',
        commandSuggestion = {{ name = 'action', help = '"scratch his nose" for example.'}},
        prefix = 'the person '
    },
    ['fr'] = {
        commandName = 'me',
        commandDescription = 'Affiche une action au dessus de votre tête.',
        commandSuggestion = {{ name = 'action', help = '"se gratte le nez" par exemple.'}},
        prefix = 'l\'individu '
    },
    ['dk'] = {
        commandName = 'me',
        commandDescription = 'Viser en handling over hovedet.',
        commandSuggestion = {{ name = 'Handling', help = '"Tager en smøg op ad lommen" for eksempel.'}},
        prefix = 'Personen '
    },
}

---------------------------------------------------------------------------------------------------
-- Location de voiture 

Config.notif = 2 -- Type de notification 1 = ESX notification | 2 = OX notification


Config.location = {
    {
        id = "location1", -- Sequence of numbers or letters, must be unique for each location

        pos = { x = 239.92, y = -861.94, z = 29.75, h = 340.08 }, -- Position of the blip and the ped
        name = 'csb_car3guy1', -- Name of the ped
        blocking = true, -- true = ped is blocked | false = ped will move if hit
        invincible = true, -- true = ped is immortal | false = ped can die
        freeze = true, -- true = ped stays static | false = ped is not static

        icon = 'fa-solid fa-car-side', -- Interaction icon (see: https://fontawesome.com/search)
        titre = 'Car Rental', -- Name of the interaction
        distance = 2.5, -- Distance at which interaction is possible

        posspawn = { x = 240.92, y = -859.09, z = 29.60, h = 248.83 }, -- Vehicle spawn position
        tempslocation = 30000, -- Rental time in milliseconds

        blip = {
            sprite = 464, -- Blip icon: https://docs.fivem.net/docs/game-references/blips/
            scale = 0.8, -- Blip size
            colour = 11, -- Blip color: https://docs.fivem.net/docs/game-references/blips/
            name = "Vehicle Rental", -- Blip name
        },

        vehicle = {
            {
                label = "Faggio", -- Menu name
                vehicule = "faggio", -- Vehicle name
                description = "You can rent a Faggio for: $20", -- Menu description
                prix = 20, -- Vehicle price
                image = "https://docs.fivem.net/vehicles/faggio.webp", -- Vehicle image
            },
            {
                label = "Sultan", -- Menu name
                vehicule = "sultan", -- Vehicle name
                description = "You can rent a Sultan for: $300", -- Menu description
                prix = 300, -- Vehicle price
                image = "https://www.grandtheftauto5.fr/images/vehicules/hd2020/sultan.jpg", -- Vehicle image
            },
        }
    },  
    {
        id = "location2", -- Sequence of numbers or letters, must be unique for each location

        pos = { x = 1894.66, y = 3715.32, z = 32.75, h = 124.56 }, -- Position of the blip and the ped
        name = 'csb_car3guy1',
        blocking = true,
        invincible = true,
        freeze = true,

        icon = 'fa-solid fa-car-side',
        titre = 'Car Rental',
        distance = 2.5,

        posspawn = { x = 1890.39, y = 3712.03, z = 32.85, h = 213.11 },
        tempslocation = 30000,

        blip = {
            sprite = 464,
            scale = 0.8,
            colour = 11,
            name = "Vehicle Rental",
        },

        vehicle = {
            {
                label = "Faggio",
                vehicule = "faggio",
                description = "You can rent a Faggio for: $20",
                prix = 20,
                image = "https://docs.fivem.net/vehicles/faggio.webp",
            },
            {
                label = "Sultan",
                vehicule = "sultan",
                description = "You can rent a Sultan for: $300",
                prix = 300,
                image = "https://www.grandtheftauto5.fr/images/vehicules/hd2020/sultan.jpg",
            },
        }
    },
    {
        id = "location3",

        pos = { x = 1702.86, y = 4917.30, z = 42.22, h = 145.94 },
        name = 'csb_car3guy1',
        blocking = true,
        invincible = true,
        freeze = true,

        icon = 'fa-solid fa-car-side',
        titre = 'Car Rental',
        distance = 2.5,

        posspawn = { x = 1691.52, y = 4916.34, z = 42.08, h = 64.46 },
        tempslocation = 30000,

        blip = {
            sprite = 464,
            scale = 0.8,
            colour = 11,
            name = "Vehicle Rental",
        },

        vehicle = {
            {
                label = "Faggio",
                vehicule = "faggio",
                description = "You can rent a Faggio for: $20",
                prix = 20,
                image = "https://docs.fivem.net/vehicles/faggio.webp",
            },
            {
                label = "Sultan",
                vehicule = "sultan",
                description = "You can rent a Sultan for: $300",
                prix = 300,
                image = "https://www.grandtheftauto5.fr/images/vehicules/hd2020/sultan.jpg",
            },
        }
    },
    {
        id = "location3", -- (Note: duplicate ID, should probably be changed to "location4")

        pos = { x = -269.99, y = 6073.13, z = 31.46, h = 182.81 },
        name = 'csb_car3guy1',
        blocking = true,
        invincible = true,
        freeze = true,

        icon = 'fa-solid fa-car-side',
        titre = 'Car Rental',
        distance = 2.5,

        posspawn = { x = -267.79, y = 6067.05, z = 31.46, h = 123.57 },
        tempslocation = 30000,

        blip = {
            sprite = 464,
            scale = 0.8,
            colour = 11,
            name = "Vehicle Rental",
        },

        vehicle = {
            {
                label = "Faggio",
                vehicule = "faggio",
                description = "You can rent a Faggio for: $20",
                prix = 20,
                image = "https://docs.fivem.net/vehicles/faggio.webp",
            },
            {
                label = "Sultan",
                vehicule = "sultan",
                description = "You can rent a Sultan for: $300",
                prix = 300,
                image = "https://www.grandtheftauto5.fr/images/vehicules/hd2020/sultan.jpg",
            },
        }
    },
}


---------------------------------------------------------------------------------------------------
-- Weather

Config.adminweather = { -- Rank required to access the commands
    --'owner', 
    'admin',
    'modo'
}

