#reloadable

import crafttweaker.item.IIngredient; 
import crafttweaker.item.IItemStack;
import crafttweaker.block.IBlockState;
import crafttweaker.data.IData;
import crafttweaker.player.IPlayer;
import crafttweaker.entity.IEntityLivingBase;
import crafttweaker.entity.IProjectile;
import mods.contenttweaker.Random;
import crafttweaker.events.IEventManager;
import crafttweaker.item.WeightedItemStack;
import mods.ctintegration.baubles.IBaubleInventory;
import mods.contenttweaker.Commands;



static ingredient1 as IIngredient = <contenttweaker:09_upper_blind_monarch>|<contenttweaker:10_upper_shapeshifter>|<contenttweaker:11_upper_winged_flower>|<contenttweaker:12_upper_headed_urn>|<contenttweaker:13_upper_veiled_shadow>|<contenttweaker:14_upper_imprisoned>|<contenttweaker:15_upper_beheaded>|<contenttweaker:16_upper_wandering_mind>|<contenttweaker:17_upper_throne>|<contenttweaker:18_upper_duel>|<contenttweaker:19_upper_maw>|<contenttweaker:20_upper_clover>|<contenttweaker:21_upper_velunith>|<contenttweaker:22_upper_clouded_wheel>|<contenttweaker:23_upper_inverted_knife>|<contenttweaker:24_upper_framed_hand>;
static ingredient3 as IIngredient = ingredient1;
static ingredient2 as IIngredient = <contenttweaker:01_lower_pillar>|<contenttweaker:02_lower_chain>|<contenttweaker:03_lower_crown>|<contenttweaker:04_lower_sun>|<contenttweaker:05_lower_great_moon>|<contenttweaker:06_lower_evenstar>|<contenttweaker:07_lower_crescent_moon>|<contenttweaker:08_lower_fallen_droplet>;

