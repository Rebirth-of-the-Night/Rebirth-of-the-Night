#reloadable
#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.ItemFood;
import mods.contenttweaker.Item;
import mods.contenttweaker.Color;
import mods.contenttweaker.Commands;
import mods.contenttweaker.IItemRightClick;
import crafttweaker.util.IRandom;

import crafttweaker.world.IWorld;
import crafttweaker.world.IBlockPos;
import crafttweaker.block.IBlock;
import crafttweaker.block.IBlockState;
import crafttweaker.block.IBlockStateMatcher;

import crafttweaker.data.IData;
import crafttweaker.command.ICommand;
import crafttweaker.command.ICommandSender;
import crafttweaker.command.ICommandManager;
import crafttweaker.player.IPlayer;
import crafttweaker.server.IServer;

import crafttweaker.entity.IEntity;
import crafttweaker.entity.IEntityLivingBase;
import crafttweaker.entity.IEntityEquipmentSlot;
import crafttweaker.entity.IEntityItem;

import crafttweaker.enchantments.IEnchantmentDefinition;
import crafttweaker.potions.IPotion;
import crafttweaker.potions.IPotionEffect;

import crafttweaker.events.IEventManager;
import crafttweaker.event.BlockHarvestDropsEvent;
import crafttweaker.event.EntityLivingDeathEvent;
import crafttweaker.event.EntityLivingDeathDropsEvent;
import crafttweaker.event.EntityLivingUseItemEvent.Finish;
import crafttweaker.event.PlayerAnvilUpdateEvent;
import crafttweaker.event.PlayerFillBucketEvent;
import crafttweaker.event.PlayerInteractBlockEvent;
import crafttweaker.event.PlayerInteractEntityEvent;
import crafttweaker.event.PlayerLoggedInEvent;
import crafttweaker.event.PlayerSleepInBedEvent;
import crafttweaker.event.PlayerTickEvent;

import crafttweaker.item.IItemStack;
import crafttweaker.item.WeightedItemStack;


import crafttweaker.util.Position3f;

import mods.ctutils.utils.Math;

import mods.hungertweaker.events.HungerEvents;

import mods.ctintegration.baubles.IBaubleInventory;

val brokenHeart = <damageSource:BROKEN_HEART>;

var clockwork_heart = VanillaFactory.createBaubleItem("clockwork_heart");
clockwork_heart.onWornTick = function(bauble, wearer) {
    if(wearer instanceof IPlayer) {
        var player as IPlayer = wearer;
        if (!player.world.isRemote() && player.world.getWorldTime() % 10 == 0 as long) {
            player.removePotionEffect(<potion:minecraft:haste>);
            player.removePotionEffect(<potion:minecraft:speed>);
            player.removePotionEffect(<potion:dpt:mastery>);
        } 
    }
};
clockwork_heart.onUnequipped = function(bauble, wearer) {
    if(wearer instanceof IPlayer) {
        var player as IPlayer = wearer;
        if(!(player.isPotionActive(<potion:minecraft:health_boost>)) && !(player.isPotionActive(<potion:minecraft:regeneration>))){
            player.addPotionEffect(<potion:wards:effect_unbreaking>.makePotionEffect(20, 199));
            player.attackEntityFrom(brokenHeart, 300);
        }
    }
};
clockwork_heart.baubleType = "CHARM";
clockwork_heart.register();

var doll_heart = VanillaFactory.createBaubleItem("doll_heart");
doll_heart.onWornTick = function(bauble, wearer) {
    if(wearer instanceof IPlayer) {
        var player as IPlayer = wearer;
        if (!player.world.isRemote() && player.world.getWorldTime() % 10 == 0 as long) {
            player.removePotionEffect(<potion:minecraft:haste>);
            player.removePotionEffect(<potion:minecraft:speed>);
            player.removePotionEffect(<potion:minecraft:mining_fatigue>);
            player.removePotionEffect(<potion:minecraft:slowness>);
        } 
    }
};
doll_heart.onUnequipped = function(bauble, wearer) {
    if(wearer instanceof IPlayer) {
        var player as IPlayer = wearer;
        player.addPotionEffect(<potion:wards:effect_unbreaking>.makePotionEffect(20, 199));
        player.attackEntityFrom(brokenHeart, 500);
    }
};
doll_heart.baubleType = "CHARM";
doll_heart.register();

// Wings of reflex (Enables midair dodging)
var reflex_wings = VanillaFactory.createBaubleItem("reflex_wings");
reflex_wings.rarity = "rare";
reflex_wings.onUnequipped = function(bauble, wearer) {
    if(wearer instanceof IPlayer) {
        var player as IPlayer = wearer;
        player.executeCommand("elenaidodge disable_airborne @a");
    }
};
reflex_wings.onEquipped = function(bauble, wearer) {
    if(wearer instanceof IPlayer) {
        var player as IPlayer = wearer;
        player.executeCommand("elenaidodge enable_airborne @a");
    }
};
reflex_wings.baubleType = "TRINKET";
reflex_wings.register();

// Comfortable Undies (Unlocks 2 feathers)
var comfortable_undies = VanillaFactory.createBaubleItem("comfortable_undies");
comfortable_undies.onWornTick = function(bauble, wearer) {
    if(wearer instanceof IPlayer) {
        var player as IPlayer = wearer;
        if (!player.world.isRemote() && player.world.getWorldTime() % 10 == 0 as long) {
            player.removePotionEffect(<potion:minecraft:luck>);
        } 
    }
};
comfortable_undies.baubleType = "CHARM";
comfortable_undies.register();