static crownBlockstates as IBlockState[] = [<blockstate:minecraft:wheat:age=7>, <blockstate:minecraft:carrots:age=7>, <blockstate:minecraft:potatoes:age=7>, <blockstate:minecraft:beetroots:age=3>, <blockstate:minecraft:nether_wart:age=3>, <blockstate:minecraft:melon_stem:age=7>, <blockstate:minecraft:pumpkin_stem:age=7>, <blockstate:minecraft:cocoa:age=2>, <blockstate:betterwithmods:hemp:age=7>, <blockstate:textiles:flax_crop:age=5>, <blockstate:textiles:raw_fibers:age=2>, <blockstate:rustic:tomato_crop:age=3>, <blockstate:rustic:chili_crop:age=3>, <blockstate:rustic:grape_stem:age=3>, <blockstate:rustic:grape_leaves:age=3>, <blockstate:rustic:aloe_vera:age=3>, <blockstate:rustic:blood_orchid:age=3>, <blockstate:rustic:chamomile:age=3>, <blockstate:rustic:cloudsbluff:age=3>, <blockstate:rustic:cohosh:age=3>, <blockstate:rustic:core_root:age=3>, <blockstate:rustic:deathstalk_mushroom:age=3>, <blockstate:rustic:ginseng:age=3>, <blockstate:rustic:horsetail:age=3>, <blockstate:rustic:marsh_mallow:age=3>, <blockstate:rustic:mooncap_mushroom:age=3>, <blockstate:rustic:wind_thistle:age=3>, <blockstate:rustic:wildberry_bush:berries=true>, <blockstate:growthcraft_hops:hops:age=3>, <blockstate:growthcraft_grapes:native_grape_vine0:age=1>, <blockstate:growthcraft_grapes:native_grape_vine1:age=1>, <blockstate:growthcraft_rice:ricecrop:age=7>, <blockstate:harvestcraft:pambarleycrop:age=3>, <blockstate:harvestcraft:pambeancrop:age=3>, <blockstate:harvestcraft:pamcorncrop:age=3>, <blockstate:harvestcraft:pamcottoncrop:age=3>, <blockstate:harvestcraft:pamflaxcrop:age=3>, <blockstate:harvestcraft:pamjutecrop:age=3>, <blockstate:harvestcraft:pamkenafcrop:age=3>, <blockstate:harvestcraft:pammilletcrop:age=3>, <blockstate:harvestcraft:pamoatscrop:age=3>, <blockstate:harvestcraft:pamquinoacrop:age=3>, <blockstate:harvestcraft:pamricecrop:age=3>, <blockstate:harvestcraft:pamryecrop:age=3>, <blockstate:harvestcraft:pamsisalcrop:age=3>, <blockstate:harvestcraft:pamsoybeancrop:age=3>, <blockstate:harvestcraft:pamartichokecrop:age=3>, <blockstate:harvestcraft:pamasparaguscrop:age=3>, <blockstate:harvestcraft:pambambooshootcrop:age=3>, <blockstate:harvestcraft:pambeetcrop:age=3>, <blockstate:harvestcraft:pambellpeppercrop:age=3>, <blockstate:harvestcraft:pambroccolicrop:age=3>, <blockstate:harvestcraft:pambrusselsproutcrop:age=3>, <blockstate:harvestcraft:pamcabbagecrop:age=3>, <blockstate:harvestcraft:pamcassavacrop:age=3>, <blockstate:harvestcraft:pamcauliflowercrop:age=3>, <blockstate:harvestcraft:pamcelerycrop:age=3>, <blockstate:harvestcraft:pamchickpeacrop:age=3>, <blockstate:harvestcraft:pamchilipeppercrop:age=3>, <blockstate:harvestcraft:pamcucumbercrop:age=3>, <blockstate:harvestcraft:pameggplantcrop:age=3>, <blockstate:harvestcraft:pamgarliccrop:age=3>, <blockstate:harvestcraft:pamgingercrop:age=3>, <blockstate:harvestcraft:pamjicamacrop:age=3>, <blockstate:harvestcraft:pamkalecrop:age=3>, <blockstate:harvestcraft:pamkohlrabicrop:age=3>, <blockstate:harvestcraft:pamleekcrop:age=3>, <blockstate:harvestcraft:pamlentilcrop:age=3>, <blockstate:harvestcraft:pamlettucecrop:age=3>, <blockstate:harvestcraft:pamokracrop:age=3>, <blockstate:harvestcraft:pamonioncrop:age=3>, <blockstate:harvestcraft:pamparsnipcrop:age=3>, <blockstate:harvestcraft:pampeanutcrop:age=3>, <blockstate:harvestcraft:pampeascrop:age=3>, <blockstate:harvestcraft:pamradishcrop:age=3>, <blockstate:harvestcraft:pamrhubarbcrop:age=3>, <blockstate:harvestcraft:pamrutabagacrop:age=3>, <blockstate:harvestcraft:pamscallioncrop:age=3>, <blockstate:harvestcraft:pamseaweedcrop:age=3>, <blockstate:harvestcraft:pamspinachcrop:age=3>, <blockstate:harvestcraft:pamsweetpotatocrop:age=3>, <blockstate:harvestcraft:pamtarocrop:age=3>, <blockstate:harvestcraft:pamtomatocrop:age=3>, <blockstate:harvestcraft:pamturnipcrop:age=3>, <blockstate:harvestcraft:pamwaterchestnutcrop:age=3>, <blockstate:harvestcraft:pamwintersquashcrop:age=3>, <blockstate:harvestcraft:pamzucchinicrop:age=3>, <blockstate:harvestcraft:pamblackberrycrop:age=3>, <blockstate:harvestcraft:pamblueberrycrop:age=3>, <blockstate:harvestcraft:pamcactusfruitcrop:age=3>, <blockstate:harvestcraft:pamcandleberrycrop:age=3>, <blockstate:harvestcraft:pamcantaloupecrop:age=3>, <blockstate:harvestcraft:pamcranberrycrop:age=3>, <blockstate:harvestcraft:pamelderberrycrop:age=3>, <blockstate:harvestcraft:pamgrapecrop:age=3>, <blockstate:harvestcraft:pamgreengrapecrop:age=3>, <blockstate:harvestcraft:pamhuckleberrycrop:age=3>, <blockstate:harvestcraft:pamkiwicrop:age=3>, <blockstate:harvestcraft:pammulberrycrop:age=3>, <blockstate:harvestcraft:pampineapplecrop:age=3>, <blockstate:harvestcraft:pamraspberrycrop:age=3>, <blockstate:harvestcraft:pamstrawberrycrop:age=3>, <blockstate:harvestcraft:pamagavecrop:age=3>, <blockstate:harvestcraft:pamamaranthcrop:age=3>, <blockstate:harvestcraft:pamarrowrootcrop:age=3>, <blockstate:harvestcraft:pamcoffeebeancrop:age=3>, <blockstate:harvestcraft:pamcurryleafcrop:age=3>, <blockstate:harvestcraft:pammustardseedscrop:age=3>, <blockstate:harvestcraft:pamsesameseedscrop:age=3>, <blockstate:harvestcraft:pamspiceleafcrop:age=3>, <blockstate:harvestcraft:pamtealeafcrop:age=3>, <blockstate:harvestcraft:pamwhitemushroomcrop:age=3>, <blockstate:harvestcraft:pamapple:age=2>, <blockstate:harvestcraft:pamapricot:age=2>, <blockstate:harvestcraft:pamavocado:age=2>, <blockstate:harvestcraft:pambanana:age=2>, <blockstate:harvestcraft:pamcashew:age=2>, <blockstate:harvestcraft:pamcherry:age=2>, <blockstate:harvestcraft:pamchestnut:age=2>, <blockstate:harvestcraft:pamcinnamon:age=2>, <blockstate:harvestcraft:pamcoconut:age=2>, <blockstate:harvestcraft:pamdate:age=2>, <blockstate:harvestcraft:pamdragonfruit:age=2>, <blockstate:harvestcraft:pamdurian:age=2>, <blockstate:harvestcraft:pamfig:age=2>, <blockstate:harvestcraft:pamgooseberry:age=2>, <blockstate:harvestcraft:pamgrapefruit:age=2>, <blockstate:harvestcraft:pamlemon:age=2>, <blockstate:harvestcraft:pamlime:age=2>, <blockstate:harvestcraft:pammango:age=2>, <blockstate:harvestcraft:pammaple:age=2>, <blockstate:harvestcraft:pamnutmeg:age=2>, <blockstate:harvestcraft:pamolive:age=2>, <blockstate:harvestcraft:pamorange:age=2>, <blockstate:harvestcraft:pampapaya:age=2>, <blockstate:harvestcraft:pampeach:age=2>, <blockstate:harvestcraft:pampear:age=2>, <blockstate:harvestcraft:pampecan:age=2>, <blockstate:harvestcraft:pampaperbark:age=2>, <blockstate:harvestcraft:pampeppercorn:age=2>, <blockstate:harvestcraft:pampersimmon:age=2>, <blockstate:harvestcraft:pampistachio:age=2>, <blockstate:harvestcraft:pamplum:age=2>, <blockstate:harvestcraft:pampomegranate:age=2>, <blockstate:harvestcraft:pamstarfruit:age=2>, <blockstate:harvestcraft:pamvanillabean:age=2>, <blockstate:harvestcraft:pamwalnut:age=2>, <blockstate:harvestcraft:pamspiderweb:age=2>, <blockstate:harvestcraft:pamhazelnut:age=2>, <blockstate:harvestcraft:pampawpaw:age=2>, <blockstate:harvestcraft:pamsoursop:age=2>, <blockstate:harvestcraft:pamalmond:age=2>, <blockstate:harvestcraft:pambreadfruit:age=2>, <blockstate:harvestcraft:pamguava:age=2>, <blockstate:harvestcraft:pamjackfruit:age=2>, <blockstate:harvestcraft:pamlychee:age=2>, <blockstate:harvestcraft:pampassionfruit:age=2>, <blockstate:harvestcraft:pamrambutan:age=2>, <blockstate:harvestcraft:pamtamarind:age=2>];

static primoDescriptions as string[string] = {
    "contenttweaker:01_lower_pillar" : "The Pillar - Your movement speed is now fixed. Damage taken is reduced.", //sets the player's speed to the default movespeed. grants damage reduction.
    "contenttweaker:02_lower_chain" : "The Chain - Touching death now empowers your life. Respawning or being saved by a totem increases your max health and movement speed for a time.", //some sort of effect when a totem of undying is used or the player respawns
    "contenttweaker:03_lower_crown" : "The Crown - Harvested with a nurturing hand, crops now sometimes grant increased yields. Occasionally, one may grant you a small boon.", //increased crop yields. small chance for a minor buff when the player harvests a fully grown crop.
    "contenttweaker:04_lower_sun" : "The Sun - Slowly charge up a powerful attack. The energy of the Sun causes the undead to take even more damage.", //every so often grants a powerful attack that does even more damage to the undead
    "contenttweaker:05_lower_great_moon" : "The Great Moon - Your magical abilities are empowered. Slain foes sometimes have the vis ripped out of them.", //increased magic damage. sometimes rips pure vis from slain foes 
    "contenttweaker:06_lower_evenstar" : "The Evenstar - Focus when out of combat, granting a period of night vision.", //night vision while not moving for a few seconds
    "contenttweaker:07_lower_crescent_moon" : "The Crescent Moon - You become less, slipping into the shadows but dealing greatly reduced damage.", //invisibility, decreased attack damage while invisible
    "contenttweaker:08_lower_fallen_droplet" : "The Fallen Droplet - Occasionally negate an instance of damage. On negation, become nimble and serene like water." //small chance to negate damage taken. grants serenity and lightweight on dodge
} as string[string];