var ludom_bundle = VanillaFactory.createBaubleItem("ludom_bundle");
ludom_bundle.onWornTick = function(bauble, wearer) {
    if(wearer instanceof IPlayer) {
        var player as IPlayer = wearer;
        if (!player.world.isRemote() && bauble.hasTag && player.world.getWorldTime() % 20 == 0 as long) {
            if(bauble.tag.primo.asString() == "contenttweaker:01_lower_pillar"){//pillar
                player.addPotionEffect(<potion:potioncontrol:primo_pillar>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.primo.asString() == "contenttweaker:03_lower_crown"){//crown
                player.addPotionEffect(<potion:potioncontrol:primo_crown>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.primo.asString() == "contenttweaker:04_lower_sun" && !player.isPotionActive(<potion:potioncontrol:primo_cooldown>)){//sun
                player.addPotionEffect(<potion:potioncontrol:primo_sun>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.primo.asString() == "contenttweaker:05_lower_great_moon"){//great moon
                player.addPotionEffect(<potion:potioncontrol:primo_great_moon>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.primo.asString() == "contenttweaker:06_lower_evenstar"){//evenstar
                player.addPotionEffect(<potion:potioncontrol:primo_evenstar>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.primo.asString() == "contenttweaker:07_lower_crescent_moon"){//crescent moon
                player.addPotionEffect(<potion:potioncontrol:primo_crescent_moon>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.primo.asString() == "contenttweaker:08_lower_fallen_droplet" && !player.isPotionActive(<potion:potioncontrol:primo_cooldown>)){//fallen droplet
                player.addPotionEffect(<potion:potioncontrol:primo_fallen_droplet>.makePotionEffect(210, 0));
            }
        } 
        if (!player.world.isRemote() && bauble.hasTag && player.world.getWorldTime() % 20 == 0 as long) {
            if(bauble.tag.blessing.asString() == "contenttweaker:09_upper_blind_monarch"){
                player.addPotionEffect(<potion:potioncontrol:blessing_blind_monarch>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.blessing.asString() == "contenttweaker:10_upper_shapeshifter"){
                player.addPotionEffect(<potion:potioncontrol:blessing_shapeshifter>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.blessing.asString() == "contenttweaker:11_upper_winged_flower"){
                player.addPotionEffect(<potion:potioncontrol:blessing_winged_flower>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.blessing.asString() == "contenttweaker:12_upper_headed_urn"){
                player.addPotionEffect(<potion:potioncontrol:blessing_headed_urn>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.blessing.asString() == "contenttweaker:13_upper_veiled_shadow"){
                player.addPotionEffect(<potion:potioncontrol:blessing_veiled_shadow>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.blessing.asString() == "contenttweaker:15_upper_beheaded"){
                player.addPotionEffect(<potion:potioncontrol:blessing_beheaded>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.blessing.asString() == "contenttweaker:16_upper_wandering_mind"){
                player.addPotionEffect(<potion:potioncontrol:blessing_wandering_mind>.makePotionEffect(210, 0));
            }
        }
        if (!player.world.isRemote() && bauble.hasTag && player.world.getWorldTime() % 20 == 0 as long) {
            if(bauble.tag.curse.asString() == "contenttweaker:09_upper_blind_monarch"){
                player.addPotionEffect(<potion:potioncontrol:curse_blind_monarch>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.curse.asString() == "contenttweaker:10_upper_shapeshifter"){
                player.addPotionEffect(<potion:potioncontrol:curse_shapeshifter>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.curse.asString() == "contenttweaker:11_upper_winged_flower"){
                player.addPotionEffect(<potion:potioncontrol:curse_winged_flower>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.curse.asString() == "contenttweaker:12_upper_headed_urn"){
                player.addPotionEffect(<potion:potioncontrol:curse_headed_urn>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.curse.asString() == "contenttweaker:13_upper_veiled_shadow"){
                player.addPotionEffect(<potion:potioncontrol:curse_veiled_shadow>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.curse.asString() == "contenttweaker:14_upper_imprisoned"){
                player.addPotionEffect(<potion:potioncontrol:curse_imprisoned>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.curse.asString() == "contenttweaker:15_upper_beheaded"){
                player.addPotionEffect(<potion:potioncontrol:curse_beheaded>.makePotionEffect(210, 0));
            }
            else if(bauble.tag.curse.asString() == "contenttweaker:16_upper_wandering_mind"){
                player.addPotionEffect(<potion:potioncontrol:curse_wandering_mind>.makePotionEffect(210, 0));
            }
        }
    }
};
ludom_bundle.baubleType = "CHARM";
ludom_bundle.maxStackSize = 1;
ludom_bundle.itemRightClick = function(stack, world, player, hand) {
    if (world.isRemote()) { return "PASS"; }
    Commands.call("give @p "~stack.tag.primo.asString(), player, world, false, true);
    Commands.call("give @p "~stack.tag.blessing.asString(), player, world, false, true);
    Commands.call("give @p "~stack.tag.curse.asString(), player, world, false, true);
    stack.shrink(1);
    return "SUCCESS";
};
ludom_bundle.register();