static blessingDescriptions as string[string] = {    
    "contenttweaker:09_upper_blind_monarch" : "The Blind Monarch - You now stand more steadfast.", //+10% knockback resistance
    "contenttweaker:10_upper_shapeshifter" : "The Shapeshifter - You gain increased flexibility, and a chance to dodge arrows.", //1/12 chance to negate projectile damage - done
    "contenttweaker:11_upper_winged_flower" : "The Winged Flower - The death of your enemies has a chance to increase your own vitality.", //killing mobs has an 8% chance to restore 1 hp - done
    "contenttweaker:12_upper_headed_urn" : "The Headed Urn - Your attacks are slightly more solid.", //+8% attack damage
    "contenttweaker:13_upper_veiled_shadow" : "The Veiled Shadow - You have a chance to shake off foes tracking you when slaying mobs.", //15% chance to remove scent from the player when slaying enemies - done
    "contenttweaker:14_upper_imprisoned" : "The Imprisoned - You build attack speed as you strike your foes.", //+1% attack speed for 8 seconds on hit, up to 15% - done
    "contenttweaker:15_upper_beheaded" : "The Beheaded - You now very slowly regenerate health, though never fully.", //regenerate 1 hp every 15 seconds, up to 80% of your maximum - done
    "contenttweaker:16_upper_wandering_mind" : "The Wandering Mind - Your actions occasionally grant you more experience than normal.", //small chance to double xp drops - done
    "contenttweaker:17_upper_throne" : "The Throne", //Commanding from comfort
    "contenttweaker:18_upper_duel" : "The Duel", //Violence and combat
    "contenttweaker:19_upper_maw" : "The Maw", //Chance for taking risk
    "contenttweaker:20_upper_clover" : "The Clover", //Lucky coincidences
    "contenttweaker:21_upper_velunith" : "The Velunith", //The chance to rise to power
    "contenttweaker:22_upper_clouded_wheel" : "The Clouded Wheel", //Unpredictable movement
    "contenttweaker:23_upper_inverted_knife" : "The Inverted Knife - You sometimes deal more damage, but you sometimes take more damage.", //+25% critical chance, +25% chance to double incoming damage
    "contenttweaker:24_upper_framed_hand" : "The Framed Hand" //Seeing what is not apparent
} as string[string];

static curseDescriptions as string[string] = {    
    "contenttweaker:09_upper_blind_monarch" : "The Blind Monarch - Your foolhardiness reduces your knockback resistance.", //-10% knockback resistance
    "contenttweaker:10_upper_shapeshifter" : "The Shapeshifter - Your form is now less constant.", //-15% health
    "contenttweaker:11_upper_winged_flower" : "The Winged Flower - You are now slightly more flimsy.", //-2 armor toughness
    "contenttweaker:12_upper_headed_urn" : "The Headed Urn - Your enemies are sometimes able to hold you in place.", //taking damage has a 5% chance to grant slowness for 4 seconds - done
    "contenttweaker:13_upper_veiled_shadow" : "The Veiled Shadow - When you are hungry, your vision dims.", //blindness when below a certain hunger threshold (?) idfk - done
    "contenttweaker:14_upper_imprisoned" : "The Imprisoned - The anger inside you slowly eats at your flesh.", //take 5% current health damage when killing an enemy - doesn't take the player below 20% HP - done
    "contenttweaker:15_upper_beheaded" : "The Beheaded - You are now rather noticably more unfortunate.", //-1 luck
    "contenttweaker:16_upper_wandering_mind" : "The Wandering Mind - You feel uncomfortable in the confines of your home.", //-10% exp gain while affected by comfort - done
    "contenttweaker:17_upper_throne" : "The Throne", //Duty and expectations
    "contenttweaker:18_upper_duel" : "The Duel", //Struggling and self-reflection
    "contenttweaker:19_upper_maw" : "The Maw", //Insatiable hunger
    "contenttweaker:20_upper_clover" : "The Clover", //Paradoxes and bottomless pits
    "contenttweaker:21_upper_velunith" : "The Velunith - Your presence dims the lights around you", //placed torches sometimes go out around the player
    "contenttweaker:22_upper_clouded_wheel" : "The Clouded Wheel", //Stillness and wondering
    "contenttweaker:23_upper_inverted_knife" : "The Inverted Knife", //Betrayl
    "contenttweaker:24_upper_framed_hand" : "The Framed Hand" //Being tied down
} as string[string];

recipes.addShaped("bundledLudom",<contenttweaker:ludom_bundle>,
    [
        [ingredient1.marked("blessing"),ingredient2.marked("primo"),ingredient3.marked("curse")],
        [<ore:string>,<contenttweaker:vis_speck>,null],
        [null,null,null]
    ],
    function(out, ins, cInfo){
        var blessing = ins.blessing as IItemStack;
        var primo = ins.primo as IItemStack;
        var curse = ins.curse as IItemStack;
        if(blessing.matches(curse)){            
            return null;
        }
        else{
            return out.withTag({blessing: blessing.definition.id, primo: primo.definition.id, curse: curse.definition.id});
        }
    },
    null
);

<contenttweaker:ludom_bundle>.addAdvancedTooltip(function(item)
{
    if(item.hasTag){
        val tags = item.tag as IData;
        var blessingD = tags.blessing as IData;
        var primoD = tags.primo as IData;
        var curseD = tags.curse as IData;
        return "§b" ~ blessingDescriptions[blessingD] ~ "\n§6" ~ primoDescriptions[primoD] ~ "\n§c" ~ curseDescriptions[curseD];
    }
    else return "§5§oLudom bundles can have one minor blessing, one main effect, and one minor curse.";
});

events.onPlayerTick(function(event as crafttweaker.event.PlayerTickEvent){
    var player = event.player;
    if(!player.world.isRemote() && player.isBaubleEquipped(<contenttweaker:ludom_bundle>) != -1){
        //sets player movespeed to the base, no matter what - effect gives 25% damage resistance
        if(player.isPotionActive(<potion:potioncontrol:primo_pillar>)){
            player.getAttribute("generic.movementSpeed").removeAllModifiers();
        }
        if(player.isPotionActive(<potion:potioncontrol:primo_crescent_moon>)){
        //grants invisibility, effect reduces melee, projectile, and magic damage by 30%
            player.addPotionEffect(<potion:minecraft:invisibility>.makePotionEffect(100, 0));
        }
        if(player.isPotionActive(<potion:potioncontrol:primo_evenstar>) && !player.isPotionActive(<potion:potioncontrol:primo_cooldown>)){
        //grants night vision, effect is removed and put on cooldown when the player attacks or takes more than one heart of damage
            player.addPotionEffect(<potion:minecraft:night_vision>.makePotionEffect(610, 0));
        }
        if(player.isPotionActive(<potion:potioncontrol:blessing_beheaded>) && player.health <= player.maxHealth*0.8 && player.world.getWorldTime() % 300 == 0 as long){
            player.heal(0.5);
        }
        if(player.isPotionActive(<potion:potioncontrol:curse_veiled_shadow>) && player.foodStats.foodLevel <= 6){
            player.addPotionEffect(<potion:minecraft:blindness>.makePotionEffect(100, 0));
        }
    }
});

events.onEntityLivingDamage(function(event as crafttweaker.event.EntityLivingDamageEvent){
    var source = event.damageSource.getTrueSource();
    var target = event.entityLivingBase;
    if(source instanceof IPlayer){
        var player as IPlayer = source;
        if(!player.world.isRemote() && player.isBaubleEquipped(<contenttweaker:ludom_bundle>) != -1){
            if(player.isPotionActive(<potion:potioncontrol:primo_evenstar>) && player.isPotionActive(<potion:minecraft:night_vision>)){
            //puts night vision effect on 1 minute cooldown if the player attacks an enemy
                player.removePotionEffect(<potion:minecraft:night_vision>);
                player.addPotionEffect(<potion:potioncontrol:primo_cooldown>.makePotionEffect(1200, 0));
            }
            if(player.isPotionActive(<potion:potioncontrol:primo_sun>)){
                if(target.isUndead){
                //deals 12 magic damage extra if the target is undead
                    event.amount = event.amount + 12;
                }
                else{
                //deals 6 magic damage otherwise
                    event.amount = event.amount + 6;
                }
                //puts effect on a 15 second cooldown
                player.removePotionEffect(<potion:potioncontrol:primo_sun>);
                player.addPotionEffect(<potion:potioncontrol:primo_cooldown>.makePotionEffect(300, 0));
            }
        }
        if(!player.world.isRemote() && player.baublesInventory.getStackInSlot(player.isBaubleEquipped(<contenttweaker:ludom_bundle>)).tag.blessing.asString() == "contenttweaker:14_upper_imprisoned"){
            if(player.isPotionActive(<potion:potioncontrol:blessing_imprisoned>)){
               var currentEffect = player.getActivePotionEffect(<potion:potioncontrol:blessing_imprisoned>);
                if(currentEffect.amplifier < 14){
                    player.addPotionEffect(<potion:potioncontrol:blessing_imprisoned>.makePotionEffect(200, currentEffect.amplifier+1));
                }
            }
            else(player.addPotionEffect(<potion:potioncontrol:blessing_imprisoned>.makePotionEffect(200, 0)));
        }
    }
});

events.onEntityLivingHurt(function(event as crafttweaker.event.EntityLivingHurtEvent){
    if(event.entityLivingBase instanceof IPlayer){
        var player as IPlayer = event.entityLivingBase;
        if(!player.world.isRemote() && player.isBaubleEquipped(<contenttweaker:ludom_bundle>) != -1){
            if(player.isPotionActive(<potion:potioncontrol:primo_evenstar>) && player.isPotionActive(<potion:minecraft:night_vision>) && event.amount >= 2.0F){
                player.removePotionEffect(<potion:minecraft:night_vision>);
                player.addPotionEffect(<potion:potioncontrol:primo_cooldown>.makePotionEffect(1200, 0));
            }
            if(player.isPotionActive(<potion:potioncontrol:primo_fallen_droplet>) && !player.isPotionActive(<potion:potioncontrol:primo_cooldown>) && event.amount >= 4.0F){
                //1/8 chance to cancel the damage instance, if the damage is more than 2 hearts
                if(player.world.getRandom().nextInt(7) == 0){
                //puts effect on a 10 second cooldown, grants 20 seconds of serenity, 5 seconds of unlimited dodges, and refills the feather bar
                    player.removePotionEffect(<potion:potioncontrol:primo_fallen_droplet>);
                    player.addPotionEffect(<potion:potioncontrol:primo_cooldown>.makePotionEffect(200, 0));
                    player.addPotionEffect(<potion:elenaidodge2:endurance>.makePotionEffect(100, 4));
                    player.addPotionEffect(<potion:elenaidodge2:replenishment>.makePotionEffect(40, 19));
                    player.addPotionEffect(<potion:totf:serenity>.makePotionEffect(400, 0));
                    event.cancel();
                }
            }
            if(player.isPotionActive(<potion:potioncontrol:blessing_shapeshifter>)){
                if(event.damageSource.getImmediateSource() instanceof IProjectile && player.world.getRandom().nextInt(11) == 0){
                    event.cancel();
                }
            }
            if(player.isPotionActive(<potion:potioncontrol:curse_headed_urn>)){
                if(player.world.getRandom().nextInt(19) == 0){
                    player.addPotionEffect(<potion:minecraft:slowness>.makePotionEffect(80, 2));
                }
            }
        }
    }
});

events.onFarmlandTrample(function(event as crafttweaker.event.BlockFarmlandTrampleEvent){
    if(event.entity instanceof IPlayer){
        var player as IPlayer = event.entity;
        if(player.isBaubleEquipped(<contenttweaker:ludom_bundle>) != -1 && player.isPotionActive(<potion:potioncontrol:primo_crown>)){
            event.cancel();
        }
    }
});

events.onPlayerRespawn(function(event as crafttweaker.event.PlayerRespawnEvent){
    var player = event.player;
    if(!player.world.isRemote() && player.isBaubleEquipped(<contenttweaker:ludom_bundle>) != -1 && !event.endConquered){
        if(player.baublesInventory.getStackInSlot(player.isBaubleEquipped(<contenttweaker:ludom_bundle>)).tag.primo.asString() == "contenttweaker:02_lower_chain"){
            player.addPotionEffect(<potion:potioncontrol:primo_chain>.makePotionEffect(3600, 0));
            player.heal(10.0F);
        }
    }
});

events.onEntityLivingDeathDrops(function(event as crafttweaker.event.EntityLivingDeathDropsEvent) {
    var source = event.damageSource.getTrueSource();
    if(source instanceof IPlayer){
        var player as IPlayer = source;
        if(!player.world.isRemote() && player.isBaubleEquipped(<contenttweaker:ludom_bundle>) != -1 && player.isPotionActive(<potion:potioncontrol:primo_great_moon>)){
            if(player.world.getRandom().nextInt(9) == 0){
                event.addItem(<contenttweaker:vis_speck>);
            }
        }
    }
});

events.onBlockHarvestDrops(function(event as crafttweaker.event.BlockHarvestDropsEvent){
    var player = event.player;
    if(!player.world.isRemote() && player.isBaubleEquipped(<contenttweaker:ludom_bundle>) != -1 && player.isPotionActive(<potion:potioncontrol:primo_crown>)){
        if(crownBlockstates has event.blockState && player.world.getRandom().nextInt(4) == 0){
            print("doubled!");
            var drops = event.drops as WeightedItemStack[];
            for i in 0 to drops.length{
                var drop = drops[i].stack;
                var chance = drops[i].chance;
                drops[i] = (drop*2).weight(chance);
            }
            event.drops = drops;
        }
    }
});

events.onEntityLivingDeath(function(event as crafttweaker.event.EntityLivingDeathEvent){
    var source = event.damageSource.getTrueSource();
    if(source instanceof IPlayer){
        var player as IPlayer = source;
        if(!player.world.isRemote() && player.isBaubleEquipped(<contenttweaker:ludom_bundle>) != -1){
            if(player.isPotionActive(<potion:potioncontrol:blessing_winged_flower>) && player.world.getRandom().nextInt(99) <= 7){
                player.heal(1.0F);
            }
            if(player.isPotionActive(<potion:potioncontrol:blessing_veiled_shadow>) && player.world.getRandom().nextInt(99) <= 14){
                Commands.call("kill @e[type=zombieawareness:entityscent]", player, player.world, false, true);
            }
            if(player.isPotionActive(<potion:potioncontrol:curse_imprisoned>) && player.health >= (player.maxHealth * 0.2)){
                player.health = player.health*0.95;
            }
        }
    }
});

events.onPlayerPickupXp(function(event as crafttweaker.event.PlayerPickupXpEvent){
    var xp = event.xp;
    var player = event.player;
    if(!player.world.isRemote() && player.isBaubleEquipped(<contenttweaker:ludom_bundle>) != -1){
        if(player.isPotionActive(<potion:potioncontrol:blessing_wandering_mind>) && player.world.getRandom().nextInt(15) == 0){
            xp = xp * 2;
        }
        if(player.isPotionActive(<potion:potioncontrol:curse_wandering_mind>) && player.isPotionActive(<potion:chunkcomfort:comfort>)){
            xp = xp * 0.8;
        }
    }
});

//ideas for other primos - deaths dance effect, effect that activates the blessing in addition to the curse of the second movement (needs secondary effect, most likely)
