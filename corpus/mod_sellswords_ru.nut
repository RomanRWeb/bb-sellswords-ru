local rosetta = {
    mod = {id = "mod_sellswords", version = "9.1.5"}
    author = "RomanRWeb"
    lang = "ru"
    min_rosetta = "0.6.0"
}

if (!("Rosetta" in getroottable())) return;
if ("checkVersion" in ::Rosetta) { if (!::Rosetta.checkVersion(rosetta)) return }
else if (::Hooks.SQClass.ModVersion(::Rosetta.Version) < ::Hooks.SQClass.ModVersion(rosetta.min_rosetta)) return;

local pairs = [
    // FILE: mod_sellswords\config\ssu_a_skill_defs.nut
    // context: ::Legends.Effects.addEffectDefObjects().SsuNecroAlchemy.Type
    {
        en = "special"
        ru = ""
    }
    // FILE: mod_sellswords\config\ssu_a_spawn_troops.nut
    // context: ::Const.World.Spawn.Troops.SsuBarbarianKing.NameList
    {
        en = "The King of the North"
        ru = ""
    }
    // context: ::Const.World.Spawn.Troops.SsuKnightcommander.TitleList
    {
        en = "The Knight Commander"
        ru = ""
    }
    // context: ::Const.World.Spawn.Troops.SsuDryadBoss.NameList
    {
        en = "The Guardian"
        ru = "Хранительница"
    }
    // FILE: mod_sellswords\config\ssu_armors.nut
    // context: ::Const.LegendMod.ArmorObjs.extend().ID
    {
        en = "apron"
        ru = ""
    }
    // FILE: mod_sellswords\config\ssu_dryad_sprite_table.nut
    // context: ::Const.Dryad.AffectedSprites
    {
        en = "armor"
        ru = ""
    }
    // context: ::Const.Dryad.AffectedSprites
    {
        en = "helmet"
        ru = ""
    }
    // context: ::Const.Dryad.AffectedSprites
    {
        en = "body"
        ru = ""
    }
    // context: ::Const.Dryad.AffectedSprites
    {
        en = "surcoat"
        ru = ""
    }
    // context: ::Const.Dryad.AffectedSprites
    {
        en = "head"
        ru = ""
    }
    // context: ::Const.Dryad.AffectedSprites
    {
        en = "beard"
        ru = ""
    }
    // context: ::Const.Dryad.AffectedSprites
    {
        en = "hair"
        ru = ""
    }
    // context: ::Const.Dryad.AffectedSprites
    {
        en = "accessory"
        ru = ""
    }
    // FILE: mod_sellswords\config\ssu_necro_item_types.nut
    // context: ::Const.Items.addNewItemType()
    {
        en = "Ancient"
        ru = ""
    }
    // context: ::Const.Items.addNewItemType()
    {
        en = "Ancient Item"
        ru = ""
    }
    // FILE: mod_sellswords\config\ssu_necro_loot.nut
    // context: tactical_state.q.gatherLoot.dogs
    {
        en = "A Wolf"
        ru = ""
    }
    // context: tactical_state.q.gatherLoot.dogs
    {
        en = "A Direwolf"
        ru = "Лютоволк"
    }
    // context: tactical_state.q.gatherLoot.dogs
    {
        en = "Wardog"
        ru = ""
    }
    // context: tactical_state.q.gatherLoot.dogs
    {
        en = "Warhound"
        ru = ""
    }
    // FILE: mod_sellswords\config\ssu_sequence_logic.nut
    // context: ::SSU.Sequences.alp.Flag
    {
        en = "alp"
        ru = ""
    }
    // context: ::SSU.Sequences.basilisk.Flag
    {
        en = "basilisk"
        ru = ""
    }
    // context: ::SSU.Sequences.direwolf.Flag
    {
        en = "direwolf"
        ru = ""
    }
    // context: ::SSU.Sequences.ghoul.Flag
    {
        en = "ghoul"
        ru = ""
    }
    // context: ::SSU.Sequences.goblin.Flag
    {
        en = "goblin"
        ru = ""
    }
    // context: ::SSU.Sequences.hyena.Flag
    {
        en = "hyena"
        ru = ""
    }
    // context: ::SSU.Sequences.orc.Flag
    {
        en = "orc"
        ru = ""
    }
    // context: ::SSU.Sequences.schrat.Flag
    {
        en = "schrat"
        ru = ""
    }
    // context: ::SSU.Sequences.serpent.Flag
    {
        en = "serpent"
        ru = ""
    }
    // context: ::SSU.Sequences.spider.Flag
    {
        en = "spider"
        ru = ""
    }
    // context: ::SSU.Sequences.unhold.Flag
    {
        en = "unhold"
        ru = ""
    }
    // context: ::SSU.Sequences.vampire.Flag
    {
        en = "vampire"
        ru = ""
    }
    // context: ::SSU.Sequences.wurm.Flag
    {
        en = "wurm"
        ru = ""
    }
    // context: ::SSU.checkSequence.::Legends.addFallen()
    {
        en = "Their mutations went out of control."
        ru = ""
    }
    // context: ::SSU.doHostileSequencePotionDrop.drops
    {
        en = "nachzehrer"
        ru = ""
    }
    // context: ::SSU.doHostileSequencePotionDrop.drops
    {
        en = "webknecht"
        ru = ""
    }
    // FILE: mod_sellswords\config\ssu_z_blueprint_defs.nut
    // context: ::Legends.Blueprints.addBlueprintDefObjects().SsuBanquet.BlueprintType
    {
        en = "Cooking"
        ru = "Готовка"
    }
    // FILE: mod_sellswords\config\ssu_z_paladin_perk_trees.nut
    // context: 
    {
        en = "Paladin"
        ru = ""
    }
    // FILE: mod_sellswords\config\ssu_z_spawnlist_units.nut
    // context: ::Const.World.Spawn.Ssucrthieves.Name
    {
        en = "Ssucrthieves"
        ru = ""
    }
    // context: ::Const.World.Spawn.Manhunters.Name
    {
        en = "Manhunters"
        ru = "Охотники за головами"
    }
    // context: ::Const.World.Spawn.SsuSAEbandits.Name
    {
        en = "SsuSAEbandits"
        ru = ""
    }
    // context: ::Const.World.Spawn.SsuSAEassasins.Name
    {
        en = "SsuSAEassasins"
        ru = ""
    }
    // FILE: mod_sellswords\hook_helper.nut
    // context: ::SSU.HookHelper.hookSpecificItemSkill._skill.hardReset()
    {
        en = "Container"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\ai\world\orders\mercenary_order.nut
    // context: mercenary_order.q.onExecute._entity.setOrders()
    {
        en = "Getting Hired"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_camaraderie_ambition.nut
    // context: oath_of_camaraderie_ambition.q.create.m.OathBoonText
    {
        en = "You can take up to [color=%positive%]18[/color] men into battle."
        ru = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_endurance_ambition.nut
    // context: oath_of_endurance_ambition.q.create.m.OathBurdenText
    {
        en = "You can only take up to [color=%negative%]14[/color] men into battle."
        ru = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_fortification_ambition.nut
    // context: oath_of_fortification_ambition.q.create.m.OathBoonText
    {
        en = "Your men build up [color=%negative%]25%[/color] less Fatigue when using shield skills. The 'Shield Wall' skill now grants an additional [color=%positive%]+10[/color] Melee Defense and [color=%positive%]+10[/color] Ranged Defense. The 'Knock Back' skill now staggers targets on hit."
        ru = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_honor_ambition.nut
    // context: oath_of_honor_ambition.q.create.m.OathBoonText
    {
        en = "Your men start battle at Confident morale. When you are at Confident morale, gain [color=%positive%]+20%[/color] resolve."
        ru = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_sacrifice_ambition.nut
    // context: oath_of_sacrifice_ambition.q.create.m.OathBoonText
    {
        en = "None of your men take any crowns as wage. And the threshold to sustain injuries on getting hit is increased by [color=%positive%]20%[/color]."
        ru = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_valor_ambition.nut
    // context: oath_of_valor_ambition.q.create.m.OathBoonText
    {
        en = "Your men will never flee while in battle, while all attributes debuff cause by low morale will be [color=%positive%]halved[/color]."
        ru = ""
    }
    // FILE: mod_sellswords\hooks\ambitions\oaths\oath_of_wrath_ambition.nut
    // context: oath_of_wrath_ambition.q.create.m.OathBurdenText
    {
        en = "Your men have [color=%negative%]-5[/color] Melee Defense and [color=%negative%]-5[/color] Ranged Defense."
        ru = ""
    }
    // FILE: mod_sellswords\hooks\config\strings.nut
    // context: ::Const.Strings.PerkDescription.SpecMace.::MSU.String.replace()
    {
        en = "now has [color=%positive%]75%[/color] to apply"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SpecMace.::MSU.String.replace()
    {
        en = "now has [color=%positive%]35%[/color] chance to apply"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription[s].::MSU.String.replace()
    {
        en = "no longer has a penalty"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription[s].::MSU.String.replace()
    {
        en = "has a reduced penalty"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription[s].::MSU.String.replace()
    {
        en = "no longer have a penalty"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription[s].::MSU.String.replace()
    {
        en = "have a reduced penalty"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Nimble.::MSU.String.replace()
    {
        en = "from body and head armor above 15."
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Nimble.::MSU.String.replace()
    {
        en = "from body and head armor above 15, and is gone at 20."
        ru = ""
    }
    // FILE: mod_sellswords\hooks\config\z_perks_tree_magic.nut
    // context: ::Const.Perks.DryadShamanTree.Descriptions
    {
        en = "healing the soul"
        ru = ""
    }
    // context: ::Const.Perks.DryadTamerTree.Descriptions
    {
        en = "taming wildlife"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\config\z_perks_tree_weapons.nut
    // context: 
    {
        en = "Manhunter"
        ru = "Охотник за головами"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\barbarian_king_contract.nut
    // context: barbarian_king_contract.q.createStates.state.end.party.f.spawnEntity()
    {
        en = "Barbarian King"
        ru = ""
    }
    // context: barbarian_king_contract.q.createStates.state.end.Contract.setScreen()
    {
        en = "Overview"
        ru = "Обзор"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\break_greenskin_siege_contract.nut
    // context: break_greenskin_siege_contract.q.createStates.state.end.party.faction.spawnEntity()
    {
        // party = faction.spawnEntity(this.Contract.getHome().getTile(), this.Contract.getHome().getName() + " Company", true, this.Const.World.Spawn.Noble, 110 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
        mode = "pattern"
        en = "<this.Contract.getHome().getName()> Company"
        ru = ""
    }
    // context: break_greenskin_siege_contract.q.spawnSiege.party.World.FactionManager.getFactionOfType(this.Const.FactionType.Goblins).spawnEntity()
    {
        en = "Siege Engines"
        ru = ""
    }
    // context: break_greenskin_siege_contract.q.spawnSiege.party.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).spawnEntity()
    {
        en = "Greenskin Horde"
        ru = "Орда зеленокожих"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\conquer_holy_site_contract.nut
    // context: conquer_holy_site_contract.q.createStates.state.onDestinationAttacked.Contract.setScreen()
    {
        en = "Mercenaries1"
        ru = ""
    }
    // context: conquer_holy_site_contract.q.createStates.state.onDestinationAttacked.Contract.setScreen()
    {
        en = "Attacking"
        ru = ""
    }
    // context: conquer_holy_site_contract.q.spawnAlly.party.f.spawnEntity()
    {
        // party = f.spawnEntity(tiles[0].Tile, candidates[this.Math.rand(0, candidates.len() - 1)].getNameOnly() + " Company", true, this.Const.World.Spawn.Noble, 170 * this.getDifficultyMult() * this.getScaledDifficultyMult());
        mode = "pattern"
        en = "<candidates[this.Math.rand(0, candidates.len()-1)].getNameOnly()> Company"
        ru = ""
    }
    // context: conquer_holy_site_contract.q.spawnEnemy.party.f.spawnEntity()
    {
        // party = f.spawnEntity(tiles[0].Tile, "Regiment of " + candidates[this.Math.rand(0, candidates.len() - 1)].getNameOnly(), true, this.Const.World.Spawn.Southern, this.Math.rand(100, 140) * this.getDifficultyMult() * this.getScaledDifficultyMult());
        mode = "pattern"
        en = "Regiment of <candidates[this.Math.rand(0, candidates.len()-1)].getNameOnly()>"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\decisive_battle_contract.nut
    // context: decisive_battle_contract.q.createStates.state.update.eparty.e.spawnEntity()
    {
        en = "Noble Army"
        ru = ""
    }
    // context: decisive_battle_contract.q.createScreens.screen.start.party.World.FactionManager.getFaction(this.Flags.get("EnemyNobleHouse")).spawnEntity()
    {
        en = "Scouts"
        ru = "Разведчики"
    }
    // context: decisive_battle_contract.q.createScreens.option.getResult.p.CombatID
    {
        en = "Ambush"
        ru = ""
    }
    // context: decisive_battle_contract.q.createScreens.screen.start.party.enemyFaction.spawnEntity()
    {
        en = "Supply Caravan"
        ru = "Караван снабжения"
    }
    // context: decisive_battle_contract.q.createScreens.screen.start.party.World.FactionManager.getFaction(this.Contract.getFaction()).spawnEntity()
    {
        en = "Deserters"
        ru = "Дезертиры"
    }
    // context: decisive_battle_contract.q.createScreens.option.getResult.Contract.setState()
    {
        en = "Return"
        ru = "Возвращение"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\defend_holy_site_contract.nut
    // context: defend_holy_site_contract.q.createStates.state.end.c.addPlayerRelation()
    {
        en = "Took sides in the war"
        ru = "Принял сторону в войне"
    }
    // context: defend_holy_site_contract.q.createStates.state.end.party.cityState.spawnEntity()
    {
        // party = cityState.spawnEntity(this.Contract.m.Destination.getTile(), "Regiment of " + cityState.getNameOnly(), true, this.Const.World.Spawn.Southern, this.Math.rand(100, 150) * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
        mode = "pattern"
        en = "Regiment of <cityState.getNameOnly()>"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\deliver_item_contract.nut
    // context: deliver_item_contract.q.createStates.state.update.Contract.setScreen()
    {
        en = "Success2"
        ru = ""
    }
    // context: deliver_item_contract.q.createStates.state.update.Contract.setScreen()
    {
        en = "Success1"
        ru = ""
    }
    // context: deliver_item_contract.q.createStates.state.update.Contract.setScreen()
    {
        en = "Thieves1"
        ru = ""
    }
    // context: deliver_item_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "If you want it, come and take it!"
        ru = "Если хотите это получить, подходите и возьмите!"
    }
    // context: deliver_item_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen("If you want it, come and take it!",screen).getResult.p.CombatID
    {
        en = "Mercs"
        ru = "Наёмники"
    }
    // context: deliver_item_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "Crowns well deserved."
        ru = "Кроны заслужены."
    }
    // context: deliver_item_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen("Crowns well deserved.",screen).getResult.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation()
    {
        en = "Delivered some cargo"
        ru = "Доставил груз"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\escort_envoy_contract.nut
    // context: escort_envoy_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "To arms!"
        ru = "К оружию!"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\find_artifact_contract.nut
    // context: find_artifact_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "Useful knowledge to have."
        ru = ""
    }
    // context: find_artifact_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "Damnit!"
        ru = "Проклятье!"
    }
    // context: find_artifact_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "An unexpected twist!"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\free_greenskin_prisoners_contract.nut
    // context: free_greenskin_prisoners_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "Let's get moving!"
        ru = ""
    }
    // context: free_greenskin_prisoners_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen("Let\'s get moving!",screen).getResult.Contract.setState()
    {
        en = "Pursuit"
        ru = "Погоня"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\hold_chokepoint_contract.nut
    // context: hold_chokepoint_contract.q.createStates.state.update.Contract.setScreen()
    {
        en = "Failure"
        ru = ""
    }
    // context: hold_chokepoint_contract.q.createStates.state.update.Contract.setScreen()
    {
        en = "Waiting1"
        ru = ""
    }
    // context: hold_chokepoint_contract.q.createStates.state.update.Contract.setScreen()
    {
        en = "Waiting2"
        ru = ""
    }
    // context: hold_chokepoint_contract.q.createStates.state.update.Contract.setScreen()
    {
        en = "Victory"
        ru = "Победа"
    }
    // context: hold_chokepoint_contract.q.createStates.state.update.Contract.setScreen()
    {
        en = "Ultimatum1"
        ru = ""
    }
    // context: hold_chokepoint_contract.q.createStates.state.update.party.enemyNobleHouse.spawnEntity()
    {
        // party = enemyNobleHouse.spawnEntity(tiles[0].Tile, candidates[this.Math.rand(0, candidates.len() - 1)].getName() + " Company", true, this.Const.World.Spawn.Noble, (this.Math.rand(100, 120) + this.Flags.get("Wave") * 10 + (this.Flags.get("IsAlliedReinforcements") ? 50 : 0)) * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
        mode = "pattern"
        en = "<candidates[this.Math.rand(0, candidates.len()-1)].getName()> Company"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\last_stand_contract.nut
    // context: last_stand_contract.q.spawnWave.party.World.FactionManager.getFactionOfType(this.Const.FactionType.Undead).spawnEntity()
    {
        en = "Undead Horde"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\legend_barbarian_prisoner_contract.nut
    // context: legend_barbarian_prisoner_contract.q.createStates.state.end.party.World.FactionManager.getFactionOfType(this.Const.FactionType.Barbarians).spawnEntity()
    {
        en = "Barbarian Retaliation"
        ru = "Ответный удар варваров"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\legend_deliver_money_contract.nut
    // context: legend_deliver_money_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen("Crowns well deserved.",screen).getResult.recipientFaction.addPlayerRelation()
    {
        en = "Delivered the crowns"
        ru = "Доставил кроны"
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\privateering_contract.nut
    // context: privateering_contract.q.createStates.state.start.Contract.m.BulletpointsObjectives
    {
        en = "Travel to the lands of %feudfamily%"
        ru = "Отправиться на земли %feudfamily%"
    }
    // context: privateering_contract.q.createStates.state.start.Contract.m.BulletpointsObjectives
    {
        en = "Raid and burn down places"
        ru = "Нападать и сжигать поселения"
    }
    // context: privateering_contract.q.createStates.state.start.Contract.m.BulletpointsObjectives
    {
        en = "Destroy any caravans or patrols"
        ru = "Уничтожать любые караваны или дозоры"
    }
    // context: privateering_contract.q.createStates.state.start.Contract.m.BulletpointsObjectives
    {
        en = "Return after 5 days"
        ru = ""
    }
    // context: privateering_contract.q.createStates.state.start.Contract.setScreen()
    {
        en = "Intro"
        ru = ""
    }
    // context: privateering_contract.q.createStates.state.start.Contract.setScreen()
    {
        en = "Task"
        ru = "Задание"
    }
    // context: privateering_contract.q.createStates.state.end.party.f.spawnEntity()
    {
        // party = f.spawnEntity(origin.getTile(), origin.getName() + " Noble man-at-arms", true, this.Const.World.Spawn.SsuNoblewithbaron, 150 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
        mode = "pattern"
        en = "<origin.getName()> Noble man-at-arms"
        ru = ""
    }
    // context: privateering_contract.q.createStates.state.end.party.f.spawnEntity()
    {
        // party = f.spawnEntity(origin.getTile(), origin.getName() + " Company", true, this.Const.World.Spawn.Noble, 190 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
        mode = "pattern"
        en = "<origin.getName()> Company"
        ru = ""
    }
    // context: privateering_contract.q.createStates.state.start.Contract.m.BulletpointsObjectives.push()
    {
        // this.Contract.m.BulletpointsObjectives.push("Destroy " + obj.getName() + " near " + obj.getSettlement().getName());
        mode = "pattern"
        en = "Destroy <obj.getName()> near <obj.getSettlement().getName()>"
        ru = ""
    }
    // context: privateering_contract.q.createStates.state.start.Contract.m.BulletpointsObjectives.push()
    {
        en = "Destroy any caravans or patrols of %feudfamily%"
        ru = ""
    }
    // context: privateering_contract.q.createStates.state.start.Contract.m.BulletpointsObjectives.push()
    {
        en = "Return in %days%"
        ru = ""
    }
    // context: privateering_contract.q.createScreens.screen.Options[0].Text
    {
        en = "{Heading out for five whole days will cost you. | That's something the %companyname% can take care of. | Payment?}"
        ru = ""
    }
    // context: privateering_contract.q.onPrepareVariables._vars.push()
    {
        en = "noblehouse"
        ru = ""
    }
    // context: privateering_contract.q.onPrepareVariables._vars.push()
    {
        en = "rivalhouse"
        ru = ""
    }
    // context: privateering_contract.q.onPrepareVariables._vars.push()
    {
        en = "feudfamily"
        ru = ""
    }
    // context: privateering_contract.q.onPrepareVariables._vars.push()
    {
        en = "maxdays"
        ru = ""
    }
    // context: privateering_contract.q.onPrepareVariables._vars.push()
    {
        en = "five days"
        ru = ""
    }
    // context: privateering_contract.q.onPrepareVariables._vars.push()
    {
        en = "days"
        ru = ""
    }
    // context: privateering_contract.q.onPrepareVariables._vars.push()
    {
        // days > 1 ? "" + days + " days" : "1 day"
        mode = "pattern"
        en = "<days> days"
        ru = ""
    }
    // context: privateering_contract.q.onPrepareVariables._vars.push()
    {
        // days > 1 ? "" + days + " days" : "1 day"
        en = "1 day"
        ru = "1 день"
    }
    // context: privateering_contract.q.onPrepareVariables._vars.push()
    {
        en = "nameditem"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\return_item_contract.nut
    // context: return_item_contract.q.createStates.state.end.party.World.FactionManager.getFactionOfType(this.Const.FactionType.Bandits).spawnEntity()
    {
        en = "Thieves"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\root_out_undead_contract.nut
    // context: root_out_undead_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "After them!"
        ru = ""
    }
    // context: root_out_undead_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen("After them!",screen).getResult.party.World.FactionManager.getFaction(camp.getFaction()).spawnEntity()
    {
        en = "Necromancers"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\contracts\contracts\siege_fortification_contract.nut
    // context: siege_fortification_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "Charge!"
        ru = "В атаку!"
    }
    // context: siege_fortification_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "Get them!"
        ru = "Взять их!"
    }
    // context: siege_fortification_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "Damn it!"
        ru = "Проклятье!"
    }
    // context: siege_fortification_contract.q.createScreens.::SSU.HookHelper.getOptionInEventScreen()
    {
        en = "Let's end this!"
        ru = "Покончим с этим!"
    }
    // context: siege_fortification_contract.q.spawnReliefForces.party.enemyFaction.spawnEntity()
    {
        // party = enemyFaction.spawnEntity(tile, this.m.Origin.getOwner().getName() + " Army", true, this.Const.World.Spawn.Noble, 200 * this.getDifficultyMult() * this.getScaledDifficultyMult());
        mode = "pattern"
        en = "<this.m.Origin.getOwner().getName()> Army"
        ru = ""
    }
    // context: siege_fortification_contract.q.spawnSiege.party.f.spawnEntity()
    {
        // party = f.spawnEntity(tile, castles[this.Math.rand(0, castles.len() - 1)].getName() + " Company", true, this.Const.World.Spawn.Noble, castles[this.Math.rand(0, castles.len() - 1)].getResources());
        mode = "pattern"
        en = "<castles[this.Math.rand(0, castles.len()-1)].getName()> Company"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\entity\tactical\enemies\bandit_marauder.nut
    // context: bandit_marauder.q.assignRandomEquipment.item.::Legends.Items.pickHelmet()
    {
        en = "headscarf"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\entity\tactical\humans\legend_noble_slinger.nut
    // context: legend_noble_slinger.q.assignRandomEquipment.m.Items.equip().::Legends.Items.pickArmor()
    {
        en = "gambeson"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\entity\tactical\humans\legend_peasant_farmhand.nut
    // context: legend_peasant_farmhand.q.assignRandomEquipment.m.Items.equip().::Legends.Items.pickArmor()
    {
        en = "sackcloth"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\entity\tactical\humans\legend_peasant_monk.nut
    // context: legend_peasant_monk.q.assignRandomEquipment.helmet
    {
        en = "hood"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\entity\world\entity_manager.nut
    // context: entity_manager.q.manageAIFreeCompanies.description
    {
        en = "A free company, out for their own share of crowns."
        ru = "Вольная рота, идущая за своей долей крон."
    }
    // context: entity_manager.q.manageAIFreeCompanies.footprints
    {
        en = "Mercenaries"
        ru = "Наёмники"
    }
    // FILE: mod_sellswords\hooks\entity\world\location.nut
    // context: location.q.createDefenders.key
    {
        // local key = "Enemy" + t.Type.ID;
        mode = "pattern"
        en = "Enemy<t.Type.ID>"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\events\events\dlc8\oathtakers_all_oaths_complete_event.nut
    // context: oathtakers_all_oaths_complete_event.q.create.screen.start.bro.improveMood()
    {
        en = "Completed all of Young Anselm's oaths"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\events\events\location\abandoned_village_enter_event.nut
    // context: abandoned_village_enter_event.q.create.screen.start._event.m.Title
    {
        en = "After the battle..."
        ru = "После боя..."
    }
    // FILE: mod_sellswords\hooks\events\events\location\artifact_reliquary_enter_event.nut
    // context: artifact_reliquary_enter_event.q.create.screen.start.List.push().text
    {
        // text = "You gain the " + item.getName()
        mode = "pattern"
        en = "You gain the <item.getName()>"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\events\events\special\ambition_fulfilled_event.nut
    // context: ambition_fulfilled_event.q.create.screen.start.bro.improveMood()
    {
        en = "Gained confidence in your leadership"
        ru = ""
    }
    // context: ambition_fulfilled_event.q.onPrepareVariables._vars.push()
    {
        en = "currenttown"
        ru = ""
    }
    // context: ambition_fulfilled_event.q.onPrepareVariables._vars.push()
    {
        en = "nearesttown"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\factions\actions\patrol_roads_action.nut
    // context: patrol_roads_action.q.onExecute.party.getFaction().spawnEntity()
    {
        // party = this.getFaction().spawnEntity(waypoints[0].getTile(), waypoints[0].getName() + " Noble man-at-arms", true, this.Const.World.Spawn.SsuNoblewithbaron, this.Math.rand(180 + 0.4 * dc, 375) * this.getReputationToDifficultyLightMult());
        mode = "pattern"
        en = "<waypoints[0].getName()> Noble man-at-arms"
        ru = ""
    }
    // context: patrol_roads_action.q.onExecute.party.getFaction().spawnEntity()
    {
        // party = this.getFaction().spawnEntity(waypoints[0].getTile(), waypoints[0].getName() + " Company", true, this.Const.World.Spawn.Noble, this.Math.rand(120 + 0.4 * dc, 250) * this.getReputationToDifficultyLightMult());
        mode = "pattern"
        en = "<waypoints[0].getName()> Company"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\factions\actions\send_bandit_ambushers_action.nut
    // context: send_bandit_ambushers_action.q.onExecute.party.getFaction().spawnEntity()
    {
        en = "Brigands"
        ru = "Разбойники"
    }
    // context: send_bandit_ambushers_action.q.onExecute.party.getFaction().spawnEntity()
    {
        en = "Desperados"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\factions\actions\send_barbarian_ambushers_action.nut
    // context: send_barbarian_ambushers_action.q.onExecute.party.getFaction().spawnEntity()
    {
        en = "Barbarians Hunters"
        ru = ""
    }
    // context: send_barbarian_ambushers_action.q.onExecute.party.getFaction().spawnEntity()
    {
        en = "Barbarians"
        ru = "Варвары"
    }
    // context: send_barbarian_ambushers_action.q.onExecute.party.getFaction().spawnEntity()
    {
        en = "Barbarians Berserkers"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\factions\actions\send_beast_roamers_action.nut
    // context: send_beast_roamers_action.q.create.beast.party._action.getFaction().spawnEntity()
    {
        en = "Dryads"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\factions\actions\send_caravan_action.nut
    // context: send_caravan_action.q.onExecute.party._faction.spawnEntity()
    {
        en = "Trading Convoy"
        ru = ""
    }
    // context: send_caravan_action.q.onExecute.party._faction.spawnEntity()
    {
        en = "Trading Caravan"
        ru = "Торговый караван"
    }
    // FILE: mod_sellswords\hooks\factions\actions\send_citystate_army_action.nut
    // context: send_citystate_army_action.q.onExecute.party._faction.spawnEntity()
    {
        // local party = _faction.spawnEntity(spawnpoints[i], "Regiment of " + _faction.getNameOnly(), true, days >= 150 ? ::Const.World.Spawn.SsuSouthernenhanced : ::Const.World.Spawn.Southern, (days >= 150 ? ::Math.rand(80 + 0.1 * days, 135) : ::Math.rand(90, 120)) * this.getScaledDifficultyMult());
        mode = "pattern"
        en = "Regiment of <_faction.getNameOnly()>"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\factions\actions\send_nomad_ambushers_action.nut
    // context: send_nomad_ambushers_action.q.onExecute.party.getFaction().spawnEntity()
    {
        en = "Nomads"
        ru = "Кочевники"
    }
    // context: send_nomad_ambushers_action.q.onExecute.party.getFaction().spawnEntity()
    {
        en = "Hashshashins"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\factions\actions\send_undead_ambushers_action.nut
    // context: send_undead_ambushers_action.q.onExecute.party._faction.spawnEntity()
    {
        en = "Undead"
        ru = "Нежить"
    }
    // FILE: mod_sellswords\hooks\hooks_dogs.nut
    // context: 
    {
        en = "warwolf"
        ru = ""
    }
    // context: 
    {
        en = "warhound"
        ru = ""
    }
    // context: 
    {
        en = "wardog"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\hooks_enemies.nut
    // context: 
    {
        en = "hexe"
        ru = ""
    }
    // context: 
    {
        en = "necromancer"
        ru = ""
    }
    // context: 
    {
        en = "zombie"
        ru = ""
    }
    // context: 
    {
        en = "lindwurm"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\hooks_humans.nut
    // context: 
    {
        en = "cultist"
        ru = ""
    }
    // context: 
    {
        en = "engineer"
        ru = ""
    }
    // context: 
    {
        en = "mercenary"
        ru = ""
    }
    // context: 
    {
        en = "militia"
        ru = "ополчение"
    }
    // context: 
    {
        en = "vizier"
        ru = ""
    }
    // context: 
    {
        en = "conscript"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\retinue\followers\alchemist_follower.nut
    // context: alchemist_follower.q.create.m.Effects
    {
        en = "Has a 25% chance of not consuming any crafting component used by you"
        ru = "Даёт 25% шанс не потратить ни один компонент, используемый вами при изготовлении"
    }
    // context: alchemist_follower.q.create.m.Effects
    {
        en = "Unlocks 'Snake Oil' recipe"
        ru = ""
    }
    // context: alchemist_follower.q.create.m.Effects
    {
        en = "Allows you to refill bombs and flasks with ammunition"
        ru = "Позволяет пополнять бомбы и колбы боеприпасами"
    }
    // FILE: mod_sellswords\hooks\scenarios\world\trader_scenario.nut
    // context: trader_scenario.q.onSpawnAssets.bro.worsenMood()
    {
        en = "Encountered another caravan slaughtered by greenskins"
        ru = "Наткнулся на ещё один караван, вырезанный зеленокожими"
    }
    // FILE: mod_sellswords\hooks\skills\actives\ghastly_touch.nut
    // context: ghastly_touch.q.create.m.KilledString
    {
        en = "Frightened to death"
        ru = "Запуган до смерти"
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_gruesome_feast_skill.nut
    // context: legend_gruesome_feast_skill.q.onUse.a.worsenMood()
    {
        en = "Witnessed someone eat a corpse"
        ru = "Видел, как кто-то ест труп"
    }
    // FILE: mod_sellswords\hooks\skills\actives\legend_piercing_bolt_skill.nut
    // context: legend_piercing_bolt_skill.q.create.m.KilledString
    {
        en = "Shot"
        ru = "Застрелен"
    }
    // FILE: mod_sellswords\hooks\skills\actives\rally_the_troops.nut
    // context: rally_the_troops.q.onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + "!");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(_user)> uses <this.getName()>!"
        ru = ""
    }
    // context: rally_the_troops.q.onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " breaks free from the hold of hexe's charm!");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(target)> breaks free from the hold of hexe's charm!"
        ru = ""
    }
    // context: rally_the_troops.q.onUse.::Tactical.EventLog.log()
    {
        // ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " wakes up!");
        mode = "pattern"
        en = "<::Const.UI.getColorizedEntityName(target)> wakes up!"
        ru = ""
    }
    // FILE: mod_sellswords\hooks\skills\backgrounds\character_background.nut
    // context: character_background.q.onAdded.lastName.::String.replace()
    {
        en = "Ibn "
        ru = "Ибн "
    }
    // context: character_background.q.onAdded.lastName.::String.replace()
    {
        en = "Bint "
        ru = "Бинт "
    }
    // FILE: mod_sellswords\hooks\skills\perks\perk_legend_barrage.nut
    // context: perk_legend_barrage.q.onTargetHit.grantEffect()
    {
        en = "shellshocked"
        ru = "контуженным"
    }
    // FILE: mod_sellswords\hooks_breditor\scripts\ssu_breditor_patch.nut
    // context: world_breditor_screen.q.prepareyourtraits
    {
        en = "kraken"
        ru = ""
    }
    // context: world_breditor_screen.q.prepareyourtraits
    {
        en = "wolf"
        ru = ""
    }
    // context: world_breditor_screen.q.prepareyourtraits
    {
        en = "scorpion"
        ru = ""
    }
    // context: world_breditor_screen.q.prepareyourtraits
    {
        en = "hornet"
        ru = ""
    }
    // FILE: mod_sellswords\hooks_mc\charmed_units.nut
    // context: copied.SsuSellsword
    {
        en = "Mercenary"
        ru = ""
    }
    // context: copied.SsuKnight
    {
        en = "Knight"
        ru = ""
    }
    // context: copied.SsuOathbringer
    {
        en = "Oathbringer"
        ru = ""
    }
    // context: copied.SsuFootmanGuest
    {
        en = "Footman"
        ru = ""
    }
    // context: copied.SsuBillmanGuest
    {
        en = "Billman"
        ru = ""
    }
    // context: copied.SsuArbalesterGuest
    {
        en = "Arbalester"
        ru = ""
    }
    // context: copied.SsuZweihanderGuest
    {
        en = "Greatsword"
        ru = ""
    }
    // context: copied.SsuSergeantGuest
    {
        en = "Sergeant"
        ru = ""
    }
    // context: copied.SsuConscript
    {
        en = "Conscript"
        ru = ""
    }
    // context: copied.SsuArquebusier
    {
        en = "Gunner"
        ru = ""
    }
    // context: copied.SsuHashshashin
    {
        en = "Assassin"
        ru = "Убийца"
    }
    // context: copied.SsuManhunter
    {
        en = "Officer"
        ru = ""
    }
    // context: copied.SsuAbjectfighter
    {
        en = "Slave"
        ru = "Раб"
    }
    // context: copied.SsuAbjectgladiator
    {
        en = "Gladiator"
        ru = "Гладиатор"
    }
    // context: copied.SsuNecromancer
    {
        en = "Necromancer"
        ru = "Некромант"
    }
    // context: copyEntry()
    {
        en = "Wildman"
        ru = ""
    }
    // FILE: mod_sellswords\strings.nut
    // context: ::SSU.Strings.Entity.SsuGoblinKing
    {
        en = "King Gob"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinKing
    {
        en = "King Gobs"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuAfarit
    {
        en = "Afarit, Desert's Soul"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuNomadHolyLeader
    {
        en = "Holy Leader"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuNomadHolyLeader
    {
        en = "Holy Leaders"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuNomadBlessed
    {
        en = "Nomad Blessed"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuAfaritIfrit
    {
        en = "Blessed Ifrit"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuAfaritIfrit
    {
        en = "Blessed Ifrits"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellswordRanger
    {
        en = "Sellsword Ranger"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellswordRanger
    {
        en = "Sellsword Rangers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellsword
    {
        en = "Sellsword"
        ru = "Наёмник"
    }
    // context: ::SSU.Strings.Entity.SsuSellsword
    {
        en = "Sellswords"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellswordElite
    {
        en = "Sellsword Elite"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellswordElite
    {
        en = "Sellsword Elites"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellswordveteran
    {
        en = "Sellsword Veteran"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellswordveteran
    {
        en = "Sellsword Veterans"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSquire
    {
        en = "Squire"
        ru = "Оруженосец"
    }
    // context: ::SSU.Strings.Entity.SsuSquire
    {
        en = "Squires"
        ru = "Оруженосцы"
    }
    // context: ::SSU.Strings.Entity.SsuBarbblacksmith
    {
        en = "Barbarian Blacksmith"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbblacksmith
    {
        en = "Barbarian Blacksmiths"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuConscript
    {
        en = "Conscripts"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuFallenbetrayer
    {
        en = "Fallen Betrayer"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuFallenbetrayer
    {
        en = "Fallen Betrayers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBaron
    {
        en = "Baron"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBaron
    {
        en = "Barons"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSlaveowner
    {
        en = "Slave Owner"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSlaveowner
    {
        en = "Slave Owners"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuAbjectfighter
    {
        en = "Slave Fighter"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuAbjectfighter
    {
        en = "Slave Fighters"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuAbjectgladiator
    {
        en = "Slave Gladiator"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuAbjectgladiator
    {
        en = "Slave Gladiators"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuWarden
    {
        en = "Warden"
        ru = "Смотритель"
    }
    // context: ::SSU.Strings.Entity.SsuWarden
    {
        en = "Wardens"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDesperado
    {
        en = "Desperado"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuHashshashin
    {
        en = "Hashshashin"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOrcPillager
    {
        en = "Orc Pillager"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOrcPillager
    {
        en = "Orc Pillagers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbarianZerkerLow
    {
        en = "Barbarian Rager"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbarianZerkerLow
    {
        en = "Barbarian Ragers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbarianZerkerHigh
    {
        en = "Barbarian Berserker"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbarianZerkerHigh
    {
        en = "Barbarian Berserkers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuKnight
    {
        en = "Knights"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuHedgeKnight
    {
        en = "Hedge Knight"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuHedgeKnight
    {
        en = "Hedge Knights"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOathbringer
    {
        en = "Oathbringers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbhunter
    {
        en = "Barbarian Hunter"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbhunter
    {
        en = "Barbarian Hunters"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuPeasantblacksmith
    {
        en = "Blacksmith"
        ru = "Кузнец"
    }
    // context: ::SSU.Strings.Entity.SsuPeasantblacksmith
    {
        en = "Blacksmiths"
        ru = "Кузнецы"
    }
    // context: ::SSU.Strings.Entity.SsuPeasantbutcher
    {
        en = "Butcher"
        ru = "Мясник"
    }
    // context: ::SSU.Strings.Entity.SsuPeasantbutcher
    {
        en = "Butchers"
        ru = "Мясники"
    }
    // context: ::SSU.Strings.Entity.SsuPeasantminstrel
    {
        en = "Minstrel"
        ru = "Менестрель"
    }
    // context: ::SSU.Strings.Entity.SsuPeasantminstrel
    {
        en = "Minstrels"
        ru = "Менестрели"
    }
    // context: ::SSU.Strings.Entity.SsuBanditleaderwolf
    {
        en = "Disguised Bandit Leader"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBanditleaderwolf
    {
        en = "Disguised Bandit Leaders"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbarianChampionhigh
    {
        en = "Barbarian Chosen"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbarianChampionhigh
    {
        en = "Barbarian Chosens"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuRetiredsoldier
    {
        en = "Retired Soldier"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuRetiredsoldier
    {
        en = "Retired Soldiers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuZombieswordmaster
    {
        en = "Yaksha"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuZombieswordmaster
    {
        en = "Yakshas"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOutlander
    {
        en = "Outlander"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOutlander
    {
        en = "Outlanders"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuInfantry
    {
        en = "Infantry"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuInfantry
    {
        en = "Infantries"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGuardsman
    {
        en = "Guardsman"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGuardsman
    {
        en = "Guardsmen"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSolemner
    {
        en = "Mulathamin"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSolemner
    {
        en = "Mulathamun"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuHonoraryknight
    {
        en = "Honorary Knight"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuHonoraryknight
    {
        en = "Honorary Knights"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellswordSergeant
    {
        en = "Sellsword Sergeant"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellswordSergeant
    {
        en = "Sellsword Sergeants"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellswordBanner
    {
        en = "Sellsword Standard Bearer"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSellswordBanner
    {
        en = "Sellsword Standard Bearers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSkeleton
    {
        en = "Ancient Praetoriani"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSkeleton
    {
        en = "Ancient Praetorianus"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinwarrior
    {
        en = "Goblin Warrior"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinwarrior
    {
        en = "Goblin Warriors"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuStandardBearerGuest
    {
        en = "Standard Bearer"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuStandardBearerGuest
    {
        en = "Standard Bearers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuFootmanGuest
    {
        en = "Footmen"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBillmanGuest
    {
        en = "Billmen"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuArbalesterGuest
    {
        en = "Arbalesters"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuArquebusier
    {
        en = "Arquebusier"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuArquebusier
    {
        en = "Arquebusiers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBrigand
    {
        en = "Brigand Pirate"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBrigand
    {
        en = "Brigand Pirates"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBrigandVeteran
    {
        en = "Veteran Brigand Pirate"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBrigandVeteran
    {
        en = "Veteran Brigand Pirates"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBrigandCaptain
    {
        en = "Brigand Pirate Captain"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBrigandCaptain
    {
        en = "Brigand Pirate Captains"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuFrozenMadman
    {
        en = "Frostbound Madman"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuZweihanderGuest
    {
        en = "Greatswords"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSergeantGuest
    {
        en = "Sergeants"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbarianZweihander
    {
        en = "Greataxe"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbarianZweihander
    {
        en = "Greataxes"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuNomadZweihander
    {
        en = "Grenadier"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuNomadZweihander
    {
        en = "Grenadiers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuZombieFootman
    {
        en = "Wiederganger"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuZombieFootman
    {
        en = "Wiedergangers"
        ru = "Восставшие"
    }
    // context: ::SSU.Strings.Entity.SsuPaladinGuest
    {
        en = "Paladins"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOrcWarlock
    {
        en = "Orc Warlock"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOrcWarlock
    {
        en = "Orc Warlocks"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuBarbarianKing
    {
        en = "Barbarian Kings"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSlayer
    {
        en = "Beast Slayer"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuSlayer
    {
        en = "Beast Slayers"
        ru = "Истребители чудовищ"
    }
    // context: ::SSU.Strings.Entity.SsuLindwurmSlayer
    {
        en = "Lindwurm Slayer"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuLindwurmSlayer
    {
        en = "Lindwurm Slayers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDeathknight
    {
        en = "Death Knight"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDeathknight
    {
        en = "Death Knights"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuKnightcommander
    {
        en = "Knight Commander"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuKnightcommander
    {
        en = "Knight Commanders"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOrcGrunt
    {
        en = "Orc Grunt"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOrcGrunt
    {
        en = "Orc Grunts"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOrcVanguard
    {
        en = "Orc Slaughterer"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOrcVanguard
    {
        en = "Orc Slaughterers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOrcPackleader
    {
        en = "Orc Packleader"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuOrcPackleader
    {
        en = "Orc Packleaders"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuNomadScavenger
    {
        en = "Nomad Scavenger"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuNomadScavenger
    {
        en = "Nomad Scavengers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinRider01
    {
        en = "Goblin Gendarme"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinRider01
    {
        en = "Goblin Gendarmes"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinRider02
    {
        en = "Goblin Chasseur"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinRider02
    {
        en = "Goblin Chasseurs"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinRider03
    {
        en = "Goblin Caballero"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinRider03
    {
        en = "Goblin Caballeros"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinRider04
    {
        en = "Goblin Ranger"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinRider04
    {
        en = "Goblin Rangers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinRider00
    {
        en = "Goblin Fighter"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuGoblinRider00
    {
        en = "Goblin Fighters"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuConqueror
    {
        en = "Conqueror"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuConqueror
    {
        en = "Conquerors"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadWolf
    {
        en = "Verdant Hound"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadWolf
    {
        en = "Verdant Hounds"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadSnake
    {
        en = "Thicket Stalker"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadSnake
    {
        en = "Thicket Stalkers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadUnhold
    {
        en = "Woodland Protector"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadLindy
    {
        en = "Forest Avatar"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadLindy
    {
        en = "Forest Avatars"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadWarrior
    {
        en = "Briarwalker"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadWarrior
    {
        en = "Briarwalkers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadGrunt
    {
        en = "Dryad Sentinel"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadGrunt
    {
        en = "Dryad Sentinels"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadArcher
    {
        en = "Thornspitter"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadArcher
    {
        en = "Thornspitters"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadShaman
    {
        en = "Sylvan Sage"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadShaman
    {
        en = "Sylvan Sages"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadTamer
    {
        en = "Wildcaller"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadTamer
    {
        en = "Wildcallers"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadBoss
    {
        en = "Grove Guardian"
        ru = ""
    }
    // context: ::SSU.Strings.Entity.SsuDryadBoss
    {
        en = "Grove Guardians"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "William III"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "John VI"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Roger de Flor"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Götz von Berlich"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Sir John Chandos"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Francisco II"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "János VI"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Thomas Montagu"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Michael II"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Philip of Swabia"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Geoffrey Charny"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Gaspar Guzmán"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "René of Anjou"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Bertrand de Born"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Guy of Lusignan"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Jean de Vienne"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "James St. George"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Richard FitzGil"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Thibaut Chamgn"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Alfonso Albuque"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Juan de Cueva"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Charles of Anjou"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Stephen of Blois"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Philip III"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Fulk IV of Anjou"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Tancred Sicily"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Raymond Poiters"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Baldwin Boulogne"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Bohemond Taranto"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Stephen Tournai"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Henry de Bohun"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Conan Brittany"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Gilbert Clare"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Hubert de Burgh"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Ralph de Gael"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Richard Clare"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Simon de Montfort"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Richard V"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "William of Ypres"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Robert de Vere"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "John de Warenne"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Abyss de Cranes"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Emo the Dark"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Breaky de Devo"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Son von Satan"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Rygar III"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Chiru of Hanguk"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Grenik de Slav"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Abyss von Crane"
        ru = ""
    }
    // context: ::Const.Strings.crSellsword_EliteNames
    {
        en = "Luft the Rat"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Charles"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Louis"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Carloman"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Eudes"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Robert"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Raoul"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Lothaire"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Hugues"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Henri"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Philippe"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord Jean"
        ru = ""
    }
    // context: ::Const.Strings.crBaronNames
    {
        en = "Lord NapoleonIer"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Muradin"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Modimus"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Aegrim"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Vanndar"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Thane"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Baelgun"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithNames
    {
        en = "Grim"
        ru = "Грим"
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Bronzebeard"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Stormheart"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Flamebeard"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Stormpike"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Stonehearth"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Hammerfall"
        ru = ""
    }
    // context: ::Const.Strings.crBlacksmithTitles
    {
        en = "Thunderbrew "
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Foltest"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Radovid"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Henselt"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Keira Metz"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Dijkstra"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Vernon Roche"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "John Natalis"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Dandelion"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Thaler"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "John Calveit"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Morvran Voorhis"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Stefan Skellen"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Cahir"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "James Hind"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Cartouche"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Hannikel"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Eppelein"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Schinderhannes"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Boarische Hiasl"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Hans Kohlhase"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoNames
    {
        en = "Mathias Kneibl"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Knight Slayer"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Wolfhunter"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Waking Flame"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Dragonborn"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Revager"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Unchained Aggressor"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Knightmare"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Scourge Harverster"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Infernal Guardian"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Indomitable Fury"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Conviction"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Flame Bringer"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "of the Nightfal"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Ironbane"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "of the Four Winds"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Savage Hero"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Vengeance Incarnate"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Leper"
        ru = ""
    }
    // context: ::Const.Strings.crDesperadoTitles
    {
        en = "the Outlaw"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Abul Nuqoud"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Malik"
        ru = "Малик"
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Kadar"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Ibn Jubayr"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Haytham"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Suleiman"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Manuel"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinNames
    {
        en = "Yusuf"
        ru = "Юсуф"
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Ibn-La Ahad"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Vidic"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Al-Sayf"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "ad-Din Sinan"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "the Lionheart"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Hastings"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Savonarola"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Kaczmarek"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Barleti"
        ru = ""
    }
    // context: ::Const.Strings.crHashshashinTitles
    {
        en = "Tazim"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Harald"
        ru = "Харальд"
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Hildr"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Raud"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Steinunn"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Egill"
        ru = "Эгиль"
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Steinvor"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Thorkell"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Rusla"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Embla"
        ru = "Эмбла"
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Hallfrid"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Hrodgeir"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Arinbjorn"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Tyrkir"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Sorli"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Stakar"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionNames
    {
        en = "Authulf"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "Bluetooth"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "Fairhair"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "Lodbrok"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "Sighvatsdottir"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the Tall"
        ru = "Высокий"
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "Skallagrimsson"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the White"
        ru = "Белая"
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the Steel-Forged"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the Raven Cut"
        ru = ""
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the Menace"
        ru = "Гроза"
    }
    // context: ::Const.Strings.crBarbarianChampionTitles
    {
        en = "the Giantslayer"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Jean"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Eula"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Hertha"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Vennessa"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Amber"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Klee"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Lisa"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Sucrose"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Noelle"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Margaret"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Maria"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Centaurea"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Senomy"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Willow"
        ru = ""
    }
    // context: ::Const.Strings.FemaleKnightNames
    {
        en = "Dame Liz"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Johannes Liechtenauer"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Sigmund Ringeck"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Fiore dei Liberi"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Kamiizumi Nobutsuna"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Donald McBane"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Joseph Bologne"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Gyorgy Thury"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "William Marshal"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Antonio Manciolino"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Camillo Agrippa"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Giacomo di Grassi"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Angelo Viggiani"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "George Silver"
        ru = ""
    }
    // context: ::Const.Strings.LightSwordsmanNames
    {
        en = "Henry de Sainct-Didier"
        ru = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Defender of the Weak"
        ru = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Hardiness"
        ru = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Relentless Assault"
        ru = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Vengeance Aura"
        ru = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Steed of Glory"
        ru = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Softened Blows"
        ru = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Luminescence"
        ru = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Law and Order"
        ru = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Vim and Vigor"
        ru = ""
    }
    // context: ::Const.Strings.SergeantTitles
    {
        en = "the Lawbringer"
        ru = ""
    }
    // context: ::Const.Strings.SellswordsNames
    {
        en = "Emo of Cutter"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Thallos"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Nymor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Sylvan"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Aelius"
        ru = "Элий"
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Lior"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Faelon"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Eryndor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Calanthor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Isoldar"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Lysan"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Marisar"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Oran"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Tethyr"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Avenor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Briarthorn"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Elowyn"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Faelorn"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Glyndor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Hesperon"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Illyrion"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Junir"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Kael"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Lythan"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Miras"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Naidar"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Ophion"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Phaedron"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Quillar"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Roswyn"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Seraphor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Talon"
        ru = "Талон"
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Virel"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Wynor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Xanthor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Ysolde"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Zephyrus"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Bryndor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Eirlan"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Melanthor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Ondros"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Selenor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Elyon"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Asteros"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Liraen"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Niar"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Orian"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Rhiandor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Selindor"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Thalon"
        ru = ""
    }
    // context: ::Const.Strings.DryadNames
    {
        en = "Virelith"
        ru = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "Twilight Vanquisher"
        ru = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Hallowed"
        ru = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Nightfall"
        ru = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "Of the Shattered Sun"
        ru = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Darkbinder"
        ru = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Somber"
        ru = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Defiler"
        ru = "Осквернитель"
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Foul"
        ru = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Decrepit"
        ru = ""
    }
    // context: ::Const.Strings.WarlockTitles
    {
        en = "the Shadowlord"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "Fleshrender"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Stormrider"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Deathbringer"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "Of the Vengeful"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Sundering"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "Worldcarver"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "Dire Reaver"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Cyclone"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Bloodcursed"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "Fierce Adamantite Ravager"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Skullcrusher"
        ru = ""
    }
    // context: ::Const.Strings.crBerserkerTitles
    {
        en = "the Thunderstorm"
        ru = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Lindwurm Hunter"
        ru = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Wurmhunter"
        ru = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Lizard Hunter"
        ru = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Lizard Slayer"
        ru = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "Woodstalker"
        ru = "Лесной Следопыт"
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Lindwurm Slayer"
        ru = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Unhold Slayer"
        ru = ""
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Tracker"
        ru = "Следопыт"
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Trophyhunter"
        ru = "Охотник за Трофеями"
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Hunter"
        ru = "Охотник"
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Orc Slayer"
        ru = "Оркоубийца"
    }
    // context: ::Const.Strings.SlayerNames
    {
        en = "the Dragon Slayer"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowfang"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimclaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightstalker"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Dreadhowl"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Blackheart"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Doomjaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Bloodmoon"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowpaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkfang"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Midnight"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Deathshade"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowthorn"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimfang"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Voidclaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightshade"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkpaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Deathhowl"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowbite"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimshadow"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Voidfang"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Soulreaper"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkmoon"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Ebonclaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowmaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimwraith"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Dreadclaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightfall"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkheart"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Blackclaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Doomhowl"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Deathfang"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowscar"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightdread"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Eclipse"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Gloomsnarl"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowgrip"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkstorm"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimmaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Duskrage"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Deathgloom"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Darkshade"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightwrath"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowshade"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Ebonfang"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Doomclaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Deathshadow"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Blackwraith"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Grimdark"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Nightclaw"
        ru = ""
    }
    // context: ::Const.Strings.DemonHoundNames
    {
        en = "Shadowwraith"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Deth"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Aeren"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Blythe"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Phan"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Aberra"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Undine"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Auris"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Devo"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Angel"
        ru = "Ангел"
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Ethae"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Kindel"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Shayde"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Myst"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Ethe"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Charis"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Stray"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Eaven"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Spec"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Flo"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Devi"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Lloial"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Lite"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Gallo"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Aide"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Remane"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Aener"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Perris"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Guya"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Spryte"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Celeste"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Ellis"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Ora"
        ru = ""
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Faith"
        ru = "Вера"
    }
    // context: ::Const.Strings.GhostNames
    {
        en = "Elyse"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Haunting Specter"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Malevolent Phantom"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Sinister Apparition"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Vengeful Shade"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Dreadful Wraith"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Cursed Spirit"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Tormented Banshee"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Eerie Poltergeist"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Ghastly Revenant"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Shadowy Banshee"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Diabolical Entity"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Sinister Specter"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Maleficent Apparition"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Wicked Phantom"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Wretched Wraith"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Forsaken Spirit"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Malevolent Ghost"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Sinister Shade"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Ephemeral Fiend"
        ru = ""
    }
    // context: ::Const.Strings.GhostTitles
    {
        en = "the Wicked Wight"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Angy"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Damia"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Mindy"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Temprence"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Azure"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Misty"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Guardia"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Natura"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Kendel"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Damya"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Essence"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Carisma"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Mortia"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Vissi"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Mallory"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Aurabelle"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Karmay"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Vexa"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Dove"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Blesse"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Dwelle"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Exme"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Auriel"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Zoe"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Chasity"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Eterna"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Aure"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Angelica"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Via"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Erie"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Mortitia"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Shay"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Ondine"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Lucy"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Auralee"
        ru = ""
    }
    // context: ::Const.Strings.BansheeNames
    {
        en = "Topia"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Wailing Banshee"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Sorrowful Spirit"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Keening Specter"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Ephemeral Wraith"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Mourning Phantom"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Lamenting Ghost"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Wailing Wraith"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Mourning Banshee"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Sorrowful Shade"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Keening Banshee"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Eerie Emissary"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Wretched Wail"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Crying Apparition"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Ephemeral Echo"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Wailing Whisper"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Sorrowful Siren"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Mourning Maiden"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Keening Cry"
        ru = ""
    }
    // context: ::Const.Strings.BansheeTitles
    {
        en = "the Eerie Enigma"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ahhotep"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ahmose"
        ru = "Яхмос"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Akhethetep"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Amenemhat"
        ru = "Аменемхет"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Amenemope"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Amenhotep"
        ru = "Аменхотеп"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Amenirdis"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Amenmose"
        ru = "Аменмосе"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ameny"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ankhesenpepi"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Djehuty"
        ru = "Джехути"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Harsiese"
        ru = "Харсиесе"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Henuttawy"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Hetepheres"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Hori"
        ru = "Хори"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Huy"
        ru = "Хьюи"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Iset"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Isetemkheb"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Isetnofret"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Karomama"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Khaemwaset"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Khamererneb"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Khenemet"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Khentkaus"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Kheti"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Khnumhotep"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Maatkare"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Menkheperre"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Mhepeshef"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Mentuhotep"
        ru = "Ментухотеп"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Meresankh"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Meritamen"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Meritites"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Meqy"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Meryre"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Minmose"
        ru = "Минмосе"
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Neferkare"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Nefernef"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Nefertari"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Neferu"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Nimlot"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Panehesy"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Pedubastis"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Psusennes"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ptahhotep"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ptahmose"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Qar"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ramesses"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Ramose"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Sekhemrek"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Senusret"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Setepenre"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Shoshenq"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Siamun"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Smendes"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Sobekemsaf"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Sobekhotep"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Tentamun"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Thutmose"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Tiye"
        ru = ""
    }
    // context: ::Const.Strings.EmbalmedNames
    {
        en = "Usaqmontu"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Balor"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Thorne"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Reynald"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Aldric"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Garrick"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Cedric"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Lucian"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Ragnar"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Percival"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Desmond"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Harald"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Marrok"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Darian"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Bran"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Erasmus"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Leofric"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Mortimer"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Thaddeus"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Bram"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Urien"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Caelan"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Oswin"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Valerian"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Eldric"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Corvin"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Declan"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Fenrir"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Gideon"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Hadrian"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Ignatius"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Jorah"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Kalen"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Lysander"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Maximus"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Nathaniel"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Oberon"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Quintus"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Roderick"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Seraphim"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Tarquin"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Uther"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Vortigern"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Wulfric"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Xander"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Yorick"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Zephyrus"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Alistair"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Benedict"
        ru = ""
    }
    // context: ::Const.Strings.FallenHero
    {
        en = "Ser Cyrus"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Blighted"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Forsaken"
        ru = "Отверженный"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Revenant"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Lichborn"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Rotting"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Fleshless"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Gravewalker"
        ru = "Могилоход"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Deathless"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Soulless"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Tombguard"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Lamented"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Wight"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Corpsebearer"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Rotknight"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Boneblade"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Wraith"
        ru = "Призрак"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Fleshrender"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Necroblade"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Dreadlord"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Sorrowful"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Desolate"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Gravekeeper"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Reanimated"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Lichknight"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Haunted"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Deathbound"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Cursed"
        ru = "Проклятый"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Gravelord"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Hollow"
        ru = "Пустотелый"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Decaylord"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Doombringer"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Forsworn"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Gravebound"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Necroknight"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Oathbreaker"
        ru = "Клятвопреступник"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Phantom"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Graveguard"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Relentless"
        ru = "Неумолимый"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Spectral"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Tombwalker"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Unyielding"
        ru = "Несгибаемый"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Vanquished"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Wretched"
        ru = "Презренный"
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Xombified"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Yawning"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Zombie Lord"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Abominable"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Blightbringer"
        ru = ""
    }
    // context: ::Const.Strings.FallenHeroTitles
    {
        en = "the Cryptkeeper"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Decimus"
        ru = "Децим"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Tiberius"
        ru = "Тиберий"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Marius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Cassius"
        ru = "Кассий"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Lucius"
        ru = "Луций"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Maximus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Titus"
        ru = "Тит"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Octavius"
        ru = "Октавий"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Antonius"
        ru = "Антоний"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Quintus"
        ru = "Квинт"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Julius"
        ru = "Юлий"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Claudius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Marcellus"
        ru = "Марцелл"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Flavius"
        ru = "Флавий"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Gaius"
        ru = "Гай"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Lucianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Aurelius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Fabius"
        ru = "Фабий"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Marcus"
        ru = "Марк"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Cassian"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Cornelius"
        ru = "Корнелий"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Decianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Drusus"
        ru = "Друз"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Rufus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Hadrian"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Decius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Octavian"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Tiberian"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Valentinus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Severus"
        ru = "Север"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Vespasian"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Hadrianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Antoninus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Valerianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Marcellinus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Valentinian"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Maximianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Titanius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Claudianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Cassianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Domitianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Commodianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Galerius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Julianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Flavianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Honorius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Severianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Octavianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Tertius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Tribonius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Varianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Severinus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Faustinus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Proculus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Valerius"
        ru = "Валерий"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Quirinus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Rusticus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Urbicus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Vitalianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Zephyrinus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Zoticus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Urbanus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Fulvianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Zeno"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Vitalis"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Ulysses"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Antoninianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Vigilius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Vindex"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Maximinus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Didius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Aemilianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Blandus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Honoratus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Ignatius"
        ru = "Игнатий"
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Justinianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Laurentius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Lucillianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Mauricius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Nestorius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Nicomedes"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Orontius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Priscillianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Secundus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Tacitus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Taurus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Valentinianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Zacharias"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Nicanor"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Ovidius"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Paulus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Quintilianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Septimianus"
        ru = ""
    }
    // context: ::Const.Strings.LegionnaireNames
    {
        en = "Terentius"
        ru = "Теренций"
    }
    // context: ::Const.Strings.PerkName.SsuNecroZombieUndying
    {
        en = "Undying Resilience"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroZombieUndying
    {
        en = "Instills the user with an innate defiance toward mortality, enabling it to shrug off fatal blows and rise once more.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Every battle, you can reanimate yourself once so long as you haven't lost your head.\n• Also grants [color=%positive%]+10[/color] hitpoints."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroZombieFeasting
    {
        en = "Feast On Flesh"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroZombieFeasting
    {
        en = "Tastes just like chicken!\n\n[color=#4f1800][u]Passive:[/u][/color]\n• The [color=%negative%]Wiederganger Bite[/color] active skill costs [color=%positive%]1[/color] less AP and restores up to [color=%positive%]50%[/color] of the damage dealt directly to hitpoints."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroZombieInfectious
    {
        en = "Infectious Bite"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroZombieInfectious
    {
        en = "Weeks, months or even years of not brushing your teeth creates a virulent agent of decay.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• The [color=%negative%]Wiederganger Bite[/color] skill can inflict a poison that worsens over time."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroZombiePuppet
    {
        en = "Complete Obedience"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroZombiePuppet
    {
        en = "With the repeated saturation of dark magic, this undead has long-gotten used to being a puppet for others.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• The bonus stats from being [color=%negative%]Possessed[/color] are increased by 50%."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroZombieFallenHero
    {
        en = "Fallen Hero"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroZombieFallenHero
    {
        en = "Embrace your fate as another restless undead, destined to defy death itself and endure for an eternity.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Grants [color=%positive%]+3[/color] Action Points.\n• Being fatally slain can't stop you from being reanimated."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroSkeletonReconstruction
    {
        en = "Boneforge Mastery"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroSkeletonReconstruction
    {
        en = "These bones have become yet another weapon in your hands.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Has a [color=%positive%]100%[/color] chance to survive if struck down or fatally slain."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroSkeletonHarden
    {
        en = "Reinforced Framework"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroSkeletonHarden
    {
        en = "Drinking milk makes your bones strong, but bathing in the blood of your enemies makes them even stronger!\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Grants [color=%positive%]+15[/color] hitpoints and reduces slashing damage by [color=%positive%]25%[/color]."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroMummyCursedBody
    {
        en = "Cursed Body"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroMummyCursedBody
    {
        en = "Imbues the bearer with a malevolent dark energy, inflicting misfortune upon those who dare to strike them in combat.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Reduces the Resolve of adjacent enemies by [color=%negative%]-10[/color].\n• Grants a [color=%positive%]25%[/color] to curse your attacker upon taking damage."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroAncientKnowledge
    {
        en = "Ancient Knowledge"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroAncientKnowledge
    {
        en = "You have a deep understanding when it comes to ancient weaponry, allowing you use them more effectively.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Grants a bonus of [color=%positive%]6[/color]-[color=%positive%]12[/color] damage for one-hand 'Ancient' weapons.\n• Grants a bonus of [color=%positive%]8[/color]-[color=%positive%]24[/color] damage and [color=%positive%]+10%[/color] armour penetration for two-hand 'Ancient' weapons.\n• Named 'Ancient' weapons have an additional [color=%positive%]+10%[/color] chance to hit the head."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroMummyInsectBreath
    {
        en = "Breath of the Swarm"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroMummyInsectBreath
    {
        en = "Grants the user the unsettling ability to exhale a cloud of swarming insects, enveloping foes in a maelstrom of biting, stinging creatures.\n\n[color=#4f1800][u]Active:[/u][/color]\n• Unlocks the 'Insect Breath' active skill which applies a 7 turn debuff to an adjacent target.\n• Can only be used once per battle.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]15[/color] Fatigue."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroGhostGhastlyTouch
    {
        en = "Etheral Agility"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroGhostGhastlyTouch
    {
        en = "Bestows upon the user a ghostly nimbleness, allowing them to effortlessly phase through obstacles and adversaries alike.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• The [color=%negative%]Ghastly Touch[/color] skill costs [color=%positive%]1[/color] less AP and has [color=%positive%]+5%[/color] hit chance."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroGhostSpectralBody
    {
        en = "Phantasmal Composition"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroGhostSpectralBody
    {
        en = "As the user blurs between the realms of existence, they become as insubstantial as a fleeting dream, evading attacks with ease.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Make incoming melee attacks have a [color=%positive%]-10%[/color] chance to hit you.\n• Grants a complete immunity to all ranged attacks."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroGhostVanish
    {
        en = "Spectral Shift"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroGhostVanish
    {
        en = "Grants the ability to seamlessly traverse between realms, vanishing from one location and reappearing in another with ethereal grace.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• Upon taking damage, you will be automatically teleported to another empty tile.\n• Prioritises being at least 2 tiles away from any enemies."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroGhostPhase
    {
        en = "Phase Through"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroGhostPhase
    {
        en = "Like a wisp of mist on the wind, they glide effortlessly through both obstacles and adversaries alike.\n\n[color=#4f1800][u]Active:[/u][/color]\n• Unlocks the 'Phase Through' active skill which allows you to move up to 3 tiles away, dealing damage to any enemies you pass through.\n\n• Costs [color=%negative%]6[/color] AP and [color=%negative%]0[/color] Fatigue."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroGhostSoulEater
    {
        en = "Soul Eater"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroGhostSoulEater
    {
        en = "Empowers the wielder, allowing them to draw upon the life force of their foes, consuming their essence with each strike.\n\n[color=#4f1800][u]Passive:[/u][/color]\n• The [color=%negative%]Ghastly Touch[/color], [color=%negative%]Phase Through[/color], and [color=%negative%]Banshee Scream[/color] skills have [color=%positive%]33%[/color] to recover a stack of Nine Lives on hit."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroSummonSkeleton
    {
        en = "Osseous Resurrection"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroSummonSkeleton
    {
        en = "Grants the user the ability to use their blood as a medium to bind a lost soul to a pile of well maintained skeletal remains.\n\n[color=#4f1800][u]Active:[/u][/color]\n• Unlocks the 'Reanimate Skeleton' active skill which raises an undead minion in an adjacent tile.\n• The undead raised will have their stats increased based on the current resolve of the caster and will temporarily consume a useable corpse.\n• Taking this perk adds a single corpse to your stash, as well as the ability to obtain more corpses from suitable enemies.\n• The corpse used is returned to your stash at the end of combat, unless it has been destroyed.\n• Repeated use of the skill exacts a mental toll on the user, decreasing their mental state on each cast.\n• Unlocks a recipe in the crafting tent for producing Human Bones.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]35[/color] Fatigue."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroSummonZombie
    {
        en = "Undead Rebirth"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroSummonZombie
    {
        en = "Grants the user the ability to utilize their blood as a conduit, binding a departed soul to a meticulously preserved cadaver, facilitating the resurrection of the undead.\n\n[color=#4f1800][u]Active:[/u][/color]\n• Unlocks the 'Reanimate Zombie' active skill which raises an undead minion in an adjacent tile.\n• The undead raised will have their stats increased based on the current resolve of the caster and will temporarily consume a useable corpse.\n• Taking this perk adds a single corpse to your stash, as well as the ability to obtain more corpses from suitable enemies.\n• The corpse used is returned to your stash at the end of combat, unless it has been destroyed.\n• Repeated use of the skill exacts a mental toll on the user, decreasing their mental state on each cast.\n• Unlocks a recipe in the crafting tent for producing Human Carrion.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]35[/color] Fatigue."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuNecroSummonZombieDog
    {
        en = "Feral Reawakening"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuNecroSummonZombieDog
    {
        en = "Grants the user the ability to infuse their blood with necromantic energy, facilitating the reanimation of a deceased canine companion.\n\n[color=#4f1800][u]Active:[/u][/color]\n• Unlocks the 'Reanimate Hound' active skill which raises an undead minion in an adjacent tile.\n• The undead raised will have their stats increased based on the current resolve of the caster and will temporarily consume a useable corpse.\n• Taking this perk adds a single corpse to your stash, as well as the ability to obtain more corpses from suitable enemies.\n• The corpse used is returned to your stash at the end of combat, unless it has been destroyed.\n• Repeated use of the skill exacts a mental toll on the user, decreasing their mental state on each cast.\n• Unlocks a recipe in the crafting tent for producing Canine Carrion.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]15[/color] Fatigue."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuBackswing
    {
        en = "Follow-up Maneuver"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuBackswing
    {
        en = "\nMaster the art of turning failure into opportunity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Once per turn, when missing an attack against an opponent, restore [color=%positive%]3[/color] AP so long as the attack cost more than [color=%negative%]2[/color] AP.\n\n• If this effect triggers, the next attack this turn will then use [color=%negative%]85%[/color] of your Melee and Ranged Skill and only inflicts [color=%negative%]85%[/color] of normal damage.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuHackSpm
    {
        en = "Skullsplitter"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuHackSpm
    {
        // ::Const.Strings.PerkDescription.SsuHackSpm <- "\nUnleash the full potential of your axe with a series of devastating enhancements, turning every swing into a deadly opportunity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• [color=%skill%]Hack[/color] gains an [color=%positive%]additional[/color] attack but deals [color=%negative%]-20%[/color] damage.\n\n• [color=%skill%]Split Man[/color] gains [color=%positive%]+100%[/color] additional damage to the body.\n\n• [color=%skill%]Strike[/color] gains a follow up attack that deals [color=%negative%]25%[/color] of base damage. This additional attack cannot hit the head.\n\n• [color=%skill%]Chop[/color] deals [color=%positive%]+50%[/color] more damage to Hitpoints when hitting the head.\n\n• [color=%skill%]Cull[/color] refunds [color=%positive%]half[/color] of its Action Point and Fatigue cost when it kills a [color=%status%]Wavering[/color] or [color=%status%]Breaking[/color] enemy, and [color=%positive%]all[/color] of it when it kills a [color=%status%]Fleeing[/color] one.\n";
        mode = "pattern"
        en = "\nUnleash the full potential of your axe with a series of devastating enhancements, turning every swing into a deadly opportunity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• [color=%skill%]Hack[/color] gains an [color=%positive%]additional[/color] attack but deals [color=%negative%]-20%[/color] damage.\n\n• [color=%skill%]Split Man[/color] gains [color=%positive%]+100%[/color] additional damage to the body.\n\n• [color=%skill%]Strike[/color] gains a follow up attack that deals [color=%negative%]25%[/color] of base damage. This additional attack cannot hit the head.\n\n• [color=%skill%]Chop[/color] deals [color=%positive%]+50%[/color] more damage to Hitpoints when hitting the head.\n\n• [color=%skill%]Cull[/color] refunds [color=%positive%]half[/color] of its Action Point and Fatigue cost when it kills a [color=%status%]Wavering[/color] or [color=%status%]Breaking[/color] enemy, and [color=%positive%]all[/color] of it when it kills a [color=%status%]Fleeing[/color] one.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuFob
    {
        en = "Flurry of Blows"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuFob
    {
        // ::Const.Strings.PerkDescription.SsuFob <- "\n[color=%negative%][u]Requires:[/u] Piercing Damage[/color]\nLearn to target vitals with your piercing attacks!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Every attack that deals at least [color=%positive%]10[/color] damage to Hitpoints, applies a stacking debuff that lowers the target's threshold to receive injury and their Resolve by [color=%positive%]7%[/color].\n\n• If this attack does at least [color=%negative%]30[/color] damage, apply an addtional stack, then inflict a stackable [color=%status%]Bleed[/color] on your target. This effect deals [color=%positive%]10[/color] damage each turn, for two turns, and can stack up to [color=%positive%]5[/color] times.\n";
        mode = "pattern"
        en = "\n[color=%negative%][u]Requires:[/u] Piercing Damage[/color]\nLearn to target vitals with your piercing attacks!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Every attack that deals at least [color=%positive%]10[/color] damage to Hitpoints, applies a stacking debuff that lowers the target's threshold to receive injury and their Resolve by [color=%positive%]7%[/color].\n\n• If this attack does at least [color=%negative%]30[/color] damage, apply an addtional stack, then inflict a stackable [color=%status%]Bleed[/color] on your target. This effect deals [color=%positive%]10[/color] damage each turn, for two turns, and can stack up to [color=%positive%]5[/color] times.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuGuardian
    {
        en = "\n[color=%negative%][u]Requires:[/u] Shield[/color]\nProtect your allies with your shield!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Increase the Melee Defense, Ranged Defense, and Initiative of adjacent allies by [color=%positive%]8%[/color] of your total Melee Defense and Ranged Defense.\n\n• If multiple users with this perk are present, only the highest bonus applies.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuFurinkazan
    {
        en = "Furinkazan"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuFurinkazan
    {
        // ::Const.Strings.PerkDescription.SsuFurinkazan <- "\nMaster the art of movement!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduces the Action Point cost of movement skills that end in an attack by [color=%negative%]1[/color] and their Fatigue cost by [color=%negative%]50%[/color]\n\n• Affects [color=%skill%]Lunge[/color], [color=%skill%]Great Lunge[/color], [color=%skill%]Strafing Run[/color], [color=%skill%]Into the Fray[/color], and [color=%skill%]Audacious Charge[/color].\n";
        mode = "pattern"
        en = "\nMaster the art of movement!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduces the Action Point cost of movement skills that end in an attack by [color=%negative%]1[/color] and their Fatigue cost by [color=%negative%]50%[/color]\n\n• Affects [color=%skill%]Lunge[/color], [color=%skill%]Great Lunge[/color], [color=%skill%]Strafing Run[/color], [color=%skill%]Into the Fray[/color], and [color=%skill%]Audacious Charge[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuGrandslam
    {
        en = "Grand Slam"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuGrandslam
    {
        // ::Const.Strings.PerkDescription.SsuGrandslam <- "\nBeing massive has its pros and cons.\n\n[color=%passive%][u]Passive:[/u][/color]\n• The [color=%status%]Double Grip[/color] effect now increases damage by extra [color=%positive%]25%[/color].\n\n• Increases Armor penetration and damage by [color=%positive%]50%[/color] when Unarmed.\n\n• The [color=%perk%]Muscularity[/color] perk has its damage effect [color=%positive%]tripled[/color].\n\n• The free attack of [color=%skill%]Audacious Charge[/color] deals [color=%positive%]75%[/color] damage instead of [color=%positive%]50%[/color].\n\n• Fatigue cost of all skills is increased by [color=%negative%]8%[/color] of your Hitpoints\n\n• Melee and throwing AP costs are increased by [color=%negative%]1[/color]\n\n• Melee Defense, Ranged Defense, and Initiative are reduced by [color=%negative%]8%[/color] of your Hitpoints.\n\n• The maximum Hitpoint value for this perks bonuses and penalties is [color=%positive%]150[/color].\n\n• The [color=%skill%]Riposte[/color] skill has an additional [color=%negative%]-15%[/color] hit chance.\n\n• The [color=%perk%]Duelist[/color] perk now additionally provides [color=%positive%]+20%[/color] additional Armor penetration Two Handed weapons and [color=%positive%]+10%[/color] for One Handed weapons and Throwing Weapons.\n";
        mode = "pattern"
        en = "\nBeing massive has its pros and cons.\n\n[color=%passive%][u]Passive:[/u][/color]\n• The [color=%status%]Double Grip[/color] effect now increases damage by extra [color=%positive%]25%[/color].\n\n• Increases Armor penetration and damage by [color=%positive%]50%[/color] when Unarmed.\n\n• The [color=%perk%]Muscularity[/color] perk has its damage effect [color=%positive%]tripled[/color].\n\n• The free attack of [color=%skill%]Audacious Charge[/color] deals [color=%positive%]75%[/color] damage instead of [color=%positive%]50%[/color].\n\n• Fatigue cost of all skills is increased by [color=%negative%]8%[/color] of your Hitpoints\n\n• Melee and throwing AP costs are increased by [color=%negative%]1[/color]\n\n• Melee Defense, Ranged Defense, and Initiative are reduced by [color=%negative%]8%[/color] of your Hitpoints.\n\n• The maximum Hitpoint value for this perks bonuses and penalties is [color=%positive%]150[/color].\n\n• The [color=%skill%]Riposte[/color] skill has an additional [color=%negative%]-15%[/color] hit chance.\n\n• The [color=%perk%]Duelist[/color] perk now additionally provides [color=%positive%]+20%[/color] additional Armor penetration Two Handed weapons and [color=%positive%]+10%[/color] for One Handed weapons and Throwing Weapons.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuArmorMasteryCloth
    {
        en = "Cloth Armor Mastery"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuArmorMasteryCloth
    {
        // ::Const.Strings.PerkDescription.SsuArmorMasteryCloth <- "\nWithout anything weighing you down, you can jump around the battlefield unimpaired.\n\n[color=%passive%][u]Passive:[/u][/color]\n• If you start your turn adjacent to an enemy, automatically dash to the closest tile available that isn't within an enemy Zone of Control.\n\n• This dash costs [color=%positive%]4[/color] AP, with each other Cloth Armor Tree perk reducing the cost by [color=%negative%]1[/color] to a minimum of [color=%positive%]1[/color] AP.\n\n• Does not trigger if you are rooted unless you have the [color=%skill%]Freedom of Movement[/color] perk.\n";
        mode = "pattern"
        en = "\nWithout anything weighing you down, you can jump around the battlefield unimpaired.\n\n[color=%passive%][u]Passive:[/u][/color]\n• If you start your turn adjacent to an enemy, automatically dash to the closest tile available that isn't within an enemy Zone of Control.\n\n• This dash costs [color=%positive%]4[/color] AP, with each other Cloth Armor Tree perk reducing the cost by [color=%negative%]1[/color] to a minimum of [color=%positive%]1[/color] AP.\n\n• Does not trigger if you are rooted unless you have the [color=%skill%]Freedom of Movement[/color] perk.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuArmorMasteryLight
    {
        en = "Light Armor Mastery"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuArmorMasteryLight
    {
        en = "\nThe ability to move swiftly can seem almost like a dance if done by a true master.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Fatigue costs are reduced by up to [color=%positive%]25%[/color]. This bonus drops quickly when the combined weight of head and body Armor is above 15, and is gone at 20.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuArmorMasteryMedium
    {
        en = "Medium Armor Mastery"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuArmorMasteryMedium
    {
        en = "\nStraps and belts, the crux of any armor. Knowing how to stay flexible while bound up is what seperates the wheat from the chaff.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants additional Fatigue recovery and Ranged Defense based on your current Initiative divided by your Armor's total weight, reaching the maximum of [color=%positive%]+5[/color] when your Initiative is three times that weight.\n\n• This bonus only applies when the combined weight of head and body Armor is between [color=%negative%]20[/color] and [color=%negative%]40[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuArmorMasteryHeavy
    {
        en = "Heavy Armor Mastery"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuArmorMasteryHeavy
    {
        // ::Const.Strings.PerkDescription.SsuArmorMasteryHeavy <- "\nYou've learnt how to shift the substantial weight that your Armor has from a hinderance to an advantage.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Removes the penalties and [color=%positive%]doubles[/color] the Hitpoint mitigation effect applied by Heavy Armor [color=%status%]Encumbrance[/color].\n";
        mode = "pattern"
        en = "\nYou've learnt how to shift the substantial weight that your Armor has from a hinderance to an advantage.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Removes the penalties and [color=%positive%]doubles[/color] the Hitpoint mitigation effect applied by Heavy Armor [color=%status%]Encumbrance[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuSignaturemove
    {
        en = "Signature Move"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuSignaturemove
    {
        en = "\n[color=%negative%][u]Requires:[/u] Melee Damage[/color]\nLearn to take advantage of your weapon's momentum!\n\n[color=%passive%][u]Passive:[/u][/color]\n• The first connecting attack each turn has its Fatigue cost reduced based on the AP cost of the attack:\n2 AP : [color=%negative%]40%[/color] Fatigue Reduction\n3 AP : [color=%negative%]30%[/color] Fatigue Reduction\n4+ AP : [color=%negative%]20%[/color] Fatigue Reduction\n\n• Your subsequent attacks gain additional damage based on AP cost:\n2 AP : [color=%positive%]+30%[/color] Damage\n3 AP : [color=%positive%]+22.5%[/color] Damage\n4+ AP : [color=%positive%]+15%[/color] Damage\n\n• If your first attack connects and doesn't cost any AP, then the follow-up attack will gain an additional [color=%positive%]+10%[/color] hitchance instead.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuSpecialResolve
    {
        en = "Once More Into the Breach"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuSpecialResolve
    {
        // ::Const.Strings.PerkDescription.SsuSpecialResolve <- "\nSummon unwavering courage in the face of adversity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When Morale state is [color=%status%]Wavering[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]22%[/color].\n\n• When Morale state is [color=%status%]Breaking[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]38%[/color].\n\n• When Morale state is [color=%status%]Fleeing[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]57%[/color].\n\n• At the end of each turn, gain a chance equal to [color=%positive%]50%[/color] of your Resolve to increase your Morale by one stage.\n";
        mode = "pattern"
        en = "\nSummon unwavering courage in the face of adversity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When Morale state is [color=%status%]Wavering[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]22%[/color].\n\n• When Morale state is [color=%status%]Breaking[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]38%[/color].\n\n• When Morale state is [color=%status%]Fleeing[/color] increase Resolve, Ranged Skill, Melee Skill, Melee Defense, and Ranged Defense by [color=%positive%]57%[/color].\n\n• At the end of each turn, gain a chance equal to [color=%positive%]50%[/color] of your Resolve to increase your Morale by one stage.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuSpecialInitiative
    {
        en = "In Delay, There Lies No Plenty"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuSpecialInitiative
    {
        // ::Const.Strings.PerkDescription.SsuSpecialInitiative <- "\nHarness the power of quick reflexes.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Deal [color=%positive%]25%[/color] more damage for the rest of the round when you are the first to act in it.\n\n• Also grants immunity to [color=%status%]Staggered[/color].\n";
        mode = "pattern"
        en = "\nHarness the power of quick reflexes.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Deal [color=%positive%]25%[/color] more damage for the rest of the round when you are the first to act in it.\n\n• Also grants immunity to [color=%status%]Staggered[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuSpecialHitpoints
    {
        en = "Too Stubborn to Die"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuSpecialHitpoints
    {
        en = "\nEmbrace your indomitable spirit.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]0.75%[/color] damage reduction for every [color=%negative%]1%[/color] of missing Hitpoints.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuSpecialFatigue
    {
        en = "Cycled Breathing"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuSpecialFatigue
    {
        // ::Const.Strings.PerkDescription.SsuSpecialFatigue <- "\nMaster your breath so that no moment of rest is wasted.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When you end your turn, any Action Points you have left are spent to recover, reducing Fatigue by [color=%positive%]8%[/color] of your maximum Fatigue for each point.\n\n• Does not trigger on a turn in which you used the [color=%skill%]Recover[/color] skill.\n\n• Gain [color=%positive%]+1[/color] Action Point on every turn you start at [color=%negative%]25%[/color] Fatigue or less.\n";
        mode = "pattern"
        en = "\nMaster your breath so that no moment of rest is wasted.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When you end your turn, any Action Points you have left are spent to recover, reducing Fatigue by [color=%positive%]8%[/color] of your maximum Fatigue for each point.\n\n• Does not trigger on a turn in which you used the [color=%skill%]Recover[/color] skill.\n\n• Gain [color=%positive%]+1[/color] Action Point on every turn you start at [color=%negative%]25%[/color] Fatigue or less.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuSpecialMeleeskill
    {
        en = "Unpredictible Attacker"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuSpecialMeleeskill
    {
        en = "\nConfound your foes with deceptive strikes.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When attacking a target, you follow-up with a quick attack that deals a percentage of the initial attack's damage equal to [color=%positive%]50%[/color] of your Melee Skill.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuSpecialMeleedefense
    {
        en = "Total Cover"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuSpecialMeleedefense
    {
        en = "\n[color=%negative%][u]Requires:[/u] Shield[/color]\nMaster the art of holding your shield where it covers the ones beside you.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain additional Block equal to [color=%positive%]10%[/color] of your Melee Defense.\n\n• Adjacent allies gain [color=%positive%]50%[/color] of your Block.\n\n• If multiple users with this perk are present, only the highest bonus applies.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuSpecialRangedskill
    {
        en = "The Ace of Aces"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuSpecialRangedskill
    {
        en = "\nBoom, headshot.\n\n[color=%passive%][u]Passive:[/u][/color]\n• When using ranged weapons, gain a bonus [color=%positive%]+5%[/color] chance to hit the head.\n\n• Additionally, for every ranged enemy that you kill, gain a permanent [color=%positive%]+1%[/color] to that chance.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuSpecialRangeddefense
    {
        en = "Evasive Maneuvers"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuSpecialRangeddefense
    {
        // ::Const.Strings.PerkDescription.SsuSpecialRangeddefense <- "\nIncreased reaction speed helps you avoid being inflicted by negative effects.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Most Negative effects will have a seperate roll against your Ranged Defense before applying to you.\n\n• These Negative effect include: [color=%status%]Charm[/color], [color=%status%]Hexed[/color], [color=%status%]Bleeding[/color], [color=%status%]Dazed[/color], [color=%status%]Disarmed[/color], [color=%status%]Distracted[/color], [color=%status%]Poisons[/color], [color=%status%]Horrified[/color], [color=%status%]Insect Swarm[/color], [color=%status%]Baffled[/color], [color=%status%]Staggered[/color], [color=%status%]Stunned[/color], [color=%status%]Withered[/color], and [color=%status%]Netted[/color].\n";
        mode = "pattern"
        en = "\nIncreased reaction speed helps you avoid being inflicted by negative effects.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Most Negative effects will have a seperate roll against your Ranged Defense before applying to you.\n\n• These Negative effect include: [color=%status%]Charm[/color], [color=%status%]Hexed[/color], [color=%status%]Bleeding[/color], [color=%status%]Dazed[/color], [color=%status%]Disarmed[/color], [color=%status%]Distracted[/color], [color=%status%]Poisons[/color], [color=%status%]Horrified[/color], [color=%status%]Insect Swarm[/color], [color=%status%]Baffled[/color], [color=%status%]Staggered[/color], [color=%status%]Stunned[/color], [color=%status%]Withered[/color], and [color=%status%]Netted[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuRetrofithooks
    {
        en = "Retrofitted Hooks"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuRetrofithooks
    {
        // ::Const.Strings.PerkDescription.SsuRetrofithooks <- "\nPull your enemy closer!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Hook[/color] skill when you are wielding a reach weapon, which allows you to pull your target one tile towards you.\n\n• If your weapon already has this skill, then it will cost [color=%negative%]20%[/color] less Fatigue and gain an additional [color=%positive%]+10%[/color] chance to hit.\n";
        mode = "pattern"
        en = "\nPull your enemy closer!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Hook[/color] skill when you are wielding a reach weapon, which allows you to pull your target one tile towards you.\n\n• If your weapon already has this skill, then it will cost [color=%negative%]20%[/color] less Fatigue and gain an additional [color=%positive%]+10%[/color] chance to hit.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuIrresistibleimpulse
    {
        en = "Irresistible Impulse"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuIrresistibleimpulse
    {
        // ::Const.Strings.PerkDescription.SsuIrresistibleimpulse <- "\nEmbrace the adrenaline, and feel it course through your veins!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Each time you use the [color=%skill%]Adrenaline[/color] skill, gain [color=%positive%]+6[/color] Fatigue recovery, [color=%positive%]+5[/color] Melee Skill, [color=%positive%]+5%[/color] damage, and make enemies [color=%positive%]25%[/color] more likely to target you until the end of your next turn.\n";
        mode = "pattern"
        en = "\nEmbrace the adrenaline, and feel it course through your veins!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Each time you use the [color=%skill%]Adrenaline[/color] skill, gain [color=%positive%]+6[/color] Fatigue recovery, [color=%positive%]+5[/color] Melee Skill, [color=%positive%]+5%[/color] damage, and make enemies [color=%positive%]25%[/color] more likely to target you until the end of your next turn.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuAudaciouscharge
    {
        en = "Audacious Charge"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuAudaciouscharge
    {
        // ::Const.Strings.PerkDescription.SsuAudaciouscharge <- "\nCharge forward with all your might!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Audacious Charge[/color] skill which allows you to Charge towards a tile up to two tiles away, [color=%status%]Stagger[/color] a random enemy adjacent to that tile, then perform a free attack against them dealing [color=%positive%]50%[/color] of your main-hand weapon damage, or [color=%positive%]75%[/color] with the [color=%perk%]Grand Slam[/color] perk.\n\n• If the target was already [color=%status%]Staggered[/color] or [color=%status%]Dazed[/color], inflict [color=%status%]Stun[/color].\n\n• Cannot be used when engaged in melee, or used to pass through enemy zones of control.\n\n• Picking this perk will also add [color=%perk%]Furinkazan[/color] to your perk tree, which can reduce the cost of [color=%skill%]Audacious Charge[/color].\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]25[/color] Fatigue. \n";
        mode = "pattern"
        en = "\nCharge forward with all your might!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Audacious Charge[/color] skill which allows you to Charge towards a tile up to two tiles away, [color=%status%]Stagger[/color] a random enemy adjacent to that tile, then perform a free attack against them dealing [color=%positive%]50%[/color] of your main-hand weapon damage, or [color=%positive%]75%[/color] with the [color=%perk%]Grand Slam[/color] perk.\n\n• If the target was already [color=%status%]Staggered[/color] or [color=%status%]Dazed[/color], inflict [color=%status%]Stun[/color].\n\n• Cannot be used when engaged in melee, or used to pass through enemy zones of control.\n\n• Picking this perk will also add [color=%perk%]Furinkazan[/color] to your perk tree, which can reduce the cost of [color=%skill%]Audacious Charge[/color].\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]25[/color] Fatigue. \n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuBattlerhaposdy
    {
        en = "Battle Rhapsody"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuBattlerhaposdy
    {
        en = "\nHarmonize your movements and attacks to create a deadly performance that leaves your enemies in awe and disarray.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Every successful attack provides a stacking effect which increases Melee Skill, Ranged Skill and Initiative by [color=%positive%]+2[/color].\n\n• Your Action Points are increased by a total of [color=%positive%]+1[/color] at 3 stacks, [color=%positive%]+2[/color] at 6 stacks and [color=%positive%]+3[/color] at 10 stacks.\n\n• Attacks performed against enemies which aren't adjacent only grant a stack after two successful hits.\n\n• You lose half of the stacks if you miss an attack or if you get hit.\n\n• Cannot have more than 10 stacks.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuPerseverance
    {
        en = "Perseverance"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuPerseverance
    {
        // ::Const.Strings.PerkDescription.SsuPerseverance <- "\nLearn to persevere in the face of adversity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Damage to health is reduced by up to [color=%negative%]60%[/color] based on how much base damage is dealt to you.\n\n• If an attack triggers over [color=%negative%]20%[/color] damage reduction, half of the damage that was ignored will be converted to a [color=%status%]Bleed[/color] that will last for two turns.\n\n• Damage reduction calculation: For every [color=%positive%]5[/color] points of damage exceeding 25, gain one iteration that increments damage reduction by [color=%positive%]+0.5%[/color], capping at [color=%positive%]3.0%[/color]. Final damage reduction is equal to the sum percentage of all increments.\n";
        mode = "pattern"
        en = "\nLearn to persevere in the face of adversity.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Damage to health is reduced by up to [color=%negative%]60%[/color] based on how much base damage is dealt to you.\n\n• If an attack triggers over [color=%negative%]20%[/color] damage reduction, half of the damage that was ignored will be converted to a [color=%status%]Bleed[/color] that will last for two turns.\n\n• Damage reduction calculation: For every [color=%positive%]5[/color] points of damage exceeding 25, gain one iteration that increments damage reduction by [color=%positive%]+0.5%[/color], capping at [color=%positive%]3.0%[/color]. Final damage reduction is equal to the sum percentage of all increments.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuBruiser
    {
        en = "Bruiser"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuBruiser
    {
        en = "\nLearn to beat down your opponents.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain scaling buffs to Fatigue and Armor damage based on the damage from your Mainhand weapon. Every [color=%positive%]3[/color] points of maximum damage grants and additional [color=%positive%]+1%[/color] Armor damage and [color=%positive%]+5%[/color] Fatigue damage.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuTrumpcard
    {
        en = "Trump Card"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuTrumpcard
    {
        // ::Const.Strings.PerkDescription.SsuTrumpcard <- "\nThis character is quick to understand the fighting style of their opponents, getting better at fighting them as the combat draws on.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Your first melee attack against each enemy leaves them [color=%status%]Distracted[/color] before it is rolled, hit or miss. This can only happen once per enemy in each battle.\n\n• [color=%status%]Distracted[/color] enemies have their damage, Initiative, and Block reduced by [color=%negative%]35%[/color] for one turn.\n";
        mode = "pattern"
        en = "\nThis character is quick to understand the fighting style of their opponents, getting better at fighting them as the combat draws on.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Your first melee attack against each enemy leaves them [color=%status%]Distracted[/color] before it is rolled, hit or miss. This can only happen once per enemy in each battle.\n\n• [color=%status%]Distracted[/color] enemies have their damage, Initiative, and Block reduced by [color=%negative%]35%[/color] for one turn.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuBlock
    {
        en = "Block Training"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuBlock
    {
        en = "\nYou have learned to block blows with your weapon.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Whenever you are attacked by an adjacent opponent, they roll the attack a second time against your Melee Skill.\n\n• On a success, you receive only [color=%negative%]40%[/color] of the attack's damage. Otherwise gain between [color=%positive%]0-20%[/color] damage reduction based on the result.\n\n• Skilled and master blockers receive only [color=%negative%]35%[/color] and [color=%negative%]30%[/color] on a success, and up to [color=%positive%]30%[/color] and [color=%positive%]40%[/color] damage reduction otherwise.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuDiscipline
    {
        en = "Discipline"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuDiscipline
    {
        en = "\nThis character's senses are heightened when faced with mortal danger.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]+10[/color] Melee Defence and [color=%positive%]5[/color] Ranged Defense each time you get hit by an attack.\n\n• This bonus lasts until the start of your turn or until an attack misses against you.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuRavager
    {
        en = "Ravager"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuRavager
    {
        en = "\nTake advantage of the fear in their eyes.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain a stacking buff to Melee and Ranged Skill when attacking an enemy with a lower morale state than yours, and gain an additional bonus based on their total Fatigue percentage.\n\n• Gain [color=%positive%]+5[/color] melee skill and half that as ranged skill for each difference in morale tier, and an additional [color=%positive%]1[/color] for each 20% of their accumulated Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuAssistance
    {
        en = "Assistance"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuAssistance
    {
        // ::Const.Strings.PerkDescription.SsuAssistance <- "\n[color=%negative%][u]Requires:[/u] Two-Handed Melee Weapon[/color]\nWhere one blow lands, yours is quick to follow.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Assistance[/color] skill which, until the start of your next turn, makes you perform a free attack against any enemy within your attack range that gets hit by an ally's melee attack.\n\n• These attacks deal [color=%negative%]50%[/color] less damage.\n\n• Can not be used, and does not trigger, while engaged in melee.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]30[/color] Fatigue.\n";
        mode = "pattern"
        en = "\n[color=%negative%][u]Requires:[/u] Two-Handed Melee Weapon[/color]\nWhere one blow lands, yours is quick to follow.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Assistance[/color] skill which, until the start of your next turn, makes you perform a free attack against any enemy within your attack range that gets hit by an ally's melee attack.\n\n• These attacks deal [color=%negative%]50%[/color] less damage.\n\n• Can not be used, and does not trigger, while engaged in melee.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]30[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuParthianshot
    {
        en = "Parthian Shot"
        ru = "Парфянский выстрел"
    }
    // context: ::Const.Strings.PerkDescription.SsuParthianshot
    {
        en = "\n[color=%negative%][u]Requires:[/u] Ranged Weapon[/color]\nMaster the ancient tactic of the Parthian Shot, allowing you to make a precise ranged attack while retreating, catching your enemies off guard and striking fear into their ranks.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Damage penetration and Damage to Hitpoints are increased by [color=%positive%]+2%[/color] of your remaining Action Points.\n\n• The first tile moved each turn costs no Action Points and refunds its Fatigue cost, regardless of terrain, height or other movement penalties.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuTakeAim
    {
        en = "Take Aim"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuTakeAim
    {
        // ::Const.Strings.PerkDescription.SsuTakeAim <- "\n[color=%negative%][u]Requires:[/u] Firearm[/color]\nHold your breath, pick your mark and let the others rush in first.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Take Aim[/color] skill, which makes you wait your turn, or ends it if you have already waited, and leaves you taking aim until your next firearm attack or the end of your next turn.\n\n• [color=%skill%]Fire Shot[/color] ignores hit chance penalties from distance and blocked lines of fire, and can not go astray.\n\n• [color=%skill%]Line Them Up[/color] passes by allies.\n\n• [color=%skill%]Fire Handgonne[/color] gains [color=%positive%]+1[/color] maximum range.\n\n• [color=%skill%]Fire Shell[/color] hits a single target for [color=%positive%]twice[/color] the damage and leaves it and everyone next to it [color=%status%]Shellshocked[/color].\n\n• Each shot of [color=%skill%]Rapid Shots[/color] that hits pierces through to the target behind for [color=%positive%]50%[/color] damage.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]10[/color] Fatigue.\n";
        mode = "pattern"
        en = "\n[color=%negative%][u]Requires:[/u] Firearm[/color]\nHold your breath, pick your mark and let the others rush in first.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Take Aim[/color] skill, which makes you wait your turn, or ends it if you have already waited, and leaves you taking aim until your next firearm attack or the end of your next turn.\n\n• [color=%skill%]Fire Shot[/color] ignores hit chance penalties from distance and blocked lines of fire, and can not go astray.\n\n• [color=%skill%]Line Them Up[/color] passes by allies.\n\n• [color=%skill%]Fire Handgonne[/color] gains [color=%positive%]+1[/color] maximum range.\n\n• [color=%skill%]Fire Shell[/color] hits a single target for [color=%positive%]twice[/color] the damage and leaves it and everyone next to it [color=%status%]Shellshocked[/color].\n\n• Each shot of [color=%skill%]Rapid Shots[/color] that hits pierces through to the target behind for [color=%positive%]50%[/color] damage.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]10[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuMasteryFirearm
    {
        en = "Firearm Mastery"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuMasteryFirearm
    {
        // ::Const.Strings.PerkDescription.SsuMasteryFirearm <- "\nMaster the art of black powder, be it shot, shrapnel or shell.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%positive%]25%[/color] less Fatigue.\n\n• View range and maximum firing range with firearms is increased by [color=%positive%]+1[/color].\n\n• [color=%skill%]Reload[/color] costs [color=%positive%]3[/color] fewer Action Points with firearms.\n\n• [color=%skill%]Line Them Up[/color] hits one more tile.\n\n• A shell from [color=%skill%]Fire Shell[/color] lands when your turn resumes after waiting instead of at the start of your next turn.\n\n• [color=%skill%]Improvised Strike[/color] is twice as likely to daze or stagger when used with a firearm.\n";
        mode = "pattern"
        en = "\nMaster the art of black powder, be it shot, shrapnel or shell.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%positive%]25%[/color] less Fatigue.\n\n• View range and maximum firing range with firearms is increased by [color=%positive%]+1[/color].\n\n• [color=%skill%]Reload[/color] costs [color=%positive%]3[/color] fewer Action Points with firearms.\n\n• [color=%skill%]Line Them Up[/color] hits one more tile.\n\n• A shell from [color=%skill%]Fire Shell[/color] lands when your turn resumes after waiting instead of at the start of your next turn.\n\n• [color=%skill%]Improvised Strike[/color] is twice as likely to daze or stagger when used with a firearm.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuDryadSummonWolf
    {
        en = "Call Verdant Hound"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuDryadSummonWolf
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nCall upon your loyal Greenwood companions!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill which summons a 'Verdant Hound', a nimble creature which can flank and harrass the enemy with its superior agility.\n\n• Each use consumes a single charge of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]20[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuDryadSummonSnake
    {
        en = "Conjure Thicket Stalker"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuDryadSummonSnake
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nConjurer one among the deadliest of Greenwood predators!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill which summons a 'Thicket Stalker', a deadly assassin which can bind and harass even the hardiest of opponents.\n\n• Each use consumes a single charge of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]30[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuDryadSummonUnhold
    {
        en = "Beckon Woodland Protector"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuDryadSummonUnhold
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nBeckon forth the stalwart defenders of the Greenwoods!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill which summons a 'Woodland Protector', an ironbark bulwark which can break even the most resilient of shieldwalls.\n\n• Each use consumes three charges of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]40[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuDryadSummonLindwurm
    {
        en = "Summon Forest Avatar"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuDryadSummonLindwurm
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nSummons the living culmination of all the anger the Greenwoods can bring to bear!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill which summons a 'Forest Avatar', the most powerful denizen of the Greenwoods, one which will surely bring to your foes all the fury that your wrath entails.\n\n• Each use consumes all five charges of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]9[/color] AP and [color=%negative%]50[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuDryadForestBlessing
    {
        en = "Blessing of the Forest"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuDryadForestBlessing
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nAwaken the Greenwoods beastial nature and let your foes fertilize your home!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill to buff a single ally granting them increased damage and combat ability.\n\n• Each use consumes a single charge of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]30[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuDryadNaturalRegrowth
    {
        en = "Natural Regrowth"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuDryadNaturalRegrowth
    {
        en = "\n[color=%negative%][u]Requires:[/u] Heart of the Forest[/color]\nBring to your allies the gentle touch of the forest!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks an active skill to heal a single ally and cure them of any temporary injuries.\n\n• Each use consumes a single charge of the 'Heart of the Forest'.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]15[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendAthlete
    {
        en = "\nA training a day keeps the exhaustion away.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduce the Fatigue cost of all your skills and movement by a percentage equal to [color=%negative%]20%[/color] of your maximum usable Fatigue after gear weight is accounted for.\n"
        ru = "\nТренировка в день — и усталость прочь.\n\n[color=%passive%][u]Пассивно:[/u][/color]\n• Снижает затраты выносливости на все ваши умения и движение на процент, равный [color=%negative%]20%[/color] от вашей максимальной доступной выносливости с учётом веса снаряжения.\n"
    }
    // context: ::Const.Strings.PerkDescription.LegendSmackdown
    {
        // ::Const.Strings.PerkDescription.LegendSmackdown = "\nUse your size and strength to bully your way into a prime position.\n\n[color=%passive%][u]Passive:[/u][/color] \n• Effectiveness vs Armor is increased by [color=%positive%]+20%[/color]. The bonus is increased to [color=%positive%]+30%[/color] for Two-Handed Weapons.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Wind Up[/color] skill which prepares your next attack to [color=%status%]Knock Back[/color] and [color=%status%]Baffle[/color] your target on hit.\n• [color=%status%]Baffled[/color] enemies suffer [color=%negative%]-15%[/color] Damage, Fatigue, and Initiative.\n\n• Additionally, on hit, reduce targets AP by [color=%negative%]2[/color] for two turns.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]15[/color] Fatigue.\n\n• AP cost is reduced to [color=%negative%]1[/color] if wielding a Two-Handed Melee weapon. Works only with melee weapons, unarmed attacks and one handed slings. With one handed slings it will grant the [color=%skill%]Prepare Bullet[/color] effect.\n";
        mode = "pattern"
        en = "\nUse your size and strength to bully your way into a prime position.\n\n[color=%passive%][u]Passive:[/u][/color] \n• Effectiveness vs Armor is increased by [color=%positive%]+20%[/color]. The bonus is increased to [color=%positive%]+30%[/color] for Two-Handed Weapons.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Wind Up[/color] skill which prepares your next attack to [color=%status%]Knock Back[/color] and [color=%status%]Baffle[/color] your target on hit.\n• [color=%status%]Baffled[/color] enemies suffer [color=%negative%]-15%[/color] Damage, Fatigue, and Initiative.\n\n• Additionally, on hit, reduce targets AP by [color=%negative%]2[/color] for two turns.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]15[/color] Fatigue.\n\n• AP cost is reduced to [color=%negative%]1[/color] if wielding a Two-Handed Melee weapon. Works only with melee weapons, unarmed attacks and one handed slings. With one handed slings it will grant the [color=%skill%]Prepare Bullet[/color] effect.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendLastStand
    {
        en = "\n'This is the hill that you will NOT die on!'\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]+1[/color] additional Melee and Ranged Defense for every [color=%negative%]2%[/color] of missing Hitpoints below [color=%negative%]66%[/color]\n\n• Gain [color=%positive%]+1[/color] additional Action Points for every [color=%negative%]20%[/color] of missing Hitpoints.\n\n• When below [color=%negative%]44%[/color] Hitpoints this character becomes immune to the effects of subsequent injuries, and morale is no longer affected by health loss.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendSpecialistInventor
    {
        // ::Const.Strings.PerkDescription.LegendSpecialistInventor = "\nUsing your wits and tools, you've managed to create aids, which help you use unwieldy mechanical weapons with skill and dexterity.\n\n[color=%passive%][u]Specialist Weapon Perk:[/u][/color]\n• Gain [color=%positive%]+12[/color] chance to hit while using a Firearm.\n\n• Reduce AP cost for firearm [color=%skill%]Reload[/color] by [color=%negative%]1[/color] and [color=%positive%]10%[/color] bonus damage when taking [color=%perk%]Firearm Mastery[/color].\n\n• Gain [color=%positive%]+12[/color] chance to hit while using a Firelance.\n\n• When taking [color=%perk%]Spear Mastery[/color] you will also gain [color=%positive%]10%[/color] bonus damage.\n\n• For other weapons classified as Firearms, you can get a scaling percentage of these bonuses, starting from 25% and increasing gradually to 100% by 5% for each level with the maximum bonus gained at level 15.\n";
        mode = "pattern"
        en = "\nUsing your wits and tools, you've managed to create aids, which help you use unwieldy mechanical weapons with skill and dexterity.\n\n[color=%passive%][u]Specialist Weapon Perk:[/u][/color]\n• Gain [color=%positive%]+12[/color] chance to hit while using a Firearm.\n\n• Reduce AP cost for firearm [color=%skill%]Reload[/color] by [color=%negative%]1[/color] and [color=%positive%]10%[/color] bonus damage when taking [color=%perk%]Firearm Mastery[/color].\n\n• Gain [color=%positive%]+12[/color] chance to hit while using a Firelance.\n\n• When taking [color=%perk%]Spear Mastery[/color] you will also gain [color=%positive%]10%[/color] bonus damage.\n\n• For other weapons classified as Firearms, you can get a scaling percentage of these bonuses, starting from 25% and increasing gradually to 100% by 5% for each level with the maximum bonus gained at level 15.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendBallistics
    {
        en = "\nBe it wind, a moving target or rain - a practiced archer knows just how the projectiles will fly.\n\n[color=%passive%][u]Passive:[/u][/color]\n• An additional [color=%positive%]5%[/color] of damage inflicted with crossbows ignores armor and an additional [color=%positive%]15%[/color] if the target is 3 or less tiles away.\n\n• Gain [color=%positive%]2[/color] Ranged Damage per tile of distance between you and your target.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendBarrage
    {
        // ::Const.Strings.PerkDescription.LegendBarrage = "\nMake them fight in the shade.\n\n[color=%passive%][u]Passive:[/u][/color]\n• [color=%skill%]Sling Stone[/color] will now [color=%status%]Debilitate[/color] on headshots, [color=%status%]Baffle[/color] on body shots and ignore shield bonuses.\n\n• [color=%skill%]Fire Shot[/color], [color=%skill%]Rapid Shots[/color], [color=%skill%]Fire Handgonne[/color], [color=%skill%]Fire Shell[/color] and [color=%skill%]Line Them Up[/color] will apply [color=%status%]Shellshocked[/color] on headshots.\n\n• [color=%skill%]Sling Heavy Stone[/color] will stun on headshots.\n\n• [color=%skill%]Volley[/color] will fire an additional shot.\n\n• [color=%skill%]Shoot Bolt[/color], [color=%skill%]Piercing Bolt[/color] and [color=%skill%]Shoot Stake[/color] headshots reduces the cost of [color=%skill%]Reload Bolt[/color] to [color=%negative%]0[/color] AP and [color=%negative%]10[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nMake them fight in the shade.\n\n[color=%passive%][u]Passive:[/u][/color]\n• [color=%skill%]Sling Stone[/color] will now [color=%status%]Debilitate[/color] on headshots, [color=%status%]Baffle[/color] on body shots and ignore shield bonuses.\n\n• [color=%skill%]Fire Shot[/color], [color=%skill%]Rapid Shots[/color], [color=%skill%]Fire Handgonne[/color], [color=%skill%]Fire Shell[/color] and [color=%skill%]Line Them Up[/color] will apply [color=%status%]Shellshocked[/color] on headshots.\n\n• [color=%skill%]Sling Heavy Stone[/color] will stun on headshots.\n\n• [color=%skill%]Volley[/color] will fire an additional shot.\n\n• [color=%skill%]Shoot Bolt[/color], [color=%skill%]Piercing Bolt[/color] and [color=%skill%]Shoot Stake[/color] headshots reduces the cost of [color=%skill%]Reload Bolt[/color] to [color=%negative%]0[/color] AP and [color=%negative%]10[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendNearDeathExperience
    {
        // ::Const.Strings.PerkDescription.LegendNearDeathExperience = "\nOnce you experience near-death you simply know what to expect, and learn to master the chaos of battle.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Confers an experience point bonus based on Hitpoints lost and [color=%status%]Injuries[/color] gained during combat. Gain [color=%positive%]1[/color] XP per Hitpoint and [color=%positive%]10[/color] per [color=%status%]Injuries[/color]. Experience gain is reduced by [color=%negative%]90%[/color] at level 12 and above.\n\n• Hitpoint damage taken is reduced by [color=%negative%]5%[/color] and Resolve is increased by [color=%positive%]3[/color] for each [color=%status%]Injury[/color] you have up to a maximum of [color=%negative%]30%[/color] and [color=%positive%]15[/color] achieved at 6 [color=%status%]Injuries[/color]. Counts both regular and permanent [color=%status%]Injuries[/color].\n\n• Gain [color=%positive%]+5[/color] Melee Defense for every [color=%status%]Injury[/color] you have, including permanent ones.\n\n• Gain [color=%positive%]+5[/color] Melee Skill for each negative status effect you have, such as [color=%status%]Dazed[/color], [color=%status%]Staggered[/color], [color=%status%]Poisoned[/color], [color=%status%]Debilitated[/color] and [color=%status%]Bleeding[/color].\n\n• Gain [color=%positive%]+5[/color] Resolve for every [color=%negative%]33%[/color] of missing Hitpoints.\n\n• Gain [color=%positive%]+5[/color] Initiative for every [color=%negative%]33%[/color] of accumulated Fatigue.\n\n• If all four of the above conditions are met at least once, gain an additional [color=%positive%]+15%[/color] total damage and damage reduction.\n";
        mode = "pattern"
        en = "\nOnce you experience near-death you simply know what to expect, and learn to master the chaos of battle.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Confers an experience point bonus based on Hitpoints lost and [color=%status%]Injuries[/color] gained during combat. Gain [color=%positive%]1[/color] XP per Hitpoint and [color=%positive%]10[/color] per [color=%status%]Injuries[/color]. Experience gain is reduced by [color=%negative%]90%[/color] at level 12 and above.\n\n• Hitpoint damage taken is reduced by [color=%negative%]5%[/color] and Resolve is increased by [color=%positive%]3[/color] for each [color=%status%]Injury[/color] you have up to a maximum of [color=%negative%]30%[/color] and [color=%positive%]15[/color] achieved at 6 [color=%status%]Injuries[/color]. Counts both regular and permanent [color=%status%]Injuries[/color].\n\n• Gain [color=%positive%]+5[/color] Melee Defense for every [color=%status%]Injury[/color] you have, including permanent ones.\n\n• Gain [color=%positive%]+5[/color] Melee Skill for each negative status effect you have, such as [color=%status%]Dazed[/color], [color=%status%]Staggered[/color], [color=%status%]Poisoned[/color], [color=%status%]Debilitated[/color] and [color=%status%]Bleeding[/color].\n\n• Gain [color=%positive%]+5[/color] Resolve for every [color=%negative%]33%[/color] of missing Hitpoints.\n\n• Gain [color=%positive%]+5[/color] Initiative for every [color=%negative%]33%[/color] of accumulated Fatigue.\n\n• If all four of the above conditions are met at least once, gain an additional [color=%positive%]+15%[/color] total damage and damage reduction.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SpecCrossbow
    {
        en = "Crossbow Mastery"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SpecCrossbow
    {
        // ::Const.Strings.PerkDescription.SpecCrossbow = "\nMaster crossbows, and learn where to aim best.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• An additional [color=%positive%]10%[/color] of damage inflicted with crossbows ignores armor.\n\n• [color=%skill%]Improvised Strike[/color] is twice as likely to daze or stagger when used with a crossbow.\n";
        mode = "pattern"
        en = "\nMaster crossbows, and learn where to aim best.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• An additional [color=%positive%]10%[/color] of damage inflicted with crossbows ignores armor.\n\n• [color=%skill%]Improvised Strike[/color] is twice as likely to daze or stagger when used with a crossbow.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.HoldOut
    {
        // ::Const.Strings.PerkDescription.HoldOut = "\nKeep it together!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants [color=%positive%]+8[/color] Hitpoints.\n\n• Any negative status effect with a finite duration (e.g., [color=%status%]Bleeding[/color], [color=%status%]Charmed[/color]) has its duration reduced to one turn.\n\n• Status effects that have their effects grow weaker over several turns (e.g., Goblin [color=%status%]Poison[/color]) are at their weakest state from the start.\n\n• Grants a [color=%negative%]25%[/color] reduction to the effect of all negative status effects.\n\n• Raises the chance to survive being struck down and not killed from [color=%negative%]33%[/color] to [color=%positive%]66%[/color].\n\n• Allows the use of a second Sequence without negative effects.\n";
        mode = "pattern"
        en = "\nKeep it together!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants [color=%positive%]+8[/color] Hitpoints.\n\n• Any negative status effect with a finite duration (e.g., [color=%status%]Bleeding[/color], [color=%status%]Charmed[/color]) has its duration reduced to one turn.\n\n• Status effects that have their effects grow weaker over several turns (e.g., Goblin [color=%status%]Poison[/color]) are at their weakest state from the start.\n\n• Grants a [color=%negative%]25%[/color] reduction to the effect of all negative status effects.\n\n• Raises the chance to survive being struck down and not killed from [color=%negative%]33%[/color] to [color=%positive%]66%[/color].\n\n• Allows the use of a second Sequence without negative effects.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Indomitable
    {
        // ::Const.Strings.PerkDescription.Indomitable = "\n'Mountains cannot be moved, nor taken down!'\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Indomitable[/color] skill which grants a [color=%negative%]50%[/color] damage reduction, as well as immunity to being [color=%status%]Stunned[/color], [color=%status%]Knocked Back[/color], [color=%status%]Grabbed[/color], or [color=%status%]Swallowed[/color] for one turn.\n\n• Base Resolve is [color=%positive%]doubled[/color] until the effect ends.\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]25[/color] Fatigue.\n";
        mode = "pattern"
        en = "\n'Mountains cannot be moved, nor taken down!'\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Indomitable[/color] skill which grants a [color=%negative%]50%[/color] damage reduction, as well as immunity to being [color=%status%]Stunned[/color], [color=%status%]Knocked Back[/color], [color=%status%]Grabbed[/color], or [color=%status%]Swallowed[/color] for one turn.\n\n• Base Resolve is [color=%positive%]doubled[/color] until the effect ends.\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]25[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendTwirl
    {
        // ::Const.Strings.PerkDescription.LegendTwirl = "\nPractice in physical movement with a partner has given the ability to take the lead and move someone's body in a twirling movement.\n\n[color=%passive%][u]Passive:[/u][/color]\n • The [color=%skill%]Rotation[/color] skill can now target enemies as well as allies. If you don't have [color=%perk%]Rotation[/color], taking this perk will grant you it for as long as you have this perk.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]25[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nPractice in physical movement with a partner has given the ability to take the lead and move someone's body in a twirling movement.\n\n[color=%passive%][u]Passive:[/u][/color]\n • The [color=%skill%]Rotation[/color] skill can now target enemies as well as allies. If you don't have [color=%perk%]Rotation[/color], taking this perk will grant you it for as long as you have this perk.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]25[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.QuickHands
    {
        en = "\nLooking for this?\n\n[color=%passive%][u]Passive:[/u][/color]\n• Swapping an item in battle becomes a free action with no Action Point cost, once every turn.\n\n• Does not work when swapping a Shield.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendMuscularity
    {
        en = "\n[color=%negative%][u]Requires:[/u] Melee or Throwing Weapon Attack[/color]\nPut your full weight into every blow!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain additional Minimum and Maximum Damage based on your current Hitpoints. \n\n• The bonus is [color=%positive%]1.5%[/color] of your current Hitpoints per AP for attacks with a base Action Point cost of 5 or less, and [color=%positive%]2%[/color] per AP for attacks with a base Action Point cost of 6 or more.\n\n• The factor is reduced to [color=%negative%]60%[/color] for weapons that have a range of more than one tile and [color=%negative%]80%[/color] for Daggers and Goblin Swords.\n\n• The bonus damage cannot be higher than [color=%positive%]40[/color] for attacks with a base Action cost of 5 or less and [color=%positive%]60[/color] for attacks with base AP cost of 6 or more.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Overwhelm
    {
        // ::Const.Strings.PerkDescription.Overwhelm = "\nLearn to take advantage of your initiative and prevent the enemy from attacking effectively by overwhelming them with your attacks!\n\n[color=%passive%][u]Active/Passive:[/u][/color]\n• With every attack, hit or miss, against an opponent that acts after you in the current round, inflict [color=%status%]Overwhelmed[/color] which lowers both Melee and Ranged Skill by [color=%negative%]-5%[/color] for one turn.\n\n• The effect stacks with each attack, up to a maximum of 7 times, and can be applied to multiple targets at once with a single attack.\n\n• Additionally, unlocks the [color=%skill%]Quick Feint[/color] skill which allows you to apply [color=%status%]Overwhelmed[/color] to 4 adjacent targets, and can be used every other turn.\n\n• Costs [color=%negative%]1[/color] AP and [color=%negative%]5[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nLearn to take advantage of your initiative and prevent the enemy from attacking effectively by overwhelming them with your attacks!\n\n[color=%passive%][u]Active/Passive:[/u][/color]\n• With every attack, hit or miss, against an opponent that acts after you in the current round, inflict [color=%status%]Overwhelmed[/color] which lowers both Melee and Ranged Skill by [color=%negative%]-5%[/color] for one turn.\n\n• The effect stacks with each attack, up to a maximum of 7 times, and can be applied to multiple targets at once with a single attack.\n\n• Additionally, unlocks the [color=%skill%]Quick Feint[/color] skill which allows you to apply [color=%status%]Overwhelmed[/color] to 4 adjacent targets, and can be used every other turn.\n\n• Costs [color=%negative%]1[/color] AP and [color=%negative%]5[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendBattleheart
    {
        en = "\nWade into the thick of battle, dodging blades from behind and above, aware of all around you at the heart of the battle.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Being surrounded no longer affects this character's Defenses at all.\n\n• Upgraded version of [color=%perk%]Ironside[/color], immune to [color=%perk%]Backstabber[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Underdog
    {
        en = "\nI'm used to it.\n\n[color=%passive%][u]Passive:[/u][/color]\n• The defense malus due to being surrounded by opponents is reduced by [color=%negative%]5[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SunderingStrikes
    {
        en = "\nLearn how to strike best at your targets' Armor to destroy it as fast as possible.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Effectiveness against Armor is increased by [color=%positive%]20%[/color] of your weapon's Armor effectiveness.\n\n• The bonus is increased to [color=%positive%]30%[/color] for Two-Handed Weapons.\n\n• When unarmed, effectiveness against Armor is increased by [color=%positive%]20%[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendShieldsUp
    {
        // ::Const.Strings.PerkDescription.LegendShieldsUp = "\nDrilling your troops in a shieldwall prepares their reaction time to avoid early deaths on the battlefield.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Taking this perk ensures every mercenary with a shield will use [color=%skill%]Shieldwall[/color] or [color=%skill%]Fortify[/color] before the start of each battle.\n";
        mode = "pattern"
        en = "\nDrilling your troops in a shieldwall prepares their reaction time to avoid early deaths on the battlefield.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Taking this perk ensures every mercenary with a shield will use [color=%skill%]Shieldwall[/color] or [color=%skill%]Fortify[/color] before the start of each battle.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendSlaughterer
    {
        en = "\nA gruesome display, enemies are more likely to lose morale when they witness their allies get split in two.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Melee kills are always fatalities.\n\n• Fatalities have a [color=%negative%]-15[/color] penalty to enemy Resolve checks.\n\n• Having the 'Bloodthirsty' trait allows you to trigger an additional positive morale check when killing an enemy.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendCheerOn
    {
        // ::Const.Strings.PerkDescription.LegendCheerOn = "\n[color=%negative%][u]Requires:[/u] Instrument or Banner[/color]\nUse your way with song to cheer on an ally!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Cheer On[/color] skill which grants [color=%positive%]+2[/color] Action Points to an ally within [color=%positive%]2[/color] tiles.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]10[/color] Fatigue.\n";
        mode = "pattern"
        en = "\n[color=%negative%][u]Requires:[/u] Instrument or Banner[/color]\nUse your way with song to cheer on an ally!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Cheer On[/color] skill which grants [color=%positive%]+2[/color] Action Points to an ally within [color=%positive%]2[/color] tiles.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]10[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendInTheZone
    {
        en = "\nUse your Armor's blend of protection and mobility to punish your foes mistakes!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain a stacking buff that boosts your Melee Skill and Melee Damage by [color=%positive%]0.5%[/color] up to a maximum of [color=%positive%]10%[/color].\n\n• Gain [color=%positive%]0.5%[/color] when you dodge a Melee attack and lose [color=%positive%]1%[/color] when you get hit by any attack.\n\n• When engaged in Melee, the Melee Damage bonus is doubled, up to a maximum of [color=%positive%]20%[/color], and the Melee Skill bonus is converted into Melee Defense instead.\n\n• If your Initiative is higher than twice your combined body and head Armor's penalty to Maximum Fatigue, you start the battle with stacks equal to your Armor's weight above 15.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendRebound
    {
        en = "\nSurpass your limits!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Fatigue regeneration is increased by [color=%positive%]+5[/color] while over 75% fatigued.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.FastAdaption
    {
        en = "\nAdapt to your opponent's moves!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain an additional stacking [color=%positive%]+20%[/color] chance to hit with each attack that misses an opponent.\n\n• Upon landing a hit, the character will also recover 1 Action Point for every stack up to a maximum of 3 and the bonus will be reset. The refund cannot exceed the maximum Action Points.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Fearsome
    {
        en = "\nMake them scatter and flee!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Any attack that inflicts at least [color=%positive%]1[/color] point of damage to hitpoints triggers a morale check for the opponent with a penalty equal to [color=%negative%]20%[/color] of your current Resolve.\n\n• A kill [color=%positive%]triples[/color] this effect for your next attack, but if you miss the effect will be wasted.\n\n•[color=%negative%] Does not trigger multiple times from the same attacker on the same target from a single attack[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Adrenaline
    {
        // ::Const.Strings.PerkDescription.Adrenaline = "\nSeize the initiative!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Adrenaline[/color] skill which puts you first in the turn order for the next round, allowing you another turn before your enemies.\n\n• Additionally adds [color=%perk%]Irresistible Impulse[/color] to your perk map, which grants additional benefits when using [color=%skill%]Adrenaline[/color].\n\n• Costs [color=%negative%]1[/color] AP and [color=%negative%]20[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nSeize the initiative!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Adrenaline[/color] skill which puts you first in the turn order for the next round, allowing you another turn before your enemies.\n\n• Additionally adds [color=%perk%]Irresistible Impulse[/color] to your perk map, which grants additional benefits when using [color=%skill%]Adrenaline[/color].\n\n• Costs [color=%negative%]1[/color] AP and [color=%negative%]20[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.ReachAdvantage
    {
        en = "\nLearn to use the superior reach of large weapons to keep the enemy from getting close enough to land a good hit.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Each hit with a Two-Handed melee weapon adds a stack of [color=%perk%]Reach Advantage[/color] which increases your Melee Defense by [color=%positive%]+5[/color], up to a maximum of [color=%positive%]5[/color] stacks.\n\n• A single attack hitting multiple targets can add several stacks at once.\n\n• Lose half of your stacks, at least [color=%negative%]1[/color], at the start of your turn.\n\n• If you put away your weapon, you lose all stacks.\n\n• Additionally, while wielding a staff, the defense malus due to being surrounded by opponents is reduced by [color=%positive%]3[/color]. If you have [color=%perk%]Ironside[/color] or [color=%perk%]Battleheart[/color], this perk will instead increase defenses by [color=%positive%]5[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Footwork
    {
        // ::Const.Strings.PerkDescription.Footwork = "\nWork those feet!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Footwork[/color] skill which allows you to leave a Zone of Control without triggering free attacks by using skillful footwork.\n\n• The Fatigue Cost of the skill increases by [color=%positive%]1[/color] for every 1 point of total penalty to maximum Fatigue from head and body Armor above 15, up to a maximum Fatigue Cost of [color=%negative%]20[/color].\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]10[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nWork those feet!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Footwork[/color] skill which allows you to leave a Zone of Control without triggering free attacks by using skillful footwork.\n\n• The Fatigue Cost of the skill increases by [color=%positive%]1[/color] for every 1 point of total penalty to maximum Fatigue from head and body Armor above 15, up to a maximum Fatigue Cost of [color=%negative%]20[/color].\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]10[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Rotation
    {
        // ::Const.Strings.PerkDescription.Rotation = "\nJust like dancing with your nan when you were young.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Rotation[/color] skill which allows two characters to switch places while ignoring Zone of Control, as long as neither character is [color=%status%]Stunned[/color], [color=%status%]Rooted[/color] or otherwise disabled.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]25[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nJust like dancing with your nan when you were young.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Rotation[/color] skill which allows two characters to switch places while ignoring Zone of Control, as long as neither character is [color=%status%]Stunned[/color], [color=%status%]Rooted[/color] or otherwise disabled.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]25[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendEvasion
    {
        // ::Const.Strings.PerkDescription.LegendEvasion = "\n'Excuse me'\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Evasion[/color] skill which enables this character to move swiftly and safely through any Zone of Control for the next whole turn without incurring any free attacks. The first attack against you will be an automatic miss.\n\n• Can only be used if your total armor weight is [color=%negative%]30[/color] or less.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]30[/color] Fatigue.\n";
        mode = "pattern"
        en = "\n'Excuse me'\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Evasion[/color] skill which enables this character to move swiftly and safely through any Zone of Control for the next whole turn without incurring any free attacks. The first attack against you will be an automatic miss.\n\n• Can only be used if your total armor weight is [color=%negative%]30[/color] or less.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]30[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendBalance
    {
        en = "\nGain increased defense by balancing your Armor's weight and mobility.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Gain [color=%positive%]+10[/color] Ranged Defense when wearing head and body Armor with a total weight of 15 or less.\n\n• Convert [color=%negative%]1[/color] Ranged Defense to Melee Defense for every 2 points that you exceed this value, but reduce the conversion by [color=%negative%]1[/color] for every 10 points that your Current Initiative is below twice your total Armor weight.\n\n• Gain a third of the converted Melee Defense bonus back as Ranged Defense.\n\n• The penalty to Initiative from your accumulated Fatigue is also reduced by [color=%positive%]30%[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendLithe
    {
        en = "\nSpecialize in Medium Armour! Not as nimble as some but more lithe than others!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Damage to Hitpoints and Armor are reduced by [color=%positive%]25%[/color] when the combined weight of head and body Armor is between [color=%negative%]20[/color] and [color=%negative%]40[/color].\n\n• Outside this range, the bonus drops exponentially.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SpecThrowing
    {
        en = "\nMaster throwing weapons to wound or kill the enemy before they even get close.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• Gain [color=%positive%]20%[/color] of your Ranged Skill as additional Armor penetration and [color=%positive%]25%[/color] of your Melee Skill as additional Armor effectiveness when attacking at a distance of three tiles or less.\n\n• Throwing Spear now ignores the damage reduction from [color=%perk%]Shield Expert[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Bullseye
    {
        // ::Const.Strings.PerkDescription.Bullseye = "\nNailed it!\n\n[color=%passive%][u]Passive:[/u][/color]\n• The penalty to hitchance when shooting at a target you have no clear line of fire to is reduced from [color=%negative%]75%[/color] to [color=%negative%]25%[/color] for any ranged weapons and [color=%skill%]Aimed Shot[/color] will not have a penalty at all.\n\n• This Character's Vision is increased by [color=%positive%]+1[/color].\n\n• Unlocks the [color=%skill%]Mark Target[/color] skill.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]15[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nNailed it!\n\n[color=%passive%][u]Passive:[/u][/color]\n• The penalty to hitchance when shooting at a target you have no clear line of fire to is reduced from [color=%negative%]75%[/color] to [color=%negative%]25%[/color] for any ranged weapons and [color=%skill%]Aimed Shot[/color] will not have a penalty at all.\n\n• This Character's Vision is increased by [color=%positive%]+1[/color].\n\n• Unlocks the [color=%skill%]Mark Target[/color] skill.\n\n• Costs [color=%negative%]2[/color] AP and [color=%negative%]15[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendNetCasting
    {
        // ::Const.Strings.PerkDescription.LegendNetCasting = "\nAlways keep a net handy!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Throw Portable Net[/color] skill which allows you to throw a makeshift net once per battle.\n\n• Increases the range of all nets by [color=%positive%]2[/color] tiles and the range of bombs and flasks by [color=%positive%]1[/color] tile.\n\n• Chance based on your Ranged Skill and Ranged Defense to trap additional adjacent targets when using [color=%skill%]Throw Net[/color]. The chance decreases with each target you ensnare.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]25[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nAlways keep a net handy!\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Throw Portable Net[/color] skill which allows you to throw a makeshift net once per battle.\n\n• Increases the range of all nets by [color=%positive%]2[/color] tiles and the range of bombs and flasks by [color=%positive%]1[/color] tile.\n\n• Chance based on your Ranged Skill and Ranged Defense to trap additional adjacent targets when using [color=%skill%]Throw Net[/color]. The chance decreases with each target you ensnare.\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]25[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendMasteryNets
    {
        // ::Const.Strings.PerkDescription.LegendMasteryNets = "\nYou've learned advanced net throwing techniques.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduce the Fatigue cost of [color=%skill%]Throw Net[/color] by [color=%negative%]25%[/color] and the AP cost by [color=%negative%]1[/color].\n\n• [color=%skill%]Throw Net[/color] is more likely to hit.\n\n• Grants [color=%positive%]+10[/color] Melee Defense while holding a net.\n\n• Can now double grip with a net in your offhand and unlocks Hand to Hand abilities that might be locked from holding a net in offhand.\n";
        mode = "pattern"
        en = "\nYou've learned advanced net throwing techniques.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduce the Fatigue cost of [color=%skill%]Throw Net[/color] by [color=%negative%]25%[/color] and the AP cost by [color=%negative%]1[/color].\n\n• [color=%skill%]Throw Net[/color] is more likely to hit.\n\n• Grants [color=%positive%]+10[/color] Melee Defense while holding a net.\n\n• Can now double grip with a net in your offhand and unlocks Hand to Hand abilities that might be locked from holding a net in offhand.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendFreedomOfMovement
    {
        // ::Const.Strings.PerkDescription.LegendFreedomOfMovement = "\nStand your ground, but be ready to leave if necessary.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduces Fatigue cost of [color=%skill%]Climb[/color], [color=%skill%]Footwork[/color], [color=%skill%]Rotation[/color], [color=%skill%]Leap[/color], [color=%skill%]Quick Step[/color], [color=%skill%]Evasion[/color] by [color=%negative%]50%[/color].\n\n• The Action Point cost of [color=%skill%]Climb[/color], [color=%skill%]Footwork[/color] and [color=%skill%]Rotation[/color] is reduced by [color=%negative%]1[/color], [color=%skill%]Leap[/color] by [color=%negative%]3[/color] and [color=%skill%]Evasion[/color] by [color=%negative%]2[/color].\n\n• Picking this perk will also add [color=%perk%]Tactical Maneuvers[/color] to your perk tree.\n\n• Grants a chance to dodge nets, roots and webs with Ranged Defense.\n\n• When freeing yourself or allies gain a baseline [color=%positive%]99%[/color] chance to succeed in removing rooting effects, such as nets, vines, webs, and ensnarement by some beasts.\n\n• Reduces Fatigue cost of freeing yourself or allies by [color=%negative%]66%[/color] and AP cost by [color=%negative%]1[/color].\n";
        mode = "pattern"
        en = "\nStand your ground, but be ready to leave if necessary.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduces Fatigue cost of [color=%skill%]Climb[/color], [color=%skill%]Footwork[/color], [color=%skill%]Rotation[/color], [color=%skill%]Leap[/color], [color=%skill%]Quick Step[/color], [color=%skill%]Evasion[/color] by [color=%negative%]50%[/color].\n\n• The Action Point cost of [color=%skill%]Climb[/color], [color=%skill%]Footwork[/color] and [color=%skill%]Rotation[/color] is reduced by [color=%negative%]1[/color], [color=%skill%]Leap[/color] by [color=%negative%]3[/color] and [color=%skill%]Evasion[/color] by [color=%negative%]2[/color].\n\n• Picking this perk will also add [color=%perk%]Tactical Maneuvers[/color] to your perk tree.\n\n• Grants a chance to dodge nets, roots and webs with Ranged Defense.\n\n• When freeing yourself or allies gain a baseline [color=%positive%]99%[/color] chance to succeed in removing rooting effects, such as nets, vines, webs, and ensnarement by some beasts.\n\n• Reduces Fatigue cost of freeing yourself or allies by [color=%negative%]66%[/color] and AP cost by [color=%negative%]1[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendDogHandling
    {
        en = "\nYou have mastered the art of training dogs. In the heat of battle your hounds will respond and react to your commands.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants each dog you unleash the [color=%perk%]Overwhelm[/color] perk.\n\n• Increases the Melee Defense of unleashed dogs by [color=%positive%]5[/color].\n\n• Unleashed dogs and wolves pick their fights more carefully, preferring targets they are more likely to hit, and become wary of charging into enemies using Spearwall.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendDogWhisperer
    {
        en = "\nYou have a way with dogs, the bond you form with them imbues each dog with more confidence and strength, knowing that you are there gives them strength.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Grants each dog you unleash the [color=%perk%]Colossus[/color], [color=%perk%]Fortified Mind[/color], [color=%perk%]Underdog[/color], and [color=%perk%]Clarity[/color] perks.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendThrowSand
    {
        // ::Const.Strings.PerkDescription.LegendThrowSand = "\nIt's hard to fight with sand in your eyes.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Throw Dirt[/color] skill, which lets you throw dirt in the eyes of an enemy to [color=%status%]Distract[/color] them.\n\n• [color=%status%]Distracted[/color] enemies have [color=%negative%]-35%[/color] Initiative and Block and deal [color=%negative%]-35%[/color] Damage.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]5[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nIt's hard to fight with sand in your eyes.\n\n[color=%passive%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Throw Dirt[/color] skill, which lets you throw dirt in the eyes of an enemy to [color=%status%]Distract[/color] them.\n\n• [color=%status%]Distracted[/color] enemies have [color=%negative%]-35%[/color] Initiative and Block and deal [color=%negative%]-35%[/color] Damage.\n\n• Costs [color=%negative%]3[/color] AP and [color=%negative%]5[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendDebilitate
    {
        // ::Const.Strings.PerkDescription.LegendDebilitate = "\nAnkles, hands, elbows and knees, you've learned how to fight dirty to secure victory.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Debilitate[/color] skill which primes your next attack to [color=%status%]Cripple[/color] a target for three turns, reducing their ability to inflict damage by [color=%negative%]-25%[/color] and increasing the damage they take by [color=%positive%]+15%[/color].\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]20[/color] Fatigue.\n";
        mode = "pattern"
        en = "\nAnkles, hands, elbows and knees, you've learned how to fight dirty to secure victory.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Debilitate[/color] skill which primes your next attack to [color=%status%]Cripple[/color] a target for three turns, reducing their ability to inflict damage by [color=%negative%]-25%[/color] and increasing the damage they take by [color=%positive%]+15%[/color].\n\n• Costs [color=%negative%]4[/color] AP and [color=%negative%]20[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.Duelist
    {
        // ::Const.Strings.PerkDescription.Duelist = "\nBecome one with your weapon and go for the weak spots!\n\n[color=%passive%][u]Passive:[/u][/color]\n• When holding a Buckler or Mummy Shield in your offhand, an extra [color=%positive%]+25%[/color] of damage ignores armor on Melee attacks.\n\n• With the [color=%perk%]Grandslam[/color] perk, a further [color=%positive%]+20%[/color] of damage ignores armor with Two-Handed weapons, [color=%positive%]+10%[/color] with One-Handed weapons and [color=%positive%]+50%[/color] when Unarmed, also without a Buckler.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Flourish[/color] skill, which increases the Fatigue cost of your attacks by [color=%negative%]75%[/color] and their AP cost by [color=%negative%]1[/color], but while you are faster than your target gives each attack a chance to ignore armor completely based on the Initiative difference.\n";
        mode = "pattern"
        en = "\nBecome one with your weapon and go for the weak spots!\n\n[color=%passive%][u]Passive:[/u][/color]\n• When holding a Buckler or Mummy Shield in your offhand, an extra [color=%positive%]+25%[/color] of damage ignores armor on Melee attacks.\n\n• With the [color=%perk%]Grandslam[/color] perk, a further [color=%positive%]+20%[/color] of damage ignores armor with Two-Handed weapons, [color=%positive%]+10%[/color] with One-Handed weapons and [color=%positive%]+50%[/color] when Unarmed, also without a Buckler.\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Flourish[/color] skill, which increases the Fatigue cost of your attacks by [color=%negative%]75%[/color] and their AP cost by [color=%negative%]1[/color], but while you are faster than your target gives each attack a chance to ignore armor completely based on the Initiative difference.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendConservation
    {
        en = "\nConduct profane rituals meant to stave off the passage of time, further preserving the means of your craft.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Reduces the daily medicine cost of maintaining Human Corpses, Bones, and other Carrion by [color=%negative%]50%[/color].\n"
        ru = "\nПроводи кощунственные обряды, призванные отсрочить бег времени и ещё лучше сохранить средства твоего ремесла.\n\n[color=%passive%][u]Пассивно:[/u][/color]\n• Снижает ежедневный расход медицины на содержание человеческих трупов, костей и прочей падали на [color=%negative%]50%[/color].\n"
    }
    // context: ::Const.Strings.PerkDescription.LegendChainLightning
    {
        // ::Const.Strings.PerkDescription.LegendChainLightning = "\nUnleash an arcing barrage of lightning!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Chain Lightning[/color] skill which inflicts damage to up to 3 enemies, dealing [color=%damage%]15-40[/color] damage which ignores armor.\n\n• Requires a staff.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]30[/color] Fatigue.\n\n• If you have the [color=%perk%]Staff Mastery[/color] perk, reduce the AP cost by [color=%negative%]2[/color] and the Fatigue cost by [color=%negative%]25%[/color].\n";
        mode = "pattern"
        en = "\nUnleash an arcing barrage of lightning!\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=%skill%]Chain Lightning[/color] skill which inflicts damage to up to 3 enemies, dealing [color=%damage%]15-40[/color] damage which ignores armor.\n\n• Requires a staff.\n\n• Costs [color=%negative%]7[/color] AP and [color=%negative%]30[/color] Fatigue.\n\n• If you have the [color=%perk%]Staff Mastery[/color] perk, reduce the AP cost by [color=%negative%]2[/color] and the Fatigue cost by [color=%negative%]25%[/color].\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.LegendHoldTheLine
    {
        en = "\n'DON'T LET THEM BREAK THROUGH!'\n\n[color=%active%][u]Active:[/u][/color]\n• Unlocks the [color=#400080]Hold the Line[/color] skill which allows you to direct your troops to stand their ground, granting [color=%positive%]+10[/color] Melee and Ranged Defense and reducing the damage they take by [color=%positive%]10%[/color] to all allies within four tiles for one turn.\n\n• Costs [color=%negative%]5[/color] AP and [color=%negative%]20[/color] Fatigue.\n"
        ru = ""
    }
    // context: ::SSU.Strings.z_perks_tree_magic.Name1
    {
        en = "Dryad Shaman"
        ru = ""
    }
    // context: ::SSU.Strings.z_perks_tree_magic.Name2
    {
        en = "Dryad Tamer"
        ru = ""
    }
    // context: ::SSU.Strings.barbarian_king_contract.Description
    {
        en = "A mighty warhost of barbarian tribes, united by a self-proclaimed barbarian king."
        ru = ""
    }
    // context: ::SSU.Strings.break_greenskin_siege_contract.Description1
    {
        en = "Professional soldiers in service to local lords."
        ru = "Профессиональные солдаты на службе у местных лордов."
    }
    // context: ::SSU.Strings.break_greenskin_siege_contract.Description2
    {
        en = "A horde of greenskins and their siege engines."
        ru = ""
    }
    // context: ::SSU.Strings.break_greenskin_siege_contract.Description3
    {
        en = "A horde of greenskins marching to war."
        ru = "Орда зеленокожих, идущая на войну."
    }
    // context: ::SSU.Strings.confront_warlord_contract.Description
    {
        en = "A horde of greenskins led by a fearsome orc warlord."
        ru = ""
    }
    // context: ::SSU.Strings.conquer_holy_site_contract.Description2
    {
        en = "Conscripted soldiers loyal to their city state."
        ru = "Призывные солдаты, верные своему городу-государству."
    }
    // context: ::SSU.Strings.decisive_battle_contract.Description2
    {
        en = "A caravan with armed escorts transporting provisions, supplies and equipment between settlements."
        ru = "Караван с вооружённой охраной, перевозящий провизию, припасы и снаряжение между поселениями."
    }
    // context: ::SSU.Strings.defend_holy_site_contract.Tooltip1
    {
        en = "You gain {1}"
        ru = ""
    }
    // context: ::SSU.Strings.defend_holy_site_contract.Tooltip2
    {
        en = "You gain [color={1}]+{2}[/color] Tools and Supplies."
        ru = ""
    }
    // context: ::SSU.Strings.deliver_item_contract.Tooltip
    {
        en = "You gain [color={1}]{2}[/color] Crowns and [color={3}]{4}[/color] Experience"
        ru = ""
    }
    // context: ::SSU.Strings.last_stand_contract.Description
    {
        en = "A legion of walking dead, back to claim from the living what was once theirs."
        ru = "Легион ходячих мертвецов, вернувшийся отнять у живых то, что когда-то принадлежало ему."
    }
    // context: ::SSU.Strings.legend_barbarian_prisoner_contract.Description
    {
        en = "These savages would like to have their buddy back."
        ru = "Эти дикари хотели бы вернуть своего дружка."
    }
    // context: ::SSU.Strings.return_item_contract.Description
    {
        en = "A group of thieves and bandits."
        ru = ""
    }
    // context: ::SSU.Strings.legend_skeleton.Name
    {
        en = "Raised Skeleton"
        ru = ""
    }
    // context: ::SSU.Strings.legend_zombie.Name
    {
        en = "Raised Wiederganger"
        ru = ""
    }
    // context: ::SSU.Strings.tactical_entity_manager.Log
    {
        en = "{1} has risen from the dead"
        ru = ""
    }
    // context: ::SSU.Strings.entity_manager.Description
    {
        en = "A free mercenary company travelling the lands and lending their swords to the highest bidder."
        ru = "Вольная наёмная рота, кочующая по землям и продающая свои мечи тому, кто больше заплатит."
    }
    // context: ::SSU.Strings.black_monolith_location.Name
    {
        en = "Black Monolith"
        ru = "Чёрный монолит"
    }
    // context: ::SSU.Strings.witchhut_destroyed_event.Tooltip
    {
        en = "You gain {1}{2}"
        ru = ""
    }
    // context: ::SSU.Strings.tundra_elk_destroyed_event.Hint
    {
        en = "\n\nBefore the company can move on, a wind comes down out of the north and carries a sound with it, a dull and steady knocking like a pick being put to ice over and over again. It is coming from the direction of that cave. %randombrother% cocks an ear to it and spits.%SPEECH_ON%Tell me I'm not the only one hearing that.%SPEECH_OFF%The whole company hears it. Stranger still, the knocking grows louder the closer you hold the armor, and when you lift the horned helm to your ear it is as though the sound were coming from somewhere inside of it. You've half a mind to strap the both of them onto one of the men and march the poor bastard back to that hole in the ice to see what answers. The other half of your mind wonders what sort of captain would do such a thing, and already knows."
        ru = ""
    }
    // context: ::SSU.Strings.icy_cave_enter_event.Title
    {
        en = "As you approach..."
        ru = "Когда вы приближаетесь..."
    }
    // context: ::SSU.Strings.icy_cave_enter_event.Silent
    {
        en = "[img]gfx/ui/events/event_144.png[/img]{You return to the hole in the ice to find its maw barred once more, the icicles grown back twice as thick, as though the mouth of the cave had shut its teeth behind you. The men hack at them for a spell and get little for their trouble but numb hands and notched blades, and what ice they do break away seems to have crept back by the time they turn around from catching their breath. The rear passage is sealed over just the same.\n\nPeering between the bars, you look down the slope to the frozen river. The body is not where you left it. Something sits hunched upon the ice with its back to you instead, chipping away at the river in a slow and steady rhythm, and it does not so much as flinch when you call out. Only when you turn to leave does a voice drift up from below, clear as a bell and without a trace of an echo.%SPEECH_ON%Not yet, not yet, the table is not set. Run along, little captain, and come again another day, when you have brought me someone fit to play.%SPEECH_OFF%The chipping resumes. Whatever it is waiting for, it is plainly not you, and one of the sellswords remarks that this is the best news he has had all week.}"
        ru = ""
    }
    // context: ::SSU.Strings.icy_cave_enter_event.Return
    {
        en = "[img]gfx/ui/events/event_144.png[/img]{The knocking stops before the company has even come within sight of the cave. Its maw is barred with icicles thicker than a man's leg, yet as %chosen% draws near they begin to weep and crack, and one by one they drop away and burst upon the stones until there is a gap in the gate just wide enough for a single body to squeeze through. When another sellsword steps toward it, the ice groans and the gap narrows. When %chosen% does, it opens right back up.%SPEECH_ON%Well. That's not ominous at all.%SPEECH_OFF%One of the men mutters this, and he regards %chosen% the way one might a lamb that has been picked out for the feast.\n\nDown the slope, upon the frozen river, stands the madman. You left him dead on that very ice and yet there he is, upright and whole, with frost creeping up his limbs like ivy up a ruin and an axe of solid ice smoking in his fist. He spares you and the company not so much as a glance. He has eyes only for the horned helm and the red plates standing at his gate, and he claps his free hand against his thigh like a man greeting an old hound.%SPEECH_ON%There it is, there it is, my skin and my grin, and something small and warm tucked up within! Come down, little thief, come down, and let us see who better wears the crown.%SPEECH_OFF%His voice carries up to you without any echo at all. %chosen% glances back over %their_champion% shoulder, awaiting your word.}"
        ru = ""
    }
    // context: ::SSU.Strings.icy_cave_enter_event.Fight
    {
        en = "Fark 'em up, %chosen%!"
        ru = ""
    }
    // context: ::SSU.Strings.icy_cave_enter_event.Leave
    {
        en = "We should leave this place."
        ru = "Нам стоит уйти отсюда."
    }
    // context: ::SSU.Strings.icy_cave_enter_event.Victory
    {
        en = "[img]gfx/ui/events/event_144.png[/img]{For the second time the madman falls in his own cave, and for the first time he seems content to stay down. He sinks to his knees upon the frozen river and the frost flees his body all at once, running off his skin as plain water and pooling beneath him, and what it leaves behind is no monster at all but an old man, thin as a fence post and very, very tired. He looks up at the horned helm standing over him and laughs, not the cackle of before but something small and almost fond.%SPEECH_ON%Oh, well played, well played. Keep the coat, little thief, I have others to wear. It is a long winter, and I shall see you there.%SPEECH_OFF%Then he tips over onto his side and is still.\n\nThe rest of the gate comes down with a crash and the company slides into the cave to find %chosen% winded but whole, prodding the body with a boot to be certain of it. One of the sellswords crouches down for a look of his own.%SPEECH_ON%Didn't we already kill this bastard?%SPEECH_OFF%You tell him that you did, and that you would rather not dwell on it.\n\nThe axe lies where it fell. It does not melt, not when held to a torch and not when one of the men sits upon it on a dare. %chosen% takes it up and the cold of it bites clean through %their_champion% gloves, yet the thing rests in %their_champion% hand as though it had been cut to fit. Before you leave, you look to the body one last time. The old man's eyes are open and as blue as the ice around him, and though you would not swear to it before the old gods, you think the corners of his mouth have moved. You do not stay to make sure.}"
        ru = ""
    }
    // context: ::SSU.Strings.icy_cave_enter_event.VictoryOption
    {
        en = "It is over."
        ru = ""
    }
    // context: ::SSU.Strings.icy_cave_enter_event.Defeat
    {
        en = "[img]gfx/ui/events/event_144.png[/img]{Through the gap in the icicles you watch the axe of ice rise and fall, rise and fall, long after %chosen% has stopped moving. Each blow lands with a dull thump that you feel in your boots more than you hear. The men say nothing. There is nothing to say.\n\nWhen he has finally had his fill, the madman kneels beside the body and sets to undoing the straps of the armor, gently, humming all the while, like a mother undressing a child for bed. He lifts the horned helm free, holds it out at arm's length and tuts.%SPEECH_ON%So big, too big, a poor fit for so small a head. Bring me another my good man, 'cause this one is dead.%SPEECH_OFF%He laughs and laughs as helm and plate come sailing up the slope and over the gate to land in the snow at your feet, still warm. By the time you look up, the icicles have closed over the gap once more, and from somewhere behind them comes the slow and steady knocking of a pick upon the ice.}"
        ru = ""
    }
    // context: ::SSU.Strings.icy_cave_enter_event.DefeatOption
    {
        en = "So who's next?"
        ru = ""
    }
    // context: ::SSU.Strings.lindwurm_slayer_event.RawDescription
    {
        en = "{%name% is a supposedly famous monster hunter with a particular talent for slaying lindwurms. He says he is the son of Dirk the Dragonslayer, the monster hunter who ostensibly slew the last living dragon.}"
        ru = ""
    }
    // context: ::SSU.Strings.oathbreaker_event.Tooltip2
    {
        en = "You lose [color={1}]9,000[/color] Crowns"
        ru = ""
    }
    // context: ::SSU.Strings.oathbreaker_event.RawDescription
    {
        en = "Like many men, %name% was found in squalor. Ale on his lips, grime in his ears, piss and shit at least somewhere on his person. But he was an Oathtaker at heart, and by the providence of Young Anselm it was certainly no ordinary circumstance which brought him back into the faith. Of course, he'll still yet pair beer with belief, but now and again one must allow a man his vices, particularly if said man shares an interest in slaying Oathbringers."
        ru = "Как и многие мужчины, %name% был найден в грязи и нищете. Эль на губах, грязь в ушах, моча и дерьмо уж точно где-нибудь на нём. Но в душе он был Клятвенник, и по провидению Юного Ансельма уж точно не обычные обстоятельства вернули его в веру. Разумеется, он всё так же будет сочетать пиво с верой, но время от времени мужчине позволительно иметь свои пороки, особенно если этот мужчина разделяет интерес к истреблению Клятвоносцев."
    }
    // context: ::SSU.Strings.oathtakers_all_oaths_complete_event.Tooltip
    {
        en = "{1} gains [color={2}]+2[/color] for ALL attributes"
        ru = ""
    }
    // context: ::SSU.Strings.ambition_fulfilled_event.Tooltip1
    {
        en = "The company gained renown"
        ru = ""
    }
    // context: ::SSU.Strings.ambition_fulfilled_event.Tooltip2
    {
        en = "You went above and beyond in fulfilling the Oath"
        ru = ""
    }
    // context: ::SSU.Strings.ambition_fulfilled_event.Title
    {
        en = "{1} Fulfilled"
        ru = ""
    }
    // context: ::SSU.Strings.patrol_roads_action.Description1
    {
        en = "Soldiers typically well-versed in the use of arms and served as a fully armoured heavy cavalryman."
        ru = ""
    }
    // context: ::SSU.Strings.send_bandit_ambushers_action.Description
    {
        en = "A rough and tough band of brigands preying on the weak."
        ru = "Суровая и закалённая шайка разбойников, охотящаяся на слабых."
    }
    // context: ::SSU.Strings.send_barbarian_ambushers_action.Description
    {
        en = "A warband of barbarian tribals."
        ru = "Военный отряд варварских племён."
    }
    // context: ::SSU.Strings.send_barbarian_roamers_action.Description
    {
        en = "A band of barbarians out to hunt game."
        ru = "Отряд варваров, вышедший на охоту за дичью."
    }
    // context: ::SSU.Strings.send_beast_roamers_action.Description
    {
        en = "A group of Dryads, a blend between tree and man, patrolling the woods to protect their ancient groves."
        ru = ""
    }
    // context: ::SSU.Strings.send_caravan_action.Description
    {
        en = "A trading caravan from {1} that is transporting all manner of goods between settlements."
        ru = ""
    }
    // context: ::SSU.Strings.send_nomad_ambushers_action.Description
    {
        en = "A band of desert raiders preying on anyone trying to cross the seas of sand."
        ru = "Отряд пустынных налётчиков, охотящихся на всех, кто пытается пересечь море песков."
    }
    // context: ::SSU.Strings.send_nomad_roamers_action.Description
    {
        en = "A band of nomads scouting the area."
        ru = "Отряд кочевников, разведывающих окрестности."
    }
    // context: ::SSU.Strings.legend_heartwood_sap_flask_item.Tooltip
    {
        en = "This character will gather all his physical strength and willpower to become indomitable for three turns"
        ru = ""
    }
    // context: ::SSU.Strings.legend_hexen_ichor_potion_item.Description
    {
        en = "A disgusting Hexen brew, will grants user perfect focus, halving the action point costs of all skills for three turns."
        ru = ""
    }
    // context: ::SSU.Strings.legend_skin_ghoul_blood_flask_item.Tooltip
    {
        en = "Restores up to [color=%positive%]75%[/color] of missing health and heal wounds"
        ru = ""
    }
    // context: ::SSU.Strings.legend_stollwurm_blood_flask_item.Tooltip
    {
        en = "damaging adjacent attackers whenever they deal hitpoint damage or receive hitpoint damage."
        ru = ""
    }
    // context: ::SSU.Strings.sergeant_badge_item.Tooltip1
    {
        en = "[color=%positive%]+1[/color] Resolve per ally wearing a militia armband or sergeant's sash."
        ru = ""
    }
    // context: ::SSU.Strings.sergeant_badge_item.Tooltip2
    {
        en = "Current bonus: [color=%positive%]{1}[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.player_banner.Tooltip
    {
        en = "Allies at a range of 4 tiles or less receive [color=%positive%]10-15%[/color] of the Resolve of the character holding this standard as a bonus, varies from their resolve up to a maximum of the standard bearer's Resolve."
        ru = ""
    }
    // context: ::SSU.Strings.legend_cooking_spices_trade_item.Tooltip1
    {
        en = "Can be used in recipes 4 times"
        ru = ""
    }
    // context: ::SSU.Strings.legend_cooking_spices_trade_item.Tooltip2
    {
        en = "Uses remaining: {1}/4"
        ru = ""
    }
    // context: ::SSU.Strings.legend_man_mangler.Name
    {
        en = "Great Bunt"
        ru = ""
    }
    // context: ::SSU.Strings.legend_meat_hacker.Description
    {
        en = "A long shard of sharpened rock firmly wedged into a massive bone. Not well suited for human hands."
        ru = ""
    }
    // context: ::SSU.Strings.lightbringer_sword.Tooltip
    {
        en = "Inflicts an additional [color=%damage%]15%[/color] damage that ignores armor to up to three targets"
        ru = ""
    }
    // context: ::SSU.Strings.legend_named_longsword.Name
    {
        en = "Bunt"
        ru = ""
    }
    // context: ::SSU.Strings.apotheosis_potion_item.Tooltip
    {
        en = "Grants a [color=%positive%]Veteran level up[/color], raising the attributes picked by [color=%positive%]+1[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.anatomists_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_181.png[/img][/p][p]Fueled by an unquenchable thirst for knowledge, the Anatomists have spent years dissecting the exotic and the alien. With social mores dogging their research, however, they've decided to form a mercenary company to acquire new source of fresh specimens.\n\n[color=#bcad8c]Advanced Researchers:[/color] Start with three elite Anatomists and high funds. Doubles the Anatomist drop chance for potions.\n[color=#bcad8c]Fresh Specimens:[/color] Characters come with the 'Resilient' perk, which allows you to withstand mutations from up to two sequences.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.anatomists_scenario.RawDescription1
    {
        en = "{Captain? Is it alright if I call you captain? Ah, of course it is. What? No, we were not calling you by another name. Yers is a smooth costard, good sir, and we would not be of such derring-do to refer to you as a sellsword who is as ordinary as any of our coetaneous clodpolls, or state that we were in some sense importuning commerce by conducting business with a man of your particular skills. No sir, we would not. We are not children of perdition, sir.}"
        ru = "{Капитан? Можно мне называть вас капитаном? Ах, ну конечно можно. Что? Нет, мы вовсе не называли вас как-то иначе. У вас, добрый сэр, славная голова, и мы бы не дерзнули звать вас наёмником, столь же заурядным, как любой из наших современников-остолопов, или утверждать, будто мы в некотором смысле набиваемся на торговлю, ведя дела с человеком ваших особых дарований. Нет, сэр, не стали бы. Мы не дети погибели, сэр.}"
    }
    // context: ::SSU.Strings.anatomists_scenario.RawDescription2
    {
        en = "{Despite others' hesitancies, I've no qualms calling you a javel, sir. You are, after all, a javel. A scapegrace. Some sellsword or another, yes? I think only a man who trucks cowardice would avoid calling you what you are. That someone disrespects your intelligence, thinking you yourself know not yourself. Even I see that in you accepting who you are, you are quite a good specimen. I mean, sellsword.}"
        ru = "{Несмотря на сомнения прочих, я без колебаний назову вас, сэр, прощелыгой. Вы ведь и есть прощелыга. Шалопай. Какой-то там наёмник, да? Полагаю, лишь человек, одержимый трусостью, стал бы избегать называть вас тем, кто вы есть. Это значило бы оскорблять ваш ум, полагая, будто вы сами себя не знаете. Даже я вижу: принимая себя таким, вы — весьма неплохой экземпляр. То есть наёмник.}"
    }
    // context: ::SSU.Strings.anatomists_scenario.RawDescription3
    {
        en = "{Though our quotidian dialogues are no doubt drollery, beneath the banausic surface I must admit I feel a touch of serotinous savagery lurking within you, coming to the fore as if my words be fire. Even our most desultory talks has me on edge, the way you stare at me with such hateful eyes. Well, know this, bounty hunter, I am no casuist, I speak in earnest. You are too fine a specimen-I mean captain to be lofting some sapskull's brickbats at. Understand?}"
        ru = "{Хотя наши повседневные беседы, несомненно, забавны, под будничной поверхностью я должен признать: чувствую в вас толику запоздалой дикости — она выходит наружу, словно мои слова — огонь. Даже самые пустые наши разговоры держат меня в напряжении: как вы смотрите на меня такими ненавистными глазами. Что ж, знайте: охотник за головами, я не пустослов, я говорю искренне. Вы слишком хороший экземпляр — то есть капитан, — чтобы швырять в кого-то кирпичи какого-то недоумка. Понимаете?}"
    }
    // context: ::SSU.Strings.beast_hunters_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_122.png[/img][/p][p]You and your kind make your living by hunting down the many beasts that beset villages on the fringes of civilization. It is dangerous work, but it pays well enough and there is always a bigger beast to slay and more crowns to earn.\n\n[color=#bcad8c]Beast Slayers:[/color] Start with three Beast Slayers and decent equipment, as well as some beast trophies. Beast Slayers gain a unique trait when fighting beasts. Chance to find others that support your cause.\n[color=#bcad8c]Expert Skulkers:[/color] See tracks from further away. Recruits gain Freedom of Movement.\n[color=#bcad8c]Expert Skinners:[/color] Each beast you slay has a 50% chance to drop an additional trophy.\n[color=#bcad8c]Prejudice:[/color] Most people do not trust your kind, get 10% worse prices.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.cultists_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_140.png[/img][/p][p]Davkul awaits. You lead a small flock devoted to the elder god, and it is time to spread the word. Find more followers, acquire riches, and please Davkul with sacrifices.\n\n[color=#bcad8c]Cultists:[/color] Start with a group of five cultists. Encounter fanatical special cultists in towns.\n[color=#bcad8c]Sacrifices:[/color] Davkul will occasionally demand sacrifices from you, but also bestow boons upon those loyal to him. Davkul will not sacrifice his chosen elite. Cultists cost 25% less to buy and maintain.\n[color=#c90000]Let the Blood Flow:[/color] All cultists gain bonus melee skill and the [color=#008060]True Believer[/color] perk.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.cultists_scenario.RawDescription1
    {
        en = "When %name% joined, the cultist warmly called you captain, saying \"tis a proper manner to pursue the path into the Black from whence we came\"."
        ru = "Когда %name% вступил в отряд, культист тепло назвал вас капитаном, сказав, что 'сие есть подобающий способ следовать тропой во Тьму, откуда мы пришли'."
    }
    // context: ::SSU.Strings.cultists_scenario.RawDescription2
    {
        en = "%name% found you upon the road, stating with certainty you were a mercenary captain. You wore but ordinary cloth at that moment, but %name% said that by Davkul's darkness you had an aura of wanted Black about you."
        ru = "%name% встретил вас на дороге и с уверенностью заявил, что вы — капитан наёмников. В тот миг на вас была лишь обычная одежда, но %name% сказал, что во тьме Давкула вы носите ауру желанной Тьмы."
    }
    // context: ::SSU.Strings.cultists_scenario.RawDescription3
    {
        en = "A quiet figure, %name% has shadows beneath the fingerprints, running like the brine beneath a pallid shore. When you exchanged a handshake, it was as though you could hear the hissing of your sanity."
        ru = "Тихая фигура, %name%: под отпечатками пальцев у него таятся тени, струящиеся, как рассол под бледным берегом. Когда вы обменялись рукопожатием, вам почудилось, будто вы слышите шипение собственного рассудка."
    }
    // context: ::SSU.Strings.cultists_scenario.RawDescription4
    {
        en = "%name% banded with you outside a tavern. The first time you saw the cultist, there were scars running up %name%'s arms and across veins that could not be survived. But each morning it appears as though the scars move, slowly creeping in one direction: toward the forehead."
        ru = "%name% примкнул к вам у таверны. Впервые увидев этого культиста, вы заметили шрамы, бегущие по рукам %name% и поперёк вен, такое не переживают. Но каждое утро кажется, будто шрамы движутся, медленно ползя в одну сторону — ко лбу."
    }
    // context: ::SSU.Strings.gladiators_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_155.png[/img][/p][p]You've fought in the arenas of the south for years. First for your freedom, then for crowns, and finally to become immortal. What else does fate have in stock for you?\n\n[color=#bcad8c]Gladiators:[/color] Start with three experienced gladiators with good equipment.\n[color=#bcad8c]Legends of the Arena:[/color] Every gladiator, including any you hire, has one of seven unique traits and demands 50% higher wages.\n[color=#bcad8c]Glorious Few:[/color] You can never have more than 16 fighters in your roster, and if fewer than two gladiators remain, your campaign ends.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.legends_nomad_scenario.InterloperOld
    {
        en = "Nomads and Muladis gain the 'Wind Reader' perk when recruited."
        ru = ""
    }
    // context: ::SSU.Strings.legends_nomad_scenario.InterloperNew
    {
        en = "Nomads gain the 'Wind Reader' and 'Fast Adaptation' perks when recruited, Muladis gain 'Wind Reader'."
        ru = ""
    }
    // context: ::SSU.Strings.legends_nomad_scenario.DirtyFighters
    {
        en = "[color=#bcad8c]Dirty Fighters:[/color] All other recruits gain the 'Throw Sand' perk."
        ru = ""
    }
    // context: ::SSU.Strings.legends_noble_scenario.RawDescription1
    {
        en = "Though a lowly foot soldier %name% has one of the most upbeat outlooks on life you've ever encountered. Unfortunately that extends to an over evaluation of self worth, expecting more pay than most."
        ru = "Хотя %name% всего лишь простой пехотинец, у него один из самых жизнерадостных взглядов на жизнь, какие вы только встречали. К несчастью, это распространяется и на завышенное мнение о собственной значимости: он ожидает большего жалованья, чем большинство."
    }
    // context: ::SSU.Strings.legends_noble_scenario.RawDescription2
    {
        en = "%name% is a hulking figure, both upward and outward. Not much of a talker, but a big eater."
        ru = "%name% — громадная фигура, и ввысь, и вширь. Не слишком разговорчив, зато большой едок."
    }
    // context: ::SSU.Strings.legends_noble_scenario.RawDescription3
    {
        en = "%name%'s parents both served your family, it runs in the blood. While %name% is dependable in a fight and would never dream of leaving you, it also reduces their %name%'s ambition and drive"
        ru = "Оба родителя %name% служили вашей семье — это у них в крови. Хотя %name% надёжен в бою и никогда не помыслит вас покинуть, это также притупляет его честолюбие и стремления."
    }
    // context: ::SSU.Strings.legends_noble_scenario.RawDescription4
    {
        en = "%name% has been a servant in your family for 5 generations now, it is unclear how anyone has survived this long, but there are no indications of the old coot giving up any time soon."
        ru = "%name% служит вашей семье уже 5 поколений; непонятно, как кому-то удалось прожить так долго, но старый хрыч явно не собирается сдаваться в ближайшее время."
    }
    // context: ::SSU.Strings.legends_noble_scenario.RawDescription5
    {
        en = "%name% has won the house archery contest several years running, but never shuts up about it. The constant stream of narration makes the great aim easy to dodge."
        ru = "%name% несколько лет подряд побеждает на состязании по стрельбе из лука среди слуг дома, но никак не заткнётся об этом. Из-за непрерывного потока рассказов его меткие выстрелы легко предугадать."
    }
    // context: ::SSU.Strings.legends_rangers_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_115.png[/img][/p][p]Originally hailing from far afield, the rangers are sworn to protect their ancestral woodlands. Increasing intrusions have led the rangers to these lands. \n\n[color=#bcad8c]Outdoorsmen:[/color] Not everyone is cut out for the Rangers, some love nature and are eager to join, others will need more coin to convince. New recruits gain Pathfinder.\n[color=#bcad8c]Expert Scouts:[/color] You move faster on the campaign map and can always get a scouting report for any enemies near you.\n[color=#bcad8c]Guardians:[/color] If your ranger and druid die, its game over.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.legends_troupe_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_26.png[/img][/p]The life of an artist is not an easy one, misunderstood and under appreciated. Perhaps performers will have more luck together, find and audience, travel the world, or at least stop having things thrown at you. \n\n[color=#bcad8c]Acrobatics:[/color] Anyone you hire gains the Leap ability \n[color=#bcad8c]Exposure:[/color] You will encounter more performers, and they will be cheaper to hire.\n[color=#bcad8c]Busking:[/color] You gain 10 crowns each day for each member of the troupe. Tavern rumors and drinks are cheaper."
        ru = ""
    }
    // context: ::SSU.Strings.manhunters_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_172.png[/img][/p][p]Constant conflict between city states and nomads makes for good business. The bulk of your outfit are captives, forced to fight to earn their freedom, and their ranks grow after each battle.\n\n[color=#bcad8c]Army of Captives:[/color] Start with two manhunters and four indebted. Take up to 16 men into battle at once. Having equal or fewer indebted than non-indebted will make your men dissatisfied.\n[color=#bcad8c]Overseers:[/color] All non-indebted can whip indebted in combat to reset their morale and buff their stats.\n[color=#bcad8c]Captives:[/color] Indebted earn 10% more experience, are capped at level 8, and will die if struck down. However, they are 50% cheaper to buy in towns.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.manhunters_scenario.Tooltip5
    {
        en = "Limited to character level 10"
        ru = ""
    }
    // context: ::SSU.Strings.militia_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_141.png[/img][/p][p]It started as a ragtag militia made up of anyone brave or desperate enough to volunteer for defending their homes, but has grown into a small army. An army that needs to be fed each day.\n\n[color=#bcad8c]Peasant Army:[/color] Start with a roster of 12 poorly equipped peasants.\n[color=#bcad8c]Human Wave:[/color] Take up to [color=#c90000]22[/color] men into battle at once, with no need to build renown.\n[color=#bcad8c]Dirty Peasants:[/color] Can only hire lowborn peasants.\n[color=#bcad8c]Cheap Labour:[/color] Recruits cost [color=#c90000]50%[/color] less to hire and maintain.\n[color=#c90000]Reduced Scaling:[/color] Each member of your company only counts for two thirds of a person in scaling.\n[color=#c90000]Class Warfare:[/color] Each person you hire gains a hatred of nobles.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.trader_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_41.png[/img][/p]You are running a small trading caravan and have most of your crowns invested into trading goods. But the roads have become dangerous - brigands and greenskins lay in ambush, and there are rumors of even worse things out there.\n\n [color=#bcad8c]Trader:[/color] Get better prices for buying and selling.\n[color=#bcad8c]Not a Warrior:[/color] Start with no renown, and gain renown at half the normal rate. Every non-combat recruit gains the Peaceful perk. \n[color=#bcad8c]Bribery:[/color] Pay off human enemies instead of fighting them. Combat backgrounds cost more to hire, peddlers and donkeys cost less."
        ru = ""
    }
    // context: ::SSU.Strings.trader_scenario.RawDescription
    {
        en = "You found %name% being thrown out of a pub and at first glance thought that was little more than a drunken miscreant. But you watched as off three would-be muggers were soon on the ground. They still managed to take off with a coin purse in the end, sure, but they could not truly defeat %name%. Impressed, you took the newly-impoverished fighter on as a caravan hand."
        ru = "Вы нашли %name%, когда его вышвыривали из паба, и на первый взгляд приняли за пьяного негодяя. Но вы видели, как трое грабителей мигом оказались на земле. Правда, кошелёк они всё-таки унесли, но одолеть %name% так и не смогли. Впечатлённый, вы взяли новоиспечённого бедняка в караванщики."
    }
    // context: ::SSU.Strings.bash.Tooltip
    {
        en = "For each negative effect your target has, deal [color=%positive%]33%[/color] more damage"
        ru = ""
    }
    // context: ::SSU.Strings.charm_skill.Log1
    {
        en = "{1} can not be charmed"
        ru = ""
    }
    // context: ::SSU.Strings.charm_skill.Log2
    {
        en = "{1} resists being charmed thanks to his resolve"
        ru = ""
    }
    // context: ::SSU.Strings.charm_skill.Log3
    {
        en = "{1} resists being charmed thanks to his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.charm_skill.Log4
    {
        en = "{1} is charmed"
        ru = ""
    }
    // context: ::SSU.Strings.chop.Tooltip1
    {
        en = "Always hits the body."
        ru = ""
    }
    // context: ::SSU.Strings.chop.Tooltip2
    {
        en = "Inflicts additional [color=%positive%]{1}%[/color] damage on a hit to the head"
        ru = ""
    }
    // context: ::SSU.Strings.chop.Tooltip3
    {
        en = "Strikes [color=%positive%]twice[/color], each hit dealing [color=%negative%]-20%[/color] damage"
        ru = ""
    }
    // context: ::SSU.Strings.ghastly_touch.Description
    {
        en = "A touch of something that doesn't belong to the living world. Quickly drain away any piece of life or sanity your victim has."
        ru = ""
    }
    // context: ::SSU.Strings.ghastly_touch.Tooltip
    {
        en = "Completely ignores armor"
        ru = ""
    }
    // context: ::SSU.Strings.hand_to_hand.Tooltip1
    {
        en = "Inflicts [color=%damage%]{1}[/color] extra fatigue on hit"
        ru = ""
    }
    // context: ::SSU.Strings.hand_to_hand.Tooltip2
    {
        en = "Has a [color=%positive%]10%[/color] additional chance to hit"
        ru = ""
    }
    // context: ::SSU.Strings.hex_skill.Log1
    {
        en = "{1} resists being hexed thanks to his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.hex_skill.Log2
    {
        en = "{1} hexes {2}"
        ru = ""
    }
    // context: ::SSU.Strings.horrific_scream.Description
    {
        en = "Let out a piercing, unworldly sound that is sure to distress anyone unfortunate enough to hear it."
        ru = ""
    }
    // context: ::SSU.Strings.horrific_scream.Tooltip
    {
        en = "Has a range of [color=%positive%]{1}[/color] tiles"
        ru = ""
    }
    // context: ::SSU.Strings.ignite_firelance_skill.Tooltip
    {
        en = "Has [color=%positive%]+30%[/color] chance to hit"
        ru = ""
    }
    // context: ::SSU.Strings.indomitable.Tooltip1
    {
        en = "Only receive [color=%positive%]{1}%[/color] of any damage"
        ru = ""
    }
    // context: ::SSU.Strings.indomitable.Tooltip2
    {
        en = "Base Resolve will be increased by [color=%positive%]{1}%[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.indomitable.Tooltip3
    {
        en = "Become immune to being stunned"
        ru = ""
    }
    // context: ::SSU.Strings.indomitable.Tooltip4
    {
        en = "Become immune to being knocked back or grabbed"
        ru = ""
    }
    // context: ::SSU.Strings.knock_out.Log
    {
        en = "{1} has stunned {2} for one turn"
        ru = ""
    }
    // context: ::SSU.Strings.legend_cheer_on_skill.Tooltip
    {
        en = "You have [color=%positive%]{1}[/color] medicine."
        ru = ""
    }
    // context: ::SSU.Strings.legend_choke_skill.Tooltip1
    {
        en = "Damage halved due to holding something in your off hand"
        ru = ""
    }
    // context: ::SSU.Strings.legend_choke_skill.Tooltip2
    {
        en = "This skill is not useable due to holding something in your main hand"
        ru = ""
    }
    // context: ::SSU.Strings.legend_coordinated_volleys_skill.Tooltip1
    {
        en = "[color=%positive%]10[/color] ranged attack to all allies within [color=%positive%]4[/color] tiles for one turn"
        ru = "[color=%positive%]10[/color] к дальнобойной атаке всем союзникам в радиусе [color=%positive%]4[/color] клеток на один ход"
    }
    // context: ::SSU.Strings.legend_coordinated_volleys_skill.Tooltip2
    {
        en = "The penalty to blocked ranged attack hitchance is reduced by [color=%positive%]20%[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.legend_demon_hound_bite_skill.Description
    {
        en = "Tear an enemy assunder with your cursed teeth. A bite can drain the stamina of your victim for 3 turns."
        ru = ""
    }
    // context: ::SSU.Strings.legend_gruesome_feast_skill.Description
    {
        en = "Feast on a corpse to regain health and cure injuries. Will daze and disgust any non-mutated ally within four tiles."
        ru = ""
    }
    // context: ::SSU.Strings.legend_gruesome_feast_skill.Log
    {
        en = "{1} feasts on a corpse"
        ru = ""
    }
    // context: ::SSU.Strings.legend_halberd_smite_skill.Tooltip
    {
        en = "Has [color=%negative%]-15%[/color] chance to hit targets directly adjacent because the weapon is too unwieldy"
        ru = "Имеет [color=%negative%]-15%[/color] к шансу попадания по целям на соседних клетках, потому что оружие слишком неповоротливо"
    }
    // context: ::SSU.Strings.legend_miasma_skill.Description
    {
        en = "Release a dense cloud of noxious gas that only effects living beings"
        ru = ""
    }
    // context: ::SSU.Strings.legend_miasma_skill.Tooltip2
    {
        en = "Deals 5-10 damage directly to hitpoints to any living units that end their turn in the miasma"
        ru = ""
    }
    // context: ::SSU.Strings.legend_miasma_skill.Tooltip3
    {
        en = "Lasts for four turns. While the damage can't stack, you reset the duration if you overlap the tiles with subsequent casts"
        ru = ""
    }
    // context: ::SSU.Strings.legend_piercing_bolt_skill.Name
    {
        en = "Piercing Shot"
        ru = ""
    }
    // context: ::SSU.Strings.legend_piercing_bolt_skill.Description
    {
        en = "A shot with so much force that it passes straight through one enemy to the enemy behind them."
        ru = ""
    }
    // context: ::SSU.Strings.legend_safeguard_skill.Tooltip
    {
        en = "Applies Safeguard to someone, increasing their defenses by [color=%positive%]+15[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.legend_sling_heavy_stone_skill.Tooltip1
    {
        en = "Has a [color=%negative%]100%[/color] chance to stun and daze target on a hit to the head if not immunue and always staggers the target"
        ru = ""
    }
    // context: ::SSU.Strings.legend_sling_heavy_stone_skill.Tooltip2
    {
        en = "Has a [color=%negative%]100%[/color] chance to daze a target on a hit to the head and always staggers the target"
        ru = "Имеет [color=%negative%]100%[/color] шанс выбить дух цели при попадании в голову и всегда пошатывает цель"
    }
    // context: ::SSU.Strings.legend_sling_heavy_stone_skill.Tooltip3
    {
        en = "[color=%negative%]Can not be used because this character is engaged in melee[/color]"
        ru = "[color=%negative%]Нельзя использовать: этот персонаж находится в ближнем бою[/color]"
    }
    // context: ::SSU.Strings.legend_sling_heavy_stone_skill.Log
    {
        en = "{1} struck a hit that leaves {2} dazed"
        ru = ""
    }
    // context: ::SSU.Strings.puncture.Tooltip1
    {
        en = "Hit chance determined by your target's fatigue, remaining body armor and negative status like stunned, netted, grappled, etc. [color=%negative%]-50%[/color] hitchance if they are fresh and [color=%negative%]-0%[/color] if they are exhausted. Also has [color=%negative%]-1%[/color] chance to hit for every 5 points of Body Armor durability the target has above 125, up to a maximum of [color=%negative%]-35%[/color]. While negative status can provide you a total of [color=%positive%]+175%[/color] bonus."
        ru = ""
    }
    // context: ::SSU.Strings.raise_undead.Description
    {
        en = "Raise a corpse back to life as an undead, faithfully follows your bidding."
        ru = ""
    }
    // context: ::SSU.Strings.raise_undead.Tooltip1
    {
        en = "Has a range of [color=%positive%]{1}[/color] tiles."
        ru = ""
    }
    // context: ::SSU.Strings.raise_undead.Tooltip2
    {
        en = "Raises a suitable corpse as a Wiederganger, lasts until the end of combat."
        ru = ""
    }
    // context: ::SSU.Strings.release_falcon_skill.Description
    {
        en = "Release your falcon to gain vision of the surrounding 12 tiles for the duration of the current round. Can be used every other turn."
        ru = ""
    }
    // context: ::SSU.Strings.slash_lightning.Tooltip2
    {
        en = "Has [color=%positive%]+{1}%[/color] chance to hit"
        ru = ""
    }
    // context: ::SSU.Strings.strike_skill.Tooltip3
    {
        en = "Do a free extra attack with [color=%positive%]25%[/color] damage on a hit"
        ru = ""
    }
    // context: ::SSU.Strings.throw_dirt_skill.Description
    {
        en = "Throws dirt or sand to distract the enemy. Reduces Initiative, damage output and Block of the target by 35% for one turn. Wild Nomad used sand-attack!"
        ru = ""
    }
    // context: ::SSU.Strings.zombie_bite.Description
    {
        en = "A vicious bite. Will revive humanoid enemies as allied Wiedergangers if dealt as a killing blow."
        ru = ""
    }
    // context: ::SSU.Strings.zombie_bite.Tooltip1
    {
        en = "Has an additional [color=%positive%]15%[/color] chance to hit the head"
        ru = ""
    }
    // context: ::SSU.Strings.zombie_bite.Tooltip2
    {
        en = "Can poison on hit"
        ru = ""
    }
    // context: ::SSU.Strings.anatomist_background.BackgroundDescription
    {
        en = "Part scientist, part surgeon. Anatomists are unaccustomed to battle, but are blessed with steady hands."
        ru = ""
    }
    // context: ::SSU.Strings.anatomist_background.Tooltip
    {
        en = "After a battle, has a chance to concoct a Sequence for each suitable enemy slain, the chance increases with each Anatomist in the company"
        ru = ""
    }
    // context: ::SSU.Strings.brawler_background.Tooltip
    {
        en = "[color=%positive%]+15%[/color] Damage when unarmed"
        ru = ""
    }
    // context: ::SSU.Strings.legend_husk_background.Tooltip
    {
        en = "Davkul sees this one as spent goods without any value and will never ask you to sacrifice them."
        ru = ""
    }
    // context: ::SSU.Strings.bleeding_effect.Log
    {
        en = "{1} had his bleeding wound quickly close thanks to his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.bleeding_effect.Name
    {
        en = "Bleeding from grazes"
        ru = ""
    }
    // context: ::SSU.Strings.bleeding_effect.Text2
    {
        en = "This character is bleeding slowly from multiple recent deep grazes [color=%negative%]{1}[/color] hitpoints each turn for [color=%negative%]{2}[/color] more turn(s)."
        ru = ""
    }
    // context: ::SSU.Strings.dazed_effect.Log
    {
        en = "{1} shook off being dazed thanks to his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.debilitating_attack_effect.Description
    {
        en = "This character has a debilitating attack prepared. Hitting a target will temporarily reduce their ability to inflict damage and increase damage recieved for three turns. Effect removes itself on turn end after a succesful hit or after 3 attacks. Works on Attacks of Opportunity"
        ru = ""
    }
    // context: ::SSU.Strings.disarmed_effect.Log
    {
        en = "{1} quickly recovers from being disarmed thanks to his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.distracted_effect.Log
    {
        en = "{1} regained his focus thanks to his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.horrified_effect.Log
    {
        en = "{1} resists being frozen with fear thanks to his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.insect_swarm_effect.Log
    {
        en = "{1} repels insects with his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.legend_beer_buzz_effect.Text
    {
        en = "After guzzling beer, this character has [color=%positive%]+9%[/color] damage, damage reduction and  [color=%positive%]+18%[/color] Resolve. At the expense of [color=%negative%]-6%[/color] initiative and hitchance for [color=%negative%]{1}[/color] turn(s)."
        ru = ""
    }
    // context: ::SSU.Strings.legend_beer_buzz_effect.Tooltip1
    {
        en = "[color=%positive%]+9%[/color] Damage"
        ru = ""
    }
    // context: ::SSU.Strings.legend_beer_buzz_effect.Tooltip2
    {
        en = "[color=%positive%]+9%[/color] Damage Reduction"
        ru = ""
    }
    // context: ::SSU.Strings.legend_beer_buzz_effect.Tooltip3
    {
        en = "[color=%positive%]+18%[/color] Resolve"
        ru = ""
    }
    // context: ::SSU.Strings.legend_beer_buzz_effect.Tooltip4
    {
        en = "[color=%negative%]-6%[/color] Melee Skill"
        ru = ""
    }
    // context: ::SSU.Strings.legend_beer_buzz_effect.Tooltip5
    {
        en = "[color=%negative%]-6%[/color] Ranged Skill"
        ru = ""
    }
    // context: ::SSU.Strings.legend_beer_buzz_effect.Tooltip6
    {
        en = "[color=%negative%]-6%[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.legend_coordinating_volleys_effect.Tooltip
    {
        en = "The penalty from ranged cover is reduced by [color=%positive%]20%[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.legend_grappled_effect.Tooltip1
    {
        en = "[color=%negative%]-15[/color] Fatigue recovered per turn"
        ru = "[color=%negative%]-15[/color] к восстановлению выносливости за ход"
    }
    // context: ::SSU.Strings.legend_grappled_effect.Tooltip2
    {
        en = "[color=%negative%]-40%[/color] Maximum Fatigue"
        ru = ""
    }
    // context: ::SSU.Strings.legend_mead_warmth_effect.Text
    {
        en = "After consuming mead, this character has [color=%positive%]+12%[/color] damage, damage reduction and  [color=%positive%]+24%[/color] Resolve. At the expense of [color=%negative%]-9%[/color] initiative and hitchance for [color=%negative%]{1}[/color] turn(s)."
        ru = ""
    }
    // context: ::SSU.Strings.legend_mead_warmth_effect.Tooltip1
    {
        en = "[color=%positive%]+12%[/color] Damage"
        ru = ""
    }
    // context: ::SSU.Strings.legend_mead_warmth_effect.Tooltip2
    {
        en = "[color=%positive%]+12%[/color] Damage Reduction"
        ru = ""
    }
    // context: ::SSU.Strings.legend_mead_warmth_effect.Tooltip3
    {
        en = "[color=%positive%]+24%[/color] Resolve"
        ru = ""
    }
    // context: ::SSU.Strings.legend_mead_warmth_effect.Tooltip4
    {
        en = "[color=%negative%]-8%[/color] Melee Skill"
        ru = ""
    }
    // context: ::SSU.Strings.legend_mead_warmth_effect.Tooltip5
    {
        en = "[color=%negative%]-8%[/color] Ranged Skill"
        ru = ""
    }
    // context: ::SSU.Strings.legend_mead_warmth_effect.Tooltip6
    {
        en = "[color=%negative%]-8%[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.legend_return_favor_effect.Log2
    {
        en = "{1} has dazed {2} for one turn"
        ru = ""
    }
    // context: ::SSU.Strings.legend_return_favor_effect.Log3
    {
        en = "{1} has staggered {2} for one turn"
        ru = ""
    }
    // context: ::SSU.Strings.legend_return_favor_effect.Tooltip1
    {
        en = "Any opponent missing with a melee attack may get debuffed with [color=%effect%]Stunned[/color], [color=%effect%]Dazed[/color] or [color=%effect%]Staggered[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.legend_return_favor_effect.Tooltip2
    {
        en = "Has a [color=%positive%]{1}%[/color] chance to apply [color=%effect%]Stunned[/color], a [color=%positive%]40%[/color] chance to apply [color=%effect%]Dazed[/color] and a [color=%positive%]25%[/color] chance to apply [color=%effect%]Staggered[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.legend_return_favor_effect.Hover
    {
        en = "[color=%positive%]{1}%[/color] to apply [color=%effect%]Stunned[/color], [color=%positive%]40%[/color] [color=%effect%]Dazed[/color], [color=%positive%]25%[/color] [color=%effect%]Staggered[/color] to an opponent missing a melee attack"
        ru = ""
    }
    // context: ::SSU.Strings.legend_safeguarding_effect.Description
    {
        en = "This character's guard is down while safeguarding"
        ru = ""
    }
    // context: ::SSU.Strings.legend_skin_ghoul_blood_effect.Tooltip1
    {
        en = "[color=%positive%]+ {1}[/color] this turn"
        ru = ""
    }
    // context: ::SSU.Strings.legend_skin_ghoul_blood_effect.Tooltip2
    {
        en = "cure all fresh injuries"
        ru = ""
    }
    // context: ::SSU.Strings.legend_skin_ghoul_blood_effect.Log
    {
        en = "{1} heals for {2} points"
        ru = ""
    }
    // context: ::SSU.Strings.legend_wine_tipsy_effect.Text
    {
        en = "After imbibing wine, this character has [color=%positive%]+15%[/color] damage, damage reduction and  [color=%positive%]+30%[/color] Resolve. At the expense of [color=%negative%]-10%[/color] initiative and hitchance for [color=%negative%]{1}[/color] turn(s)."
        ru = ""
    }
    // context: ::SSU.Strings.legend_wine_tipsy_effect.Tooltip1
    {
        en = "[color=%positive%]+15%[/color] Damage"
        ru = ""
    }
    // context: ::SSU.Strings.legend_wine_tipsy_effect.Tooltip2
    {
        en = "[color=%positive%]+15%[/color] Damage Reduction"
        ru = ""
    }
    // context: ::SSU.Strings.legend_wine_tipsy_effect.Tooltip3
    {
        en = "[color=%positive%]+30%[/color] Resolve"
        ru = ""
    }
    // context: ::SSU.Strings.legend_wine_tipsy_effect.Tooltip4
    {
        en = "[color=%negative%]-10%[/color] Melee Skill"
        ru = "[color=%negative%]-10%[/color] к навыку ближнего боя"
    }
    // context: ::SSU.Strings.legend_wine_tipsy_effect.Tooltip5
    {
        en = "[color=%negative%]-10%[/color] Ranged Skill"
        ru = "[color=%negative%]-10%[/color] к навыку дальнего боя"
    }
    // context: ::SSU.Strings.legend_wine_tipsy_effect.Tooltip6
    {
        en = "[color=%negative%]-10%[/color] Initiative"
        ru = "[color=%negative%]-10%[/color] к инициативе"
    }
    // context: ::SSU.Strings.legend_zombie_poison_effect.Tooltip1
    {
        en = "[color=%negative%]-{1}[/color] Action Points"
        ru = ""
    }
    // context: ::SSU.Strings.legend_zombie_poison_effect.Tooltip2
    {
        en = "[color=%negative%]-{1}[/color] Vision"
        ru = ""
    }
    // context: ::SSU.Strings.legend_zombie_poison_effect.Tooltip3
    {
        en = "[color=%negative%]-{1}[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.net_effect.Tooltip1
    {
        en = "[color=%negative%]Unable to move[/color]"
        ru = "[color=%negative%]Не может двигаться[/color]"
    }
    // context: ::SSU.Strings.net_effect.Tooltip2
    {
        en = "[color=%negative%]-{1}%[/color] Melee Defense"
        ru = ""
    }
    // context: ::SSU.Strings.net_effect.Tooltip3
    {
        en = "[color=%negative%]-{1}%[/color] Ranged Defense"
        ru = ""
    }
    // context: ::SSU.Strings.net_effect.Tooltip4
    {
        en = "[color=%negative%]-{1}%[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.net_effect.Tooltip5
    {
        en = "[color=%negative%]-{1}%[/color] Block"
        ru = ""
    }
    // context: ::SSU.Strings.overwhelmed_effect.Tooltip1
    {
        en = "[color=%negative%]-{1}%[/color] Melee Skill"
        ru = ""
    }
    // context: ::SSU.Strings.overwhelmed_effect.Tooltip2
    {
        en = "[color=%negative%]-{1}%[/color] Ranged Skill"
        ru = ""
    }
    // context: ::SSU.Strings.staggered_effect.Log
    {
        en = "{1} shook off being staggered thanks to his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.stunned_effect.Log2
    {
        en = "{1} shakes off the stun but loses {2}"
        ru = ""
    }
    // context: ::SSU.Strings.stunned_effect.Log3
    {
        en = "{1} shook off being stunned thanks to his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.withered_effect.Log
    {
        en = "{1} quickly recovered from withering thanks to his unnatural physiology"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_balance.Tooltip1
    {
        en = "[color=%positive%]+{1}[/color] Melee Defense"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_balance.Tooltip2
    {
        en = "[color=%positive%]+{1}[/color] Ranged Defense"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_balance.Tooltip3
    {
        en = "[color=%negative%]-{1}[/color] Ranged Defense"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_balance.Tooltip4
    {
        en = "This character is not wearing any body armor and hence receives no bonus from this perk"
        ru = "Этот персонаж не носит броню на теле и потому не получает бонуса от этого навыка"
    }
    // context: ::SSU.Strings.perk_legend_balance.Tooltip5
    {
        en = "This character's Initiative is too low to gain Melee Defense from this perk"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_balance.Tooltip6
    {
        en = "The penalty to Initiative from built-up Fatigue is reduced by [color=%positive%]30%[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_balance.Hover
    {
        en = "[color=%positive%]+{1}[/color] Melee Defense, {2} Ranged Defense"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_freedom_of_movement.Log1
    {
        en = "{1} breaks free (Chance: {2}, Rolled: {3})"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_freedom_of_movement.Log2
    {
        en = "{1} fails to break free (Chance: {2}, Rolled: {3})"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_freedom_of_movement.Log3
    {
        en = "{1} slips free before being caught (Chance: {2}, Rolled: {3})"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_in_the_zone.Tooltip1
    {
        en = "+[color=%positive%]{1}%[/color] Melee Skill"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_in_the_zone.Tooltip2
    {
        en = "+[color=%positive%]{1}%[/color] Melee Defense"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_in_the_zone.Tooltip3
    {
        en = "+[color=%positive%]{1}%[/color] Melee Damage"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_in_the_zone.Tooltip4
    {
        en = "Melee Damage bonus [color=%negative%]halved[/color] due to not being engaged in melee"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_last_stand.Tooltip1
    {
        en = "Your melee and ranged defense are increased by [color=%positive%]{1}[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_last_stand.Tooltip2
    {
        en = "Immune to the effects of fresh injuries, and not upset by health losses."
        ru = "Иммунитет к эффектам свежих травм; потеря ОЗ не влияет на боевой дух."
    }
    // context: ::SSU.Strings.perk_legend_last_stand.Tooltip3
    {
        en = "Action Points are increased by [color=%positive%]{1}[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_lithe.Tooltip1
    {
        en = "Damage to hitpoints from attacks is reduced by [color=%positive%]{1}%[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_lithe.Tooltip2
    {
        en = "Damage to armor from attacks is reduced by [color=%positive%]{1}%[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_lithe.Tooltip3
    {
        en = "[color=%negative%]This character's body and head armor are too heavy to gain any benefit from being lithe[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_lithe.Hover
    {
        en = "[color=%negative%]-{1}%[/color] armor damage taken, [color=%negative%]-{2}%[/color] hitpoint damage taken"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_muscularity.Tooltip
    {
        en = "[color=%positive%]+{1}[/color] damage on melee attacks costing 4 AP and [color=%positive%]+{2}[/color] on those costing 6 AP (based on current Hitpoints)"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_muscularity.Hover
    {
        en = "[color=%positive%]+{1}[/color] / [color=%positive%]+{2}[/color] damage on 4 / 6 AP attacks"
        ru = ""
    }
    // context: ::SSU.Strings.ghost_racial.Description
    {
        en = "This character doesn't have a corporeal form, making it extremely hard to land a hit."
        ru = ""
    }
    // context: ::SSU.Strings.ghost_racial.Tooltip1
    {
        en = "Is always [color=%positive%]Levitating[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ghost_racial.Tooltip2
    {
        en = "Immune to bleeding, poison and most types of injuries."
        ru = ""
    }
    // context: ::SSU.Strings.ghost_racial.Tooltip3
    {
        en = "Not effected by fatigue, but needs fatigue to equip items."
        ru = ""
    }
    // context: ::SSU.Strings.ghost_racial.Tooltip4
    {
        en = "Not affected by morale or allies fleeing and dying."
        ru = ""
    }
    // context: ::SSU.Strings.ghost_racial.Tooltip5
    {
        en = "Experience is gained at 50% normal rate."
        ru = ""
    }
    // context: ::SSU.Strings.legend_mummy_racial.Name
    {
        en = "Curse of the Mummy"
        ru = ""
    }
    // context: ::SSU.Strings.legend_mummy_racial.Description
    {
        en = "Curse the attacker upon death, making them recieve 10% more damage from all sources."
        ru = ""
    }
    // context: ::SSU.Strings.legend_mummy_racial.Tooltip
    {
        en = "Curse the attacker on death"
        ru = ""
    }
    // context: ::SSU.Strings.skeleton_racial.Name
    {
        en = "Resistant to Ranged Attacks"
        ru = "Устойчивость к дальним атакам"
    }
    // context: ::SSU.Strings.skeleton_racial.Description
    {
        en = "Ranged, Slashing and Piercing attacks are not very effective against this character."
        ru = ""
    }
    // context: ::SSU.Strings.vampire_racial.Name
    {
        en = "Bloodthirsty Curse"
        ru = ""
    }
    // context: ::SSU.Strings.vampire_racial.Description
    {
        en = "Strikes against enemy hitpoints restore your health by an amount equal to the damage dealt."
        ru = ""
    }
    // context: ::SSU.Strings.vampire_racial.Tooltip2
    {
        en = "Immune to bleeding, poison and stuns."
        ru = ""
    }
    // context: ::SSU.Strings.vampire_racial.Tooltip4
    {
        en = "Always has [color=%negative%]0%[/color] chance to survive being struck down."
        ru = ""
    }
    // context: ::SSU.Strings.double_grip.Tooltip
    {
        en = "+[color=%positive%]{1}%[/color] Damage"
        ru = ""
    }
    // context: ::SSU.Strings.glorious_endurance_trait.Description
    {
        en = "Forged in the arenas of the south, this character has fought many a battle, and every blow will only strengthen their indomitable will and endurance. This fabulous lifestyle demands high pay, and should fewer than two gladiators remain in your company, your campaign ends."
        ru = ""
    }
    // context: ::SSU.Strings.glorious_endurance_trait.Wage
    {
        en = "[color=%negative%]+50%[/color] Daily Wage"
        ru = ""
    }
    // context: ::SSU.Strings.glorious_quickness_trait.Description
    {
        en = "Forged in the arenas of the south, this character has fought many a battle, and is an expert in dispatching multiple opponents in a row. This fabulous lifestyle demands high pay, and should fewer than two gladiators remain in your company, your campaign ends."
        ru = ""
    }
    // context: ::SSU.Strings.glorious_resolve_trait.Description
    {
        en = "Forged in the arenas of the south, this character has fought man and beast alike, and it takes a lot to break their resolve. This fabulous lifestyle demands high pay, and should fewer than two gladiators remain in your company, your campaign ends."
        ru = ""
    }
    // context: ::SSU.Strings.huge_trait.Tooltip1
    {
        en = "Dual Wielding or using Weapons with extra Fatigue build-up on skills have no penalty for this character"
        ru = ""
    }
    // context: ::SSU.Strings.huge_trait.Tooltip2
    {
        en = "Dual Wielding or using Weapons with extra Fatigue build-up on skills have the penalty reduced by [color=%positive%]-3[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.oath_of_fortification_trait.Tooltip
    {
        en = "The 'Shield Wall' shield skill has grants an additional [color=%positive%]+10[/color] Melee Defense and [color=%positive%]+10[/color] Ranged Defense."
        ru = ""
    }
    // context: ::SSU.Strings.oath_of_honor_trait.Tooltip
    {
        en = "Starts combat at Confident morale if permitted by mood. When you are at Confident morale, gain [color=%positive%]+20%[/color] resolve."
        ru = ""
    }
    // context: ::SSU.Strings.oath_of_sacrifice_trait.Tooltip
    {
        en = "Is not paid any wage. And the threshold to sustain injuries on getting hit is increased by [color=%positive%]20%[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.oath_of_valor_trait.Tooltip
    {
        en = "Will not flee in battle. while all attributes debuff cause by low morale will be [color=%positive%]halved[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.oath_of_wrath_trait.Tooltip
    {
        en = "[color=%negative%]-5[/color] Ranged Defense"
        ru = "[color=%negative%]-5[/color] к защите в дальнем бою"
    }
    // context: ::SSU.Strings.old_trait.Tooltip
    {
        en = "[color=%negative%]-15%[/color] Melee Damage"
        ru = ""
    }
    // context: ::SSU.Strings.tooltip_events.Tooltip1
    {
        en = "Experience"
        ru = "Опыт"
    }
    // context: ::SSU.Strings.tooltip_events.Tooltip2
    {
        en = "Characters gain experience as they or their allies slay enemies in battles. If a character has accumulated sufficient experience, they'll level up and be able to increase attributes and pick a perk that grants a unique bonus.\n\nBeyond the 11th character level, main characters gain a perk every two levels, and supporting characters gain a perk every five levels."
        ru = ""
    }
    // context: ::SSU.Strings.tooltip_events.Tooltip3
    {
        en = "Level"
        ru = "Уровень"
    }
    // context: ::SSU.Strings.tooltip_events.Tooltip4
    {
        en = "The character's level measures experience in battle. Characters rise in levels as they gain experience and are able to increase their attributes and gain perks that make them better at the mercenary profession.\n\nBeyond the 11th character level, main characters gain a perk every two levels, and supporting characters gain a perk every five levels."
        ru = ""
    }
    // context: ::SSU.Strings.tooltip_events.Tooltip5
    {
        en = "This character is currently in the fighting line. Click to toggle character into reserves status. (Hotkey 'S', 'A' and 'D' to cycle bros)"
        ru = "Этот персонаж сейчас в боевом строю. Нажмите, чтобы перевести его в резерв. (Горячие клавиши 'S', 'A' и 'D' для переключения бойцов)"
    }
    // context: ::SSU.Strings.tooltip_events.Tooltip6
    {
        en = "This character is currently in reserves. Click to toggle character into the fighting line. While in reserves, character will eat and drink more supplies, and only participate in combat if company is under attack. (Hotkey 'S', 'A' and 'D' to cycle bros)"
        ru = "Этот персонаж сейчас в резерве. Нажмите, чтобы перевести его в боевой строй. В резерве персонаж расходует больше провианта, а в бою участвует только если компания подверглась нападению. (Горячие клавиши 'S', 'A' и 'D' для переключения бойцов)"
    }
    // context: ::SSU.Strings.tooltip_events.FatigueRework
    {
        en = "Fatigue is gained for every action, like moving or using skills, and when being hit in combat or dodging in melee. Each turn it is reduced by the character's usual recovery rate minus [color=%negative%]5[/color], plus [color=%positive%]1[/color] for every [color=%positive%]10[/color] current Maximum Fatigue (normally [color=%positive%]10[/color] plus [color=%positive%]1[/color] per [color=%positive%]10[/color]), or as much as necessary for a character to start every turn with that much less than their Maximum Fatigue. If a character accumulates too much fatigue they may need to rest a turn (i.e. do nothing) before being able to use more specialized skills again."
        ru = ""
    }
    // context: ::SSU.Strings.tooltip_events.FatigueRecovery
    {
        en = "Recovers [color=%positive%]{1}[/color] Fatigue each turn"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.DesperadoNames
    {
        en = "Turncoats"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.DesperadoNames
    {
        en = "Oathbreakers"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.DesperadoNames
    {
        en = "Broken Banners"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.HashshashinNames
    {
        en = "Silent Knives"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.HashshashinNames
    {
        en = "Veiled Blades"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.HashshashinNames
    {
        en = "Night Daggers"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.HashshashinNames
    {
        en = "Shadows"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.OrcWarlockNames
    {
        en = "Warlock"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.OrcWarlockNames
    {
        en = "Bone Shaman"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.OrcWarlockNames
    {
        en = "Skull Caller"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.OrcWarlockNames
    {
        en = "Blood Seer"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.OrcWarlockTitles
    {
        en = "the Bone Pile"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.OrcWarlockTitles
    {
        en = "the Skull Totems"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.OrcWarlockTitles
    {
        en = "the Blood Fires"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.OrcWarlockTitles
    {
        en = "the Howling Cairns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arena_compositions.OrcWarlockTitles
    {
        en = "the Green Tide"
        ru = "Зелёного прилива"
    }
    // context: ::SSU.Strings.ssu_necro_ai_spawn_ghost_fragment.Name
    {
        en = "{1}'s Fragment"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_desperados_arena_composition.DisplayText
    {
        en = "\"Northerners, Crownling, soldiers of some lord or another who decided they would rather keep their pay than earn it. Now they have neither lord nor pay, only those great heavy weapons and a very short temper. They have killed better men than you for less, I am told. Then again, so has my cook.\""
        ru = ""
    }
    // context: ::SSU.Strings.ssu_hashshashins_arena_composition.DisplayText
    {
        en = "\"Hashshashins. Knives for hire from the deep desert, the kind a Vizier calls on when he wants a rival to simply stop waking up. Caught, all of them, which says something about their skill, or perhaps about the Vizier's. Watch your flanks and keep your back to the wall. They will not fight you, they will hunt you.\""
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_warlock_arena_composition.DisplayText
    {
        en = "\"An orc that speaks with spirits, can you believe it? The rabble say it drinks the blood of the fallen and grows stronger for it, and after what it did to the last pit crew I am inclined to believe them. It came with its warband, and the warband came with an appetite. Do not let it feed, Crownling. Whatever you do, do not let it feed.\""
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Name
    {
        en = "Crush Rebellion"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Description
    {
        en = "A rabble of outlaws, deserters and turncoats, risen up against their lords."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Title1
    {
        en = "Negotiations"
        ru = "Переговоры"
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text1
    {
        en = "[img]gfx/ui/events/event_63.png[/img]{%employer% does not look up when you enter. He is hunched over his desk with a quill in hand, and by the state of the candle beside him he has been at it for a good while. When he is done, a servant blows the ink dry and carries the letter across the room to you as though the two of you stood a day's ride apart. You hold it to the light. It is mostly numbers.%SPEECH_ON%That is a count of every man who has gone missing from our fields and workshops this past month, sellsword. They did not wander off. Some hedge knight with a grudge has raised his banner out in the wilds and promised a piece of my town to anyone who will follow him, and now every deserter, cutthroat, and savage within a week's march has flocked to it. Yesterday they nailed their demands to our gate. Today I am told they are on the march.%SPEECH_OFF%He sets the quill down and rubs at his eyes.%SPEECH_ON%I have begged my liege for soldiers and he has sent a few, though not nearly enough. So I shall do what any sensible man would and buy the rest. Break these rebels before they put %townname% to the torch and there will be a heavy purse in it for you.%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text2
    {
        en = "{What is %townname% prepared to pay for their safety? | This should be worth a good amount of crowns to you, right?}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text3
    {
        en = "Negotiation"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text4
    {
        en = "{I'm afraid you're on your own. | We have more important matters to settle. | I wish you luck, but we'll not be part of this.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Title2
    {
        en = "Near %townname%"
        ru = "Рядом с %townname%"
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text5
    {
        en = "[img]gfx/ui/events/event_36.png[/img]{A column of men crests the hills outside %townname%. They march beneath a banner stitched together from bedsheets, and they sing as they come, loudly and not at all well. It is the rebel host. You order the %companyname% into formation. | %randombrother% spots them first, a dark smear on the horizon that slowly resolves into men, spears and a great many torches. The rebels have come for %townname%, and you get the feeling they did not bring those torches to light the way. | You hear the rebels before you see them. Drums, horns, the clatter of stolen arms, and the voice of one man bellowing over all of it. When they finally spill out of the mist, there are rather more of them than %employer% had cared to mention. No matter. You were not hired to count them.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text7
    {
        en = "[img]gfx/ui/events/event_22.png[/img]{The fighting is over and the men idle in a welcome respite. %employer% will be waiting for you back in town. | With the battle over, you survey the corpses littering the field. It is a gruesome sight, yet for some reason, it fills you with joy. The ghastly hills of dead only remind you of the bastards you've yet to rid this horrid world of. People like %employer% should come and see it, but he won't, so you'll have to go and see him instead. | Flesh and bone are scattered across the field, hardly discernible from one owner to the next. Black buzzards cycle overhead, halos of chevron shadows rippling over the dead, the birds waiting for the mourners to clear out. %randombrother% comes to your side and asks if they should start the return trip to %employer%. You leave the sight of the battlefield behind and nod. | A peaceful sort of ruin is made of the dead. Like it was their natural state, stiffened and at a permanent loss, and their whole life was but a fleeting fit of an accident finally come to an end. %randombrother% comes up and asks if you're alright. You're not sure, to be honest, and simply answer that it is time to go see %employer%. | Misshapen men and crooked corpses litter the ground, for battle gives the dead no sovereignty over how one comes to a final rest. The bodiless heads look at most peace, for in battle no man or beast has time to truly hack a neck away, it only comes by the quickest and sharpest of blade swings. A part of you hopes to go with such instant finality, but another part hopes you get the chance to take your killer down with you.\n\n %randombrother% comes to your side and asks for orders. You turn away from the field and tell the %companyname% to get ready to return to %employer%.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text8
    {
        en = "We head back to the townhall!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text9
    {
        en = "[img]gfx/ui/events/event_30.png[/img]Smoke fills the air, smoke and the caustic smell of burning wood, burning livelihoods. %townname%'s folk put all their hopes into hiring the %companyname%, a fatal mistake."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text10
    {
        en = "That didn't go as planned..."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Title3
    {
        en = "At %townname%"
        ru = "В %townname%"
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text11
    {
        en = "[img]gfx/ui/events/event_78.png[/img]{A troop of soldiers marches into %townname% under the colors of %employer%'s liege. The knight at their head tips his helmet.%SPEECH_ON%When they told me to come out this way to aid a sellsword, I said they could go shit that command out their arse. But you know what convinced me? Knowing it was the %companyname%. You've a reputation, and I've men to spare for this fight.%SPEECH_OFF%He has brought his squire, a standard and a few seasoned men of his own, and he tells you the garrison can spare a handful more on top of that. What sort, he leaves to you.\n\n[color={1}].}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text12
    {
        en = "A line of foot to hold beside us."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text13
    {
        en = "Crossbows. As many as you can spare."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text14
    {
        en = "Your best swordsmen, to break their line."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text15
    {
        en = "You and your retinue will be enough."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Title4
    {
        en = "On your return..."
        ru = "По вашем возвращении..."
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text16
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{You return to %employer% looking rightfully smug.%SPEECH_ON%Work's done.%SPEECH_OFF%He nods, tipping a goblet of wine but not necessarily offering it.%SPEECH_ON%Yes. The town is eternally grateful for your help. They are also... monetarily grateful.%SPEECH_OFF%The man gestures toward the corner of the room. You see a satchel of crowns there.%SPEECH_ON%%reward% crowns, just as we agreed. Thanks again, sellsword.%SPEECH_OFF% | %employer% welcomes your return with a glass of wine.%SPEECH_ON%Drink up, sellsword, you've earned it.%SPEECH_OFF%It tastes... particular. Haughty, if that could be a flavor. Your employer swings around his desk, taking a gleefully happy seat.%SPEECH_ON%You managed to protect the town just as you promised! I am most impressed.%SPEECH_OFF%He nods, tipping his goblet toward a wooden chest.%SPEECH_ON%MOST impressed.%SPEECH_OFF%You open the chest to find a bevy of golden crowns. | %employer% welcomes you into his room.%SPEECH_ON%I watched from my window, you know? Saw it all. Well, most of it. The good parts, I suppose.%SPEECH_OFF%You raise an eyebrow.%SPEECH_ON%Oh, don't give me that look. I don't feel bad for enjoying what I saw. We're alive, right? Us, the good guys.%SPEECH_OFF%The other eyebrow goes up.%SPEECH_ON%Well... anyway, your payment, as promised.%SPEECH_OFF%The man hands over a chest of %reward% crowns. | When you return to %employer%, you find his room almost packed up, everything ready to move and go. You raise a bit of humorous concern.%SPEECH_ON%Getting ready to go somewhere?%SPEECH_OFF%The man's settled into his chair.%SPEECH_ON%I had my doubts, sellsword. Can you blame me? For what it's worth, you shouldn't doubt my ability to pay.%SPEECH_OFF%He gestures across his desk. On the corner is a satchel, lumpy and bulbous with coins.%SPEECH_ON%%reward% crowns, as promised.%SPEECH_OFF% | %employer% rises from his chair when you enter. He bows, somewhat incredulously, but also earnestly. He tips his head toward the window where the din of happy peasants murmurs.%SPEECH_ON%You hear that? You've earned that, mercenary. The people here love you now.%SPEECH_OFF%You nod, but the love of the common man is not what brought you here.%SPEECH_ON%What else have I earned?%SPEECH_OFF%%employer% smiles.%SPEECH_ON%A man on point. I bet that's what gives you your... edge. Of course, you've also earned this.%SPEECH_OFF%He heaves a wooden chest onto his desk and unlatches it. The shine of gold crowns warms your heart. | %employer%'s staring out his window when you enter. He's almost in a dream state, head bent low to his hand. You interrupt his thoughts.%SPEECH_ON%Thinking of me?%SPEECH_OFF%The man chuckles and playfully clutches his chest.%SPEECH_ON%You are truly the man of my dreams, mercenary.%SPEECH_OFF%He crosses the room and takes a chest from the bookshelf. He unlatches it as he sets it on the table. A glorious pile of gold crowns stares you in the face. %employer% grins.%SPEECH_ON%Now who is dreaming?%SPEECH_OFF% | %employer%'s at his desk when you enter.%SPEECH_ON%I saw a good deal of it. The killing, the dying.%SPEECH_OFF%You take a seat.%SPEECH_ON%Hope you enjoyed the show. Viewing ain't free, though.%SPEECH_OFF%The man nods, taking a satchel and handing it over.%SPEECH_ON%I'd pay for an encore, but I'm not sure %townname% wants that.%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text17
    {
        en = "{The %companyname% will make good use of this. | Payment for a hard day's work.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Tooltip
    {
        en = "You gain [color={1}]{2}[/color] Crowns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text18
    {
        en = "[img]gfx/ui/events/event_30.png[/img]{%employer% welcomes your return with a point out his window.%SPEECH_ON%You see that? There, in the distance.%SPEECH_OFF%You join his side. He asks.%SPEECH_ON%What is it that you see?%SPEECH_OFF%There's smoke on the horizon. You let him know that's what you see.%SPEECH_ON%Right, smoke. I didn't hire you to let the rebels make smoke, understand? Of course... most of the town is still upright...%SPEECH_OFF%He heaves a satchel into your chest.%SPEECH_ON%Good work, sellsword. Just... not good enough.%SPEECH_OFF% | You return to %employer%, who looks a mix of happy and sad, somewhere between drunk and sober. This is not the look you want to see.%SPEECH_ON%You did well, sellsword. Word has it you laid those rebels utterly flat. Word also has it that they burned parts of our outskirts.%SPEECH_OFF%You nod. No point in lying about what can't be hidden.%SPEECH_ON%You'll be getting paid, but you have to understand that it takes money to rebuild those areas. Obviously, the crowns for that will be coming out of your pay...%SPEECH_OFF% | %employer%'s slouched in his seat when you return.%SPEECH_ON%Most in %townname% are happy, but a few are not. Can you guess which ones aren't?%SPEECH_OFF%The rebels did manage to destroy a few parts of the outskirts, but this was a rhetorical question.%SPEECH_ON%I need funds to help rebuild the territories those rebels managed to get their hands on. I'm sure you understand, then, why you'll be receiving less pay...%SPEECH_OFF%You shrug. It is what it is. | %employer%'s at his bookshelf. He takes a book, spinning around and opening it all in one move. He lays it across his table.%SPEECH_ON%There's numbers there. I'm sure you can't read them, but here's what they say: the rebels managed to destroy parts of this town, and now I need crowns to help rebuild. Unfortunately, I don't have that many crowns on hand to do this. I'm sure you understand this predicament.%SPEECH_OFF%You nod and state the obvious.%SPEECH_ON%It's coming out of my pay.%SPEECH_OFF%The man nods and slides an open hand across his desk, drawing your attention to a satchel. There's no point in arguing about pay. You take the sack and make your leave.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text19
    {
        en = "{That's just half of what we agreed to! | It is what it is...}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text20
    {
        en = "[img]gfx/ui/events/event_30.png[/img]{When you enter %employer%'s room, he tells you to close the door behind you. Just as the latch clicks, he slams you with a stream of obscenities that you couldn't hope to keep track of. Calming down, his voice and language return to some level of normalcy.%SPEECH_ON%Every bit of our outskirts was destroyed. What exactly did you think I was paying you for? Get out of here.%SPEECH_OFF% | %employer% is slamming back goblets of wine when you enter. There's the din of angry peasants squalling outside his window.%SPEECH_ON%Hear that? They'll have my head if I pay you, sellsword. You had one job, one job! Protect this town. And you couldn't do it. So now you can do one thing for free. Get the hell out of my sight!%SPEECH_OFF% | %employer% clasps his hands over his desk.%SPEECH_ON%What exactly are you expecting to get here? I'm surprised you returned at all. Half the town is on fire and the other half is already ash. I didn't hire you to produce smoke and desolation, sellsword. Get the hell out of here.%SPEECH_OFF% | When you return to %employer%, he's holding a mug of ale. His hand is shaking. His face is red.%SPEECH_ON%It's taking everything in me to not throw this in your face right now.%SPEECH_OFF%Just in case, he finishes the drink in one big gulp and slams it on his desk.%SPEECH_ON%This town expected you to protect them. Instead, the rebels swarmed the outskirts like they were taking a goddamn leisure trip! I'm not in the business of giving rebels a good time, sellsword. Get the farkin' hell out of here!%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_destroy_rebellions_contract.Text21
    {
        en = "{We should have asked for more payment in advance... | Damnit!}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Name
    {
        en = "Recover Lost Treasures"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Relics
    {
        en = "the Weeping Saint"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Relics
    {
        en = "the Harvest Mother"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Relics
    {
        en = "the Old Man of the Fields"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Relics
    {
        en = "the Rainmaker"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Relics
    {
        en = "the Hearthstone"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Relics
    {
        en = "the Blind Shepherd"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Relics
    {
        en = "the Founder's Stone"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Relics
    {
        en = "the Laughing Goat"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Text1
    {
        en = "[img]gfx/ui/events/event_92.png[/img]{You find %employer% in the square, standing atop an upturned crate and shouting himself hoarse at a crowd that has plainly heard it all before. When he spots you, he hops down, straightens his cap and steers you aside by the elbow.%SPEECH_ON%Sellswords! Good. You'll have heard by now, the whole town is talking of little else. Barbarians came in the night, cut down the two lads keeping watch and carried off %item%. They'll have it in that den of theirs by now, %location%, off to the %direction%. The thing has stood in %townname% since before my grandfather's grandfather, and folk here will tell you it is the only reason the harvest comes in at all.%SPEECH_OFF%You ask whether it is. He shrugs.%SPEECH_ON%Doesn't much matter what I think. They believe it, and a town that believes its luck has run out is not long for this world. I sent a few of our own to fetch it back. One returned, and he will not stop talking about what the savages have set up in the middle of their camp. A trophy taken off some poor bastard who went there before you did, a famed %prizetype% by the name of %prizename%, sitting out for all to see.%SPEECH_OFF%He jabs a finger into your chest.%SPEECH_ON%So here is my offer. Bring %item% home and %townname% will pay you for it. Whatever else you find up there, that trophy included, is yours to keep. I've even scraped together a few bounty hunters who are willing to lend a hand. What say you?%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Text2
    {
        en = "{What is %townname% prepared to pay to have it back? | Let's talk money. | I say we talk about crowns.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Text4
    {
        en = "{Not interested. | We have more important matters to settle. | I wish you luck, but we'll not be part of this.}"
        ru = "{Не интересует. | У нас есть дела поважнее. | Желаю удачи, но мы в этом не участвуем.}"
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Text5
    {
        en = "[img]gfx/ui/events/event_113.png[/img]{You've found the barbarian village and a series of cairns that lead toward it. The stones are stacked in the shapes of men, and at the top of each cairn rests a freshly hewn human head. %randombrother% nods.%SPEECH_ON%I wonder if they believe doing that gets them closer to their gods.%SPEECH_OFF%You suspect you have another way to get them closer to their gods: by killing them all. It's time to plan a way of attack. | You find the barbarian village and just to its outskirts lies a round stone in the snow. It's so large the entire company could lay foot-to-head and still not stretch across its middle. Runes have been carved into its outer rim, long divots that are caked with dried blood. In the center of the slab is a small square rise with a curve to hold the neck. %randombrother% spits.%SPEECH_ON%Looks like a sacrificial square, er, circle.%SPEECH_OFF%Looking around, you wonder aloud where they put the bodies. The sellsword shrugs.%SPEECH_ON%Dunno. Probably ate 'em.%SPEECH_OFF%It wouldn't surprise you if they did. You stare at the village and ponder attacking or waiting. | The barbarian village lies just a little ways away. It's a nomadic scene, tents surrounded by ad hoc smithy sites and tarped wagons for granaries. You get the feeling that they are not long for any particular part of the world. %randombrother% laughs.%SPEECH_ON%Look at that one. He's shittin'. What a fucker.%SPEECH_OFF%Indeed, one of the savages is squatting while talking to his fellow villagers. It is almost a metaphor in and of itself for catching the entire encampment with their pants down. | The village of savages is surprisingly not the hellscape you expected. Aside from the flayed corpse hanging upside down from a wooden holy totem, it looks like any other place with ordinary folks. Aside from the heavy set clothes and every individual carrying an axe or sword of some kind. All quite normal. There's a guy chopping a corpse's legs off and feeding them to pigs, but you'll see that just about anywhere. %randombrother% nods.%SPEECH_ON%Well, we're ready to attack. Just give the word, captain.%SPEECH_OFF% | You find the barbarian village squatting in the snowy wastes. It couldn't have been there long: it's mostly tents and the tops of them don't carry much snow. They must set up for a time then get back on the road, either to keep hunts fresh or to avoid the retribution of those they raid. What a shame they've failed to do the latter. You ready the company for action. | You find the village of savages. Though, from first glance, they look an ordinary sort. Men, women, children. There's a blacksmith, a tanner, a one-eyed guy making arrows, and a huge executioner disemboweling corpses and washing the offal scum on a donkey. That one. That one reminds you of why you're here. | You find the barbarian village. The savages are in the midst of some religious ritual. An elderly man with a tortoise shell necklace has his fist up the decapitated and shaved head. He's letting the blood run down his forearm where children take horsehair brushes and sweep up the 'paint' and go to run it against a wooden holy totem that stands a good ten feet high. The primitives watch and chant in a tongue totally foreign to you. %randombrother% whispers as though out of respect for the ritual moreso than fear of them hearing.%SPEECH_ON%Well. I say we go on down there and make an introduction, yeah?%SPEECH_OFF% | You find the barbarians moseying about their village. It's mostly tents and impromptu snow houses. Elderly women sit in a circle weaving baskets and younger women are making arrows while throwing glances at the burly men walking around. The men themselves pretend they don't care, but you know a peacock in action when you see it. There are also children hurrying to and fro this task or that. And just outside the village stand a series of wooden stakes impaling naked corpses from anus to mouth, and their chest cavities have been spread apart like butterfly wings and the insides draped down like loosened embroidering.%SPEECH_ON%Horrid.%SPEECH_OFF%%randombrother% says. You nod. It is, but that's why you're here.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Text6
    {
        en = "Prepare to attack."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Text7
    {
        en = "[img]gfx/ui/events/event_133.png[/img]{The last of the barbarians falls and the camp goes quiet, save for the crackle of burning tents and the bounty hunters arguing over who gets which pair of boots. You find %item% in the largest of the huts, propped against the wall with a goat tethered to it. It is smaller than you had imagined, and uglier too, but it is in one piece, and that is all %employer% is paying for.\n\n%prizename% is right where the survivor said it would be, lashed to a post in the middle of the camp amid a ring of skulls. %randombrother% cuts it loose and turns it over in his hands, whistling. The leader of the bounty hunters watches him do it with a face like sour milk, but a deal is a deal, and he settles for spitting on the ground.%SPEECH_ON%Pleasure doing business, sellsword. Try not to die before the next one.%SPEECH_OFF%You tell the men to pack up. %townname% is waiting on its luck.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Text8
    {
        en = "Back to %townname%, then."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Title4
    {
        en = "Near %townname%..."
        ru = "Рядом с %townname%..."
    }
    // context: ::SSU.Strings.ssu_explore_treasures_contract.Text9
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{%employer% welcomes your entrance with applause.%SPEECH_ON%My scouts tracked your company to the north and to its, dare I say, inevitable success! Splendid work murdering those savages. Surely this will make them think twice about venturing down here again!%SPEECH_OFF%The man pays you what you're owed. | You enter %employer%'s room and find him slackened into his chair. He's watching a naked woman saunter from one side of the room to the other. Shaking his head, he talks to you while not taking his eyes from the show.%SPEECH_ON%My scouts have already told me of your doings. Said you put it to the barbarians like they'd done their wrongs against you personally. I like that. I like the lack of restraint. Wish more of my own men had it.%SPEECH_OFF%A servant, previously unseen, quickly marches across the room. He's got a red candle atop his head and a chest of crowns in his hands. You take your pay and leave the room as quick as you can. | You find %employer% and a group of armored men standing around a table. A barbarian's corpse is on it. The flesh is greyed, but the body's musculature and grit has not yet been decayed. They ask if you truly fought men of this sort. You cut to the chase and ask for your pay. %employer% claps and shows you off to the group.%SPEECH_ON%Gentlemen, this is the sort of man I want in my ranks! Unfearful and always focused.%SPEECH_OFF%One of the nobles spits and says something you don't hear. You ask him to speak up if he's something to say, but %employer% rushes forward, chest of crowns in hand, and sends you on your way. | Finding %employer% proves a little difficult, a hunt that ends in a seemingly abandoned barn. You see him standing before a dead barbarian, the corpse hanging from the rafters by his legs like a fisherman's haul. The body has been burned, mutilated, and all else. %employer% crouches and washes his hands in a bucket.%SPEECH_ON%I've to say, sellsword, you killing a whole number of these savages is most impressive. This one here lasted a good long while. Took to the pain like he was gonna pay it forward to me tenfold. But he never did. Did you?%SPEECH_OFF%The man gently slaps the barbarian's face and the chains clink as the body gently twists. %employer% nods.%SPEECH_ON%A servant outside will have your pay. A job well done, sellsword.%SPEECH_OFF% | You find %employer% and a group of men overseeing the defense of %townname%, no doubt preparing themselves for whatever attack may come next. Judging by the appearance of the men, their ambitions of survival will meet a reality far more cruel than they are ready for. But you keep that to yourself. %employer% thanks you for a job well done and pays you what is owed. | A few denizens of %townname% see your return with horrified confusion, mistaking you for the savages that they'd come to know. Windows are shuttered, doors slammed closed, children hurried away, and a few braver souls step out with pitchforks. %employer% hurries out of his abode and sets them straight, explaining you are the heroes of the tale, that you went north and annihilated the savages, burned their village, and scattered them to the wastes. Windows swing wide and doors creak open and the children return to their play. Just when you think order has returned, an old woman snarls.%SPEECH_ON%A sellsword is just a savage by another name!%SPEECH_OFF%Sighing, you tell %employer% to pay what is owed. | %employer% is studying a few scrolls. He's also penning notes into them and crossing others out. Looking up, he explains that he's putting you into the records as a 'hero who went to the wastes' and 'slaughtered the savages in a fashion most proper and southernly.' He asks you to remind him what your name is. You ask him to pay you what you're owed. | %employer% is in the company of a group of sobbing women. He's consoling them and when you enter he stands and points you out to them.%SPEECH_ON%Behold! The man who has slain those who murdered your husbands!%SPEECH_OFF%The women wail and clamber to you, one after the other, and you know what to do besides nod sternly and stoically. %employer% is the last of the crowd to find you, a chest of crowns in his arm and a wry smile on his lips. You take your pay and the man returns to the women.%SPEECH_ON%There there, fine ladies, the world will see a new dawn. Please, come with me. Does anyone want wine?%SPEECH_OFF% | %employer% welcomes you with open arms. You decline a hug and ask for your pay. He returns to his desk.%SPEECH_ON%I wasn't trying to hug you, sellsword.%SPEECH_OFF%He taps the chest rather despondently.%SPEECH_ON%But you did a good job slaughtering those savages. I've a number of scouts who reported it as a 'splendid time' you had out there. You've earned this.%SPEECH_OFF%He pushes the chest across the desk and you take it at arm's length, meeting a slight bit of resistance as he holds onto it. You hurriedly leave the room without looking at him again. | You have a hard time finding %employer%, eventually finding him halfway down a well shaft plugging a hole with a stone slab. He shouts up to you.%SPEECH_ON%Ah, the sellsword. Hoist me up, men!%SPEECH_OFF%A pulley system draws up the plank upon which he sits. He swings his legs off and rests them on the rim of the wellhead.%SPEECH_ON%Our mason was killed by a donkey so I thought I'd lend a hand myself. Nothing like a little dirty work to get a good man up in the morn'.%SPEECH_OFF%He slaps your chest with his glove, it leaves a powdered outline. He nods and fetches a servant to go get your pay.%SPEECH_ON%A job well done, sellsword. Very, very well done. Heh.%SPEECH_OFF%You don't humor him. | %employer% is found giving a speech to a crowd of peasants. He describes an unnamed force of southerners that headed north and annihilated the savage scum. At no point are you or the %companyname% named. When he's done, the mob of peons cheer and clap and flowers are thrown and a general state of festivity takes over. %employer% seeks you out and shakes your hand while pushing a chest of crowns toward you.%SPEECH_ON%I wish I could call you the hero to these fine folk, but mercenaries are not seen in the best of light.%SPEECH_OFF%You wrap your hands around the payment and lean forward.%SPEECH_ON%All I want is the pay. Have fun out there, %employer%.%SPEECH_OFF% | You find %employer% attending a funeral ceremony. They're burning a pyre weighed with three corpses and what may possibly be a fourth, smaller one. Possibly a whole family. %employer% says a few kind words and then sets the woodwork ablaze. A servant surprises you with a chest of crowns.%SPEECH_ON%%employer% does not wish to be bothered. Here is your pay, sellsword. Please count if you do not trust it is all there.%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Name
    {
        en = "Purge Infection"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Text1
    {
        // Text1 = "[img]gfx/ui/events/event_31.png[/img]{%employer% receives you with a cloth pressed to his nose, though you cannot smell anything in the room aside from him. He throws back his silken sleeves and unrolls a map across the table.%SPEECH_ON%%settlementname%. Three weeks ago a sickness took hold at the %location% outside of town. Fever, black gums, the usual, and we thought little of it. Then the ones who died of it stopped lying still. This is no plague, sellsword, it is husbandry. Necromancers have gotten into the stores, and they are raising themselves a herd.%SPEECH_OFF%He taps the map with one ringed finger, then wipes the finger on his coat.%SPEECH_ON%%noblehousename% cannot have this spreading, and I\'ll not be remembered as the man who let it. Go there and burn it out. The dead, the dying, the ones who are only coughing a little. All of them. And mark me, for this is the part I am paying for: the corpse-mongers themselves must not get away. They will run the moment they see steel, they always do. Should even one of them slip off, he will be at it again a valley over by the next moon, and all of this will have been for nothing.%SPEECH_OFF%You ask if he expects you to do this alone. He sniffs behind his cloth.%SPEECH_ON%The temple has lent me two of its paladins, men who have made a life\'s work of putting the dead back down. They will meet you on the road. Two is not enough, which is where you come in. What say you?%SPEECH_OFF%}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_31.png[/img]{%employer% receives you with a cloth pressed to his nose, though you cannot smell anything in the room aside from him. He throws back his silken sleeves and unrolls a map across the table.%SPEECH_ON%%settlementname%. Three weeks ago a sickness took hold at the %location% outside of town. Fever, black gums, the usual, and we thought little of it. Then the ones who died of it stopped lying still. This is no plague, sellsword, it is husbandry. Necromancers have gotten into the stores, and they are raising themselves a herd.%SPEECH_OFF%He taps the map with one ringed finger, then wipes the finger on his coat.%SPEECH_ON%%noblehousename% cannot have this spreading, and I'll not be remembered as the man who let it. Go there and burn it out. The dead, the dying, the ones who are only coughing a little. All of them. And mark me, for this is the part I am paying for: the corpse-mongers themselves must not get away. They will run the moment they see steel, they always do. Should even one of them slip off, he will be at it again a valley over by the next moon, and all of this will have been for nothing.%SPEECH_OFF%You ask if he expects you to do this alone. He sniffs behind his cloth.%SPEECH_ON%The temple has lent me two of its paladins, men who have made a life's work of putting the dead back down. They will meet you on the road. Two is not enough, which is where you come in. What say you?%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Text2
    {
        en = "{Let's talk money. | How many crowns are we talking about? | What will the pay be? | For the right price, anything can be done.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Text4
    {
        en = "{That's not our line of work. | That's not for the %companyname%. | We don't deal with the undead.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Text5
    {
        // Text5 = "[img]gfx/ui/events/event_02.png[/img]{The road to the %location% is lined with the hanged. The folk of %settlementname% strung up their sick while they still had the nerve for it, and it seems nobody thought to ask whether a rope does much good against this particular ailment. Half the nooses hang empty now. A few of the others are still kicking.\n\nBeyond the trees, the dead stand about in their dozens, swaying like wheat. And there, behind them, you spot the shepherds of this flock: living men in black, hale and well-fed, going from corpse to corpse like farmhands at a trough. One of them sees you. He does not shout or reach for a weapon. He simply gathers up his robes and starts walking the other way.\n\nThe two paladins have caught up to the company by now, and the elder of them draws his sword and kisses the blade.%SPEECH_ON%They will run, captain. They always run. Cut them down first, and the rest is only butchery.%SPEECH_OFF% | You smell the %location% long before it comes into sight. %randombrother% pulls his collar up over his nose and points to the treeline, where a number of bodies hang from the boughs. Somebody tried to stop this the old-fashioned way. It did not take. Beneath the dangling feet, a sea of pale figures shuffles about without aim or hurry, townsfolk and field hands by the look of their clothes, and what they were coughing up a week ago is still dried upon their chins.\n\nAmong them move a handful of men in black who are very much alive. They carry no weapons. They have no need of any, for they have a hundred dead peasants standing between you and them, and they are already edging toward the far side of the field.\n\nThe paladins %employer% promised fall in beside you without a word of greeting. One of them nods at the black robes.%SPEECH_ON%Those ones. Whatever else happens here, those ones do not leave.%SPEECH_OFF%}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_02.png[/img]{The road to the %location% is lined with the hanged. The folk of %settlementname% strung up their sick while they still had the nerve for it, and it seems nobody thought to ask whether a rope does much good against this particular ailment. Half the nooses hang empty now. A few of the others are still kicking.\n\nBeyond the trees, the dead stand about in their dozens, swaying like wheat. And there, behind them, you spot the shepherds of this flock: living men in black, hale and well-fed, going from corpse to corpse like farmhands at a trough. One of them sees you. He does not shout or reach for a weapon. He simply gathers up his robes and starts walking the other way.\n\nThe two paladins have caught up to the company by now, and the elder of them draws his sword and kisses the blade.%SPEECH_ON%They will run, captain. They always run. Cut them down first, and the rest is only butchery.%SPEECH_OFF% | You smell the %location% long before it comes into sight. %randombrother% pulls his collar up over his nose and points to the treeline, where a number of bodies hang from the boughs. Somebody tried to stop this the old-fashioned way. It did not take. Beneath the dangling feet, a sea of pale figures shuffles about without aim or hurry, townsfolk and field hands by the look of their clothes, and what they were coughing up a week ago is still dried upon their chins.\n\nAmong them move a handful of men in black who are very much alive. They carry no weapons. They have no need of any, for they have a hundred dead peasants standing between you and them, and they are already edging toward the far side of the field.\n\nThe paladins %employer% promised fall in beside you without a word of greeting. One of them nods at the black robes.%SPEECH_ON%Those ones. Whatever else happens here, those ones do not leave.%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Text7
    {
        // Text7 = "[img]gfx/ui/events/event_46.png[/img]{You stare over the battlefield. It is littered with the dead, the dying, the undying, and the dying undead. Men, of the living, breathing sort, march through the muck, finishing off anything that remotely resembles a walking corpse. With the fight over and the town saved, %employer% should now be expecting you. | The battle is over and the town is saved. Time to return to %employer% for a hell of a payday. | %settlementname% resembles a flooded graveyard more than any town you know. Corpses, new and old, are washed out across the earth, blood and moldy filth pooled about each. The stench reminds you of a dead dog you found alongside a creek, bones dripping with decomposition, the body being fed upon by crawfish and maggots.\n\nThe relentless attacks have finally ceased; %settlementname% seems safe for now. %employer% should be expecting you and you\'ve no reason to stay in this horrid place any longer. | Well, the town is saved. The peasants step about the battlefield with long sticks, poking the earth like pelicans prodding over a pool of the most dangerous waters. %randombrother% comes over, cleaning the sludge off his blade, and asks if it is time to return to %employer%. You nod. The sooner you can get back for your pay, the better. | The battle is over. Among the dead are peasants and militiamen, each attended by survivors who\'ve come to cloak the bodies with sobbing silhouettes. As for the dead undead, well, nobody cares. Those bodies lay as though they came with no purpose and yet departed with thorough destruction of whatever they touched. The sight of their corpses, and the chaotic nothingness they represent, is infuriating. Not wanting to be around a second longer, you inform the men to get ready to return to %employer%. | You and the %companyname% stand victorious. The town and its people will survive, for now, and you can return to %employer% for your pay. | The lieutenant of the guard thanks you for saving the town. You mention that the only reason you\'re here is because someone paid you. He shrugs.%SPEECH_ON%I thank the rains I\'ve no command over; I\'ll thank you mercenary whether you like it or not.%SPEECH_OFF% | The battle is over and, thankfully, won. Undead bodies spill over the earth in such disarray that they hardly look any different than they did shambling and shuffling just hours ago. But the more recently expired share no such cosmic despondence. Wailing women and confused children attend to them. You look away from the scene, ordering the %companyname% to prepare its return to %employer%. | A dead man is at your feet and beside him is an undead corpse. It\'s the strangest of sights, for they are equally put out of this world, but there\'s life yet in the man. The breath of a recent memory. You saw him swinging to the very end. A noble way for a fighter to go. This corpse, though? What of it? You\'ll remember it tearing a man\'s throat out with its bare teeth. Maybe the corpse had a time beyond that moment, when it had a family, a time when it was but a kind man doing good in this world. But a throat-ripping monstrosity is all it is now. All it will be remembered as.\n\nThe relentless attacks on %settlementname% have finally ceased, and so you hurry to collect the company and prepare a return to %employer% in %townname%. A good payday is better than another moment of looking at this shite. | What is a dead man? What if a dead man was killed twice over? And what of a dead man killed thrice over? Unfortunate. Misfortunate. And a joke.\n\n You walk the battlefield collecting the men of the %companyname%. The town of %settlementname% is saved for now, and so it\'s time for you to get back to %employer% in %townname% for a well-earned payday. | %randombrother% wipes his forehead with a cloth, leaving behind a disgusting smear of pale liquid.%SPEECH_ON%Shite, what is that? Is that brain? Sir, would you please?%SPEECH_OFF%You help the man clean himself off. He stands back, arms wide. He\'s still absolutely covered in blood, guts, and things which may forever be left unknown.%SPEECH_ON%How do I look?%SPEECH_OFF%His grin winks out of the murk like a rind of the moon through a pale sky. You refuse to answer and just tell him to go get the men. With %settlementname% saved for now, %employer% will be expecting the company back in %townname%, and the company should be expecting a well-earned payday. | %randombrother% comes to your side, together the two of you overlooking the battlefield. Already you can see the families of the dead coming out to find their lost ones. Their wailing is sharp, humanly pitched, a disturbingly welcome respite from the growling, moaning despondence of the undead. The mercenary claps you on the shoulder.%SPEECH_ON%I\'ll go and collect the men so we can get on back to %townname% and collect our pay.%SPEECH_OFF% | You watch as women shuffle about the battlefield, holding their dresses up like wetted fowl steering clear of a pond\'s murk. Of course, once they find what they\'re looking for, they drop all regard for cleanliness and drop into the filth, wailing and howling, covering themselves in the very horrors which had dispatched their fathers and husbands with infuriating indifference.\n\n %randombrother% joins your side.%SPEECH_ON%Sir, the attacks have ceased and the men are ready to return to %townname%. Just give the word.%SPEECH_OFF% | The lieutenant of the guard comes to your side and shakes your hand. Drying blood cracks and crumbles as you shake. He puts his fists to his hips and nods at the scene.%SPEECH_ON%You did well, sellsword, and we could not have done it without you. I\'d like to offer you more as thanks, but this town needs all the resources it has to rebuild. I do hope that %employer% pays you all that you are worth.%SPEECH_OFF%You hope so, too.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_46.png[/img]{You stare over the battlefield. It is littered with the dead, the dying, the undying, and the dying undead. Men, of the living, breathing sort, march through the muck, finishing off anything that remotely resembles a walking corpse. With the fight over and the town saved, %employer% should now be expecting you. | The battle is over and the town is saved. Time to return to %employer% for a hell of a payday. | %settlementname% resembles a flooded graveyard more than any town you know. Corpses, new and old, are washed out across the earth, blood and moldy filth pooled about each. The stench reminds you of a dead dog you found alongside a creek, bones dripping with decomposition, the body being fed upon by crawfish and maggots.\n\nThe relentless attacks have finally ceased; %settlementname% seems safe for now. %employer% should be expecting you and you've no reason to stay in this horrid place any longer. | Well, the town is saved. The peasants step about the battlefield with long sticks, poking the earth like pelicans prodding over a pool of the most dangerous waters. %randombrother% comes over, cleaning the sludge off his blade, and asks if it is time to return to %employer%. You nod. The sooner you can get back for your pay, the better. | The battle is over. Among the dead are peasants and militiamen, each attended by survivors who've come to cloak the bodies with sobbing silhouettes. As for the dead undead, well, nobody cares. Those bodies lay as though they came with no purpose and yet departed with thorough destruction of whatever they touched. The sight of their corpses, and the chaotic nothingness they represent, is infuriating. Not wanting to be around a second longer, you inform the men to get ready to return to %employer%. | You and the %companyname% stand victorious. The town and its people will survive, for now, and you can return to %employer% for your pay. | The lieutenant of the guard thanks you for saving the town. You mention that the only reason you're here is because someone paid you. He shrugs.%SPEECH_ON%I thank the rains I've no command over; I'll thank you mercenary whether you like it or not.%SPEECH_OFF% | The battle is over and, thankfully, won. Undead bodies spill over the earth in such disarray that they hardly look any different than they did shambling and shuffling just hours ago. But the more recently expired share no such cosmic despondence. Wailing women and confused children attend to them. You look away from the scene, ordering the %companyname% to prepare its return to %employer%. | A dead man is at your feet and beside him is an undead corpse. It's the strangest of sights, for they are equally put out of this world, but there's life yet in the man. The breath of a recent memory. You saw him swinging to the very end. A noble way for a fighter to go. This corpse, though? What of it? You'll remember it tearing a man's throat out with its bare teeth. Maybe the corpse had a time beyond that moment, when it had a family, a time when it was but a kind man doing good in this world. But a throat-ripping monstrosity is all it is now. All it will be remembered as.\n\nThe relentless attacks on %settlementname% have finally ceased, and so you hurry to collect the company and prepare a return to %employer% in %townname%. A good payday is better than another moment of looking at this shite. | What is a dead man? What if a dead man was killed twice over? And what of a dead man killed thrice over? Unfortunate. Misfortunate. And a joke.\n\n You walk the battlefield collecting the men of the %companyname%. The town of %settlementname% is saved for now, and so it's time for you to get back to %employer% in %townname% for a well-earned payday. | %randombrother% wipes his forehead with a cloth, leaving behind a disgusting smear of pale liquid.%SPEECH_ON%Shite, what is that? Is that brain? Sir, would you please?%SPEECH_OFF%You help the man clean himself off. He stands back, arms wide. He's still absolutely covered in blood, guts, and things which may forever be left unknown.%SPEECH_ON%How do I look?%SPEECH_OFF%His grin winks out of the murk like a rind of the moon through a pale sky. You refuse to answer and just tell him to go get the men. With %settlementname% saved for now, %employer% will be expecting the company back in %townname%, and the company should be expecting a well-earned payday. | %randombrother% comes to your side, together the two of you overlooking the battlefield. Already you can see the families of the dead coming out to find their lost ones. Their wailing is sharp, humanly pitched, a disturbingly welcome respite from the growling, moaning despondence of the undead. The mercenary claps you on the shoulder.%SPEECH_ON%I'll go and collect the men so we can get on back to %townname% and collect our pay.%SPEECH_OFF% | You watch as women shuffle about the battlefield, holding their dresses up like wetted fowl steering clear of a pond's murk. Of course, once they find what they're looking for, they drop all regard for cleanliness and drop into the filth, wailing and howling, covering themselves in the very horrors which had dispatched their fathers and husbands with infuriating indifference.\n\n %randombrother% joins your side.%SPEECH_ON%Sir, the attacks have ceased and the men are ready to return to %townname%. Just give the word.%SPEECH_OFF% | The lieutenant of the guard comes to your side and shakes your hand. Drying blood cracks and crumbles as you shake. He puts his fists to his hips and nods at the scene.%SPEECH_ON%You did well, sellsword, and we could not have done it without you. I'd like to offer you more as thanks, but this town needs all the resources it has to rebuild. I do hope that %employer% pays you all that you are worth.%SPEECH_OFF%You hope so, too.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Text8
    {
        en = "We're done here."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Text9
    {
        en = "[img]gfx/ui/events/event_04.png[/img]{You enter %townname% and find %employer% looking over a balcony. He calls to you just as a guard slams a satchel of crowns into your arms .%SPEECH_ON%Sellsword! So glad to have you back! My little birds have already told me much of your doings. I hope you spend those crowns well!%SPEECH_OFF%Before you can say anything, the man spins and leaves. The guard who handed you the crowns is already gone as well. Peasants walk around you like a signpost pointing to places they'll never go. | You find %employer% slapping and kicking a child around, eventually punting him into the dirt with a swift boot to the chest. Seeing you, the nobleman wipes the sweat from his brow and explains himself.%SPEECH_ON%This doesn't concern you.%SPEECH_OFF%The kid is tilting on hands and knees, one hand to his belly, the other drawing blood from his leaking nose. Gradually, he gets to his feet, wavering there, blinkered eyes blinking crimson. A servant comes by and starts dabbing water over him, but the nobleman grabs the cloth and tosses it aside .%SPEECH_ON%You think he'll learn that way. If you want to help someone, help this sellsword. He is owed %reward_completion% crowns. Snap snap.%SPEECH_OFF%The servant nods and quickly leaves. You stay awhile, watching the beating continue. The kid doesn't cry or call out for there is a learned expectation in this punishment. A few minutes pass when the servant suddenly reappears, satchel in hand. He hands it to you and whispers an earnest suggestion that you make your leave. | %employer% is stooped over his table, arms tented long and stiff, his head drooped low as he stares at a dead crow.%SPEECH_ON%Found this raven in my bed this morning. Just lying there. Dead. Do you 've any idea what that means?%SPEECH_OFF%You suggest that it was, perhaps, a joke. The nobleman scoffs.%SPEECH_ON%Nay. I think this has to do with you, sellsword. You did well in saving that town, but perhaps it was not meant to be saved. Maybe that is what this bird represents. Maybe the dead shall come for me next as I have left Death itself unpaid.%SPEECH_OFF%You use this statement to slowly segue into the issue of your own pay. Despite his wild ravings, the nobleman does momentarily get his wits together to pay you your %reward_completion% crowns. | %employer% is listening to a group of scribes, somehow arranged in order of age and seniority. The youth of the group stay quiet, the only noise out of them is the scribbling of their quill pens. The elders argue amongst themselves, using volume just as much as reason and rationality. This seems a common sight nowadays, no doubt the dead climbing out of their graves being of some concern to men of philosophical takes. Regardless, you belch loudly to introduce yourself, shattering their conversation with disgusting aplomb. %employer% laughs and waves you in.%SPEECH_ON%Ah, sellsword! The man who gets things done, come to talk with the men who simply yap?%SPEECH_OFF%You shake your head and tell him you're only there for the pay. The nobleman nods.%SPEECH_ON%Of course. You did well in saving that town. I've heard much of your heroics. %reward_completion% crowns await you there in the corner.%SPEECH_OFF%You walk across the room, your boots filling the suddenly hollow room with quiet claps of leather on stone. The scribes twist to watch you, murmuring amongst themselves. You pick a satchel up, hearing the chink of crowns shift around with a most welcomed weight. You quietly leave, though the second the door closes behind you the scribes erupt with arguing once again. | %employer% is found with a few women beside him. They're telling him of their lost fathers, husbands, and brothers. He nods, attentively, though occasionally sparing a moment to glance at the bosom of the youngest girl.%SPEECH_ON%Yes, yes of course. Absolutely horrible. Horrible! Hold on one moment. Sellsword!%SPEECH_OFF%He waves you in. The women part as you make your entrance. The youngest gal looks you up and down, quickly wiping tears from her eyes and does a little bit of youthful primping. The nobleman sees this and glances between you and her .%SPEECH_ON%Ahem, yes, uh, your crowns are in the corner. You must go. Now. I've things to attend to.%SPEECH_OFF%He stands and points toward your %reward_completion% crowns, and in one swift motion takes the lady by the hand.%SPEECH_ON%Now, young backstress, you said your husband is dead and you've no one left in this life? Absolutely no one at all?%SPEECH_OFF% | Dogs chew up something in the path. Whatever it was, it once had life, bones and organs which have long since grown pale and rotten, though the mongrel's rabid eating would suggest it might as well be a slab of steak. %employer% greets you, attentive guards at his side.%SPEECH_ON%My birds tell me the town was saved. You've done well, mercenary, better than I had thought you would. Your pay, as agreed upon.%SPEECH_OFF%He hands you a satchel of %reward_completion% crowns. The dogs pause, turning their heads toward you with flesh swinging from their teeth, narrow black eyes staring with an emptiness that reflects their hunger. The guards lower their spears and the dogs, somehow interpreting this correctly, slowly turn back to their dinner. | %employer% is found sitting low in his chair. He despondently waves you into the room.%SPEECH_ON%I've horrid news. My seer says I've brought a curse upon my land and my people. That's why the dead rise again.%SPEECH_OFF%You shrug and kindly state that the seer is full of shite. The nobleman shrugs.%SPEECH_ON%I sure hope so. What was it we agreed upon, %reward_completion% crowns?%SPEECH_OFF%You're tempted to say you agreed to more, but dare not cross a man who is so superstitious. When you answer, he smiles warmly at your accurate response.%SPEECH_ON%Good call, sellsword. You passed that test. I may be going mad, but I'm not one to trifle with. %SPEECH_OFF%You ask if your honesty will be rewarded. The man raises an eyebrow.%SPEECH_ON%Your head is on your shoulders, is it not?%SPEECH_OFF%Point taken. | %employer% is found on his balcony. You join him, though guards stand very nearby, eyeing you carefully. The man waves his arm to the town which lies beneath him.%SPEECH_ON%I know you did not save this town directly but, in a way, I think you did. Stopping the undead anywhere is as good as stopping them here. Would you agree?%SPEECH_OFF%The man punctuates the question with a satchel of %reward_completion% crowns. You take the pay and nod. He nods back.%SPEECH_ON%Glad you agree for we may yet need your services again.%SPEECH_OFF% | You step into %employer%'s darkened room. There are rugs over the windows and most of the candles are not lit. All the light flickers beside a scribe standing with a candelabra, his fire-red face grinning behind the candles like a little devil holding a trident. He glances at you and quietly sets the candles down. As he steps back, it is as though he were falling into a black pool, his disembodied face slowly dipping into the darkness. He's still there, breathing slightly, rustling his cloak, but you've nought a part of him to see. %employer% waves you in.%SPEECH_ON%Sellsword! By the old gods, you did well in saving that town!%SPEECH_OFF%You step forward, glancing at the darkness which shifts around, some of it shadow, some of it man. %employer% hands you a satchel. A scattering of candlelit coins shimmers across its open top.%SPEECH_ON%%reward_completion% crowns, as agreed upon. Now, please, depart. I have more to study, and even more to learn.%SPEECH_OFF%You take your pay and slowly leave. As the door closes, you see the scribe reemerge like a gaunt spectre, bony hands reaching for the light once more. | %employer% is found in his study. Guards stand at all the corners and a scribe quietly goes around the shelves, pulling scrolls and putting them back with equal earnestness and disappointment. You're quickly waved in and just as quickly paid by the nobleman.%SPEECH_ON%Good job, sellsword. You're already a hero in some parts of these lands. Hell, maybe you'll end up in one of these scrolls, forever remembered.%SPEECH_OFF%You hear the scribe scoff. %employer% waves toward the door.%SPEECH_ON%Please? I've immense things to study, and so little time to do it.%SPEECH_OFF% | You enter %employer%'s room to find the man deep in his chair. Peasants argue on either side of him, pointing and accusing.%SPEECH_ON%This man is a murderer!%SPEECH_OFF%The defendant scoffs.%SPEECH_ON%Murderer? What happened was an accident! I thought he was one of them undead fellers!%SPEECH_OFF%The other man scoffs this time.%SPEECH_ON%Undead? He was merely drunk!%SPEECH_OFF%Tempers rise.%SPEECH_ON%Well, I heard growling! Or grunting.%SPEECH_OFF%Your employer despondently waves you in.%SPEECH_ON%Sellsword, good job on saving that town. Your pay.%SPEECH_OFF%He pushes a satchel of %reward_completion% crowns across the table. The peasants pause, staring at the coins wink out of its open top. You take the satchel, pretending that it weighs far too much for you.%SPEECH_ON%Oof, so heavy it is! You sirs have a good day.%SPEECH_OFF% | %employer% welcomes you into his room.%SPEECH_ON%My little birds tell me of the town being saved. You did well, mercenary, well enough in a world that's become so dark. Your pay of %reward_completion% crowns, as agreed upon.%SPEECH_OFF% | %employer% is standing outside, staring toward a graveyard that has gathered quite a few residents since your last visit. He hands you a satchel of %reward_completion% crowns.%SPEECH_ON%You did well, mercenary. Word of your doings has spread across the land. One success won't save us all, but it puts us on the right path. If we are to win this damned war with the dead, we need as much spirit and hope we can muster.%SPEECH_OFF%Taking your pay, you add that sellswords need as many crowns as possible. You know, to keep their 'spirits' high. The nobleman grins.%SPEECH_ON%I'm being sanctimonious, not philanthropic. Get on out of here.%SPEECH_OFF% | %employer%'s guards take you into his room. He's got a few scrolls unwound all around him. Broken quill pens litter his table as though someone had splattered a bird there.%SPEECH_ON%Sellsword! Tis good to see the man of the hour, the day, the week! You did well in saving that town.%SPEECH_OFF%He throws you a satchel of %reward_completion% crowns.%SPEECH_ON%One victory to keep a town alive, one victory to keep the hopes of the people alive. I should pay you more. I mean, I won't, but I should.%SPEECH_OFF%You glumly take your pay, nodding back and responding.%SPEECH_ON%Well, it's the thought that counts.%SPEECH_OFF%The nobleman snaps his fingers.%SPEECH_ON%Exactly!%SPEECH_OFF% | You find %employer% slunk deep in his chair with an even deeper frown. His clothes wink with shiny opulence and the candelabras look worth more than the servants holding them. The gaudy grouch despondently waves you in. He speaks slowly and sarcastically.%SPEECH_ON%One victory for man. One more victory to carry us to the next day. Mmm, thank you sellsword.%SPEECH_OFF%You slowly step forward, the servants glancing at you with fearful eyes. You take your pay and step back. %employer% waves you away now.%SPEECH_ON%Begone. I hope to see you again, lest you are of ill-shape and of dead body, then it would be a shame. Then again, that's how we're all going to end up, isn't it?%SPEECH_OFF%You say nothing and make your leave. It appears the war against the unending undead has worn on the nobleman.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Text10
    {
        en = "{Honest pay for honest work. | Crowns is crowns.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Text11
    {
        // Text11 = "[img]gfx/ui/events/event_04.png[/img]{%employer% already knows. You can tell by the way his guards stand a little closer than they did the last time, and by the cloth he has gone back to pressing over his nose.%SPEECH_ON%A rider came in ahead of you. There is sickness in the next valley now. Fever, black gums. I trust I need not go on.%SPEECH_OFF%You start to explain how fast a frightened man in a robe can run, but he raises a hand.%SPEECH_ON%I told you what I was paying for, sellsword, and you let it walk away. You\'ll get nothing from me but the door.%SPEECH_OFF% | You return to find %employer% staring out of his window, hands clasped at his back. He does not turn around.%SPEECH_ON%I gave you two paladins and one task. Kill the puppeteers. Instead you have cut the strings of a few puppets and sent their masters off to find new ones, and I am told they have found them already.%SPEECH_OFF%He waves you off as he would a fly.%SPEECH_ON%Get out. And pray this plague of yours does not find its way to wherever it is you sleep.%SPEECH_OFF% | The steward will not let you past the antechamber. %employer% is indisposed, he says, and will remain so for as long as you are in the building. He does have a message for you, which he reads off a slip of parchment with obvious relish.%SPEECH_ON%\'The necromancers were seen leaving %settlementname% in good health and better spirits. %noblehousename% does not pay for half a purge. Do not come back.\'%SPEECH_OFF%He folds the parchment and asks whether you require the door to be pointed out.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_04.png[/img]{%employer% already knows. You can tell by the way his guards stand a little closer than they did the last time, and by the cloth he has gone back to pressing over his nose.%SPEECH_ON%A rider came in ahead of you. There is sickness in the next valley now. Fever, black gums. I trust I need not go on.%SPEECH_OFF%You start to explain how fast a frightened man in a robe can run, but he raises a hand.%SPEECH_ON%I told you what I was paying for, sellsword, and you let it walk away. You'll get nothing from me but the door.%SPEECH_OFF% | You return to find %employer% staring out of his window, hands clasped at his back. He does not turn around.%SPEECH_ON%I gave you two paladins and one task. Kill the puppeteers. Instead you have cut the strings of a few puppets and sent their masters off to find new ones, and I am told they have found them already.%SPEECH_OFF%He waves you off as he would a fly.%SPEECH_ON%Get out. And pray this plague of yours does not find its way to wherever it is you sleep.%SPEECH_OFF% | The steward will not let you past the antechamber. %employer% is indisposed, he says, and will remain so for as long as you are in the building. He does have a message for you, which he reads off a slip of parchment with obvious relish.%SPEECH_ON%'The necromancers were seen leaving %settlementname% in good health and better spirits. %noblehousename% does not pay for half a purge. Do not come back.'%SPEECH_OFF%He folds the parchment and asks whether you require the door to be pointed out.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_purge_infection_contract.Text12
    {
        en = "{So much for that purse. | Damn it!}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Title
    {
        en = "Anatomist"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Text1
    {
        // Text1 = "[img]gfx/ui/events/event_184.png[/img]{The tavern in %settlement% is loud, warm, and full, with the exception of one corner. A lone %person_anatomist% sits there beneath a wide-brimmed hat, with a book open on the table and a dead rat open beside it, and the locals have left a ring of empty stools around %them_anatomist% as one might around a leper. You are about to mind your own business when %they_anatomist% looks up and fixes on you like a hawk on a hare.%SPEECH_ON%Sellswords! Oh, that is fortunate. That is very fortunate indeed. Sit, sit. Mind the rat.%SPEECH_OFF%You do not sit. This does nothing to discourage %them_anatomist%.%SPEECH_ON%%anatomist%, anatomist, late of a university that shall go unnamed on account of a small disagreement over where I was getting my cadavers. Tell me, captain, in your line of work, how many men would you say you kill in a month? A rough figure will do. And what becomes of them after?%SPEECH_OFF%}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_184.png[/img]{The tavern in %settlement% is loud, warm, and full, with the exception of one corner. A lone %person_anatomist% sits there beneath a wide-brimmed hat, with a book open on the table and a dead rat open beside it, and the locals have left a ring of empty stools around %them_anatomist% as one might around a leper. You are about to mind your own business when %they_anatomist% looks up and fixes on you like a hawk on a hare.%SPEECH_ON%Sellswords! Oh, that is fortunate. That is very fortunate indeed. Sit, sit. Mind the rat.%SPEECH_OFF%You do not sit. This does nothing to discourage %them_anatomist%.%SPEECH_ON%%anatomist%, anatomist, late of a university that shall go unnamed on account of a small disagreement over where I was getting my cadavers. Tell me, captain, in your line of work, how many men would you say you kill in a month? A rough figure will do. And what becomes of them after?%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Text2
    {
        en = "They mostly stay where they fall. Why?"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Text3
    {
        en = "We've no time for this."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.RawDescription
    {
        en = "{%name% was a physician once, until a keen interest in what the dead had to teach cost %them% both patients and post. You found %them% in a tavern, taking a rat apart at the table. %They% joined the company for the corpses it leaves behind, and repays the favor with needle, thread and a number of unsettling observations.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Text4
    {
        en = "[img]gfx/ui/events/event_184.png[/img]{The anatomist claps %their_anatomist% hands together.%SPEECH_ON%Where they fall! You hear that? Whole libraries, left out in the mud for the crows.%SPEECH_OFF%%They_anatomist% leans across the table and lowers %their_anatomist% voice, though nobody in the tavern is sitting close enough to hear, and by the look of it nobody wants to.%SPEECH_ON%Here is my proposal. I travel with your company. You go on doing what you do, and when you are done, I have a look at what is left before the worms get to it. That is all I ask. In return, I can stitch a man shut neater than any barber you have ever paid, and I know a thing or two about what makes the nastier creatures of this world tick. Where to cut them. What to brew from them, after. You would be surprised what a body will give up, if asked properly.%SPEECH_OFF%%They_anatomist% taps the rat by way of illustration. You wish %they_anatomist% had not.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Text5
    {
        en = "Fark it, come on then."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Text6
    {
        en = "We're not keen on dragging a scholar into battle."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Text7
    {
        en = "[img]gfx/ui/events/event_184.png[/img]{The anatomist sweeps book, quills and rat into a satchel in one practiced motion and is on %their_anatomist% feet before you have finished the sentence.%SPEECH_ON%Splendid! You will not regret it, captain. Or if you do, I promise to learn a great deal from it.%SPEECH_OFF%%They_anatomist% is already looking your men over, one by one, with the air of someone browsing a market stall.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Text8
    {
        en = "I'm sure we will..."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Text9
    {
        en = "[img]gfx/ui/events/event_184.png[/img]{The anatomist sighs and takes up %their_anatomist% quill again.%SPEECH_ON%A pity. Should you change your mind, captain, I am easy to find. One simply follows the complaints.%SPEECH_OFF%%They_anatomist% bends back over the rat. You rejoin the company at the far end of the room, where one of the men wants to know what all that was about. You tell him to drink his ale and be glad he does not know.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_anatomist_recruit_encounter.Text10
    {
        en = "What a proper farkin' weirdo..."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_deathknight.Name
    {
        en = "Headless {1}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_lindy.Name2
    {
        en = "{1}'s tail"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_lindy_tail.Name
    {
        en = "Avatar tail"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_lindy_tail.Log1
    {
        en = "{1}'s natural armor is hit for [b]{2}[/b] damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_lindy_tail.Log2
    {
        en = "{1}'s {2} is hit for [b]{3}[/b] damage and suffers {4}!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_lindy_tail.Log3
    {
        en = "{1}'s {2} is hit for [b]{3}[/b] damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_praetorian_boss.Name
    {
        en = "Kriegsgeist"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_praetorian_boss.Log
    {
        en = "{1} remains unharmed!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_praetorian_boss_fragment.Log
    {
        en = "A Horrific Scream echoes in {1}'s head"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "the Pious"
        ru = "Набожный"
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "the Scholar"
        ru = "Учёный"
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "the Preacher"
        ru = "Проповедник"
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "the Devoted"
        ru = "Преданный"
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "the Quiet"
        ru = "Тихий"
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "the Calm"
        ru = "Спокойствие"
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "of the Light"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "the Wise"
        ru = "Мудрый"
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "the Faithful"
        ru = "Верный"
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "the Paladin"
        ru = "Паладин"
    }
    // context: ::SSU.Strings.ssu_paladin_guest.Titles
    {
        en = "the Lightbringer"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sergeant_guest.Title
    {
        en = "the Sergeant"
        ru = "Сержант"
    }
    // context: ::SSU.Strings.ssu_necro_undead_player.Log1
    {
        en = "{1} has killed {2}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_undead_player.Log2
    {
        en = "{1} has died"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_undead_player.Log3
    {
        en = "{1} has struck down {2}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_undead_player.Log4
    {
        en = "{1} has fallen and can't get up"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_zombie_dog.Name
    {
        en = "Raised Hound"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bandit_camp_location.Text
    {
        en = "A reinforced encampment built on a ruin castle, where usually a large group of outlaws are assembled by a notorious bandit warlord."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bandit_ruins_location.Text
    {
        en = "A once proud fortress now lying in ruins, a once bullied peasant now compelled vicious desperado."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_location.Text
    {
        en = "An immensely tall ash tree. You can see things climbing between the giant branches as you gaze from afar."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_location.Name
    {
        en = "Yggdrasil"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_location.Text
    {
        en = "A broken down stronghold, one which wraps you in a bone-deep chill when you gaze upon it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_location.Name
    {
        en = "Kriegsgeist: Castle of Ghastly Screams"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_fortress_location.Text
    {
        en = "A mighty fortress made from massive iron wood logs and covered in tribal paintings of war. The bloodthirsty shouts of orcs echoing behind the walls can be heard from afar."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_fortress_location.Name
    {
        en = "Fortress of the Warlord"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_ss_camp_location.Text
    {
        en = "A magnificent tower blending into the surroundings without lacking coordination."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_ss_camp_location.Name
    {
        en = "{1}’s Tower"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text1
    {
        en = "[img]gfx/ui/events/event_173.png[/img]{The desert has been busy in your absence. Sand has swallowed another of the library's domes whole and is well on its way to finishing a second, and the door you left by now lies a good ten feet under. You have your servants dig. They do not tire and neither do you, so it is merely a matter of patience, a virtue you have had some centuries to practice.\n\nInside, nothing has changed. The same shelves, the same dust, the same silence you once mistook for peace. You spent an age down here convinced that every answer worth having was already written upon these walls. It took leaving to learn how little of the world had ever found its way into them.\n\nStill, it would be a waste to have come all this way and leave with nothing. The old place has a few things left to give.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text2
    {
        en = "The scrolls. One can never have too many."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text3
    {
        en = "Scrolls"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text4
    {
        en = "The armory. My servants could use better steel."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text5
    {
        en = "Gear"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text6
    {
        en = "The crypts. There is always need of another servant."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text7
    {
        en = "Recruit"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text8
    {
        en = "[img]gfx/ui/events/event_161.png[/img]{You walk the stacks as you have ten thousand times before, and your hand finds what it wants without the bother of looking. Most of what is shelved here you could recite from memory, and a good deal of it you now know to be wrong. But there are a few scrolls you never did get around to, set aside for a later that kept not arriving. You gather them up and blow off the dust, which accomplishes little, as you have had no breath to speak of in quite some time.\n\nA servant holds out its arms and you pile them high. The parchment crackles in protest. It has waited this long to be read and can wait a little longer, at least until you are somewhere the sand does not get into everything.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text9
    {
        en = "{These will go nicely with the rest.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text10
    {
        en = "[img]gfx/ui/events/event_161.png[/img]{The library kept guards once, back when there were still thieves bold enough to try the desert. Their armory lies at the bottom of the east stair, behind a door you sealed yourself, and it has fared better than its owners did. Racks of blades stand in the dark where they were left. Most have rusted to the color of dried blood, but here and there the old smiths did their work too well for time to undo.\n\nYou pick out a short sword that still holds its edge, a coat of armor, and a helm to go with it. You have no use for such things yourself. Yet the world above has proven fond of settling its arguments with sharpened iron, and those who carry your books ought to be able to settle them in your favor.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text11
    {
        en = "{See that these are put to use.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text12
    {
        en = "[img]gfx/ui/events/event_161.png[/img]{Beneath the reading halls lie the crypts, where those who served the library in life were laid to rest so that they might go on serving it after. You were never one to waste good help. Most of the alcoves stand empty now, their occupants long since called up and marched out into the sun, but one sleeper remains in the dust at the very back, overlooked or simply late.\n\nYou speak the words. They come easily, like the name of an old friend. Bones stir, joints find one another, and %dude% rises on unsteady legs to stand before you, awaiting instruction as though it had only nodded off for a moment.\n\nYou hand it a stack of books. There is a great deal to carry.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_sunken_library_event.Text13
    {
        en = "{Welcome back. Now get to work.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Title
    {
        en = "Difficulty Customization"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text1
    {
        en = "[img]gfx/ui/events/event_64.png[/img]This event comes around every 50 days and lets you adjust the difficulty of your campaign on the fly.\n\nIt does not change the combat difficulty you selected at the start. Instead, it changes how strong the game considers your company to be, which makes enemy parties smaller or larger to match.\n\nOnly your most recent choice applies."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text2
    {
        en = "I'm ready to pick my difficulty."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text3
    {
        en = "[img]gfx/ui/events/event_64.png[/img]To be clear once more: this does not change the COMBAT difficulty you picked at the start of the game. It only adjusts how enemy parties scale against your company, and only your most recent choice applies.\n\nThe mod is balanced around the Normal rating of 85%, which is the recommended setting. If you find the game too easy or too hard, feel free to pick another."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text4
    {
        en = "Beginner (55%)"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text5
    {
        en = "Easy (70%)"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text6
    {
        en = "Normal (85%, default)"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text7
    {
        en = "Hard (100%)"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text8
    {
        en = "Extreme (115%)"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text9
    {
        en = "[img]gfx/ui/events/event_24.png[/img]Beginner difficulty set.\n\nWe forge our path through steel and sweat, earning honor with every battle."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text10
    {
        en = "Let's continue our journey."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Tooltip1
    {
        en = "{1} gains [color={2}]+{3}[/color] Max Fatigue"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Tooltip2
    {
        en = "{1} gains [color={2}]+{3}[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Tooltip3
    {
        en = "{1} gains [color={2}]+{3}[/color] Hitpoints"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Tooltip4
    {
        en = "{1} gains [color={2}]+{3}[/color] Resolve"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text11
    {
        en = "[img]gfx/ui/events/event_24.png[/img]Easy difficulty set.\n\nWhen the world turns against us, we stand firm, united by our resolve and our blades."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text12
    {
        en = "[img]gfx/ui/events/event_24.png[/img]Normal difficulty set.\n\nIn every contract, we find purpose. In every victory, we find glory."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text13
    {
        en = "[img]gfx/ui/events/event_24.png[/img]Hard difficulty set.\n\nOur strength is not just in our swords, but in the bonds we share as comrades."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_check_difficulty_event.Text14
    {
        en = "[img]gfx/ui/events/event_24.png[/img]Extreme difficulty set.\n\nWe live by the sword, but our legacy is written in the legends we leave behind."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_companion_event.Title
    {
        en = "Like minds and simple hearts"
        ru = "Родственные души и простые сердца"
    }
    // context: ::SSU.Strings.ssu_companion_event.Text1
    {
        en = "[img]gfx/ui/events/event_127.png[/img]{A figure comes into sight, sitting on a low rock and carefully sharpening their weapon and patching any holes in their armour. Strangely enough, they speak first.%SPEECH_ON%I'm %recruit%, and there's talk across the land of you runnin' around looking to prove 'urself%SPEECH_OFF%Your hand steadily crawls towards your weapon but the stranger takes note of this.%SPEECH_ON%No — not like that. In fact, im interesting in joining. The arenas in the south only have so many things to kill and the north can be...somewhat empty at times.%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_companion_event.Text2
    {
        en = "You might as well join us."
        ru = "Почему бы вам не присоединиться к нам."
    }
    // context: ::SSU.Strings.ssu_companion_event.Text3
    {
        en = "No, thanks, we're good."
        ru = "Нет, спасибо, мы сами справимся."
    }
    // context: ::SSU.Strings.ssu_companion_event.Name
    {
        en = "{1}'s Bag"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_event.Title
    {
        en = "The Awakening"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_event.Text1
    {
        en = "[img]gfx/ui/events/event_128.png[/img]{The Heartwood has stood since before men had a word for forest. It has no need of them or of their words. It asks only to be left alone, and for a very long time, it was.\n\nThen came the axes. A clearing here, a charcoal pit there, a road cut straight as a wound through groves that had never known a straight line. Men took the trees for their roofs and their ships and their fires, and when the trees ran short they simply walked a little further in. The forest bore it as it bears all things, slowly, and the dryads who tend it kept to the shade and waited for the taking to stop.\n\nIt did not stop. It never does, with men.\n\nSo now the oldest roots are stirring. Things that have slept beneath the moss since the first winter are opening their eyes, and you, who were grown for precisely this, have been sent out past the last of the old trees with a simple task. The forest will have back what was taken from it. Every field, every village, every stump.\n\nYou step out into the sunlight. It is very bright out here, and there is a great deal of work to do.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_event.Text2
    {
        en = "Let the forest grow."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text1
    {
        en = "[img]gfx/ui/events/legend_heartwood.png[/img]{The deeper the company marches into these woods, the less the woods seem to care for it. Paths close up behind you. Roots catch at every ankle. %randombrother% swears he has passed the same split oak three times now, and you would call him a fool if you had not counted four.\n\nThen the trees part, and there it is. The locals call it the World Tree, when they dare to call it anything. Its trunk is wider than a keep and its crown is lost somewhere above the canopy, and all about its roots the moss glows a faint and sickly green. Every village the forest has swallowed these past years lay in the shadow of this thing. Every woodcutter found hanging in the branches was found within a day's walk of it.\n\nThe men have brought oil and torches enough to burn down a city. Standing here, it does not look like nearly enough. One of the sellswords comes to your side and keeps his voice low, as a man might in a temple.%SPEECH_ON%Captain? You sure about this? I can't shake the feeling it knows we're here.%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text2
    {
        en = "Burn it all down!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text3
    {
        en = "Enter"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text4
    {
        en = "We'll come back when we're stronger."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text5
    {
        en = "[img]gfx/ui/events/legend_heartwood_ritual.png[/img]{You give the order and the first torch is put to the roots. The bark blackens, then smokes, but does not catch.\n\nWhat happens instead is that the forest goes silent. No birds, no wind, not so much as a creak, as if every living thing for a league around had drawn in a breath and was now holding it. Then the trees begin to move. Not their branches. The trees. Shapes peel themselves away from the trunks all about you, tall and thin and knotted, with moss for hair and hollows for eyes, and behind them come beasts that were never whelped by any mother, wolves of bramble and great lumbering things of root and bark.\n\nThe %companyname% draws together, back to back, without needing to be told. Somewhere overhead the great tree groans, long and low, and the dryads answer it as one.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text6
    {
        en = "Stand fast! Cut down anything that moves!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text7
    {
        en = "[img]gfx/ui/events/legend_heartwood_dead.png[/img]{The World Tree comes down slowly, the way a kingdom does. It takes the better part of the afternoon to fall, and when it finally does, the ground jumps beneath your boots and half the canopy goes with it. Sunlight pours into a place that has not seen any in a thousand years. The moss stops glowing. Whatever lived in this wood and hated you, it is not here anymore.\n\nThe men pick their way through the wreckage, putting an end to anything still twitching. That is how they find the last of them. A single dryad kneels amid the splinters with its hands pressed flat against the stump, as if feeling for a pulse. It does not run when the sellswords close in around it, nor does it raise a hand to them. It only looks up at you, and speaks in a voice like a door on old hinges.%SPEECH_ON%It sang. All my life, it sang. Now I cannot hear anything at all.%SPEECH_OFF%%randombrother% hefts his axe and looks to you for the nod. The creature pays him no mind.%SPEECH_ON%Is it always so quiet, where you are from? How do you stand it?%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text8
    {
        en = "There's noise enough where we're going. Come along."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text10
    {
        en = "Put it out of its misery."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text11
    {
        en = "Deny"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text12
    {
        en = "Perhaps one day..."
        ru = "Может быть, однажды..."
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Defeat
    {
        en = "[img]gfx/ui/events/legend_heartwood.png[/img]{The %companyname% breaks and runs, and the forest lets it. That is the part that will keep you awake. Nothing gives chase. The roots draw back from the path, the brambles part, and the way out lies as straight and clear as a road, as though the wood could not be rid of you quickly enough.\n\nWhen the trees finally thin, you look back. The World Tree stands where it has always stood, without so much as a scorch mark upon it, and it has all the time in the world.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text13
    {
        en = "[img]gfx/ui/events/legend_heartwood_dead.png[/img]{You wave %randombrother% off. He lowers the axe, though not all the way.\n\nYou tell the creature the truth, since you can think of no reason to bother with anything else. The %companyname% is loud. It marches, it brawls, it snores, and sooner or later it kills whatever is put in front of it, for coin. There is nothing sacred about any of it. But a body is never alone there, and never has to wonder what the next day is for.\n\nThe dryad considers this for a long while. Then it rises, joints cracking like green wood, and takes its place at the rear of the column without another word. The men give it a wide berth. One of them asks, quietly, whether it eats, and if so what, and nobody has an answer for him.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text14
    {
        en = "Welcome to the company."
        ru = "Добро пожаловать в компанию."
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Title3
    {
        en = "the Lost"
        ru = "Потерянный"
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.RawDescription
    {
        en = "%name% tended the roots of the World Tree for longer than your company has had a name, and was the only one of its kind left kneeling in the splinters after you felled it. With nothing left to guard and no song left to listen to, the dryad fell in behind the very sellswords who had made it so. Whether it means to learn the ways of men or is merely waiting for the forest to grow back, it has not said."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text15
    {
        en = "[img]gfx/ui/events/legend_heartwood_dead.png[/img]{You give %randombrother% the nod. It is quick, and the creature does not so much as flinch, which somehow makes it worse. He wipes the sap from his axe with a handful of leaves and tosses them aside.%SPEECH_ON%Bled green, 'spose that makes sense.%SPEECH_OFF%You tell the men to pile up what is left of the great tree and put the oil to it. This time it burns. You do not mean to leave so much as a seed behind, lest in a hundred years some other captain be made to come out here and do this all over again.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_tree_enter_event.Text16
    {
        en = "It's time to leave."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiators_end_event.Text1
    {
        en = "[img]gfx/ui/events/event_155.png[/img]{Captain. A word, and then I am gone.\n\nDo you know what a gladiator is without another gladiator? A man in a silly helmet. There is nobody left to tell me that I, %gladiator%, am the lesser fighter. Nobody to lie about how many he killed while I was busy killing more. Nobody to drink my wine and swear on the Gilder that a sellsword did it. I fought for the crowd my whole life, and it turns out the only crowd I ever cared for was the men bleeding into the sand next to me.\n\nYour sellswords are fine killers, but they fight solely for crowns. I never learned how to do that, and I am too pretty to start now. So I am going back south. The arena will have me, and when it finally takes me, at least it will be loud.\n\nKeep my share. Without its gladiators the %companyname% has no name worth shouting anyway, and by morning the rest of them will have worked that out too.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiators_end_event.Text2
    {
        en = "It was glorious while it lasted."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiators_end_event.Title
    {
        en = "The Last Gladiator"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_castle_enter_event.Text1
    {
        en = "[img]gfx/ui/events/event_99.png[/img]{Every tavern from here to the coast has a story about Kriegsgeist Castle, and they all end the same way. A band of treasure hunters goes in with ropes and lanterns. Sometimes one of them comes back out, and spends what is left of his days talking to the wall.\n\nYou had always put such tales down to drink. Standing before the place now, you are less certain. The village at the foot of the keep lies empty, yet every door hangs open, and a pale green light burns in the windows of the great hall where no fire should be. The air tastes of cold iron. None of the men have said a word in an hour, and these are not men who know how to keep quiet.\n\n%randombrother% clears his throat.%SPEECH_ON%Captain. Remind me why it is we're going in there? I don't recall anybody offering us pay.%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_castle_enter_event.Text2
    {
        en = "Because nobody who went in ever carried a treasure out. Form up."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_castle_enter_event.Text3
    {
        en = "A fair point. Let it rest for now."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_castle_enter_event.Text4
    {
        en = "[img]gfx/ui/events/event_57.png[/img]{The gate stands open. Of course it does. You send %randombrother% through first, and he goes, though not before telling you precisely what he thinks of you and of the mother who bore you.\n\nThe courtyard beyond was a garden once. Now it is a graveyard, and an untidy one, as though the dead had been buried in a hurry by people with somewhere else to be. The company threads its way between the stones toward the hall. The green light grows brighter. So does the whispering, which you had hoped was only the wind.\n\nIt is waiting for you at the top of the steps. A knight, or the shape of one, tall as two men and thin as smoke, its armor hanging upon nothing at all. In its hands rests a halberd that shines like moonlight on water, the only thing in this whole dead place that looks real. The helm turns toward you. The voice that comes out of it sounds as though it has traveled a long way to get here.%SPEECH_ON%More thieves. You come for this, as the others came. Then come. I have held this hall against better than you, and I hold it still.%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_castle_enter_event.Text5
    {
        en = "Steady, men! Form up!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_castle_enter_event.Text6
    {
        en = "[img]gfx/ui/events/event_99.png[/img]{The specter comes apart like fog in a strong wind. Its armor drops to the flagstones and rings there for a while like a struck bell. When the sound dies, the green light in the windows dies with it, and for the first time since you set foot in the valley you can hear nothing.\n\nThe halberd lies where it fell. %randombrother% nudges it with his boot, then picks it up when nothing terrible happens. It is cold to the touch and lighter than it has any right to be, and the edge hums faintly, the way a blade does just after the whetstone.\n\nYou search the rest of the keep and find little else. No vaults, no chests of gold, only a great many graves and the one thing that was guarding them. Whether that was worth the blood is a question for a man with more scruples than you. You tell the company to make ready to leave. Nobody needs to be told twice.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_castle_enter_event.Text7
    {
        en = "Let's be gone from here."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_castle_enter_event.Tooltip
    {
        en = "You gain [color=#456ca0]Specter's Requiem[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_kriegsgeist_castle_enter_event.Text8
    {
        en = "[img]gfx/ui/events/event_99.png[/img]{You do not remember giving the order to run. One moment the company was fighting and the next it was not, and you were halfway down the valley road with your lungs on fire and fewer men behind you than you had led in.\n\nNothing follows. When you dare to look back, the green light is burning in the windows of the great hall just as before, and a tall, thin shape stands watch upon the steps. Come morning, every tavern from here to the coast will have a new story to tell about Kriegsgeist Castle, and it will end the way they all do.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_intro_event.Text1
    {
        en = "[img]gfx/ui/events/event_173.png[/img]{You have read every book in the library. This took some time. You then read them all again, on the chance you had missed something, and after that you began correcting them in the margins.\n\nIt was somewhere in the middle of the third reading that you noticed you had died. You cannot say precisely when. There was a great deal to get through, and the matter did not seem pressing. The servants had gone the same way long before and had not let it interfere with their duties, so you saw no reason why it should interfere with yours. The sand rose over the windows. The world above forgot the library, and the library was content to forget the world.\n\nBut every shelf has an end, and at last you have come to it. There is not a line left down here that you do not know by heart, and what you know is centuries stale. Kingdoms have risen that are in none of your histories. Men are surely writing things at this very moment, wonderful and foolish things, and you have not read a word of them.\n\nThis will not do.\n\nYou call your two most reliable servants to carry what cannot be left behind, and together you climb the long stair toward the light. The living are unlikely to lend their books willingly to something that looks as you do. That is quite alright. You have never much cared for returning them.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_intro_event.Text2
    {
        en = "Time to acquire some new reading material."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_intro_event.Title
    {
        en = "A Wealth of Knowledge Awaits"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_recruit_undead_event.Title
    {
        en = "Along the road..."
        ru = "По дороге..."
    }
    // context: ::SSU.Strings.ssu_necro_recruit_undead_event.Text1
    {
        en = "[img]gfx/ui/events/event_29.png[/img]Something is following the column. It has been at it since morning, {stumbling along in the ditch | weaving through the trees | plodding across the fields} a stone's throw behind your rearmost servant, stopping when you stop and starting again when you start. When you finally turn around to look at it properly, it stands there swaying, as though it had been caught at something and could not recall what.\n\nIt is one of the dead, and not one of yours. By the look of it, the thing clawed its way out of {a shallow grave | a battlefield pit | a roadside ditch | some forgotten family plot} with no master to answer to and no notion of what to do next, and it has been wandering ever since, like a sheep that has gotten through the fence. Then it caught wind of you and yours, and did what lost sheep do.\n\nYou look it over. A little worse for wear, but all of the important pieces are still attached, and it would be wasteful to leave it for some village mob with pitchforks."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_recruit_undead_event.Text2
    {
        en = "I shall call you... %joiner%!"
        ru = "Я назову тебя... %joiner%!"
    }
    // context: ::SSU.Strings.ssu_necro_recruit_undead_event.Text3
    {
        en = "Leave it to wander."
        ru = "Пусть себе бродит."
    }
    // context: ::SSU.Strings.ssu_orc_fortress_destroyed_event.Text1
    {
        en = "[img]gfx/ui/events/event_32.png[/img]{The warlord is right where he should be, dead on the ground. It looks surprisingly at peace given the amount of terror and chaos it put on this earth. You and %randombrother% look at the orc warlord's corpse. Flies are already busying themselves on its tongue, farking one another and spreading their plague. One mercenary looks at another and laughs.%SPEECH_ON%Is that the end you see for yourself, a bunch of insects doing the business on your goddam face?%SPEECH_OFF%They shrug and answer.%SPEECH_ON%It's a long ways away from dying while wrapped in a blanket and surrounded by family, that's for sure.%SPEECH_OFF%Then %randombrother% slaps the sellsword on the shoulder.%SPEECH_ON%C'mon, enough of that talk. Let's get back to the nearest town and have a nice drink.%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_fortress_destroyed_event.Text2
    {
        en = "Still, we prevailed."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sellswords_intro_event.Text1
    {
        en = "[img]gfx/ui/events/event_80.png[/img]{For ten years you bled for other men's banners. You held their lines, stormed their walls and buried their dead, and at the end of every campaign some captain rode off with the purse while you counted what was left of your fingers.\n\nNo more. You have scraped together crowns enough to buy a wagon, a banner and a ledger, and that is all a mercenary company has ever been. The %companyname%, you have decided to call it. It has three men to its name so far: %bro1%, %bro2% and %bro3%, who have stood beside you through worse than this and are either loyal enough or foolish enough to follow you into business.\n\nThree is not a company. You will need more hands, and they are to be had in every village for the price of a meal, farm boys and drunkards and men with something to run from. Most will be dead within the season. Some will not, and those you will build upon.\n\nThere will be no shortage of work. Brigands hold the roads, the lords are forever at each other's throats, greenskins stir at the edges of your maps, and in the taverns they whisper of graves found empty. It is a frightened world, and frightened men pay well.\n\n%bro1% has finished loading the wagon. The others stand waiting in the morning cold, and they are looking at you.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sellswords_intro_event.Text2
    {
        en = "Onwards!"
        ru = "Вперёд!"
    }
    // context: ::SSU.Strings.ssu_sellswords_intro_event.Title
    {
        en = "The {1}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_volunteer_event.Text1
    {
        en = "[img]gfx/ui/events/event_53.png[/img]{The surviving man scrambles away from you. He's muttering something. You can't hear it, but the language is clear nonetheless: he knows who you are, and what you are. | The battle over, you find one survivor in the field. He's a little scraped up but could be of use. | %SPEECH_ON%Slaving shit, do your worst.%SPEECH_OFF%Despite being the last man standing, the northerner's still got some fight in him. He may do well in the %companyname%. | You find the last man standing, hurt but alive. He's a northerner and would look good in chains. Perhaps fetch a solid price in the south, or serve as fodder on the frontlines? | The northern troop has been cut down to its last, a pale man who seems to not dwell long in defeat.%SPEECH_ON%Southern shits, your 'Gilder' can suck my balls. C'mon, give me a weapon, I'll show you how a northerner dies!%SPEECH_OFF%You can't help but like his gusto. Instead of serving worms in the grave, perhaps he could serve the company as one of the indebted?}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_volunteer_event.Text2
    {
        en = "Take him as an indebted to the Gilder so that he may earn his salvation."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_volunteer_event.Text3
    {
        en = "We have no use for him."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_volunteer_event.RawDescription
    {
        en = "Formerly a soldier loyal to noble lords, his company was slaughtered by your men and %name% was taken as an indebted. It didn't take much to break his spirit and force him to fight for you."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_militia_armband_item.Name
    {
        en = "Militia Armband"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_militia_armband_item.Description
    {
        en = "A crimson armband signaling membership for militias incapable of requisitioning proper uniforms."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_heart_ammo.Name
    {
        en = "Heart of the Forest"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_heart_ammo.Description
    {
        en = "The life and soul of the forest, used for casting Dryad magic. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_heart_ammo.Tooltip1
    {
        en = "Contains enough power for [color=%positive%]{1}[/color] uses"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_heart_ammo.Tooltip2
    {
        en = "[color=%negative%]Is dull and useless[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Name
    {
        en = "Quiver of Serrated Arrows"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Description
    {
        en = "A quiver of arrows, with arrowheads made of sharp serrated metal. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Tooltip1
    {
        en = "Contains [color=%positive%]{1}[/color] arrows"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Tooltip2
    {
        en = "[color=%negative%]Is empty and useless[/color]"
        ru = "[color=%negative%]Пуст и бесполезен[/color]"
    }
    // context: ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Tooltip3
    {
        en = "Hits inflict a stacking bleed that deals [color=%positive%]5[/color] damage per turn for [color=%positive%]2[/color] turns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_bleeding_arrows.Tooltip4
    {
        en = "Each arrow refilled costs [color=%negative%]2[/color] times as much ammunition"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_bleeding_bolts.Name
    {
        en = "Quiver of Serrated Bolts"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_bleeding_bolts.Description
    {
        en = "A quiver of bolts with arrowheads made of sharp serrated metal. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_bleeding_bolts.Tooltip1
    {
        en = "Contains [color=%positive%]{1}[/color] bolts"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_bleeding_bolts.Tooltip4
    {
        en = "Each bolt refilled costs [color=%negative%]2[/color] times as much ammunition"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_fire_arrows.Name
    {
        en = "Quiver of Fire Arrows"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_fire_arrows.Description
    {
        en = "A quiver of arrows with a oiled tip and a sparker on the rim. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_fire_arrows.Tooltip3
    {
        en = "Deals fire damage instead of piercing damage, can cause burn injuries, and a hit ignites the ground beneath the target for [color=%positive%]2[/color] turns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_fire_arrows.Tooltip4
    {
        en = "Each arrow refilled costs [color=%negative%]3[/color] times as much ammunition"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_fire_bolts.Name
    {
        en = "Quiver of Fire Bolts"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_fire_bolts.Description
    {
        en = "A quiver of bolts with a oiled tip and a sparker on the rim. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_fire_bolts.Tooltip4
    {
        en = "Each bolt refilled costs [color=%negative%]3[/color] times as much ammunition"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_freezing_arrows.Name
    {
        en = "Quiver of Freezing Arrows"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_freezing_arrows.Description
    {
        en = "A quiver of arrows, the heads of which are tipped by the Ebonice of the North. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_freezing_arrows.Tooltip3
    {
        en = "Hits chill the target for up to [color=%positive%]2[/color] turns, reducing their Action Points by [color=%positive%]3[/color] and Initiative by [color=%positive%]30[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_freezing_bolts.Name
    {
        en = "Quiver of Freezing bolts"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_freezing_bolts.Description
    {
        en = "A quiver of bolts, the heads of which are tipped by the Ebonice of the North. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_phantom_arrows.Name
    {
        en = "Quiver of Phantom Arrows"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_phantom_arrows.Description
    {
        en = "A quiver of quietly humming ghostly arrows. You can't see these translucent arrows clearly, with them constantly flickering in and out of your vision as you gaze upon them. What you can clearly see however is the power that they contain. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_phantom_arrows.Tooltip3
    {
        en = "Every hit is followed by a phantom strike for [color=%positive%]20%[/color] of the attack's damage, increased by [color=%positive%]10%[/color] for each consecutive hit up to [color=%positive%]100%[/color]. A miss starts over"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_phantom_bolts.Name
    {
        en = "Quiver of Phantom Bolts"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_phantom_bolts.Description
    {
        en = "A quiver of quietly humming ghostly bolts. You can't see these translucent bolts clearly, with them constantly flickering in and out of your vision as you gaze upon them. What you can clearly see however is the power that they contain. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_poisoned_arrows.Name
    {
        en = "Quiver of Poisoned Arrows"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_poisoned_arrows.Description
    {
        en = "A quiver of arrows, taken from the corpse of a dead Goblin. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_poisoned_arrows.Tooltip3
    {
        en = "Hits poison the target with Goblin poison for [color=%positive%]3[/color] turns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_poisoned_bolts.Name
    {
        en = "Quiver of Poisoned Bolts"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_quiver_of_poisoned_bolts.Description
    {
        en = "A quiver of bolts, taken from the corpse of a dead Goblin. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_berserker_light_armor.Name
    {
        en = "Trophy Bones"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_berserker_medium_armor.Name
    {
        en = "Bone Armor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_grunt_heavy_armor.Name
    {
        en = "Metal Plated Hide Armor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_grunt_light_armor.Name
    {
        en = "Hide Armor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_packleader_heavy_armor.Name
    {
        en = "Looted Plate Armor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_packleader_light_armor.Name
    {
        en = "Looted Scale Armor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_packleader_medium_armor.Name
    {
        en = "Looted Reinforced Mail"
        ru = "Награбленная усиленная кольчуга"
    }
    // context: ::SSU.Strings.ssu_guerdan_armor.Name
    {
        en = "Heavy Armor"
        ru = "Тяжёлая броня"
    }
    // context: ::SSU.Strings.ssu_dryad_pauldrons_archer.Name
    {
        en = "Greenwood Archer's Pauldrons"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_pauldrons_archer.Description
    {
        en = "Tough yet flexible wooden pauldrons. Whatever magic was used to craft them seems to have lingered, slowly regrowing them when damaged."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_pauldrons_archer.Tooltip
    {
        en = "Repairs [color=%positive%]5[/color] armour each turn"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_pauldrons_archer.Log
    {
        en = "{1} repaired for {2} points"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_pauldrons_grunt.Name
    {
        en = "Greenwood Pauldrons"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_pauldrons_shaman.Name
    {
        en = "Greenwood Shaman Pauldrons"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_pauldrons_tamer.Name
    {
        en = "Greenwood Tamer's Pauldrons"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_pauldrons_warrior.Name
    {
        en = "Greenwood Warrior's Pauldrons"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_armor_hauberk_sleevless_named.Name
    {
        en = "Sleeveless Hauberk"
        ru = "Хауберк без рукавов"
    }
    // context: ::SSU.Strings.ssu_armor_hauberk_sleevless_named.Description
    {
        en = "Truly fit for a knight, this sleevless mail hauberk is made from the highest quality materials and boasts precious decorations and ornaments."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_chain_archer.Name
    {
        en = "Greenwood Archer's Gorget"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_chain_archer.Description
    {
        en = "A thick wooden gorget. Whatever magic was used to craft it seems to have lingered, slowly regrowing the armour when damaged."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_chain_grunt.Name
    {
        en = "Greenwood Gorget"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_chain_shaman.Name
    {
        en = "Greenwood Shaman's Gorget"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_chain_tamer.Name
    {
        en = "Greenwood Tamer's Gorget"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_chain_warrior.Name
    {
        en = "Greenwood Warrior's Gorget"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_cloak_archer.Name
    {
        en = "Greenwood Archer's Cloak"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_cloak_archer.Description
    {
        en = "A magnificent growth of plants which feels as tough as it is intimiating to your enemies. Whatever magic was used to craft it seems to have lingered, slowly regrowing the armour when damaged."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_cloak_grunt.Name
    {
        en = "Greenwood Cloak"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_cloak_shaman.Name
    {
        en = "Greenwood Shaman Cloak"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_cloak_tamer.Name
    {
        en = "Greenwood Tamer's Cloak"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_cloak_warrior.Name
    {
        en = "Greenwood Warrior Cloak"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_soldier_body.Name
    {
        en = "Ancient Southern Plate"
        ru = "Древний южный панцирь"
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_soldier_body.Description
    {
        en = "An ancient piece of armor, designed to protect the torso from attacks. While the protection offered isn't perfect, the armor is just as much of an art piece as it is a defensive tool."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_body.Name
    {
        en = "Lorekeeper's Shawl"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_body.Description
    {
        en = "An ancient, but well-crafted, shawl with intricate decorations. This ceremonial cloak was required to be worn at all times by the acting head librarian."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_body.Tooltip1
    {
        en = "Makes enemies more likely to attack you"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_body.Tooltip2
    {
        en = "Grants immunity to being stunned"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_cloth.Name
    {
        en = "Dryad Gown"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_cloth.Description
    {
        en = "A long and soft gown, magically woven from long leaves. Whatever magic was used to craft it seems to have lingered, slowly regrowing it when damaged."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adorned_heavy_plate.Name
    {
        en = "Adorned Heavy Plate"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adorned_heavy_plate.Description
    {
        en = "A heavy chainmail hauberk worn under a thick riveted jacket and reinforced with vambraces. Adorned with trophies and lovingly maintained despite its extensive use, this is the armor of a true questing knight."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adorned_mail_shirt.Name
    {
        en = "Adorned Harness"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adorned_mail_shirt.Description
    {
        en = "A heavy mail shirt covered by a quilted surcoat. An impressive and well-maintained piece, adorned with trophies and holy symbols."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adorned_warriors_plate.Name
    {
        en = "Adorned Warrior's Plate"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adorned_warriors_plate.Description
    {
        en = "A long mail shirt covered by a riveted leather gambeson. Heavily worn from extensive use, but adorned with relics and well-maintained."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_plate_archer.Name
    {
        en = "Greenwood Archer's Breastplate"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_plate_archer.Description
    {
        en = "A rigid breastplate made from incredibly tough wood. Whatever magic was used to craft it seems to have lingered, slowly regrowing the armour when damaged."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_plate_grunt.Name
    {
        en = "Greenwood Breastplate"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_plate_shaman.Name
    {
        en = "Greenwood Shaman's Breastplate"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_plate_tamer.Name
    {
        en = "Greenwood Tamer's Breastplate"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_plate_warrior.Name
    {
        en = "Greenwood Warrior's Breastplate"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_leather_lamellar_harness_heavy_rotten.Name
    {
        en = "Decayed Lamellar Harness"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_leather_lamellar_harness_heavy_rotten.Description
    {
        en = "This lamellar harness made of thick overlapping metal plates is worn and parts have come lose or are missing. It still offers very good protection if you don't mind the smell."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_leather_lamellar_heavy_rotten.Name
    {
        en = "Decayed Heavy Lamellar Armor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_leather_lamellar_heavy_rotten.Description
    {
        en = "A heavy lamellar armor that covers most parts of the body with thick that is worn and decayed."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_heraldic_mail.Description
    {
        en = "Truly fit for a knight, this plate coat is made from the highest quality materials and boasts precious decorations and ornaments."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_noble_mail_armor.Description
    {
        en = "This piece of light mail armor was once the personal item of a well known fencing master. It is as light as a tunic, but protects all vital body parts."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_plated_mail_hauberk.Description
    {
        en = "A thick mail hauberk combined with sturdy metal plates. This armor will protect its wearer even in the fiercest of battles."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_sellswords_armor.Description
    {
        en = "This piece of layered armor belonged to a famed mercenary once. Its high resilience and flexibility make it a remarkable piece of craftsmanship. And it even comes with extra pockets!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_horn_tabard.Name
    {
        en = "Horn Plate"
        ru = "Роговая пластина"
    }
    // context: ::SSU.Strings.ssu_horn_tabard.Description
    {
        en = "These segments of horn plate are made from one of the hardest yet flexible materials nature has to offer. Worn over common armor, they can help to deflect incoming blows."
        ru = "Эти сегменты роговой пластины изготовлены из одного из самых твёрдых и в то же время гибких материалов, какие только создала природа. Надетые поверх обычной брони, они помогают отражать входящие удары."
    }
    // context: ::SSU.Strings.ssu_horn_tabard.Tooltip
    {
        en = "Reduces any melee damage to the body by [color=%negative%]-10%[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_priest_body.Name
    {
        en = "Ancient Priest Garb"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_priest_body.Description
    {
        en = "An ancient dressing for the priests of a civilisation long past. The priests that would wear this were often the centrepiece of horrific ritualistic sacrifice, offering their body and soul on an grim altar to appease their ancient Gods."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adorned_full_helm.Name
    {
        en = "Dumet Full Helm"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adorned_full_helm.Description
    {
        en = "A closed metal helm made by heterogeneous alloy to extend its tractility with breathing holes, this is the helmet of a true questing knight."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_death_knight_great_helm.Name
    {
        en = "Death Knight's Great Helm"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_death_knight_great_helm.Description
    {
        en = "Death Knight's Great Helm."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_helm_archer.Name
    {
        en = "Dryad Archer's Helm"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_helm_archer.Description
    {
        en = "A sturdy wooden helm, pilfered from the corpse of a Dryad. For some reason it seems to slowly stitch itself back together when damaged."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_helm_archer.Tooltip
    {
        en = "Repairs [color=%positive%]10[/color] armour each turn"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_helm_shaman.Name
    {
        en = "Dryad Shaman Helm"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_helm_tamer.Name
    {
        en = "Dryad Tamer's Helm"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_helm_warrior.Name
    {
        en = "Dryad Warrior's Helm"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_knightly_fullhelm.Name
    {
        en = "Greenskin Killer Fullhelm"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_knightly_fullhelm.Description
    {
        en = "An embellished helm of a knight with a beautiful design that melds both aesthetics and practicality. The visage is something that strikes fear into the heart of Goblins for they are aware of what a hunter looks like."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_knightly_fullhelm.Tooltip
    {
        en = "User deals [color=%positive%]20%[/color] more damage to Goblins"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_conic_helmet.Description
    {
        en = "This conic helmet has often an attached faceguard attached and finely fitted scales to protect the neck."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_nordic_helmet.Description
    {
        en = "This nordic helmet with faceguard is extraordinarly crafted, and as protective as it is impressive looking."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_red_and_gold_band_helmet.Description
    {
        en = "This southern style helmet is not only richly decorated, but also well balanced and made from extremely high quality metals."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_steppe_helmet_with_mail.Description
    {
        en = "A masterfully crafted helmet in the fashion of the steppe folks. Decorated with gold applications and equipped with additional cheek guards."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_horns.Name
    {
        en = "Dryad Horns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_horns.Description
    {
        en = "Long protruding horns grown from the head of a Dryad."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_helmet_ancient_beard_mask.Name
    {
        en = "Ancient Bearded Mask"
        ru = "Древняя бородатая маска"
    }
    // context: ::SSU.Strings.ssu_helmet_ancient_beard_mask.Description
    {
        en = "Bearded Mask of an ancient honor guard."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_helmet_ancient_mask.Name
    {
        en = "Ancient Mask"
        ru = "Древняя маска"
    }
    // context: ::SSU.Strings.ssu_helmet_ancient_mask.Description
    {
        en = "A masked helm of an ancient honor guard."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_helmet_barbarian_berserker.Name
    {
        en = "Northern Berserker Band"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_helmet_barbarian_berserker.Description
    {
        en = "A sturdy yet decorative eye-covering worn by berserkers of the northern tribes."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arquebusiers_cap.Name
    {
        en = "Arquebusier's Cap"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arquebusiers_cap.Description
    {
        en = "The wide brimmed hat of an arquebusier, worn low to shade the eyes while taking aim. Its feathers and rose bristle with confidence, but also make it an easy target for others."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arquebusiers_cap.ArmorDescription
    {
        en = "Includes the wide brimmed hat of an arquebusier."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arquebusiers_cap.Tooltip
    {
        en = "Makes enemies much more likely to attack you"
        ru = "Враги гораздо чаще будут атаковать вас"
    }
    // context: ::SSU.Strings.ssu_captains_tricorn.Name
    {
        en = "Captain's Tricorn"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_captains_tricorn.Description
    {
        en = "A three cornered hat of stiff felt, its brim pinned up on all sides. Favoured by captains who want to be found in a crowd."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_captains_tricorn.ArmorDescription
    {
        en = "Includes a three cornered captain's hat."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_death_knight_vanity.Name
    {
        en = "Decayed Goddess Helmet Ornament"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_death_knight_vanity.Description
    {
        en = "Decayed ornament top of the goddess."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_mask.Name
    {
        en = "Dryad's Mask"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_mask.Description
    {
        en = "A sturdy wooden mask, pilfered from the corpse of a living tree. For some reason it seems to slowly stitch itself back together when damaged."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_hyena_helm.Name
    {
        en = "Hyena Helm"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_hyena_helm.Description
    {
        en = "An impressive hyena head covering."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_hyena_helm.Tooltip
    {
        en = "[color=%positive%]+10[/color] Initiative"
        ru = "[color=%positive%]+10[/color] к инициативе"
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_head.Name
    {
        en = "Lorekeeper's Headpiece"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_head.Description
    {
        en = "An ancient, but well-crafted, headpiece with intricate decorations. This ceremonial headdress was required to be worn at all times by the acting head librarian."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_head.Tooltip1
    {
        en = "Allows the wearer to see at night and negates any penalties due to nighttime."
        ru = "Позволяет носителю видеть ночью и сводит на нет любые штрафы за ночное время."
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_head.Tooltip3
    {
        en = "Doubles your Resolve if defending against fear and mind control abilities"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_southern_wrap_vanity.Name
    {
        en = "Southern Wrap"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_southern_wrap_vanity.Description
    {
        en = "A well craft southern wrap."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_item.Use
    {
        en = "Right-click or drag onto the currently selected character in order to drink. This item will be consumed in the process."
        ru = "Щёлкните правой кнопкой мыши или перетащите на выбранного персонажа, чтобы выпить. Предмет будет израсходован."
    }
    // context: ::SSU.Strings.ssu_sequence_item.Sickness
    {
        en = "Heavily mutates the body. Long periods of sickness are expected."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_item.Warning
    {
        en = "WARNING: Aligning yourself to more than one sequence can cause serious health complications such as death."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_alp_sequence_item.Name
    {
        en = "Sequence: Alp\nStrain - Sleeper"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_alp_sequence_item.Description
    {
        en = "This draft, the result of intensive study into the so-called 'Third Eye' of the Alp, allows whomever drinks it to see through the night as if it were day, see into the minds of others, and torment them with nightmares!\nBlurry vision and hallucinations are expected while the body acclimates.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_demon_alp_sequence_item.Name
    {
        en = "Sequence: Alp\nStrain - Demon"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_demon_alp_sequence_item.Description
    {
        en = "This concoction, borne from research into the legendary Demon Alp, further improves the qualities given in the previous Strain.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_basilisk_sequence_item.Name
    {
        en = "Sequence: Basilisk\nStrain - Drone"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_basilisk_sequence_item.Description
    {
        en = "Anyone who has watched a Basilisk hunt knows the bird does not waste a peck, every strike goes for the eyes. This tincture, distilled from the nerves behind a Drone's beak, teaches the drinker's arm the same habit.\nA twitch of the neck and a newfound interest in shiny helmets are to be expected.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_basilisk_sentry_sequence_item.Name
    {
        en = "Sequence: Basilisk\nStrain - Sentry"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_basilisk_sentry_sequence_item.Description
    {
        en = "This concoction, borne from research into the Basilisk Sentry, further improves the qualities given in the previous Strain. A Sentry's beak goes through a helmet as easily as through bone, and now so do the drinker's blows.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_direwolf_sequence_item.Name
    {
        en = "Sequence: Direwolf\nStrain - Alpha"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_direwolf_sequence_item.Description
    {
        en = "This humoural concoction, borne from research into the dreaded Direwolf, will turn even the clumsiest oaf into an elite, lithe warrior.\n Gain the ability to gracefully move with the tides of battle long after lesser men succumb to fatigue!\nMild akathisia after consuming is normal, if not expected.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_white_direwolf_sequence_item.Name
    {
        en = "Sequence: Direwolf\nStrain - White"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_white_direwolf_sequence_item.Description
    {
        en = "This concoction, borne from research into the legendary White Direwolf, further improves the qualities given in the previous variant.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_goblin_sequence_item.Name
    {
        en = "Sequence: Goblin\nStrain - Grubby-Fingers"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_goblin_sequence_item.Description
    {
        en = "Equal parts terrifying and annoying, the uncanny marksmanship of goblins has long been thought unattainable by ordinary, self-respecting humans. With this wondrous concoction, however, the discerning warrior can harness some of that latent skill and obtain the celerity inherent in these greenskins.\nSome noted effects include loss of height and possible kleptomanic tendencies.\n\nUnfortunately, the anatomist says that this race is too feeble to develop a higher strain variant, so consumption of this Sequence may limit future growth.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_hyena_sequence_item.Name
    {
        en = "Sequence: Hyena\nStrain - Scavenger"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_hyena_sequence_item.Description
    {
        en = "The Hyenas of the south run their prey down for miles, biting and letting go and biting again until the blood loss does the rest. This draught lends the drinker their tireless gait and their knack for opening wounds that refuse to close.\nThe Anatomist insists the laughing fits will pass.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_enraged_hyena_sequence_item.Name
    {
        en = "Sequence: Hyena\nStrain - Enraged"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_enraged_hyena_sequence_item.Description
    {
        en = "This concoction, borne from research into the Enraged Hyena, further improves the qualities given in the previous Strain. The drinker covers ground at a frightening pace, and the wounds they leave are deeper still.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_lindwurm_sequence_item.Name
    {
        en = "Sequence: Lindwurm\nStrain - Acidity"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_lindwurm_sequence_item.Description
    {
        en = "Feel your blood boil! Or, more to the point, don't! With this tincture, the burning blood of a lindwurm will flow through your decidedly human veins, with the lucky subject none the wiser. Until they start bleeding, of course.\nFortunately, the Lindwurm is already a creature of exceptional lineage, and as a result, imbimbing this potion will perfect your puny physique!\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_stollwurm_sequence_item.Name
    {
        en = "Sequence: Lindwurm\nStrain - Stoll"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_stollwurm_sequence_item.Description
    {
        en = "This potion further improves upon the previous strain. In addition to further improving the physique of the drinker, they mutate organs that allow them to better take blows and negative ailments.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_nachzehrer_sequence_item.Name
    {
        en = "Sequence: Ghoul\nStrain - Glutton"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_nachzehrer_sequence_item.Description
    {
        en = "If one divorces the horror of the act from its utility, there are few phenomena more marvelous in nature than the Nachzehrer's ability to recover by eating the flesh of the recently deceased. No longer! Now man himself may partake in such a feast!\nThis potion also allows the drinker to gain the speed and wild frenzy of the Nachzehrer.\nDespite a few incidents in which townsfolk have run screaming from rabid, naked men devouring their family pets, the Anatomist assures you that this tincture is perfectly safe for consumption.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_skin_ghoul_sequence_item.Name
    {
        en = "Sequence: Ghoul\nStrain - Skin-Flayer"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_skin_ghoul_sequence_item.Description
    {
        en = "From research on the legendary Skin Ghoul, this potion grants the drinker minor regeneration, as well as improving the properties of the previous potion.\nThe drinker seems to have gained an unusual sense for blood and every strike they make causes vicious bleeding.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant_lord_sequence_item.Name
    {
        en = "Sequence: Vampyre\nStrain - Lord"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant_lord_sequence_item.Description
    {
        en = "This concoction, borne from research into the legendary necrosavant lord, further improves the qualities given in the sequence 9 potion, Vampire. \n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the sickness."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant_sequence_item.Name
    {
        en = "Sequence: Vampyre\nStrain - Bloodletter"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant_sequence_item.Description
    {
        en = "Whoever drinks this incredible potion, produced with the ash of a Necrosavant, will find themselves in possession of the miraculous healing powers of the undead creatures!\nIt does not grant the extended lifespan associated with the abominations, however - quite the opposite, in fact. This may be considered a feature should the imbiber get a bit too comfortable drinking blood.\nConsumers have remarked effects that feel similar to immortality and their bodies regressing in age, although from the associated cost, you're not entirely sure if it's worth it.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_sequence_item.Name
    {
        en = "Sequence: Orc\nStrain - Unga-Bunga"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_sequence_item.Description
    {
        en = "Many Generals have wished that Orcs might be cowed, for if one could control the greenskins and direct their strength with the intellect of man, they would surely control an unstoppable force.\nWith this, such fantasies are within reach!\nWhen you asked the Anatomist about side-effects, they assured you that the constant drooling and excessive violent tendencies that were reported are the norm for sellswords anyway.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_warlord_sequence_item.Name
    {
        en = "Sequence: Orc\nStrain - Warlord"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_warlord_sequence_item.Description
    {
        en = "Borne from the study of the renowned Orc Warlord, this potion improves upon that of the previous strain, allowing one to wield heavy orc weapons with ease as well as letting an orc's rage flow through one's veins.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_schrat_sequence_item.Name
    {
        en = "Sequence: Schrat\nStrain - Barkskin"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_schrat_sequence_item.Description
    {
        en = "One of the more obscure creatures in these lands. Though this race has lost much of it's former glory, they are still derived from the legendary tree of wisdom.\nThis potion grants the drinker the properties of a Schrat as well as a glimpse into the machinations of their mind.\nCommon side-effects include seasonal depression, excessive thirst, and uncontrollable itching of the skin.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_greenwood_schrat_sequence_item.Name
    {
        en = "Sequence: Schrat\nStrain - Greenwood"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_greenwood_schrat_sequence_item.Description
    {
        en = "From research on the legendary Greenwood Schrat, this potion improves upon the symbiotic relationship formed in the previous strain.\nNow the imbiber can grow roots and branches out of their body to attack.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_serpent_sequence_item.Name
    {
        en = "Sequence: Snake\nStrain - Ssssss"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_serpent_sequence_item.Description
    {
        en = "A quite interesting potion, according to the anatomist who made it. Although this species currently cannot support a higher Strain, this potion confers upon the drinker the ability to produce poison from the pores of their skin, as well as various immunities to other types of poisons.\nThey also have developed the survival instinct of a snake and gain excellent pattern recognition skills.\nVarious side-effects have been documented, which include, but are not limited to; developing a forked tongue, an uncontrollable desire to sway with music, and excessive wriggling in your sleep.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_unhold_sequence_item.Name
    {
        en = "Sequence: Unhold\nStrain - Giant"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_unhold_sequence_item.Description
    {
        en = "This potion will grant near immortality and power to whomever drinks it! That's right, just like the dreaded Unhold, any lucky enough to consume this will have their wounds close mere moments after opening!\nTake it!\nQuickly!\nDon't think, act!\nNOTE: Any sudden lumps or otherwise unknown growths are to be removed as soon as possible. Please confer with your local Anatomist for more details.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_rock_unhold_sequence_item.Name
    {
        en = "Sequence: Unhold\nStrain - Mountain"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_rock_unhold_sequence_item.Description
    {
        en = "From research on the legendary Rock Unhold of the mountains, this potion improves upon the previous strain, granting the drinker increased regeneration and creating natural armor on their body that regenerates.\n The Anatomist tells you that at this stage, the additional growths are impossible to remove, and if you haven't already, a drafted will is advised.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_webknecht_sequence_item.Name
    {
        en = "Sequence: Spider\nStrain - Weaver"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_webknecht_sequence_item.Description
    {
        en = "As any experienced beast hunter could tell you, what makes the overgrown arachnids known as Webknechts truly fearsome is their vicious poison. Imbimbing this potion grants the drinker the venom glands of a Webknecht, the ability to resist various poisons, and nightvision.\nThe Anatomist remarked that it was odd that this potion only granted minor enhancements. Was he missing something? Where was the power of this species concentrated?\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_redback_sequence_item.Name
    {
        en = "Sequence: Spider\nStrain - Redback"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_redback_sequence_item.Description
    {
        en = "It turns out that the majority of the strength that came from this genus was contained within the legendary Redback.\nWith future research into the species, this potion improves upon the poison of the previous strain, allowing the drinker to poison their enemies with Redback poison instead of the inferior Webnecht.\nThe ability to spew forth webs from your mouth sounds fine in concept, but you wonder if the addition of insects to your diet is a worthy trade-off.\n\nYou can drink potions of the same sequence without serious consequences, but you will still have to deal with the side-effects."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_ap_potion_item.Name
    {
        en = "Elixir of Potency"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_ap_potion_item.Description
    {
        en = "Few people have heard about this legendary potion, and fewer still would be capable enough to craft it.\nCreated from using the rarest of ingredients, it pushes the abilities of any who imbibe to their upmost limits."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_ap_potion_item.Tooltip1
    {
        en = "Gain [color=%positive%]+1[/color] Action Point.\nPermanently."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_skeleton_potion.Name
    {
        en = "Undead Transformation Potion: Skeleton"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_skeleton_potion.Description
    {
        en = "This foul concoction is a glistening, viscous liquid that reeks of decay. Upon consumption, the drinker's flesh begins to wither and fall away, revealing a skeletal form underneath. The transformation is both painful and permanent, turning the imbiber into an undead skeleton bound to the whims of dark magic."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_skeleton_potion.Tooltip1
    {
        en = "Skeletise: Your flesh sloughs off until there's nothing left but bone. Transforms the user into a [color=%negative%]SKELETON[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_zombie_potion.Name
    {
        en = "Undead Transformation Potion: Zombie"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_zombie_potion.Description
    {
        en = "This thick, putrid elixir has an odor reminiscent of rot and death. When consumed, the drinker's flesh decays rapidly, their body becoming a grotesque, shambling corpse. This transformation grants the imbiber the relentless endurance and primal strength of an undead, but at the cost of a never-ending hunger for living flesh and the loss of all reason."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_zombie_potion.Tooltip1
    {
        en = "Zombify: Your flesh rots and decays, granting unnatural vitality but a constant hunger for flesh. Transforms the user into a [color=%negative%]ZOMBIE[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_zombie_dog_spawns.Name
    {
        en = "Canine Carrion"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_zombie_dog_spawns.Description
    {
        en = "A heap of canine offal; limbs, skin, and gore, all salvaged from mans best friend, the perfect medium for your grim work. Requires constant preservation as the encroaching rot threatens to stall your efforts."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_banquet_item.Name
    {
        en = "Excellent Banquet"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_banquet_item.Description
    {
        en = "Provisions. A meal that is well prepared and greatly enjoyed. The ideal provision to take with you on long journeys and expeditions. Can be eaten in battle to increase all of your combat attributes, based on amount of the food. Will be used as provisions if left in the company stash."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_salad_item.Name
    {
        en = "Salad"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_salad_item.Description
    {
        en = "Provisions. Food mixtures either arranged on a plate or tossed and served with a moist dressing, usually consisting of greens. Can be eaten in battle to provide up to 5 healing and fatigue recovery over ten turns, based on the amount remaining. Will be used as provisions if left in the company stash."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Name1
    {
        en = "Stollwurm's Acid Flask"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Description1
    {
        en = "A flask filled with the concentrate of a Stollwurm's acidic blood. It is highly corrosive to many materials and burns through armor quickly and is more robust than normal acid flasks. Can be thrown at short ranges. If someone in the company specializes in Alchemy, this item is refilled after each battle, consuming 30 ammunition per use."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Tooltip1
    {
        en = "Worn in Offhand"
        ru = "Носится во второй руке"
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Tooltip2
    {
        en = "Range of [color=%positive%]{1}[/color] tiles"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Tooltip3
    {
        en = "Reduces the target's armor by [color=%damage%]25%[/color] each turn for 3 turns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Tooltip4
    {
        en = "Has a [color=%damage%]33%[/color] chance to hit bystanders at the same or lower height level as well"
        ru = "Имеет [color=%damage%]33%[/color] шанс также задеть окружающих на той же или более низкой высоте."
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Tooltip5
    {
        en = "Lasts for at least [color=%positive%]{1}[/color] turns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Tooltip6
    {
        en = "Cannot be refilled after battle, because the company has no one specializing in Alchemy"
        ru = "Не пополняется после боя: в отряде нет специалиста по алхимии"
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Tooltip7
    {
        en = "Costs [color=%negative%]{1}[/color] Ammo to refill"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Name3
    {
        en = "Stollwurm's Acid Flask (Used)"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_flask_item_02.Description2
    {
        en = "A spent and shattered flask. If someone in the company specializes in Alchemy, this item is refilled after each battle, consuming 30 ammunition per use."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_war_axe.Name
    {
        en = "Fiery War Axe"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_war_axe.Description
    {
        en = "A heavy northern war axe with a blackened head. The raiders who carry these would rather have a second axe in the other hand than a shield."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_war_axe.Categories
    {
        en = "Axe, One-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_bow.Name
    {
        en = "Dryad Bow"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_bow.Description
    {
        en = "This hardwood bow, crafted by the skilled hands of the Dryads, is a masterpiece of natural artistry. The bowstring, unique to the Heartwoods, is woven from the finest threads of spider silk."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_bow.Tooltip
    {
        en = "Slowly repairs [color=%positive%]5[/color] durability each turn."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_cleaver.Name
    {
        en = "Dryad Antler Whip"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_cleaver.Description
    {
        en = "A very unique style of whip crafted from an antler and a heart of oak. Unwieldy and blunt, but still dangerous."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_flail.Name
    {
        en = "Dryad's Thorned Flail"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_flail.Description
    {
        en = "This two-handed flail crafted by Dryads is a weapon of nature's fury, its long wooden handle entwined with living vines and covered in razor-sharp thorns. When swung in battle, the flail not only delivers crushing blows but also tears through flesh with its barbed spikes"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_spear.Name
    {
        en = "Dryad Spear"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_spear.Description
    {
        en = "A short yet sturdy glaive, crafted from Heartwood by the Dryads. Despite its appearance, the end of the blade holds a dangerously sharp edge."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_staff.Name
    {
        en = "Dryad Staff"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_staff.Description
    {
        en = "A sturdy staff crafted by Dryads from their sacred Heartwood. When exposed to blood, the mystical properties of these staves reveal themselves."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_mace.Name
    {
        en = "Spiked Mace"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_mace.Description
    {
        en = "A wooden shaft fitted with a skull for good measure, used to deliver a combination of blunt-force and puncturing blows. Not well suited for human hands."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_mace.Categories
    {
        en = "Mace, One-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_spear.Name
    {
        en = "Flakes"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_spear.Description
    {
        en = "A rough yet sturdy patchwork spear used by Orc Young. Not well suited for human hands."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_spear.Categories
    {
        en = "Spear, One-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_staff.Name
    {
        en = "Orc Bone Stave"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_staff.Description
    {
        en = "A strange ritualistic bone tipped staff used by the spiritualists of the Orcs. Despite being made from mundane materials, you swear you can feel something otherworldly about it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_sword.Name
    {
        en = "Unhold Gutter"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_orc_sword.Description
    {
        en = "A huge two-handed blade with a rough, jagged edge. The Orcs use this for carving through giants. Not well suited for human hands."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_bastardsword.Description
    {
        en = "This longsword is a true masterpiece, with a blade that is both flexible yet extremely durable."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_katar.Description
    {
        en = "An exquisitely crafted H-shaped horizontal blade sitting above the knuckles. Has a thickened tip that is particularily effective at piercing armor but its construction prevents it from being gripped with two hands."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_orc_hammer_2h.Description
    {
        en = "A massive crude hammer with a head fashioned from a chunk of solid iron. Too heavy to be used effectively by the average human."
        ru = "Массивный грубый молот с головой из куска цельного железа. Слишком тяжёлый, чтобы обычный человек мог эффективно им пользоваться."
    }
    // context: ::SSU.Strings.ssu_named_orc_mace_2h.Description
    {
        en = "Almost a whole bronze statue uprooted, haphazardly reinforced with protruding iron rivets. Too heavy to be used effectively by the average human."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_orc_sword_1h.Description
    {
        en = "A huge one-handed blade with a rough, jagged edge. The Orcs use this for carving through fresh meat. Not well suited for human hands."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_orc_sword_2h.Description
    {
        en = "A massive, crudely sharpened shard of metal that makes up for its stunted length through sheer weight. Too heavy to be used effectively by the average human."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_axe.Name
    {
        en = "[color=#456ca0]Winter's Touch, the Ijirok's Remembrance[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_axe.Description
    {
        en = "The Axe of Legend,\n[color=#456ca0]Winter's Touch[/color] is the embodiment of death's cold embrace.\nCreated from the frozen lake of the Hunting Grounds, the bitterly cold ice this blade has growing from it never seems to melt."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_axe.Tooltip1
    {
        en = "The Axe of [color=#456ca0]Legend[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_axe.Tooltip2
    {
        en = "Inflicts the [color=%positive%]Chilled[/color] status effect on hit."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_axe.Tooltip3
    {
        en = "Inflicts the [color=%positive%]Staggered[/color] status effect on hit."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_cleaver.Name
    {
        en = "[color=#456ca0]Bloodfang Twinblade[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_cleaver.Description
    {
        en = "The Cleaver of Legend,\n[color=#456ca0]Bloodfang Twinblades[/color] gleam with a sinister light, their edges serrated like the fangs they were crafted from.\nIndividually, they are lifeless, but when united, they pulse with a thirst for blood, their true power unleashed in a symphony of blood, bone, and steel.\nThe blades can cut through the toughest armor, leaving behind wounds that never fully heal."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_cleaver.Categories
    {
        en = "Cleaver, One-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_cleaver.Tooltip1
    {
        en = "The Cleaver of [color=#456ca0]Legend[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_cleaver.Tooltip2
    {
        en = "When [color=%negative%]Bloodied[/color], grants the user [color=%positive%]20%[/color] additional damage dealt and recieved."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_cleaver.Tooltip3
    {
        en = "When attacking enemies that bleed, heals the player equal to the damage inflicted."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_cleaver.Tooltip4
    {
        en = "Bleeds inflicted with this weapon are permanent."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_cleaver.Tooltip5
    {
        en = "Lifeless on its own. Hold one of the two blades in each hand to unite them, which replaces their skills with [color=%positive%]Rend Flesh[/color], [color=%positive%]Mince[/color], and [color=%positive%]Swing[/color] and grants:"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_dagger.Name
    {
        en = "[color=#456ca0]Obsidian Dagger[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_dagger.Description
    {
        en = "The Dagger of Legend,\nthe [color=#456ca0]Obsidian Dagger[/color] was given to you by a witch after tempering it with your blood.\nReflections in its glass seem to move on their own, but this is clearly a trick of the eye.\nVery curiously, however, blood never seems to dry if it rests upon the obsidian."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_dagger.Tooltip1
    {
        en = "The Dagger of [color=#456ca0]Legend[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_dagger.Tooltip2
    {
        en = "Inflicts the [color=%positive%]Withered[/color] status effect on hit."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_dagger.Tooltip4
    {
        en = "Resurrects any human killed with it as a Wiederganger fighting for you."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_flail.Name
    {
        en = "[color=#456ca0]Censer of the Diviner[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_flail.Description
    {
        en = "The Flail of Legend,\nthe [color=#456ca0]Censer of the Diviner[/color] is a heavy censer, repurposed into a vicious flail-head on a long handle.\nYou know not what incense the Grand Diviner used to fuel his mad visions, but it burns like poison and the weapon produces it from some unknown, inexorable source."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_flail.Categories
    {
        en = "Flail, Two-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_flail.Tooltip1
    {
        en = "The Flail of [color=#456ca0]Legend[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_flail.Tooltip2
    {
        en = "Leaves a cloud of [color=%positive%]Miasma[/color] on the tiles it strikes."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_flail.Tooltip3
    {
        en = "The wielder is [color=%positive%]healed[/color] by Miasma and poison instead of being harmed by them."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_hammer.Name
    {
        en = "[color=#679d5e]Nature's Judgement[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_hammer.Description
    {
        en = "The Hammer of Legend,\n[color=#679d5e]Nature's Judgement[/color] is forged from the heartwood of the oldest living tree in the forest and imbued with the essence of nature itself.\nIts construction is entwined with living roots and mystical runes that glow with green light. The sheer force its blows can bring will shatter flesh and steel alike."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_hammer.Categories
    {
        en = "Hammer, Two-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_hammer.Tooltip1
    {
        en = "The Hammer of [color=#679d5e]Legend[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_hammer.Tooltip2
    {
        en = "When swung, this weapon unleashes a powerful shockwave to all enemies in adjacent tiles to the target."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_hammer.Tooltip3
    {
        en = "Inflicts the [color=%positive%]Rooted[/color] status effect on hit."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_spear.Name
    {
        en = "[color=#456ca0]Specter's Requiem[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_spear.Description
    {
        en = "The Spear of Legend,\n[color=#456ca0]Specter's Requiem[/color] emits a low, mournful wail that echoes through the air when swung, freezing the blood of any nearby foes. Said to be wielded by a forgotten warrior cursed to eternal unrest, this weapon can phase through armor and shields, leaving only ghostly wounds that fester in the soul of those unfortunate enough to face against the wielder."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_spear.Categories
    {
        en = "Spear, Polearm, Two-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_spear.Tooltip1
    {
        en = "The Spear of [color=#456ca0]Legend[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_spear.Tooltip2
    {
        en = "Attacks from this weapon [color=%negative%]ignore[/color] armor."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_crossbow.Name
    {
        en = "[color=#456ca0]King Gob's Big Chukka[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_crossbow.Description
    {
        en = "The Crossbow of Legend,\n[color=#456ca0]King Gob's Big Chukka[/color] is an oversized goblin contraption of wood, sinew, and spite. Instead of bolts, its cradle hurls spiked bolas slick with poison, tangling the legs of whatever is unlucky enough to be in front of it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_crossbow.Categories
    {
        en = "Crossbow, Two-Handed"
        ru = "Арбалет, двуручный"
    }
    // context: ::SSU.Strings.ssu_legendary_crossbow.Tooltip1
    {
        en = "The Crossbow of [color=#456ca0]Legend[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_crossbow.Tooltip2
    {
        en = "Shoots poisoned bolas that inflict [color=%negative%]Goblin Poison[/color] and [color=%negative%]Constrained[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_crossbow.Tooltip3
    {
        en = "Holds [color=%positive%]5[/color] bolas of its own, and also uses any Spiked Bolas carried in the bag."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_crossbow.Tooltip4
    {
        en = "Attacks are twice as likely to inflict injuries."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_crossbow.NotLoaded
    {
        en = "[color=%negative%]Must be reloaded before firing again[/color]"
        ru = "[color=%negative%]Перед следующим выстрелом нужно перезарядить[/color]"
    }
    // context: ::SSU.Strings.ssu_legendary_sling.Name
    {
        en = "[color=#456ca0]Blessings of Afarit[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_sling.Description
    {
        en = "The Sling of Legend,\n[color=#456ca0]Blessings of Afarit[/color] is a plain southern sling, worn smooth by generations of hands. The soul of the desert itself answers its stones, for where they land sand rises and takes forme."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_sling.Categories
    {
        en = "Sling, One-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_sling.Tooltip1
    {
        en = "The Sling of [color=#456ca0]Legend[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_sling.Tooltip2
    {
        en = "Stones ignore all hit chance penalties from range and cover."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_sling.Tooltip3
    {
        en = "Every stone summons an allied [color=%positive%]Ifrit[/color] where it lands."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_sling.Tooltip4
    {
        en = "The wielder starts every battle guarded by a larger [color=%positive%]Ifrit[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_sword.Name
    {
        en = "[color=#456ca0]Reproach of the Old Gods[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_sword.Description
    {
        en = "The Sword of Legend,\n[color=#456ca0]Reproach of the Old Gods[/color] bends purples and oranges until it seemingly carries twilight itself in its fuller.\nHeld to the touch, one cannot tell if they are being burned or chilled. Magic or well-crafted, whatever the weapon is it vibrates as though it were fighting off power immense and you need only swing it to find the steel's true charge."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_sword.Categories
    {
        en = "Sword, Two-Handed"
        ru = "Меч, двуручный"
    }
    // context: ::SSU.Strings.ssu_legendary_sword.Tooltip1
    {
        en = "The Sword of [color=#456ca0]Legend[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_sword.Tooltip2
    {
        en = "Inflicts an additional [color=%positive%]15%[/color] damage that ignores armor, and chains, on up to three targets."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_advancedfirelance.Name1
    {
        en = "Advanced Fire Lance"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_advancedfirelance.Description
    {
        en = "An experimental two-handed spear of southern design with multiple explosive charges that will spew fire over two tiles when ignited. This more advanced design can be used up to 3 times per battle and is automatically refilled after."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_advancedfirelance.Name2
    {
        en = "Advanced Fire Lance (Spent)"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_heavy_mining_pick.Name
    {
        en = "Two-Handed Miners Pickaxe"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_heavy_mining_pick.Description
    {
        en = "A heavy metal mining pick, used with both hands to crush troublesome rocks. It's now being put to use crushing men and their soft metal armor instead."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_kriegsmesser.Name1
    {
        en = "Kriegsmesser"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_kriegsmesser.Description
    {
        en = "Messer are characterized by their single-edged blades. The blade is certainly brutally efficient in cutting, but the simple design has also a subtlety that is easily overlooked."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_longaxe.Name
    {
        en = "Refined Longaxe"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_longaxe.Description
    {
        en = "A relatively thin blade on a very long shaft used for devastating cutting attacks over some distance, and to render shields unusable from behind the frontline."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_longaxe.Categories
    {
        en = "Axe, Two-Handed"
        ru = "Топор, двуручный"
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_book.Name
    {
        en = "The Black Book"
        ru = "Чёрная книга"
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_book.Description
    {
        en = "An old and eerie looking tome with a fleshen cover. Its pages are filled with inscrutable writing and mysterious drawings that you can't begin to understand. The longer you look at the book, the more uneasy it makes you feel. Perhaps someone with more knowledge in ancient languages could make some sense of it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_book.Tooltip
    {
        en = "Contains forbidden knowledge that only those well versed in languages of the past can make use of"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_polehammer.Name
    {
        en = "Refined Polehammer"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_polehammer.Description
    {
        en = "A warhammer mounted on a long pole, used against armored targets over some distance and from behind the frontline."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_polemace.Name
    {
        en = "Refined Polemace"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_polemace.Description
    {
        en = "A long mace that can be used to deliver stunning blows over a distance."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_polemace.Categories
    {
        en = "Mace, Two-Handed"
        ru = "Булава, двуручная"
    }
    // context: ::SSU.Strings.ssu_ranged_flail.Name
    {
        en = "Refined Pole Flail"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_ranged_flail.Description
    {
        en = "A separate striking head attached to a pole by a chain. A rather unpredictable weapon, but useful to strike over or around shield cover."
        ru = "Отдельная ударная часть, прикреплённая к древку цепью. Оружие довольно непредсказуемое, но им удобно бить поверх щита или в обход него."
    }
    // context: ::SSU.Strings.ssu_swordlance.Name
    {
        en = "Refined Swordlance"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_swordlance.Description
    {
        en = "A long pole attached to a sharp curved blade, used to deliver deep sweeping strikes over some distance."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_swordlance.Categories
    {
        en = "Polearm, Two-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_scenario.Name
    {
        en = "Dryad"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/legend_heartwood.png[/img][/p][p]The Dryads of the wild woods are wary of humans, prefering the company of the fauna and flora that surrounds them. \n\n[color=#bcad8c]Woodborne:[/color] Can cast Dryad magic, summoning woodland beings and imbuing allies with power.\n[color=#bcad8c]Heart of the Forest:[/color] Start the game with a Forest Heart, use this to attune yourself to that of the Greenwoods.\n[color=#bcad8c]Solitary:[/color] The Dryad hates nearly all humans, refusing to recruit anybody except wildlings, herbalists, beast tamers and other practictioners of wild magic.\n[color=#bcad8c]Avatar:[/color] If your Dryad dies, its game over.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_scenario.RawDescription
    {
        en = "%name% has only ever known the heartwoods, the world of man is strange and disgusting."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_scenario.Name
    {
        en = "The Lorekeeper"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_173.png[/img][/p][p] After what felt like an eternity dedicated to research, you finally feel ready to unleash the fruits of your labour upon the living!\n\n[color=#bcad8c]Ancient Loyalties:[/color] Start with the Lorekeeper and two reliable servants. If the Lorekeeper dies, the binds are broken and the journey ends.\n[color=#bcad8c]Grim Companions:[/color] Undead can be found and bound to your will, while mortals wither away from your dark magic. Cultists, Gravediggers, Graverobbers, Anatomists, and Necromancers will flock to join you but other backgrounds cost 30% more to recruit and maintain. Cannot hire pious backgrounds.\n[color=#bcad8c]Terrible reputation:[/color] Recruits cannot hate the undead, relationships are poor with all factions and degrade slowly each day. Undead are passive towards you, and will steadily return to neutral if relations turn negative.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_scenario.Title
    {
        en = "the Lorekeeper"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sellswords_scenario.Name
    {
        en = "Veteran Sellswords"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sellswords_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_113.png[/img][/p][p]Most sellswords were from the upper classes, third sons with little hope of marriage or a home. They were trained in arms, and given their first set of armor, but then sent out to earn their own way. The best became part of an established Lord's menie, the worst died, the in-betweens bounced from pillar to post with the occasional bout of outlawry or perils.\n\n[color=#bcad8c]Versatile and Circumspect:[/color] Everyone in your company begins with [color=%positive%]{1}[/color] (check mod config).\n[color=#bcad8c]Mercenary:[/color] Everyone in your company has the Greedy trait and Sellsword recruits are more likely.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_banner_wave.Name
    {
        en = "Emblem of Valor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_banner_wave.Description
    {
        en = "As the banner billows in the wind, it serves as a beacon of inspiration for allies, granting them temporary AP."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_banner_wave.Tooltip1
    {
        en = "Grants all allied units within 8 tiles [color=%positive%]1[/color] additional Action Point for their next turn."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_flurry.Name
    {
        en = "Mince"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_flurry.Description
    {
        en = "A continuous flurry of blows so oppressive that it will send anything that survives reeling."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_flurry.Tooltip1
    {
        en = "Will make five separate strikes for [color=%negative%]50%[/color] of the weapon's damage each."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_flurry.Tooltip2
    {
        en = "Has a higher than normal chance to cause fatalities."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_flurry.Tooltip3
    {
        en = "Inflicts additional stacking [color=%damage%]{1}[/color] bleeding damage per turn."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_slash.Name
    {
        en = "Rend Flesh"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_slash.Description
    {
        en = "A brute force cleaving attack that can inflict devastating bleeding wounds, provided no armour is absorbing the blow."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_swing.Name
    {
        en = "Swing"
        ru = "Взмах"
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_swing.Description
    {
        en = "Swinging the weapons in a wide arc that hits three adjacent tiles in counter-clockwise order. Be careful around your own men unless you want to relieve your payroll!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_swing.Tooltip1
    {
        en = "Can hit up to 3 targets"
        ru = "Может задеть до 3 целей"
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_swing.Tooltip2
    {
        en = "Will make two separate strikes for [color=%negative%]65%[/color] of the weapon's damage each"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_swing.Tooltip4
    {
        en = "Has [color=%negative%]-5%[/color] chance to hit"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_swing.Tooltip5
    {
        en = "Has [color=%positive%]+5%[/color] chance to hit"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bone_cleaver_swing.Log
    {
        en = "{1} is bleeding"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_charge.Name
    {
        en = "Charge"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_charge.Description
    {
        en = "Charge at an enemy up to 2 tiles away, attacking them in the process."
        ru = "Бросьтесь на врага, находящегося на расстоянии до 2 клеток, атакуя его по пути."
    }
    // context: ::SSU.Strings.ssu_charge.Log1
    {
        en = "{1} charges and is repelled"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_charge.Log2
    {
        en = "{1} charges and tramples {2}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_charge.Log3
    {
        en = "{1} charges and stuns {2}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_charge.Log4
    {
        en = "{1} charges and staggers {2}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_charge.Log5
    {
        en = "{1} charges"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing.Name
    {
        en = "Blessings of the Forest"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing.Description
    {
        en = "Instill a target with the power of the Forest's Heart for two turns, granting them additional damage and combat ability. Can not be used while engaged in melee."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing.Tooltip1
    {
        en = "Has a range of [color=%positive%]{1}[/color], can only target damaged units."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing.Tooltip2
    {
        en = "[color=%positive%]+25%[/color] Damage"
        ru = "[color=%positive%]+25%[/color] к урону"
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing.Tooltip3
    {
        en = "[color=%positive%]+15[/color] Melee Skill"
        ru = "[color=%positive%]+15[/color] к навыку ближнего боя"
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing.Tooltip4
    {
        en = "[color=%positive%]+15[/color] Ranged Skill"
        ru = "[color=%positive%]+15[/color] к навыку дальнего боя"
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing.Tooltip5
    {
        en = "[color=%positive%]+15[/color] Melee Defense"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing.Tooltip6
    {
        en = "[color=%positive%]+15[/color] Ranged Defense"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing.Tooltip7
    {
        en = "Has [color=%positive%]{1}[/color] charges left"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing.Tooltip8
    {
        en = "[color=%negative%]Needs a heart filled with power equipped[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_natural_regrowth.Description
    {
        en = "Heals a friendly unit, removing all fresh injuries and healing up to 60 health per use. Can not be used while engaged in melee."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_natural_regrowth.Tooltip2
    {
        en = "You can heal up to [color=%positive%]60[/color] hitpoints."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_lindy.Description
    {
        en = "Summons a wood-bound leviathan. Needs a free nearby tile to spawn in. Can not be used while engaged in melee."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_lindy.Tooltip1
    {
        en = "Summons a Woodland Leviathan"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_lindy.Tooltip2
    {
        en = "Costs 5 Forest Heart charges"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_snake.Description
    {
        en = "Summons a wood-bound serpent. Needs a free nearby tile to spawn in. Can not be used while engaged in melee."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_snake.Tooltip1
    {
        en = "Summons a Woodland Serpent"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_snake.Tooltip2
    {
        en = "Costs 1 Forest Heart charge"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_unhold.Description
    {
        en = "Summons a woodland protector. Needs a free nearby tile to spawn in. Can not be used while engaged in melee."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_unhold.Tooltip1
    {
        en = "Summons a Woodland Protector"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_unhold.Tooltip2
    {
        en = "Costs 3 Forest Heart charges"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_wolf.Description
    {
        en = "Summons a wood-bound wolf. Needs a free nearby tile to spawn in. Can not be used while engaged in melee."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_summon_wolf.Tooltip1
    {
        en = "Summons a Woodland Wolf"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_earth_hammer_smite_skill.Name
    {
        en = "Nature's Wrath"
        ru = "Гнев Природы"
    }
    // context: ::SSU.Strings.ssu_earth_hammer_smite_skill.Description
    {
        en = "A powerful overhead strike performed with full force to smash a target and their surroundings to bits. Anyone hit will be staggered and lose initiative."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_earth_hammer_smite_skill.Tooltip1
    {
        en = "Has a [color=%positive%]100%[/color] chance to stagger on a hit."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_earth_hammer_smite_skill.Tooltip2
    {
        en = "Unleashes a powerful shockwave on hit to all enemies in adjacent tiles to the target."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_ghost_spear_strike.Name
    {
        en = "Wailing Strike"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_ghost_spear_strike.Description
    {
        en = "A slow overhead strike performed with full force. Due to the nature of the weapon used, it strikes directly at the soul of the enemy."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_ghost_spear_strike.Tooltip2
    {
        en = "Has a range of [color=%positive%]2[/color] tiles"
        ru = "Дальность — [color=%positive%]2[/color] клетки"
    }
    // context: ::SSU.Strings.ssu_hook_skill.Name
    {
        en = "Hook"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_hook_skill.Description
    {
        en = "A target 2 tiles away is hooked and pulled close if there is space. Anyone hit will be staggered and lose initiative. A target can not be pulled up a level of height, but may take damage if it is pulled down several levels of height at once. Shieldwall, Spearwall and Riposte will be canceled for a successfully hooked-in target. A rooted target can not be hooked."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_hook_skill.Tooltip2
    {
        en = "Has a [color=%positive%]100%[/color] chance to stagger on a hit"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_hook_skill.Tooltip3
    {
        en = "Has [color=%positive%]+10%[/color] chance to hit"
        ru = "Даёт [color=%positive%]+10%[/color] к шансу попадания"
    }
    // context: ::SSU.Strings.ssu_hook_skill.Log1
    {
        en = "{1} hooks in {2}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_howl_player.Name
    {
        en = "Howl"
        ru = "Вой"
    }
    // context: ::SSU.Strings.ssu_howl_player.Description
    {
        en = "Let loose a howl, boosting the morale of all allied direwolves within 6 tiles."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_jab.Name
    {
        en = "Jab"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_jab.Description
    {
        en = "A full forced prong performed for maximum reach rather than force that can hit two tiles in a straight line."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_jab.Tooltip1
    {
        en = "Can hit up to 2 targets"
        ru = "Может задеть до 2 целей"
    }
    // context: ::SSU.Strings.ssu_necro_banshee_scream.Name
    {
        en = "Banshee Scream"
        ru = "Вопль банши"
    }
    // context: ::SSU.Strings.ssu_necro_banshee_scream.Description
    {
        en = "Unleash a piercing, otherworldly sound that is bound to scar anyone unfortunate enough to hear it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_banshee_scream.Tooltip1
    {
        en = "Inflicts [color=%damage%]{1}[/color] - [color=%damage%]{2}[/color] damage that ignores armor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_banshee_scream.Tooltip3
    {
        en = "Damage is reduced by target's [color=%negative%]Resolve[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_banshee_scream.Tooltip4
    {
        en = "Has a chance to inflict [color=%negative%]Horrified[/color] effect"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_banshee_scream.Log1
    {
        en = "{1} uses Banshee Scream"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_banshee_scream.Log2
    {
        en = "{1} is horrified"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_collect_fragment_skill.Log
    {
        en = "{1}'s fragments return to itself"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_phase_through.Description
    {
        en = "Flying in a straight line, move up to 3 tiles away, dealing damage to any enemies you pass through. Has a 50% chance to apply the 'Distracted' effect."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_phase_through.Tooltip2
    {
        en = "Deal damage to any entity you have passed through"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_possess.Name
    {
        en = "Possess"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_possess.Description
    {
        en = "Take control of a living creature."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_possess.Log1
    {
        en = "{1} vanishes"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_possess.Log2
    {
        en = "{1} has rallied"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_horrific_scream.Name
    {
        en = "Horrific Scream"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_horrific_scream.Description
    {
        en = "Unleash a haunting, ethereal wail that is sure to strike fear into the hearts of all who hear it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_horrific_scream.Log
    {
        en = "{1} uses Horrific Scream"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_insect_breath.Name
    {
        en = "Insects Breath"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_insect_breath.Description
    {
        en = "Exhale a swarm of malevolent insects, enveloping your foes in a torrential cloud of biting and stinging creatures."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_insect_breath.Tooltip
    {
        en = "[color=%negative%]Can only be used once per battle[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_raise_all_undead.Name
    {
        en = "The Danse Macabre"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_raise_all_undead.Description
    {
        en = "Witness the darkest depths of necromantic power. Unleash a wave of unholy energy that reanimates all suitable corpses."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_raise_all_undead.Tooltip1
    {
        en = "Has an [color=%positive%]unlimited[/color] range."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_raise_all_undead.Tooltip2
    {
        en = "Raises all suitable corpses on the map as a Wiederganger, lasts until the end of combat."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_raise_all_undead.Tooltip3
    {
        en = "[color=%negative%]Can only be used once per battle.[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_raise_all_undead.Tooltip4
    {
        en = "[color=%negative%]Has been spent[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_raise_all_undead.Tooltip5
    {
        en = "There is [color=%positive%]{1}[/color] corpse available for resurrection"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_raise_all_undead.Tooltip6
    {
        en = "There are [color=%positive%]{1}[/color] corpses available for resurrection"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_raise_all_undead.Tooltip7
    {
        en = "[color=%negative%]There is currently no suitable corpse on the map[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_raise_all_undead.Log
    {
        en = "{1} has reanimated the fallen!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_skeleton.Name1
    {
        en = "Reanimate Skeleton"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_skeleton.Description
    {
        en = "Use blood magic to re-animate one of your bone piles, and send it marching into the enemy. Takes a toll on the users mental state as they try and drag a spirit from the afterlife to inhabit the remains."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_skeleton.Tooltip1
    {
        en = "The strength of the reanimated corpse scales based on the current resolve of the caster."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_skeleton.Tooltip2
    {
        en = "Each successive cast makes it harder for the user to drag another soul from the ethereal plane."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_skeleton.Tooltip3
    {
        en = "There are {1} spawns available in your inventory"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_skeleton.Tooltip4
    {
        en = "Will reanimate a strengthened undead."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_skeleton.Tooltip5
    {
        en = "Will reanimate a regular undead."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_skeleton.Tooltip6
    {
        en = "Will reanimate a weakened undead."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_skeleton.Log
    {
        en = "{1} suffered [color=%negative%]backlash[/color] from the summoning ritual"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_zombie.Name1
    {
        en = "Reanimate Zombie"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_zombie.Description
    {
        en = "Use blood magic to re-animate a fashioned corpse, and send it stumbling into the enemy. Takes a toll on the users mental state as they try and drag a spirit from the afterlife to inhabit the corpse."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_zombie_dog.Name1
    {
        en = "Reanimate Hound"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_zombie_dog.Description
    {
        en = "Use blood magic to re-animate one of your canid corpses, and send it towards the enemy flank. Takes a toll on the users mental state as they try and drag a spirit from the afterlife to inhabit the remains."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_summon_zombie_dog.Tooltip4
    {
        en = "Will reanimate an undead hound."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_overwhelm_attack.Name
    {
        en = "Quick Feint"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_overwhelm_attack.Description
    {
        en = "Use a subtle feint to give yourself a strategic edge in combat by keeping adversaries off guard. Can be used every other turn."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_overwhelm_attack.Tooltip1
    {
        en = "Can affect up to 4 adjacent targets"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_overwhelm_attack.Tooltip2
    {
        en = "Inflicts the 'Overwhelmed' debuff to all enemies hit by the attack"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_assistance_skill.Description
    {
        en = "Ready your weapon to strike any enemy within your attack range that gets hit by an ally. Lasts until the start of your next turn."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_assistance_skill.Tooltip1
    {
        en = "Performs a free attack against any enemy in attack range that gets hit by an ally's melee attack"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_assistance_skill.Tooltip2
    {
        en = "These attacks deal [color=%negative%]{1}%[/color] less damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_assistance_skill.WarningWeapon
    {
        en = "[color=%negative%]Requires a Two-Handed Melee Weapon[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_assistance_skill.WarningEngaged
    {
        en = "[color=%negative%]Can not be used while engaged in melee[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_staff_sweep.Name
    {
        en = "Sweep"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_staff_sweep.Description
    {
        en = "Sweep your staff along the floor to make your enemies lose their balance!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_staff_sweep.Log
    {
        en = "{1} struck a blow that leaves {2} dazed"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_fatigue.Tooltip
    {
        en = "[color=%positive%]+{1}[/color] Action Point"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_fatigue.Log
    {
        en = "{1} catches their breath and recovers {2} Fatigue"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_throw_acid_flask_02.Name
    {
        en = "Throw Acid Flask"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_throw_acid_flask_02.Description
    {
        en = "Throw a flask of acid towards a target, where it will shatter and spray its contents. The acid will slowly corrode away any armor of those hit - friend and foe alike."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_throw_acid_flask_02.Tooltip4
    {
        en = "Has [color=%positive%]{1}[/color] use left"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_throw_acid_flask_02.Tooltip5
    {
        en = "[color=%negative%]Has been used[/color]"
        ru = "[color=%negative%]Уже использовано[/color]"
    }
    // context: ::SSU.Strings.ssu_throw_net_free.Name
    {
        en = "Throw Portable Net"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_throw_net_free.Description
    {
        en = "Throw a net on your target in order to prevent them from moving or defending themself effectively."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_throw_net_free.Tooltip2
    {
        en = "Some targets can never be caught or ensnared"
        ru = "Некоторые цели невозможно поймать или опутать сетью"
    }
    // context: ::SSU.Strings.ssu_throw_net_free.Tooltip3
    {
        en = "Can be used once per battle"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_whip.Name
    {
        en = "Whip"
        ru = "Хлыст"
    }
    // context: ::SSU.Strings.ssu_dryad_archer_background.Name
    {
        en = "Dryad Archer"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_archer_background.Text
    {
        en = "{%fullname% has roamed the ancient forests for centuries, guarding its secrets and punishing those who defile it. | %fullname% remembers the first sprouting of trees, the bloom of the first flowers, and has vowed to protect them ever since. | With a spirit attuned to the earth and wisdom ancient as the stars, %fullname% has long watched over the Heartwoods. | The forests speak through %fullname%, their whispers guiding every step and decision. | %fullname% is one with the Heartwoods, and to cross paths with them is to face the wrath of nature itself. | As a guardian of the Heartwoods, %fullname% ensures that the balance is maintained, no matter the cost. | Long ago, %fullname% took up the mantle of protector, a duty carried out with unwavering resolve. | %fullname% was born of the Heartwoods, their soul intertwined with every leaf and branch. | %fullname% has seen countless seasons come and go, always ensuring the cycle of life continues. | To disturb the forest is to disturb %fullname%, and that is a mistake few live to repeat.} {With each passing season, %name% grows stronger, learning the ways of nature's wrath. | Having witnessed countless trespassers fall to the forest's fury, %name% knows the woods like no other. | %name% has honed their skills with nature's gifts, their power rivaled by none. | The whispers of the trees guide %name%'s every move, making them a formidable ally or a terrifying foe. | With a touch, %name% can command the very essence of the forest to do their bidding. | Few can stand against the might of %name% when the forest itself rises to their call. | Each step %name% takes is calculated, guided by centuries of knowledge. | %name%'s connection to the earth grants them power and insight beyond mortal comprehension. | To face %name% is to face the very soul of the forest itself. | With every rustling leaf and creaking branch, %name% grows more attuned to the world around them.} {The forest has taught %name% to be both fierce and wise in equal measure. | %name% is no stranger to the cycle of life and death, having seen it unfold for eons. | Their resolve is as unyielding as the ancient trees they protect. | Some say %name% can communicate with the very essence of the forest, guiding it to their will. | %name% is a sentinel of nature, ever-watchful and ever-ready to strike down those who threaten the balance. | Tales of %name%'s deeds echo through the woods, a reminder of the forest's fury. | %name% carries the wisdom of the ages, using it to protect and preserve the sanctity of nature. | The forest's creatures rally to %name%'s side, their loyalty born of mutual respect and ancient bonds. | In battle, %name% is a force of nature, their strikes swift and unrelenting.} {For those who respect the forest, %name% offers their protection and guidance. | %name% fights not for gold, but to preserve the sanctity of nature itself. | With a calm nod, %name% agrees to lend their strength to those who share their cause. | Ready to defend the ancient woods, %name% rises to the challenge, eager to uphold the balance. | For the promise of a safer world, %name% is prepared to strike down any who threaten the Heartwoods.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_avatar_background.Name
    {
        en = "Dryad Avatar"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_avatar_background.Titles
    {
        en = "the Dryad"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_warrior_background.Name
    {
        en = "Dryad Warrior"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_auxiliary.Name
    {
        en = "Ancient Auxiliary"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_auxiliary.BackgroundDescription
    {
        en = "A reanimated ancient soldier, its bones weathered by the passage of time yet still bearing the marks of formidable skill. Clad in remnants of rusted armor and wielding a tarnished blade, this skeletal auxiliary remains a haunting reminder of battles long past."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_auxiliary.GoodEnding
    {
        en = "As the battle's tumult waned, %name%, once a mere vessel for darkness, found itself infused with the essence of valor and purpose. With a resolute heart beating in its empty chest, it laid down their ancient arms, a testament to the transformative power of courage and redemption. Amidst the fading echoes of conflict, %name% stood as a sentinel of hope, its hollow gaze now alight with the gentle flicker of peace, a beacon guiding lost souls towards a brighter dawn. And so, in the annals of legend, the tale of %name% was not one of eternal damnation, but a saga of triumph over the shadows, where even the darkest of beings could find solace in the embrace of light."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_auxiliary.BadEnding
    {
        en = "With its last breath rattling through its ancient bones, %name% collapsed amidst the battlefield's desolation. Its empty sockets stared skyward, filled not with the light of redemption, but with the eternal darkness of failure. Forgotten by history, it became yet another grim reminder of the futility of defiance against the tides of fate, lost to the annals of time as little more than a whisper in the wind."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_auxiliary.Text
    {
        en = "{Where %name% orginally comes from is a mystery - their orginal name has been lost to time or washed away on an ancient gravestone far, far away. | Who this creature one was matters little. They serve and obey. That is all that matters. | This one is marked with cuts and nail marks, and still surprisingly fresh. | Come rain, snow or sandstorm %name% happily goes where they please. A truely free soul in a world of toil and dispair. If the world had more people like %name%, it would be a much better place. | This one is marked with stab wounds and cuts across their whole body. Many of which seem ancient in origin. | %name% is marked with wounds, many of which are fatal but have been carefully stitched shut or cauterized - suggesting that at some point, someone cared for this poor fark after death. Who the caretaker was will forever be a mystery however. | This one seems a little older than most, with barely any forms of battle damage across its carcass. Maybe this one died in a peaceful manner? Such things are rare in this world. | This one bares little evidence of a violent death, save for the noose marks around its throat. | With the rampant war and famile across the land, corpses like %name% turn up in droves these days. Mass graves remain uncovered, graveyards barely watched over. Perfect marketplaces to hone the dark arts. | The war of many names created a treaure trove of unliving recruits for necromancers. %name% is one such product of the conflict, seeminly a little more astute and reactive to orders than the average corpse - not that expectations are set very high or anything... | This one was bound and thrown into a river, however the main cause of death seems to be the dozens of arrows pocked across its body. The work of poachers, bored brigands or a vengeful feud come to an end.}{ Don't let the exterior fool you, when fresh game is involved %name% acts with sudden alacrity unbecoming their form. | The presence of anything living will drive this animal into a frenzy, no matter the size. | This corpse also comes with a small satchel of rusted coins, which are going to waste in their current state. You are sure it won't miss them anyway... | %name% lazily swings a rusted shortsword around as they plod aimlessly. | %name% is a fitting name, don't you think? It captures the struggle of this creature well. | While undead, these creatures are more like wild animals than brutal killers. | You poke %name% on what remains of its arm. It turns to look at you, then moves past you to chase a stray dog. You like this one. | %name% is still covered in clods of earth, sand and what else. This also gives you an idea... | The lifeless stare still takes some getting used to. The harder you look the more it feels like something is still in there. Something still human...} {You wonder how long it would take to teach this corpse to best a knight in battle. On second thoughts you aren't sure if you have that much time. | A victim of violence, %name% seems eager to continue the cycle of suffering. Perfect. | While clumsy, this create will make a fine addition to any collector looking to bulk out their macabre hobby. | You get the impression %name% would've been an interesting person to know when they were alive. Oh well. | A victim of murder, lyncing or witchcraft, maybe %name% was just in the wrong place at the wrong time? | %name% almost seems to enjoy their new existance in unlife. | After all, who needs tiring muscles, decent pay and moments of sheer panic? Not this one. | Weathered and beaten, this one will make a fine addition to the collection. | Sometimes you feel guilty to treat these creatures as personal servants.} {Despite everything, the body is willing and the flesh is weak. But you get the impression this won't be a problem. | You jokingly hand the corpse a contract, and it looks at the parchment with some familiarity... | While cheap labour, you really hope you don't need to scrub out any armour it might end up wearing. | You push %name% and it manages to stay standing, which is more impressive than it sounds by walking corpse standards. | But with sharp teeth like that, who needs weapons? | %name% drops to their knees and attempts to eat the critters crawling in the dirt. This will be a long and fruitful relationship. | If anything, %name% will make a decent pack mule for all the things you don't want to carry. | The poor thing looks hungry. | On second thought, maybe %name% isn't memorable enough. Surely you can do better...'}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_honour_guard.Name
    {
        en = "Ancient Honour Guard"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_honour_guard.BackgroundDescription
    {
        en = "Though lacking in durability, this skeleton champion compensates with agility and precision, darting through the fray with an otherworldly grace. Its movements are fluid yet purposeful, guided by the instincts of a warrior long honed in the crucible of conflict."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_honour_guard.GoodEnding
    {
        en = "As the final echoes of battle faded into the night, %name% stood amidst the carnage, its bones weary yet unbroken. No longer a puppet to the whims of darkness, but a guardian of the fractured realm it once sought to conquer. With a solemn reverence, it laid down its weapons, a silent oath sworn to never again sow the seeds of chaos. As dawn kissed the horizon with hues of hope, %name% took its final bow, not in defeat, but in the quiet victory of a soul reborn. And so, in the tapestry of legends, the tale of %name% shall endure not as a harbinger of fear, but as a testament to the boundless potential of redemption—a reminder that even the coldest of hearts can thaw beneath the warmth of forgiveness."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_honour_guard.BadEnding
    {
        en = "In the dying embers of twilight, %name%, consumed by the darkness that once fueled its existence, succumbed to the allure of power. With malevolent glee, it unleashed unspeakable horrors upon the land, its skeletal visage twisted into a mockery of its former self. The realm, now ensnared in the grip of eternal night, trembled beneath the weight of its tyranny, as the once-heroic figure became a harbinger of despair, forever damned to roam the shadows as a grim specter of destruction."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_legionary.Name
    {
        en = "Ancient Legionary"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_legionary.BackgroundDescription
    {
        en = "The skeleton of a long dead warrior. Though its form lacks the flesh and sinew of the living, its combat prowess is unmatched, a testament to the discipline and training of its former life."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_legionary.GoodEnding
    {
        en = "In the hushed aftermath of battle, the once-ferocious %name% found itself standing amidst the remnants of chaos, its bones now adorned not with the stains of blood, but with the grace of newfound purpose. With each clatter of its skeletal frame, it echoed a melody of redemption, a symphony of resilience rising from the ashes of strife. As the sun dipped below the horizon, casting its golden hues upon the scarred landscape, %name% knelt, its bony fingers gently tracing the earth. In that moment of quiet reflection, it vowed not to be defined by its past of darkness, but to embrace a future illuminated by the guiding light of honor and compassion. And so, with each step forward, %name% embarked on a journey not of conquest, but of healing—a testament to the enduring power of redemption in a world where even the bleakest souls can find their way home."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ancient_legionary.BadEnding
    {
        en = "Time went on, unending as it is for those that are no longer bound to the mortal coil. Eventually %name% found themselves victim to a holy crusade, aimed at those uniquely afflicted with undeath. As the battle's fury reached its crescendo, %name% fought on with reckless abandon, heedless of the toll exacted upon its brittle form. With each strike, bone shattered and splintered, until it lay broken and defeated upon the blood-soaked earth. Its demise served as a grim testament to the folly of pride, a cautionary tale etched in the crimson stains of hubris, destined to be recounted by future generations as a warning against the arrogance of the fallen."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_banshee.Name
    {
        en = "Winselmutter"
        ru = "Винзельмуттер"
    }
    // context: ::SSU.Strings.ssu_necro_banshee.BackgroundDescription
    {
        en = "Winselmutters are spectral entities, known for their mournful wails and chilling presence. With flowing hair and pale features, they are said to appear near places of impending death or to herald the passing of individuals from prominent families. Legends speak of their supernatural abilities to foresee tragedy and lament the departure of souls from the mortal realm, their haunting cries echoing through the night as omens of impending doom."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_banshee.GoodEnding
    {
        en = "Having embraced the light of forgiveness, %name% found solace in letting go of its earthly attachments and embracing the peace of the afterlife. Through acts of redemption and reconciliation, it resolved the unfinished business that tethered it to the mortal realm, allowing its spirit to ascend to a higher plane of existence. As it faded into the radiant glow of transcendence, %name% left behind a legacy of healing and forgiveness, a testament to the power of love and redemption to conquer even the darkest shadows."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_banshee.BadEnding
    {
        en = "Freed from the confines of its mortal coil, %name% wandered aimlessly through the ethereal plane, its essence consumed by bitterness and rage. Unable to find peace in the afterlife, it became a vengeful spirit, wreaking havoc upon the living in a futile attempt to assuage its own suffering. As its spectral form grew ever more twisted by the darkness that consumed it, %name%'s existence became a tragic tale of unending torment, a warning to all who would dare defy the natural order of life and death."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_banshee.Text
    {
        en = "{Once a lost soul wandering the misty realms between worlds, %name% now serves as a spectral sentinel, forever bound to this earthly plane by an ancient curse. | The true identity of %name% remains shrouded in the whispers of the beyond, lost amidst the echoes of forgotten tombs and forgotten lives. | This ethereal entity bears the scars of a violent demise, its spectral form forever haunted by the echoes of its untimely end. | Despite its otherworldly nature, %name% moves with an eerie grace, its ghostly form gliding silently through the shadows. | In the realm of the living, %name% is a silent watcher, its ghostly presence barely perceptible as it drifts through the mortal world. | Beneath its translucent veil, %name% harbors a boundless hunger, its spectral essence yearning for the warmth of life that it can never again possess.}{ Though death has claimed its mortal frame, %name% lingers on, an ethereal remnant of a life long past. | Trapped between realms, %name% exists in a state of perpetual unrest, forever tormented by the memories of its former existence. | In death, %name% has become a harbinger of whispers and shadows, a spectral guardian of secrets lost to the sands of time. | From the shadowy depths of forgotten crypts, %name% emerges as a specter of the night, its form bound to this world by ancient sorceries. | Lost to the annals of history, %name% drifts through the veil between worlds, a ghostly remnant of a bygone era. | In the darkness of the tomb, %name% found its eternal rest disturbed, condemned to wander the mortal realm as a restless spirit.}{ Though its corporeal form may have faded, %name% endures as a spectral wraith, its ethereal presence haunting the desolate halls of its final resting place. | In death, %name% has become an echo of the past, a ghostly apparition doomed to forever roam the earth in search of peace. | Bound by the chains of its own sorrow, %name% wanders the haunted corridors of the world, a ghostly visage forever trapped in the grip of its own torment. | Driven by a thirst for vengeance or perhaps a longing for closure, %name% roams the earth as a restless spirit, its ethereal form a testament to the fragility of mortal life. | In the stillness of the night, %name% walks among the living, a ghostly presence that lingers on the edge of perception, a whisper in the darkness. | Though it may be forgotten by the passage of time, %name% endures as a spectral guardian, its silent vigil a testament to the enduring power of the human spirit. | Once a soul lost to the depths of the underworld, %name% now wanders the mortal realm as a spectral remnant of its former self. | Forgotten by time, %name% exists as a shadowy echo of the past, its ethereal form a haunting reminder of lives long gone. | In death, %name% found neither rest nor solace, condemned to wander the earth as a restless spirit bound by the chains of its own sorrow.}{ Drifting through the veil between worlds, %name% is a silent watcher, its ghostly form a fleeting glimpse of a world beyond mortal comprehension. | Haunted by the memories of its former existence, %name% exists in a state of perpetual unrest, its ethereal presence a haunting reminder of the fragility of life. | In the darkness of the night, %name% walks among the living, a ghostly apparition that lingers on the edge of perception, a whisper in the wind. | Though its mortal form may have perished, %name% endures as a spectral guardian, its ethereal vigil a testament to the enduring power of the human spirit. | Bound by the chains of its own sorrow, %name% wanders the earth as a restless spirit, its ghostly presence a reminder of the depths of despair. | In death, %name% has become a harbinger of whispers and shadows, a silent watcher condemned to roam the earth for all eternity.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_priest.Name
    {
        en = "Embalmed Priest"
        ru = "Бальзамированный жрец"
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_priest.BackgroundDescription
    {
        en = "Within the shadowed confines of a long-forgotten temple lay a resplendant figure, its decrepit form draped in tattered vestments and jewellery of a bygone era. The humming of dreadful magics swirl around this spectral figure, though before it can be brought to bear against you, words of power roll of your tongue. Now, your magic has bound its soul to your will, the previous consciousness fading into obscurity like the dimming embers of a forgotten flame."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_priest.GoodEnding
    {
        en = "As the desert winds whisper tales of forgotten kings and lost tombs, %name% stands sentinel amidst the sands, its form bathed in the golden glow of redemption. With each passing moment, it sheds the shackles of its cursed existence, emerging not as a harbinger of dread, but as a guardian of ancient wisdom and protector of sacred lands. In the annals of time, %name%'s legacy endures not as a curse to be feared, but as a beacon of hope—a reminder that even in death, the spark of life and love can never truly be extinguished."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_priest.BadEnding
    {
        en = "%name% continues to wander to a world it no longer recognizes—a realm devoid of the reverence it once commanded. Cursed to wander the earth as a specter of vengeance, it unleashes its wrath upon unsuspecting travelers, sowing chaos and despair with each step. Forever bound by the chains of its own bitterness, %name%'s legacy is one of sorrow and regret, a cautionary tale of the dangers of clinging to the past at the expense of embracing the present."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_priest.Tooltip
    {
        en = "Curses the attacker on death"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_slave.Name
    {
        en = "Embalmed Slave"
        ru = "Бальзамированный раб"
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_slave.BackgroundDescription
    {
        en = "A preserved corpse created using long lost methodology. There are rumours about a terrible curse come their final rest, hopefully that's all they are."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_slave.GoodEnding
    {
        en = "Amidst the crumbling ruins of a forgotten empire, %name% awakens from its slumber, its eyes alight with the fire of ancient knowledge long suppressed. With each step forward, it carries not the weight of curses past, but the wisdom of centuries untold, a beacon guiding lost souls towards the path of enlightenment. In the tapestry of history, %name%'s story is not one of lamentation, but of triumph—a testament to the resilience of the human spirit to rise from the ashes of oblivion and illuminate the world with the light of understanding."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_slave.BadEnding
    {
        en = "Freed from its age-old slumber, %name% continues on with a hunger that knows no bounds—a craving not for sustenance, but for the souls of the living. With each victim claimed, it grows stronger, its withered form pulsating with unholy energy. As terror grips the land, %name%'s name becomes synonymous with fear, its reign of terror casting a shadow over the sands of time for eternity, a grim reminder of the consequences of tampering with forces beyond mortal comprehension."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_soldier.Name
    {
        en = "Embalmed Soldier"
        ru = "Бальзамированный солдат"
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_soldier.BackgroundDescription
    {
        en = "Guarding the sacred tombs of antiquity are the rank and file of the Embalmed, their skeletal forms enshrouded in the remnants of ancient armor and wielding weapons long since dulled by time. Legends weave tales of a malevolent curse that lingers upon these spectral sentinels, cursing any who dare defy their eternal vigil."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_soldier.GoodEnding
    {
        en = "As the sands of time settle, %name%, once bound by curses and forgotten by the world, finds redemption in the embrace of light. With each bandage unwound, revealing not the decay of flesh, but the radiance of a soul reborn, it steps forth from the shadows of the tomb into the dawn of a new era. No longer a relic of a bygone age, but a guardian of wisdom and keeper of secrets, %name%'s journey transcends the confines of mortality, a testament to the enduring power of the human spirit to defy the ravages of time and find eternal peace."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_embalmbed_soldier.BadEnding
    {
        en = "Awoken from its eternal rest by your hands, %name% continued on with a thirst for vengeance burning in its ancient heart. With curses whispered upon the winds, it stalks the descendants of those who disturbed its tomb, wreaking havoc upon their lives with cruel and merciless intent. In the end, %name%'s wrath knews no bounds, leaving naught but devastation in its wake—a grim testament to the dangers of awakening the wrath of the dead and the folly of tampering with forces beyond mortal ken."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_fallen_hero.BackgroundDescription
    {
        en = "Once a valiant knight sworn to defend their house, Fallen Heroes are victim to a dark magic that twisted their noble spirit into something unholy. Bound by your will, it now roams the land clad in tarnished armor, a haunting echo of its former self. Though memories of its past life linger in the recesses of its decayed mind, the reanimated knight is driven by an insatiable hunger for flesh, forever torn between its lingering sense of duty and the primal urges now given."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_fallen_hero.GoodEnding
    {
        en = "Despite its cursed existence, %name% found redemption in an unexpected act of heroism. In a pivotal moment of clarity, memories of its former life as a noble knight flooded back, stirring a long-forgotten sense of duty and honor. With newfound purpose, %name% valiantly defended a village besieged by Greenskins, laying down its undead life to protect the innocent. In the aftermath, its soul found peace, released from the shackles of undeath as a reward for its selfless sacrifice."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_fallen_hero.BadEnding
    {
        en = "Consumed by the insatiable hunger that gnawed at its rotting flesh, %name% descended further into darkness, its once-glorious armor now tarnished by decay and despair. With each passing day, its mind grew more clouded, driven solely by the primal urge to feed on the living. In a twisted parody of its former chivalry, %name% became a terror on the battlefield, slaughtering indiscriminately in a futile attempt to satiate its endless hunger. Hunted by those it once swore to protect, %name% met its end in a blaze of glory, its legacy forever tainted by the darkness that consumed it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost.Name
    {
        en = "Geist"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost.BackgroundDescription
    {
        en = "Lingering between the realms of the living and the dead, Geists are spirits bound to the mortal realm by unfinished business or unresolved emotions. Often appearing as ethereal apparitions, they retain a connection to the world they once inhabited, haunting the places of their past or the individuals tied to their fate."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost.GoodEnding
    {
        en = "Guided by the gentle whispers of benevolent spirits, %name% embarked on a journey of self-discovery and enlightenment. Through acts of kindness and compassion, it learned to transcend the pain of its past and embrace the boundless possibilities of the afterlife. As it ascended to a realm of eternal peace and serenity, %name% became a beacon of hope for lost souls, offering guidance and solace to those who still wandered the mortal realm. In the annals of eternity, its presence shone as a testament to the enduring power of love and compassion to overcome the trials of existence."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost.BadEnding
    {
        en = "Trapped in a realm between the living and the dead, %name% lingers in eternal torment, its spectral form twisted by the weight of unresolved anguish. Haunting the halls of its former abode, it became a malevolent force, feeding off the fear it instills in the hearts of the living. As its presence grew more malevolent with each passing day, %name%'s legacy became one of perpetual despair, a grim reminder of the dangers of lingering in the realm of the living long after one's time has passed."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper.Name
    {
        en = "Lorekeeper"
        ru = "Хранитель знаний"
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper.BackgroundDescription
    {
        en = "Once a respected librarian in a grand archive of knowledge, the Lorekeeper's existence was forever changed by a dark and ancient curse. In life, they were known for their insatiable thirst for knowledge and their unwavering dedication to preserving the accumulated wisdom of ages past. However, their obsession with forbidden tomes and arcane secrets led them down a path of no return."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper.GoodEnding
    {
        en = "Driven by their insatiable thirst for forbidden knowledge, %name% delved deeper into the darkest recesses of their buried library, relentlessly seeking to uncover the secrets of ultimate power. They became consumed by their obsession, heedless of the slippery slope that they were heading down. In their reckless pursuit, the Lorekeeper unwittingly stumbled upon a forbidden ritual hidden within the depths of the library's archives. Blinded by ambition, %name% attempted to harness the dark power, believing it would grant them the mastery they so desperately sought over undeath."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper.BadEnding
    {
        en = "In a climactic battle, %name% fought valiantly against those it swore to destroy, but they were ultimately overwhelmed by the sheer power of the opposing force. In their final moments, they made a desperate sacrifice, consuming themselves and the malevolent force within, hoping to at least destroy those allied against them. As the dust settled and the echoes of battle faded, %name% was nowhere to be seen, their body turned to dust. The price of their hubris. Though their name may fade into obscurity, the eventual end served as a warning to future generations of the dangers that come with unchecked ambition and the pursuit of forbidden knowledge."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper.Tooltip1
    {
        en = "[color=%positive%]+25%[/color] Experience Gain"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper.Tooltip2
    {
        en = "Makes an Ancient Scroll every 10 days if your stash has space"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper.Tooltip3
    {
        en = "Summon Screaming Skulls at the start of each turn. The amount summoned is equal to [color=%positive%]25%[/color] of your level."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper.Tooltip4
    {
        en = "The Screaming Skulls gain Hitpoints equal to the Lorekeeper's Resolve and deal damage on death equal to [color=%positive%]60-80%[/color] of their current Hitpoints."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper.Text
    {
        en = "{Once a respected librarian in a grand archive of knowledge, %name%'s existence was forever changed by a dark and ancient curse. In life, they were known for their insatiable thirst for knowledge and their unwavering dedication to preserving the accumulated wisdom of ages past. However, their obsession with forbidden tomes and arcane secrets led them down a path of no return.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.Name
    {
        en = "Necrosavant"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.BackgroundDescription
    {
        en = "In the forbidden depths of ancient tombs and cursed crypts, lurks the necrosavant, a dark and sinister entity born from the forbidden arts of necromancy. Once a mortal practitioner of dark magic, the necrosavant embraced the forbidden knowledge of raising the dead, seeking to defy the natural order and wield power over life and death itself. Through dark rituals and unholy pacts, it became an undead abomination that only survives by feasting on the blood of the living."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.GoodEnding
    {
        en = "After years of delving into dark magic and necromancy, %name% found redemption in a moment of clarity and remorse. Faced with the consequences of its twisted ambitions and the suffering it had caused, the necrosavant renounced its dark practices and sought to atone for its sins. Through acts of selflessness and compassion, it used its remaining powers to undo the harm it had wrought, restoring balance to the forces of life and death. In the end, the necrosavant sacrificed its own existence to ensure that no more harm would come from its dark arts, leaving behind a legacy of redemption and forgiveness."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.BadEnding
    {
        en = "Consumed by their insatiable thirst for blood, %name% descended further into darkness, heedless of the destruction it left in its wake. With each soul it ate and every corpse they devoured, its twisted ambitions grew ever more depraved, leaving a trail of death and despair in its wake. As their influence spread, %name% became a feared tyrant, ruling over a kingdom of the undead with an iron fist. In the end, %name%'s lust for power consumed it entirely, leaving behind nothing but a desolate wasteland where only darkness reigned supreme."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.Titles
    {
        en = "the Brutal"
        ru = "Жестокий"
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.Titles
    {
        en = "the Gruesome"
        ru = "Жуткий"
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.Titles
    {
        en = "the Bloody"
        ru = "Кровавый"
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.Titles
    {
        en = "the Vile"
        ru = "Мерзкий"
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.Titles
    {
        en = "The Leech"
        ru = "Пиявка"
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.Titles
    {
        en = "the Bat"
        ru = "Летучая мышь"
    }
    // context: ::SSU.Strings.ssu_necro_necrosavant.Text
    {
        en = "{Clothed in strange black robes, %name% appears to be more of an ambassador of the dark than a man of flesh and blood. | A curious fellow, %name% carries a slumped posture, as if he is weighted by otherworldly knowledge. | %name%'s face is hidden well inside the dark of his cowl, a crescent of yellow teeth the only notion that a man dwells within. | Not much is known about %name%, but strange rumors of sorcery and dark arts follow him. | Wherever animals mysteriously begin to die, %name% makes an appearance. | The brooches on %name%'s cloak seem to swirl and dance like midnight in a jug. | %name%'s hands are rare to see, only coming out as if to portray the feelings of his face which lies hidden deep in his hood. | %name%'s eyes could be mistaken for a cat's one day and for a blind man's the next.} {Little is known about whence he came. | From where he hails is but a mystery to most. | Some say he traveled deep into the northern foothills, returning with unspoken knowledge. | Ostensibly, the dark arts are his heritage, or so he puts on. | The man's past is kept from all. Maybe it's just uninteresting, or maybe just the opposite. | One rumor of the man says he traveled the land as a magician. | Rumors of magic surround the man, though some incredulous cynics are hardly impressed. | One rumor is that he was a conman, and another is that he's a sorcerer. You're not sure which you prefer. | With rumors of dark arts being practiced once more, the man's magical proclamation just might be true. | Some say he eats toads for breakfast and black cats for dinner.} {You ask %name% a lot of questions, but through some handwaves and nods, you realize you have forgotten his answers. Or did you ask the questions at all? | %name% produces a dove from his sleeve. An old trick that fancies no one - until it turns in the air, returning to him as a crow. | %name% has shown the ability to shoot smoke from his mouth. It's not fire, but it's close, and has people talking in hushed tones. | %name% floats a gold coin into the air. An amazing display that leaves the man too tired to attempt it again. | Predictions of the weather are common, but %name% is unusually accurate with his own. | %name% asks to read your palms. You decline. His presence alone is as close as you're willing to go. | %name% suggests that the stars are a roadmap to another world. He seems to know a lot about the heavens above. | %name% suggests that the heavens above are in fact just endless streams of beings, continuing on for eons. What a jest! | %name% points to one star in the sky and seems to suggest that is where he came from. You don't ask for a clarification on the matter.}"
        ru = "{Облачённый в странные чёрные одеяния, %name% кажется скорее посланцем тьмы, чем человеком из плоти и крови. | Странный тип: %name% ходит сгорбившись, словно его тяготит знание из иного мира. | Лицо %name% надёжно скрыто в темноте капюшона; полумесяц жёлтых зубов — единственное свидетельство того, что внутри обитает человек. | О %name% известно немного, но за ним следуют странные слухи о колдовстве и тёмных искусствах. | Где бы животные таинственно ни начинали умирать, там появляется %name%. | Броши на плаще %name% словно кружатся и пляшут, как полночь в кувшине. | Руки %name% видны редко: они появляются лишь затем, чтобы изобразить чувства лица, скрытого глубоко под капюшоном. | Глаза %name% однажды можно принять за кошачьи, а на следующий день — за глаза слепца.} {О его происхождении известно мало. | Откуда он родом — загадка почти для всех. | Говорят, он забирался глубоко в северные предгорья и вернулся с невыразимым знанием. | По-видимому, тёмные искусства — его наследие, или, по крайней мере, он так себя подаёт. | Прошлое этого человека скрыто от всех. Может, оно просто скучно, а может, ровно наоборот. | Один слух гласит, что он странствовал по земле как фокусник. | Вокруг него витают слухи о магии, хотя некоторых недоверчивых скептиков этим не пронять. | Один слух говорит, что он был мошенником, другой — что он колдун. Не знаете, какой вам больше по душе. | Раз уж о тёмных искусствах снова ходят слухи, заявления этого человека о магии вполне могут быть правдой. | Говорят, на завтрак он ест жаб, а на ужин — чёрных кошек.} {Вы задаёте %name% множество вопросов, но из-за каких-то взмахов рукой и кивков понимаете, что забыли его ответы. Или вы вообще их задавали? | %name% вытаскивает из рукава голубя. Старый фокус, который никого не впечатляет, — пока голубь не переворачивается в воздухе и не возвращается к нему вороном. | %name% продемонстрировал умение выпускать дым изо рта. Это не огонь, но близко к тому, и люди говорят об этом шёпотом. | %name% заставляет золотую монету парить в воздухе. Удивительное представление, после которого он слишком измотан, чтобы повторить его. | Предсказывать погоду — дело обычное, но %name% необычайно точен в своих прогнозах. | %name% просит погадать вам по ладоням. Вы отказываетесь. Одного его присутствия с вас достаточно. | %name% утверждает, что звёзды — это карта путей в иной мир. Кажется, он много знает о небесах. | %name% полагает, что небеса на самом деле — бесконечные потоки существ, сменяющих друг друга на протяжении эонов. Что за шутка! | %name% указывает на одну звезду в небе и, кажется, намекает, что явился оттуда. Вы не просите уточнить.}"
    }
    // context: ::SSU.Strings.ssu_necro_skeledog.Name
    {
        en = "Höllenhund"
        ru = "Хёлленхунд"
    }
    // context: ::SSU.Strings.ssu_necro_skeledog.BackgroundDescription
    {
        en = "In the outskirts of unfortunate villages prowls the Höllenhund. Its skeletal frame, adorned with remnants of decaying flesh and jagged bone, exudes an aura of malevolence and dread. With glowing eyes that pierce through the shadows, it traverses the nearby surroundings, ever vigilant in its hunt for lost souls and wayward spirits. It's definitely a good boy!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_skeledog.GoodEnding
    {
        en = "In the heart of a nearby battlesite, %name%, found redemption in an unexpected act of compassion. Moved by the plight of a lost soul, it offered guidance and protection, leading the wayward spirit towards the light of salvation. As %name% escorted the soul to its final rest, a profound sense of peace washed over it, dispelling the darkness and illuminating the path to redemption. Transformed by its selfless act, %name% was granted absolution, its spectral form fading into the ether as it found peace in the knowledge that it had helped a soul find its way home."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_skeledog.BadEnding
    {
        en = "Consumed by the darkness inside it's soul, %name% succumbed to the allure of those primal instincts, becoming a relentless predator of lost souls and wayward spirits. With each passing moment, its hunger for power grew insatiable, driving it to unleash chaos and destruction upon the realm. As %name%'s reign of terror spread, fear gripped the hearts of all who dwelled in the country, their cries of anguish echoing through the shadows as they fell prey to the relentless hunter. In the end, the %name% became a malevolent force of darkness, forever condemned to roam the world as a harbinger of doom and despair."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_skeledog.Text
    {
        en = "{Where %name% originally comes from is a mystery - their orginal name has been lost to time or washed away on an ancient gravestone far, far away. | Who this creature one was matters little. They serve and obey. That is all that matters. | This one is marked with cuts and nail marks, and still surprisingly fresh. | Come rain, snow or sandstorm %name% happily goes where they please. A truely free soul in a world of toil and dispair. If the world had more people like %name%, it would be a much better place. | This one is marked with stab wounds and cuts across their whole body. Many of which seem ancient in origin. | %name% is marked with wounds, many of which are fatal but have been carefully stitched shut or cauterized - suggesting that at some point, someone cared for this poor fark after death. Who the caretaker was will forever be a mystery however. | This one seems a little older than most, with barely any forms of battle damage across its carcass. Maybe this one died in a peaceful manner? Such things are rare in this world. | This one bares little evidence of a violent death, save for the noose marks around its throat. | With the rampant war and famile across the land, corpses like %name% turn up in droves these days. Mass graves remain uncovered, graveyards barely watched over. Perfect marketplaces to hone the dark arts. | The war of many names created a treaure trove of unliving recruits for necromancers. %name% is one such product of the conflict, seeminly a little more astute and reactive to orders than the average corpse - not that expectations are set very high or anything... | This one was bound and thrown into a river, however the main cause of death seems to be the dozens of arrows pocked across its body. The work of poachers, bored brigands or a vengeful feud come to an end.}{ Don't let the exterior fool you, when fresh game is involved %name% acts with sudden alacrity unbecoming their form. | The presence of anything living will drive this animal into a frenzy, no matter the size. | This corpse also comes with a small satchel of rusted coins, which are going to waste in their current state. You are sure it won't miss them anyway... | %name% lazily swings a rusted shortsword around as they plod aimlessly. | %name% is a fitting name, don't you think? It captures the struggle of this creature well. | While undead, these creatures are more like wild animals than brutal killers. | You poke %name% on what remains of its arm. It turns to look at you, then moves past you to chase a stray dog. You like this one. | %name% is still covered in clods of earth, sand and what else. This also gives you an idea... | The lifeless stare still takes some getting used to. The harder you look the more it feels like something is still in there. Something still human...} {You wonder how long it would take to teach this corpse to best a knight in battle. On second thoughts you aren't sure if you have that much time. | A victim of violence, %name% seems eager to continue the cycle of suffering. Perfect. | While clumsy, this create will make a fine addition to any collector looking to bulk out their macabre hobby. | You get the impression %name% would've been an interesting person to know when they were alive. Oh well. | A victim of murder, lyncing or witchcraft, maybe %name% was just in the wrong place at the wrong time? | %name% almost seems to enjoy their new existance in unlife. | After all, who needs tiring muscles, decent pay and moments of sheer panic? Not this one. | Weathered and beaten, this one will make a fine addition to the collection. | Sometimes you feel guilty to treat these creatures as personal servants.} {Despite everything, the body is willing and the flesh is weak. But you get the impression this won't be a problem. | You jokingly hand the corpse a contract, and it looks at the parchment with some familiarity... | While cheap labour, you really hope you don't need to scrub out any armour it might end up wearing. | You push %name% and it manages to stay standing, which is more impressive than it sounds by walking corpse standards. | But with sharp teeth like that, who needs weapons? | %name% drops to their knees and attempts to eat the critters crawling in the dirt. This will be a long and fruitful relationship. | If anything, %name% will make a decent pack mule for all the things you don't want to carry. | The poor thing looks hungry. | On second thought, maybe %name% isn't memorable enough. Surely you can do better...'}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_zombie.BackgroundDescription
    {
        en = "A corpse in varying forms of decay. While slow on the uptake, it makes for a frightning opponent to most. You can also pick any name you like!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_zombie.GoodEnding
    {
        en = "Despite its undead nature, %name% experienced a flicker of humanity amidst the decay and despair. Through a series of unlikely events, it formed a connection with a compassionate individual who saw beyond its rotting exterior. Through patience and kindness, this person helped %name% regain fragments of its former self, reminding it of the warmth of friendship and the value of empathy. In time, the zombie's violent urges waned, replaced by a sense of purpose and belonging. Together with its newfound friend, %name% embarked on a journey of redemption, seeking to make amends for the harm it caused in its mindless state."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_zombie.BadEnding
    {
        en = "There is no beginning or end for %name%. Like any feral animal, they simply wander around—occasionally following hordes of like-minded dead, continually being adopted by new masters, slain, only to rise again and wander some more. %name% repeats this cycle until one day the blow will be fatal. Is this a curse or a blessing? To cheat death in such a manner, many would kill for. But %name% does not care. There is only hunger."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sellsword_background.Name
    {
        en = "Veteran Sellsword"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sellsword_background.BackgroundDescription
    {
        en = "Sellswords are expensive, but a life of warfare has forged them into skilled fighters."
        ru = "Наёмники дороги, но жизнь, полная войны, выковала из них умелых бойцов."
    }
    // context: ::SSU.Strings.ssu_sellsword_background.GoodEnding
    {
        en = "%name% the sellsword left the %companyname% and started his own mercenary company. As far as you know, it's a very successful venture and he often buddies up with the men of the %companyname% to work together."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sellsword_background.BadEnding
    {
        en = "%name% left the %companyname% and started his own competing company. The two companies clashed on opposite sides of a battle between nobles. The sellsword died when a mercenary from the %companyname% stove his head in with a hedge knight's helmet."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sellsword_background.Text
    {
        en = "{%fullname%'s worked as a sellsword since his father handed down his equipment. | %fullname% can't remember a time when he wasn't a sword for hire. | As a mercenary, %fullname% has never had to look long for work. | The literate talk about letting loose the dogs of war. %fullname% is one such hound. | In war, there is death and profit. %fullname% causes the former to earn the latter. | There has never been a better time for mercenaries like %name% to earn a crown or two. | After his wife ran off with his children, an angry %name% made a steady career as a nasty sellsword. | A decade ago %name% lost everything in a fire. He's been working as a sellsword ever since. | %name% always had the mind for violence and has pursued a long career as a sellsword. | Once dirt poor, %name% has earned a very tidy sum over the years as a sellsword. | %fullname% prefers to keep for himself whence he came, but his reputation as a sword for hire speaks for itself.} {Well experienced, he has traveled in the company of many outfits in his time. | Military campaigns are but notches in his belt. | From work as a lord's bodyguard to being an enforcer for a skeevy merchant, %name% has seen it all. | He once made a living off slaying the wild beasts that encroach on human settlements. | With a grim grin, he boasts he has slain all manner of living creatures. | Through plenty of use, the mercenary has learned a thing or two about weapons you didn't even know existed. | The sellsword is counting how many he has slain to this day and he appears to not be stopping any time soon. | With a sword and shield in hand, the mercenary appears to do what he does best for a living.} {The man is no stranger to the fields of battle. | The man is no stranger to the cruelties of war. | He is used to the harsh realities of mercenary life. | He is said to be a reliable cog in any shield wall. | Some say he can hold a battle line as well as an oak tree. | Rumors abound that the man enjoys the sight of blood. | Without shame, he takes an uneasy pleasure in the misery of others on the battlefield. | Strangely, he seldom joins others around the campfire, instead keeping to himself. | The man loves to tell a good tale about how he killed this thing or that. | Given a chance, the man is quick to showcase a wide variety of fighting styles.} {As long as you have the coin, %name% is yours to command. | A true mercenary, %name% will fight anyone for the right price. | Displaying some fine swordsmanship, %name% says he can run any man through. | With but a hint of a nod, %name% agrees to join you if you have the crowns. | Excited for an opportunity to earn coin, %name% knocks his mug on the table.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_effect_strong.Name
    {
        en = "Sprayed with Acid"
        ru = "Облит кислотой"
    }
    // context: ::SSU.Strings.ssu_acid_effect_strong.Text
    {
        en = "This character's armor has been sprayed with a Stollwurm's acidic blood, which is now slowly eating away at it for another [color=%negative%]{1}[/color] turn(s)."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_effect_strong.Tooltip1
    {
        en = "[color=%negative%]25%[/color] of head armor is lost each turn"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_effect_strong.Tooltip2
    {
        en = "[color=%negative%]25%[/color] of body armor is lost each turn"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_acid_effect_strong.Log
    {
        en = "{1}'s body has been sprayed with acid"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adrenaline_consequential_effect.Text
    {
        en = "Go, go, go! This character has an adrenaline rush and will present destructive power."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adrenaline_consequential_effect.Tooltip1
    {
        en = "[color=%positive%] +5 [/color] Melee Skill"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adrenaline_consequential_effect.Tooltip2
    {
        en = "[color=%positive%] +5% [/color] Damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adrenaline_consequential_effect.Tooltip3
    {
        en = "[color=%positive%]6[/color] Fatigue Recovery"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_adrenaline_consequential_effect.Tooltip4
    {
        en = "Makes enemies [color=%positive%]25%[/color] more likely to target you"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_alp_effect.Name
    {
        en = "Sequence: Alp"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_alp_effect.Description
    {
        en = "This character's eyes have mutated to see through the night as if it were day, and their skin stitches itself back together around small puncture wounds."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_alp_effect.Weak
    {
        en = "Enhanced Eye Rods: Not affected by nighttime penalties\n[color=%positive%]+1[/color] Vision"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_alp_effect.Weak
    {
        en = "Subdermal Stitching: Takes [color=%positive%]25%[/color] less damage from piercing melee attacks and [color=%positive%]50%[/color] less from piercing ranged attacks\n[color=%positive%]+10[/color] Hitpoints"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_alp_effect.Strong
    {
        en = "Levitate: Floats just above the ground, moving freely across all terrain"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_alp_effect.Strong
    {
        en = "Horrify: Can blare out a piercing, unworldly sound that distresses anyone unfortunate enough to hear it"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_armor_fatigue_recovery_effect.Name
    {
        en = "Encumbrance"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_armor_fatigue_recovery_effect.Description
    {
        en = "This character's armor's weight is reducing %their% Fatigue Recovery and Flexibility, in exchange for better protection"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_armor_fatigue_recovery_effect.Tooltip1
    {
        en = "Reduces all damage that ignores armor by [color=%positive%]{1}%[/color]."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_armor_fatigue_recovery_effect.Tooltip2
    {
        en = "[color=%negative%]-{1}[/color] Fatigue Recovery per turn."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_armor_fatigue_recovery_effect.Tooltip3
    {
        en = "[color=%negative%]-{1}[/color] Melee Skill."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_armor_fatigue_recovery_effect.Tooltip4
    {
        en = "[color=%negative%]-{1}[/color] Ranged Skill."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_armor_fatigue_recovery_effect.Tooltip5
    {
        en = "[color=%negative%]-{1}[/color] Melee Defense."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_armor_fatigue_recovery_effect.Tooltip6
    {
        en = "[color=%negative%]-{1}[/color] Ranged Defense."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_basilisk_effect.Name
    {
        en = "Sequence: Basilisk"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_basilisk_effect.Description
    {
        en = "This character strikes the way a Basilisk pecks: for the eyes, every time."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_basilisk_effect.Weak
    {
        en = "Pecking Order: [color=%positive%]+10%[/color] chance to hit the head"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_basilisk_effect.Weak
    {
        en = "Skull Splitter: [color=%positive%]+15%[/color] damage on hits to the head"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_basilisk_effect.Strong
    {
        en = "Sentry: A further [color=%positive%]+10%[/color] chance to hit the head and [color=%positive%]+15%[/color] damage on hits to the head"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_basilisk_effect.Strong
    {
        en = "Piercing Beak: Hits to the head ignore an additional [color=%positive%]10%[/color] of armor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bleeding_arrows_effect.Tooltip
    {
        en = "Inflicts a bleed on the target that does 5 damage per turn, for 2 turns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bolstered_effect.Name
    {
        en = "Bolstered"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bolstered_effect.Description
    {
        en = "This character is feeling bolstered thanks to the shield of an adjacent ally."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bolstered_effect.Tooltip1
    {
        en = "[color=%positive%]+{1}[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_bolstered_effect.Tooltip4
    {
        en = "[color=%positive%]+{1}[/color] Block"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_consecrated_effect.Name
    {
        en = "Consecrated"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_consecrated_effect.Description
    {
        en = "This character is being consecrated by holy light"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_consecrated_effect.Tooltip
    {
        en = "Seared by holy light for [color=%negative%]{1}[/color] more turns. Skeletons lose [color=%negative%]1[/color] Action Point while it lasts."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_direwolf_effect.Name
    {
        en = "Sequence: Direwolf"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_direwolf_effect.Description
    {
        en = "This character has the sinews and the bloodlust of a Direwolf. Their muscles snap back from a wasted swing, and the closer they are to death the harder they bite."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_direwolf_effect.Weak
    {
        en = "Elasticized Sinew: Attacks that miss have [color=%positive%]50%[/color] of their Fatigue cost refunded\n[color=%positive%]+10[/color] Fatigue"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_direwolf_effect.Weak
    {
        en = "Adrenaline Gland: Attacks deal additional damage equal to [color=%positive%]25%[/color] of missing Hitpoints, or [color=%positive%]50%[/color] on Legendary difficulty"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_direwolf_effect.Strong
    {
        en = "White Wolf: [color=%positive%]+10[/color] Hitpoints\n[color=%positive%]+10[/color] Fatigue\n[color=%positive%]+10[/color] Initiative\n[color=%positive%]+5[/color] Melee Skill\n[color=%positive%]+5[/color] Melee Defense"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_direwolf_effect.Strong
    {
        en = "Howl: Can let loose a howl that boosts the morale of all allies with the Direwolf Sequence within 6 tiles"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing_effect.Name
    {
        en = "Blessed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_forest_blessing_effect.Text
    {
        en = "You have been blessed with power for [color=%positive%]{1}[/color] more turn(s)."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_flail_effect.Log
    {
        en = "{1} breathes in the miasma and heals for {2} points"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_flail_effect.LogPoison
    {
        en = "{1} draws strength from the poison and heals for {2} points"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_hammer_effect.Log
    {
        en = "{1} is rooted"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fearsome_effect.Name
    {
        en = "The Dread"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fearsome_effect.Description
    {
        en = "This character has killed an enemy recently and looks dreaded. Hitting a target will greatly demoralize him. Missing the attack will waste the effect."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fearsome_effect.Tooltip
    {
        en = "Hitting a target will greatly demoralize him. Missing the attack will waste the effect."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_flaming_arrows_effect.Tooltip
    {
        en = "Deals fire damage instead of piercing damage and ignites the ground beneath the target on a hit"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fob_effect.Name
    {
        en = "Malicious Wound"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fob_effect.Tooltip1
    {
        en = "This character is bleeding profusely from recently dirty tricks or severe piercing wounds."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fob_effect.Tooltip2
    {
        en = "The threshold to receive injury is lowerd by [color=%negative%]{1}%[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fob_effect.Tooltip3
    {
        en = "[color=%negative%]-{1}%[/color] Resolve"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_freezing_arrows_effect.Tooltip
    {
        en = "Inflicts chill on targets for up to 2 turns, reducing their action points by 3 and initiative by 30."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_freezing_arrows_effect.Log
    {
        en = "{1} is chilled"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_ghoul_effect.Name
    {
        en = "Sequence: Ghoul"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_ghoul_effect.Description
    {
        en = "This character's body has mutated to regrow skin and muscle tissue much more quickly than normal and they gain the speed of nachzehrer. Deep injuries heal much faster than normal as a result. They also seem to have developed a hunger for fresh meat, but that's probably unrelated."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_ghoul_effect.Weak
    {
        en = "Rapid Tissue Growth: Injuries heal one day sooner, down to a minimum of one day\n[color=%positive%]+10[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_ghoul_effect.Weak
    {
        en = "Gruesome Feast: Gains the Gruesome Feast perk"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_ghoul_effect.Strong
    {
        en = "Skin-Flayer: A further [color=%positive%]+10[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_ghoul_effect.Strong
    {
        en = "Hyperactive Cell Growth: Heals [color=%positive%]10[/color] Hitpoints each turn and all Hitpoints after battle. Cannot heal while poisoned"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_ghoul_effect.Strong
    {
        en = "Subdermal Clotting: Takes [color=%positive%]50%[/color] less damage from Bleeding\n[color=%positive%]+10[/color] Hitpoints"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_ghoul_effect.Strong
    {
        en = "Lacerate: Gains the Lacerate perk"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_goblin_effect.Name
    {
        en = "Sequence: Goblin"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_goblin_effect.Description
    {
        en = "This character has shrunk, and gained the twitching legs and the keen eye of a Goblin in exchange."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_goblin_effect.Weak
    {
        en = "Shrunk: Gains the Tiny trait and loses Huge"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_goblin_effect.Weak
    {
        en = "Reactive Leg Muscles: Rotation and Footwork cost [color=%positive%]2[/color] Action Points and [color=%positive%]50%[/color] less Fatigue. Does not stack with other reductions\n[color=%positive%]+10[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_goblin_effect.Weak
    {
        en = "Mutated Cornea: An additional [color=%positive%]5%[/color] of damage ignores armor with ranged attacks\n[color=%positive%]+10[/color] Ranged Skill\n[color=%positive%]+10[/color] Ranged Defense"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_houndmaster_effect.Name
    {
        en = "Well Trianed Hound"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_hyena_effect.Name
    {
        en = "Sequence: Hyena"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_hyena_effect.Description
    {
        en = "This character lopes across the battlefield without tiring, and leaves wounds that refuse to close."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_hyena_effect.Weak
    {
        en = "Loping Gait: Movement builds up [color=%positive%]50%[/color] less Fatigue\n[color=%positive%]+15[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_hyena_effect.Weak
    {
        en = "Tearing Bite: Attacks that deal hitpoint damage leave the target Bleeding for [color=%positive%]5[/color] damage each turn"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_hyena_effect.Weak
    {
        en = "Subdermal Clotting: Takes [color=%positive%]50%[/color] less damage from Bleeding"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_hyena_effect.Strong
    {
        en = "Enraged: A further [color=%positive%]+15[/color] Initiative. Tearing Bite bleeds for [color=%positive%]10[/color] damage each turn instead"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_hyena_effect.Strong
    {
        en = "Run Down: Moving costs [color=%positive%]1[/color] less Action Point per tile"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_meleeskill.Log1
    {
        en = "{1} uses a feinted {2} and hits {3} (Chance: {4}, Rolled: {5})"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_meleeskill.Log2
    {
        en = "{1} uses a feinted {2} and misses {3} (Chance: {4}, Rolled: {5})"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_possessed_effect.Text1
    {
        en = "{1} by {2}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_possessed_effect.Name
    {
        en = "Possessed"
        ru = "Одержим"
    }
    // context: ::SSU.Strings.ssu_necro_ghost_possessed_effect.Text2
    {
        en = "This character has been possessed, and no longer has any control over their actions and is a puppet that has no choice but to obey a master. Wears off in [color=%negative%]{1}[/color] turn(s)."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_ghost_possessed_effect.Log
    {
        en = "{1} has been banished out of {2}'s body"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_skull_spawn_effect.Name
    {
        en = "Screaming Skulls"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_skull_spawn_effect.Description
    {
        en = "Using the power of the Black Book, at the start of each turn, the user summons Screaming Skulls equal to a third of the %their% level up to a maximum of 4 skulls."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_lorekeeper_skull_spawn_effect.Log
    {
        en = "{1} has summoned Screaming Skulls!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_legendary_dagger_effect.Log1
    {
        en = "{1} is withered"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_orc_effect.Name
    {
        en = "Sequence: Orc"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_orc_effect.Description
    {
        en = "This character has grown to the size of a greenskin, and hits and endures like one."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_orc_effect.Weak
    {
        en = "Major Growth: Gains the Huge trait and loses Tiny"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_orc_effect.Weak
    {
        en = "Shock Absorbant Wrists: [color=%positive%]+10%[/color] damage with attacks"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_orc_effect.Weak
    {
        en = "Sensory Redundancy: [color=%positive%]33%[/color] chance to resist the Dazed, Staggered, Stunned, Distracted, and Withered status effects\n[color=%positive%]+10[/color] Hitpoints"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_orc_effect.Weak
    {
        en = "Colossus: Gains the Colossus perk"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_orc_effect.Strong
    {
        en = "Warlord: A further [color=%positive%]+10%[/color] damage with attacks and [color=%positive%]+10[/color] Hitpoints"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_orc_effect.Strong
    {
        en = "Improved Limbic System: Using orc weapons no longer imposes additional Fatigue costs\n[color=%positive%]+10[/color] Fatigue"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_orc_effect.Strong
    {
        en = "Hyperactive Glands: Gains [color=%positive%]3[/color] stacks of Rage each time hitpoint damage is taken, up to [color=%positive%]15[/color], and loses one at the end of each turn. Each stack grants [color=%positive%]+1[/color] damage, Resolve and Initiative and [color=%positive%]2%[/color] less damage taken"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_phantom_strike_effect.Name
    {
        en = "Phantom Strike"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_phantom_strike_effect.Description
    {
        en = "Every arrow or bolt that hits its target is followed by a phantom strike. Each consecutive hit makes the next strike stronger, a miss starts over."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_phantom_strike_effect.Tooltip1
    {
        en = "[color=%positive%]{1}[/color] of {2} consecutive hits"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_phantom_strike_effect.Tooltip2
    {
        en = "The next phantom strike deals [color=%positive%]{1}%[/color] of the attack's damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_phantom_strike_effect.Log
    {
        en = "{1} follows up on {2} with a phantom strike for {3}% damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_poisoned_arrows_effect.Tooltip
    {
        en = "Poisons the target with Goblin poison for 3 turns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_poisoned_arrows_effect.Log
    {
        en = "{1} is poisoned"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_assistance_effect.Description
    {
        en = "This character is ready to strike any enemy within attack range that gets hit by an ally."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_assistance_effect.Tooltip
    {
        en = "Assisting attacks deal [color=%negative%]{1}%[/color] less damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_assistance_effect.Warning
    {
        en = "[color=%negative%]Does not trigger while engaged in melee or without a Two-Handed Melee Weapon[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_assistance_effect.Log
    {
        en = "{1} assists against {2}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_schrat_effect.Name
    {
        en = "Sequence: Schrat"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_schrat_effect.Description
    {
        en = "With the proper concoction, and implanting the heart of schrat into the body, the test subject can form a symbiosis with the heart, gaining the abilities and properties of a Schrat."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_schrat_effect.Weak
    {
        en = "Deep Wisdom: Gains the Bright trait and loses Dumb"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_schrat_effect.Weak
    {
        en = "Wooden Carapace: Takes [color=%positive%]75%[/color] less damage from arrows and bolts and [color=%positive%]50%[/color] less from other piercing ranged attacks, but [color=%negative%]100%[/color] more burning damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_schrat_effect.Weak
    {
        en = "Rooted Fundamentals: Immune to being knocked back or grabbed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_schrat_effect.Strong
    {
        en = "Symbiotic Seeds: Taking damage equal to [color=%positive%]15%[/color] of maximum Hitpoints or more births a miniature Schrat on an adjacent tile"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_schrat_effect.Strong
    {
        en = "Bark-skin: Can grow a wooden shield from sap-like blood"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_effect.Warning
    {
        en = "Further mutations may cause this character's genes to spiral out of control, crippling them"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_effect.LogRage
    {
        en = "{1} gains rage!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_effect.LogHeadArmor
    {
        en = "{1} regenerates {2} points of head armor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_effect.LogBodyArmor
    {
        en = "{1} regenerates {2} points of body armor"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_serpent_effect.Name
    {
        en = "Sequence: Snake"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_serpent_effect.Description
    {
        en = "This character has developed venom glands that allow them to produce poison strong enough to kill any man. Sadly they do not have the fangs of a snake or spider to deliver this venom and have to resort using piercing or cutting weapons to apply it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_serpent_effect.Weak
    {
        en = "Venom Glands: Piercing or cutting attacks poison the target\n[color=%positive%]+15[/color] Initiative\n[color=%positive%]+5[/color] Melee Skill"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_serpent_effect.Weak
    {
        en = "Mutated Circulatory System: Immune to poison effects, including those of Webknechts and Goblins"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_smackdown_effect.Name
    {
        en = "Smacked Down"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_spider_effect.Name
    {
        en = "Sequence: Spider"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_spider_effect.Description
    {
        en = "This character has grown the venom glands of a Webknecht, along with its indifference to poison and to the dark."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_spider_effect.Strong
    {
        en = "Redback: Venom Glands poison with Redback venom instead\nA further [color=%positive%]+15[/color] Initiative and [color=%positive%]+10[/color] Melee Skill"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_spider_effect.Strong
    {
        en = "Spider-Man: Can spit webs at foes to trap them"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_unhold_effect.Name
    {
        en = "Sequence: Unhold"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_unhold_effect.Description
    {
        en = "This character's body grows at an unnatural pace. Wounds close within moments, and the growths that come with it are best not asked about."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_unhold_effect.Weak
    {
        en = "Accelerated Growths: Heals [color=%positive%]5[/color] Hitpoints each turn and all Hitpoints after battle. Cannot heal while poisoned"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_unhold_effect.Weak
    {
        en = "Thick Skull: The threshold to sustain injuries on getting hit is increased by [color=%positive%]33%[/color]\n[color=%positive%]+10[/color] Hitpoints"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_unhold_effect.Weak
    {
        en = "Muscularity: Gains the Muscularity perk"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_unhold_effect.Strong
    {
        en = "Hyper-Accelerated Growths: Heals [color=%positive%]10[/color] Hitpoints each turn instead"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_unhold_effect.Strong
    {
        en = "Thick Skinned: Repairs [color=%positive%]20[/color] head and body armor each turn and all of it after battle. Cannot repair while poisoned"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_valor_effect.Name
    {
        en = "Inspired"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_valor_effect.Description
    {
        en = "I can do this for the company! This character has been inspired by just the right words, and is ready to go to his limits and beyond."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_vampire_effect.Name
    {
        en = "Sequence: Vampyre"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_vampire_effect.Description
    {
        en = "This character's body takes in the blood of others and makes it its own, closing wounds as fast as it can open them in someone else."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_vampire_effect.Weak
    {
        en = "Parasitic Blood: Heals [color=%positive%]15%[/color] of hitpoint damage inflicted on adjacent enemies that have blood\n[color=%positive%]+10[/color] Hitpoints\n[color=%positive%]+5[/color] Melee Skill"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_vampire_effect.Weak
    {
        en = "Nine Lives: Gains the Nine Lives perk"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_vampire_effect.Weak
    {
        en = "Ageless: Loses the Old trait"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_vampire_effect.Strong
    {
        en = "Necrosavant Lord: Parasitic Blood heals [color=%positive%]25%[/color] instead\nA further [color=%positive%]+20[/color] Hitpoints and [color=%positive%]+10[/color] Melee Skill"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_vampire_effect.Strong
    {
        en = "Synapse Blockage: Morale cannot fall below Steady\n[color=%positive%]+10[/color] Resolve"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_vampire_effect.Strong
    {
        en = "Darkflight: Gains the Darkflight perk"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_whipped_effect.Name
    {
        en = "Motivated!!!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_whipped_effect.Text
    {
        en = "This character just received a hurtful reminder of what they need to do for their masters. It will last for another {1} round(s)."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_whipped_effect.Tooltip1
    {
        en = "[color=%positive%]+5[/color] Melee Skill"
        ru = "[color=%positive%]+5[/color] к навыку ближнего боя"
    }
    // context: ::SSU.Strings.ssu_whipped_effect.Tooltip2
    {
        en = "[color=%positive%]+5[/color] Ranged Skill"
        ru = "[color=%positive%]+5[/color] к навыку дальнего боя"
    }
    // context: ::SSU.Strings.ssu_whipped_effect.Tooltip3
    {
        en = "[color=%positive%]+15[/color] Resolve"
        ru = "[color=%positive%]+15[/color] к решимости"
    }
    // context: ::SSU.Strings.ssu_whipped_effect.Tooltip4
    {
        en = "[color=%positive%]+15[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_whipped_effect.Tooltip5
    {
        en = "[color=%positive%]+5[/color] Melee Defense"
        ru = "[color=%positive%]+5[/color] к защите в ближнем бою"
    }
    // context: ::SSU.Strings.ssu_whipped_effect.Tooltip6
    {
        en = "[color=%positive%]+5[/color] Ranged Defense"
        ru = "[color=%positive%]+5[/color] к защите в дальнем бою"
    }
    // context: ::SSU.Strings.ssu_sequence_wurm_effect.Name
    {
        en = "Sequence: Lindwurm"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_wurm_effect.Description
    {
        en = "This character has the blood of Dragons coursing through them. It has perfected their physique, and it burns whoever spills it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_wurm_effect.Weak
    {
        en = "Descendant of Dragons: Loses negative physical traits and gains positive ones\n[color=%positive%]+15[/color] Hitpoints\n[color=%positive%]+15%[/color] damage with attacks"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_wurm_effect.Weak
    {
        en = "Caustic Blood: Adjacent attackers are sprayed with acid whenever they deal hitpoint damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_wurm_effect.Strong
    {
        en = "Stoll: A further [color=%positive%]+15[/color] Hitpoints and [color=%positive%]+15%[/color] damage with attacks"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_sequence_wurm_effect.Strong
    {
        en = "Reactive Muscle Tissue: Accumulates no Fatigue from enemy attacks, whether they hit or miss\n[color=%positive%]+10[/color] Hitpoints"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oath_effect.Name
    {
        en = "Determined"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oath_effect.Description
    {
        en = "You're now filled with DETERMINATION!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oath_effect.Tooltip1
    {
        en = "[color=%positive%]+15%[/color] Initiative"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oath_effect.Tooltip2
    {
        en = "[color=%positive%]+15%[/color] Resolve"
        ru = "[color=%positive%]+15%[/color] к решимости"
    }
    // context: ::SSU.Strings.ssu_oath_effect.Tooltip3
    {
        en = "[color=%positive%]+5%[/color] damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_missing_head_injury.Name
    {
        en = "Missing Head"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_missing_head_injury.Description
    {
        en = "Uh-oh! Looks like someone wasn't listening when we told the men of the company to 'keep their heads'. Missing a head will prevent this character from wearing helmets, biting... or speaking."
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_armor_mastery_cloth.Log1
    {
        en = "{1} sprints and is repelled"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_armor_mastery_cloth.Log2
    {
        en = "{1} sprints"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_armor_mastery_light.Tooltip1
    {
        en = "Builds up only [color=%positive%]{1}%[/color] fatigue"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_armor_mastery_light.Tooltip2
    {
        en = "[color=%negative%]This character's body and head armor are too heavy[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_armor_mastery_medium.Tooltip1
    {
        en = "additional [color=%positive%]+{1}[/color] Fatigue Recovery"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_armor_mastery_medium.Tooltip4
    {
        en = "This character's armor is too light or too heavy or their Initiative is too low to receive any bonus from this perk"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_battlerhaposdy.Tooltip1
    {
        en = "[color=%positive%]+{1}[/color] Melee Skill and Ranged Skill"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_battlerhaposdy.Tooltip3
    {
        en = "[color=%positive%]+{1}[/color] Action Point(s)"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_block.Names
    {
        en = "Skilled Blocker"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_block.Names
    {
        en = "Master Blocker"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_block.Description
    {
        en = "You are poised to block enemies' melee attack"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_block.Tooltip
    {
        en = "Receives only [color=%negative%]{1}%[/color] of a melee attack's damage on a successful block, and up to [color=%positive%]{2}%[/color] damage reduction otherwise"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_block.Log
    {
        en = "{1} blocks the attack reducing [color=%negative%]{2}%[/color] damage!"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_hack_spm.Log
    {
        en = "{1} culls the weak and regains {2} Action Points and {3} Fatigue"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_hitpoints.Tooltip
    {
        en = "Receives only [color=%positive%]{1}%[/color] of any damage"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_resolve.Log
    {
        en = "{1} rallies due to {2}"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_initiative.Tooltip
    {
        en = "First to act this round: [color=%positive%]+{1}%[/color] damage"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_bruiser.Tooltip1
    {
        en = "[color=%positive%]+{1}%[/color] Armor damage"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_bruiser.Tooltip2
    {
        en = "[color=%positive%]+{1}%[/color] Fatigue damage"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_rangedskill.Tooltip1
    {
        en = "[color=%positive%]+{1}%[/color] chance to hit the head"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_rangedskill.Tooltip2
    {
        en = "Ranged enemies killed: [color=%positive%]{1}[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_meleedefense.Tooltip1
    {
        en = "[color=%positive%]+{1}[/color] Block from Melee Defense"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_special_meleedefense.Tooltip2
    {
        en = "Adjacent allies gain up to [color=%positive%]{1}[/color] Block"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_necro_ghost_soul_eater.Log
    {
        en = "{1} feasts on the soul of {2}"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_signaturemove.Tooltip1
    {
        en = "Your next attack will build up less fatigue"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_signaturemove.Tooltip2
    {
        en = "Your next attack will deal more Melee Damage"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_signaturemove.Tooltip3
    {
        en = "Your next attack will deal more Melee Damage and has a higher hitchance"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_near_death_experience.Tooltip1
    {
        en = "[color=%positive%]+{1}[/color] Melee Skill"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_near_death_experience.Tooltip3
    {
        en = "[color=%positive%]+{1}[/color] Resolve"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_near_death_experience.Tooltip5
    {
        en = "[color=%positive%]+{1}%[/color] Damage"
        ru = ""
    }
    // context: ::SSU.Strings.perk_legend_near_death_experience.Tooltip6
    {
        en = "[color=%positive%]+{1}%[/color] Damage reduction"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_trumpcard.Tooltip1
    {
        en = "Distract them"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_trumpcard.Tooltip2
    {
        en = "Have already distracted {1}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_fallen_hero_racial.Name
    {
        en = "Champion"
        ru = "Чемпион"
    }
    // context: ::SSU.Strings.ssu_necro_ghastly_touch_racial.Log
    {
        en = "{1} withers"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_thorns_trait.Name
    {
        en = "Thorns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_dryad_thorns_trait.Log
    {
        en = "{1} reflected {2} damage back to {3} due to their thorns"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_hornet_trait.Name
    {
        en = "Glorious Agility"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_hornet_trait.Description
    {
        en = "Forged in the arenas of the south, this character has danced around man and beast alike, and is past an opponent before they can raise a hand. This fabulous lifestyle demands high pay, and should fewer than two gladiators remain in your company, your campaign ends."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_hornet_trait.Tooltip1
    {
        en = "Ignores Zones of Control"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_hornet_trait.Tooltip2
    {
        en = "Can move through enemies the same way as through allies"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_kraken_trait.Name
    {
        en = "Glorious Mastery"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_kraken_trait.Description
    {
        en = "Forged in the arenas of the south, this character has fought with every weapon the crowd ever called for, and wields each of them as if born to it. This fabulous lifestyle demands high pay, and should fewer than two gladiators remain in your company, your campaign ends."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_kraken_trait.Tooltip
    {
        en = "Knows Quick Hands and every Mastery on their perk tree, including Masteries that are added to the tree later"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_scorpion_trait.Name
    {
        en = "Glorious Venom"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_scorpion_trait.Description
    {
        en = "Forged in the arenas of the south, this character has survived every poison the pits had to offer, and learned to coat their own weapons in the worst of them. This fabulous lifestyle demands high pay, and should fewer than two gladiators remain in your company, your campaign ends."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_scorpion_trait.Tooltip1
    {
        en = "Immune to poison"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_scorpion_trait.Tooltip2
    {
        en = "Attacks that hit apply a random poison the target doesn't have yet: goblin, webknecht, redback, basilisk or zombie infection"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_wolf_trait.Name
    {
        en = "Glorious Ferocity"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_wolf_trait.Description
    {
        en = "Forged in the arenas of the south, this character has fought many a battle, and strikes again before an opponent has recovered from the last blow. This fabulous lifestyle demands high pay, and should fewer than two gladiators remain in your company, your campaign ends."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_gladiator_wolf_trait.Tooltip
    {
        en = "Attacks cost [color=%positive%]1[/color] fewer Action Point, down to a minimum of 3"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_perk_trees.Descriptions1
    {
        en = "eating brains"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_perk_trees.Name2
    {
        en = "Ancient Dead"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_perk_trees.Descriptions2
    {
        en = "delivering a boning"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_perk_trees.Name3
    {
        en = "Embalmed"
        ru = "Бальзамированные"
    }
    // context: ::SSU.Strings.ssu_necro_perk_trees.Descriptions3
    {
        en = "playing in the sand"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_perk_trees.Name4
    {
        en = "Vengeful Spirit"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_perk_trees.Descriptions4
    {
        en = "haunting the living"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_alchemy.Name
    {
        en = "Necromantic Alchemy"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_necro_alchemy.Description
    {
        en = "Someone in an undead company always knows how to brew the potions that bind the dead."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_z_cabal_perk_trees.PreserverName
    {
        en = "Preservation"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_z_cabal_perk_trees.PreserverDescriptions
    {
        en = "preserving the dead"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_z_cabal_perk_trees.PuppetMasterName
    {
        en = "Puppetry"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_z_cabal_perk_trees.PuppetMasterDescriptions
    {
        en = "pulling the strings of the dead"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_z_cabal_perk_trees.ReanimatorName
    {
        en = "Reanimation"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_z_cabal_perk_trees.ReanimatorDescriptions
    {
        en = "raising the dead"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_scenarios.Group
    {
        en = "Sellswords Updated"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_firearms.TreeName
    {
        en = "Firearm"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_firearms.TreeDescriptions
    {
        en = "firearms"
        ru = "огнестрельное оружие"
    }
    // context: ::SSU.Strings.ssu_firearms.AmmoLeft
    {
        en = "Has [color=%positive%]{1}[/color] shots left"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_firearms.AmmoNeeded
    {
        en = "[color=%negative%]Needs a non-empty bag of grapeshot or shot equipped[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_firearms.PistolsLeft
    {
        en = "Has [color=%positive%]{1}[/color] loaded pistols left"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_firearms.Range
    {
        en = "Has a range of [color=%positive%]{1}[/color] tiles on even ground, more if shooting downhill"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_firearms.HitChance
    {
        en = "Has [color={1}]{2}%[/color] chance to hit, and [color=%negative%]{3}%[/color] per tile of distance"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_firearms.HitChancePerTile
    {
        en = "Has [color=%negative%]{1}%[/color] chance to hit per tile of distance"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_firearms.TakeAim
    {
        en = "[color=%positive%]Taking aim:[/color] {1}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_firearms.Barrage
    {
        en = "Has a [color=%negative%]100%[/color] chance to Shellshock a target on a hit to the head"
        ru = "Имеет [color=%negative%]100%[/color] шанс контузить цель при попадании в голову"
    }
    // context: ::SSU.Strings.ranged_mastery_ambition.ButtonText
    {
        en = "The company lacks competent marksmen, limiting our tactical options.\nWe shall train three men to master bow, crossbow, sling or firearm and be deadly from afar!"
        ru = ""
    }
    // context: ::SSU.Strings.ranged_mastery_ambition.UIText
    {
        en = "Have 3 men with the bow, crossbow, sling or firearm mastery perk"
        ru = ""
    }
    // context: ::SSU.Strings.ranged_mastery_ambition.TooltipText
    {
        en = "Have 3 men with the bow, crossbow, sling or firearm mastery perk."
        ru = ""
    }
    // context: ::SSU.Strings.fire_handgonne_skill.Tooltip1
    {
        en = "Can hit up to 6 targets"
        ru = "Может задеть до 6 целей"
    }
    // context: ::SSU.Strings.fire_handgonne_skill.TakeAim
    {
        en = "has [color=%positive%]+1[/color] maximum range"
        ru = ""
    }
    // context: ::SSU.Strings.legend_line_them_up_skill.Description
    {
        en = "Pack the barrel with loose powder and scrap and let it tear through everything in a straight line."
        ru = ""
    }
    // context: ::SSU.Strings.legend_line_them_up_skill.Tooltip1
    {
        en = "Can hit up to [color=%positive%]{1}[/color] targets in a straight line"
        ru = ""
    }
    // context: ::SSU.Strings.legend_line_them_up_skill.TakeAim
    {
        en = "passes by allies"
        ru = ""
    }
    // context: ::SSU.Strings.large_powder_bag.Name
    {
        en = "Dense Fragmentation Bag"
        ru = ""
    }
    // context: ::SSU.Strings.large_powder_bag.Description
    {
        en = "A heavy bag of black powder packed tight with jagged scrap, used for arming blackpowder firearms. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.large_powder_bag.Tooltips
    {
        // "Handgonnes use [color=%skill%]Fire Handgonne[/color] and Arquebuses use [color=%skill%]Line Them Up[/color] while this is equipped",
        mode = "pattern"
        en = "Handgonnes use [color=%skill%]Fire Handgonne[/color] and Arquebuses use [color=%skill%]Line Them Up[/color] while this is equipped"
        ru = ""
    }
    // context: ::SSU.Strings.large_powder_bag.Tooltips
    {
        en = "Firearm skills hit a second time, but each hit deals only [color=%negative%]75%[/color] damage"
        ru = ""
    }
    // context: ::SSU.Strings.large_powder_bag.Tooltips
    {
        en = "Each attack costs the firearm [color=%negative%]3[/color] times the usual durability"
        ru = ""
    }
    // context: ::SSU.Strings.powder_bag.Name
    {
        en = "Grapeshot Bag"
        ru = ""
    }
    // context: ::SSU.Strings.powder_bag.Description
    {
        en = "A bag of black powder and loose grapeshot, used for arming blackpowder firearms. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_lead_shot.Name
    {
        en = "Lead Shot"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_lead_shot.Description
    {
        en = "A bag of lead shot and measured powder charges, used for blackpowder firearms. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_lead_shot.Tooltip1
    {
        en = "Contains shot for [color=%positive%]{1}[/color] uses"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_lead_shot.Tooltip3
    {
        // Tooltip3 = "Arquebuses use [color=%skill%]Fire Shot[/color] and Handgonnes use [color=%skill%]Fire Shell[/color] while this is equipped"
        mode = "pattern"
        en = "Arquebuses use [color=%skill%]Fire Shot[/color] and Handgonnes use [color=%skill%]Fire Shell[/color] while this is equipped"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_tungsten_shot.Name
    {
        en = "Tungsten Shot"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_tungsten_shot.Description
    {
        en = "A bag of heavier tungsten shot, used for blackpowder firearms. Comes with an experimental blackpowder formula which allows the firearm to deliver more power. Is automatically refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_tungsten_shot.Tooltips
    {
        en = "Firearm skills deal [color=%positive%]50%[/color] more damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_named_arquebus.Description
    {
        en = "A heavy firearm able to propel bullets over long distances and is effective even against heavily armored targets. This model in particular was made with precision and care which befits a true master craftsman. Requires almost a full turn to reload."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_flintlock.Name1
    {
        en = "Flintlock Pistol"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_flintlock.Name2
    {
        en = "Flintlock Pistol (Spent)"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_flintlock.Description
    {
        en = "A single light pistol that can be held in either hand. Able to propel a bullet over short distances and is effective even against heavily armored targets. With a pistol in each hand both are fired together. A spent pistol can be reloaded from a bag of grapeshot or shot, the main hand first, and is refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_flintlock.Categories
    {
        en = "Firearm, One-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_flintlocks.Name1
    {
        en = "Brace of Flintlocks"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_flintlocks.Name2
    {
        en = "Brace of Flintlocks (Spent)"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_flintlocks.Description
    {
        en = "A full brace of five light pistols, each fired once and then holstered. Able to propel bullets over short distances and is effective even against heavily armored targets. Spent pistols can be reloaded one at a time from a bag of grapeshot or shot, and all of them are refilled after each battle if you have enough ammunition."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arquebus.Name
    {
        en = "Arquebus"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arquebus.Description
    {
        en = "A heavy firearm able to propel bullets over long distances and is effective even against heavily armored targets. Loaded from a Grapeshot Bag it scatters shrapnel in a line instead. Requires almost a full turn to reload."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_arquebus.Categories
    {
        en = "Firearm, Two-Handed"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shell.Name
    {
        en = "Fire Shell"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shell.Description
    {
        en = "Point the barrel to the sky and lob a shell at the enemy. It takes its time to come down, but nothing it lands on will be able to dodge it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shell.Tooltip1
    {
        // Tooltip1 = "Hits the target tile and every tile around it, always hits and leaves those struck [color=%status%]Shellshocked[/color]",
        mode = "pattern"
        en = "Hits the target tile and every tile around it, always hits and leaves those struck [color=%status%]Shellshocked[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shell.Tooltip2
    {
        en = "Ends your turn, the shell lands at the start of your next turn"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shell.Tooltip3
    {
        en = "Makes you wait, the shell lands when your turn resumes"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shell.TakeAim
    {
        en = "hits only the target tile for [color=%positive%]twice[/color] the damage and shellshocks everyone next to it"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shell.Log1
    {
        en = "{1} fires a shell high in the air"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shell.Log2
    {
        en = "A shell impacts on the battlefield"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shot.Name
    {
        en = "Fire Shot"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shot.BothPistols
    {
        en = "Fires the pistol in each hand at the same target"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shot.Description
    {
        en = "A quick pull of the trigger to fire a single precise shot. Must be reloaded after each shot to be able to fire again."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_fire_shot.TakeAim
    {
        en = "ignores hit chance penalties from distance and blocked lines of fire, and can not go astray"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_rapid_shots.Name
    {
        en = "Rapid Shots"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_rapid_shots.Description
    {
        en = "A rapid frenzy of trigger pulling that empties every pistol still loaded into a single target, one attack for each."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_rapid_shots.Tooltip1
    {
        en = "Fires all [color=%positive%]{1}[/color] loaded pistols, each as a separate attack"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_rapid_shots.Tooltip2
    {
        en = "[color=%negative%]No loaded pistols left[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_rapid_shots.TakeAim
    {
        en = "each shot that hits pierces through to the target behind for [color=%positive%]50%[/color] damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_take_aim.Description
    {
        en = "Steady your firearm and wait for the right moment. Makes you wait your turn, or ends it if you have already waited, and improves your next firearm attack."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_take_aim.Bonuses
    {
        // "[color=%skill%]Fire Shot[/color] ignores hit chance penalties from distance and blocked lines of fire, and can not go astray",
        mode = "pattern"
        en = "[color=%skill%]Fire Shot[/color] ignores hit chance penalties from distance and blocked lines of fire, and can not go astray"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_take_aim.Bonuses
    {
        // "[color=%skill%]Line Them Up[/color] passes by allies",
        mode = "pattern"
        en = "[color=%skill%]Line Them Up[/color] passes by allies"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_take_aim.Bonuses
    {
        // "[color=%skill%]Fire Handgonne[/color] has [color=%positive%]+1[/color] maximum range",
        mode = "pattern"
        en = "[color=%skill%]Fire Handgonne[/color] has [color=%positive%]+1[/color] maximum range"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_take_aim.Bonuses
    {
        // "[color=%skill%]Fire Shell[/color] hits only the target tile for [color=%positive%]twice[/color] the damage and shellshocks everyone next to it",
        mode = "pattern"
        en = "[color=%skill%]Fire Shell[/color] hits only the target tile for [color=%positive%]twice[/color] the damage and shellshocks everyone next to it"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_take_aim.Bonuses
    {
        // "Each shot of [color=%skill%]Rapid Shots[/color] that hits pierces through to the target behind for [color=%positive%]50%[/color] damage"
        mode = "pattern"
        en = "Each shot of [color=%skill%]Rapid Shots[/color] that hits pierces through to the target behind for [color=%positive%]50%[/color] damage"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_take_aim.NeedsFirearm
    {
        en = "[color=%negative%]Requires a firearm[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_take_aim.Log
    {
        en = "{1} takes aim"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_take_aim_effect.Name
    {
        en = "Taking Aim"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_take_aim_effect.Description
    {
        en = "This character is taking careful aim. The next firearm attack is improved, after which the effect is lost. It also wears off at the end of the turn."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_z_perks_tree_special.Name
    {
        en = "Special"
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.SellswordsSpawn.Name
    {
        en = "Enable hostile Sellswords"
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.SellswordsSpawn.Description
    {
        en = "Enabled - there will be roaming groups of hostile Sellsword companies,\n\nEnabled until destroyed - there will be roaming groups of hostile Sellsword companies, but these parties will stop spawning once you defeat the Legendary Company Tower location,\n\nDisabled - standard non-hostile mercenary parties will spawn."
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.SellswordStrengthMultiplier.Name
    {
        en = "Sellsword Strength Multiplier %"
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.SellswordStrengthMultiplier.Description
    {
        en = "Affects the CR rating of the hostile SS faction, only affects new spawns, not existing parties."
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.EnableHostileSequences.Name
    {
        en = "Enable Hostile Sequences"
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.EnableHostileSequences.Description
    {
        en = "When enabled, enemies have a low chance to roll with Sequences. If they do, then they also have a chance to drop whichever one they obtain."
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.SellswordsPerk.Name
    {
        en = "Sellsword Scenario Perk"
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.SellswordsPerk.Description
    {
        en = "Choose a company perk to be added when you recruit a bro for the Sellswords Scenario.\n\nStudent by default."
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.AllLootDrops.Name
    {
        en = "All Loot Drops"
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.AllLootDrops.Description
    {
        en = "When enabled, everything killed in a battle drops its loot as if you had killed it, no matter who made the kill. This includes beasts.\n\nDisabled by default."
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.DualWieldVisuals.Name
    {
        en = "Enable SSU Dual-Wield Visuals"
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.DualWieldVisuals.Description
    {
        en = "When enabled, characters wielding a weapon in each hand hold them side by side and tilted down in battle, instead of the crossed weapons Legends uses.\n\nEnabled by default."
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.LevelUpPicks.Name
    {
        en = "Level Up Picks"
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.LevelUpPicks.Description
    {
        en = "How many attributes you can pick to raise on a level up, from 1 to 8. Has no effect while Auto Level is enabled, since that raises every attribute.\n\nDefault is 3."
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.AutoLevel.Name
    {
        en = "Enable Auto Level"
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.AutoLevel.Description
    {
        en = "When enabled, a brother who levels up gains every attribute instead of choosing three.\n\nEach attribute is rolled as it normally would be on a level up, talent stars included, and then lowered by 1. For example, a 3 star Melee Skill that would roll +4 gives +3 instead.\n\nDisabled by default."
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.FatigueRecoveryRework.Name
    {
        en = "Fatigue Recovery Rework"
        ru = ""
    }
    // context: ::SSU.Strings.mod_sellswords.FatigueRecoveryRework.Description
    {
        en = "When enabled, every character recovers 5 less Fatigue each turn than usual, plus 1 for every 10 points of their current Maximum Fatigue (after armor, weapons and other penalties). For a normal brother that is 10 plus 1 per 10 instead of a flat 15, while enemies with a higher recovery rate keep the difference. Traits, injuries, perks and effects that change Fatigue recovery still apply.\n\nEnabled by default."
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuBoxstep
    {
        en = "Boxstep"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuBoxstep
    {
        en = "\n[color=%negative%][u]Requires:[/u] Sword, Cleaver, or Two-Handed Dagger[/color]\nStrike to be somewhere else before the answer comes.\n\n[color=%passive%][u]Passive:[/u][/color]\n• After you hit with a melee attack on your turn, the next tile you move costs no Action Points and refunds the Fatigue spent on it.\n\n• The step ignores Zones of Control and is lost if it is not taken by the end of the turn.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuZornhau
    {
        en = "Zornhau"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuZornhau
    {
        en = "\n[color=%negative%][u]Requires:[/u] Sword, Cleaver, or Two-Handed Dagger[/color]\nThe forme of wrath, thrown from the shoulder with everything behind it.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Melee attacks that only hit a single target cost [color=%negative%]+2[/color] Action Points and deal [color=%positive%]double[/color] damage.\n\n• The damage is only doubled during your own turn.\n"
        ru = ""
    }
    // context: ::Const.Strings.PerkName.SsuAblauffen
    {
        en = "Ablauffen"
        ru = ""
    }
    // context: ::Const.Strings.PerkDescription.SsuAblauffen
    {
        // ::Const.Strings.PerkDescription.SsuAblauffen <- "\n[color=%negative%][u]Requires:[/u] Sword, Cleaver, or Two-Handed Dagger[/color]\nLet the blows run off your blade.\n\n[color=%passive%][u]Passive:[/u][/color]\n• If you did not move during your turn, gain [color=%status%]Riposte[/color] when the turn ends.\n";
        mode = "pattern"
        en = "\n[color=%negative%][u]Requires:[/u] Sword, Cleaver, or Two-Handed Dagger[/color]\nLet the blows run off your blade.\n\n[color=%passive%][u]Passive:[/u][/color]\n• If you did not move during your turn, gain [color=%status%]Riposte[/color] when the turn ends.\n"
        ru = ""
    }
    // context: ::SSU.Strings.perk_ssu_boxstep.Tooltip
    {
        en = "The next tile of movement this turn costs no Action Points and ignores Zones of Control"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_scenario.Name
    {
        en = "The Old Swordmaster"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_scenario.Description
    {
        en = "[p=c][img]gfx/ui/events/event_17.png[/img][/p][p]You've spent forty years chasing the rumor of a tree that weeps the water of life. Old and alone, you finally found it, and you drank. The years have left your body, but not your memory. Are there others out there with one more campaign left in them?\n\n[color=#bcad8c]The Blade:[/color] Start with a single rejuvenated swordmaster next to the grotesque tree.\n[color=#bcad8c]Old Friends:[/color] Swordmasters and Blade Dancers are found more often and cost half as much to hire, but all of them are Old. Old Blades only have the Sword, Dagger, and Cleaver weapon trees, but can learn Boxstep, Zornhau, and Ablauffen.\n[color=#bcad8c]Fighting Men:[/color] Combat backgrounds are found more often and cost 10% less to hire.\n[color=#bcad8c]A Coward's Weapon:[/color] Anyone carrying a ranged weapon is shunned and loses mood rapidly.\n[color=#bcad8c]Avatar:[/color] If your swordmaster dies, the campaign ends.[/p]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_scenario.Title
    {
        en = "the Blade"
        ru = "Клинок"
    }
    // context: ::SSU.Strings.ssu_blade_scenario.IntroMood
    {
        en = "Drank the water of life"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_scenario.RangedMood
    {
        en = "Was made to carry a coward's weapon"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_scenario.Gains
    {
        en = "{1} gains [color={2}]+{3}[/color] {4}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_scenario.Loses
    {
        en = "{1} loses [color={2}]-{3}[/color] {4}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_the_blade_background.Name
    {
        en = "The Blade"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_the_blade_background.Tooltip
    {
        en = "At all times your Initiative is reduced only by [color=%negative%]50%[/color] of your accumulated Fatigue, instead of all of it. Stacks with [color=%perk%]Relentless[/color]"
        ru = "Ваша инициатива всегда снижается только на [color=%negative%]50%[/color] накопленной усталости, а не на всю её величину. Складывается с [color=%perk%]Неумолимый[/color]"
    }
    // context: ::SSU.Strings.ssu_the_blade_background.BackgroundDescription
    {
        en = "The Blade excels in melee combat like no other. The water of the grotesque tree has washed away the toll that age had taken on %their% body."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_the_blade_background.GoodEnding
    {
        en = "The finest blade the %companyname% had ever seen, %name% never did grow old a second time. With the company at the height of its fame, the swordmaster handed the banner on, walked back into the forest where it all began, and was not seen again. In the fencing halls they still argue over whether The Blade was one %person% or three of the same name."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_the_blade_background.BadEnding
    {
        en = "A shame that %name% had to spend %their% second youth in a declining mercenary company. With the %companyname% coming apart, the swordmaster left it without a word. Some say %they% went looking for the tree again and found nothing at all. Last anyone heard, a grey-haired stranger was teaching farm children how to hold a stick properly, though %they% would not give a name."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_the_blade_background.Text
    {
        en = "{%name% fought for forty years and outlived every rival worth the name. | Forty years of duels left %name% with more scars than teeth and a name that fencing halls still whisper. | To hear the old sellswords tell it, %name% was already a legend back when they were still learning which end of the sword to hold.} {When %their% hands began to shake, the old swordmaster went looking for a story about a tree that weeps the water of life, and against all sense found it. | Too stubborn to die in a bed, %they% followed a rumor into the deep forest and came out of it without a wrinkle.} {Now %name% wants one more campaign, and the company of others who remember how it used to be done. | With steady hands and a head full of old tricks, %name% is looking for a few old friends to share one last campaign with.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_intro_event.Text1
    {
        en = "[img]gfx/ui/events/event_114.png[/img]{Forty years. Forty years of maps bought from liars, of guides who took your crowns and left in the night, of forests that all looked the same. Your knees gave out somewhere around the thirtieth. Your sword hand started to shake not long after, and a swordmaster whose hand shakes is just an old fool holding a blade.\n\nBut here it is, and it is uglier than the stories made it. A trunk of a human body runs up out of the earth like a slender tree, and where a crown should be there is a bunch of heads instead, their faces twisting from one shape to the next as if a whole crowd had been swallowed mid-scream. Whispers sift in from the trees and scratch at your ears.%SPEECH_ON%Old. Yes. Old. Here. Drink. Little. Heal. All.%SPEECH_OFF%Beneath an earthen overhang, water drips into a puddle the size of a plate. The tree, it seems, is weeping.\n\nYou take the waterskin from your belt. It has been empty since the day you bought it, kept for this and nothing else.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_intro_event.Option1
    {
        en = "Fill it. Drink it."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_intro_event.Text2
    {
        en = "[img]gfx/ui/events/event_114.png[/img]{It takes most of an hour to fill, drop by drop, until the tree stops crying. The heads lean in close to watch, and you pay them no mind. The water is cold and tastes of iron and leaf rot, yet you drink until the skin is flat.\n\nNothing happens. You laugh, because of course nothing happens, and then you sit down in the dirt and weep until darkness claims you.\n\nWhen you wake, your hands are still. You hold them out in front of you for a long time. Then you stand, and your knees don't complain, and you draw your sword and cut a falling leaf in two without thinking about it, the way you did when you were thirty.\n\nThe faces above have not changed, but you bow to them anyway.\n\nThere are others like you out there. Old swordmasters put out to pasture, drinking in taverns and telling stories nobody believes. They can't have the water, for there is none left for you to take. But maybe they still have some fight in them.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_intro_event.Option2
    {
        en = "Time to hit the road."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_old_age_event.Title
    {
        en = "During camp..."
        ru = "В лагере..."
    }
    // context: ::SSU.Strings.ssu_blade_old_age_event.Text1
    {
        // Text1 = "[img]gfx/ui/events/event_26.png[/img]{You find %first% and %second% sitting by the fire, comparing ailments. Knees first, then backs, then a long argument over which of them has the worse shoulder and who gave it to them.%SPEECH_ON%Some whelp with a flail. Twenty years ago, that was. I was faster then.%SPEECH_OFF%%first% says it without bitterness. %second% snorts.%SPEECH_ON%We were all faster then. I couldn't do now what I did back then if you paid my weight in gold. But I do know I'd have died in half the fights I've walked out of since. I hardly knew a damn thing.%SPEECH_OFF%The two go quiet for a moment. It's the sort of quiet that could turn sour, or into something better.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_26.png[/img]{You find %first% and %second% sitting by the fire, comparing ailments. Knees first, then backs, then a long argument over which of them has the worse shoulder and who gave it to them.%SPEECH_ON%Some whelp with a flail. Twenty years ago, that was. I was faster then.%SPEECH_OFF%%first% says it without bitterness. %second% snorts.%SPEECH_ON%We were all faster then. I couldn't do now what I did back then if you paid my weight in gold. But I do know I'd have died in half the fights I've walked out of since. I hardly knew a damn thing.%SPEECH_OFF%The two go quiet for a moment. It's the sort of quiet that could turn sour, or into something better.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_old_age_event.Option1
    {
        en = "Let the old-timers talk."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_old_age_event.Option2
    {
        en = "Did I ever tell you about the tree?"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_old_age_event.Text2
    {
        en = "[img]gfx/ui/events/event_26.png[/img]{You leave them to it. When you pass by again an hour later they're still talking, but the complaints have turned into stories. Every fight either of them should have lost gets told, and every one ends with the teller still here to tell it.\n\nBy the time the fire burns low, both of them are sitting a little straighter. There's not much left to fear for an old sellsword who's already counted up all the times death should have come.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_old_age_event.Text3
    {
        // Text3 = "[img]gfx/ui/events/event_26.png[/img]{You sit down with them and tell it properly. The long, hard years, the liars, and the tree with all its faces. They've heard that you drank. They hadn't heard what it cost to get there.\n\n%second% looks at your steady hands for a while.%SPEECH_ON%And there was none left.%SPEECH_OFF%You shake your head. %first% laughs first, and then all three of you are laughing.%SPEECH_ON%Good. I'd only have wasted it. Give me another few years of this and a quick end. That'll do.%SPEECH_OFF%The two are in fine spirits for days afterwards.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_26.png[/img]{You sit down with them and tell it properly. The long, hard years, the liars, and the tree with all its faces. They've heard that you drank. They hadn't heard what it cost to get there.\n\n%second% looks at your steady hands for a while.%SPEECH_ON%And there was none left.%SPEECH_OFF%You shake your head. %first% laughs first, and then all three of you are laughing.%SPEECH_ON%Good. I'd only have wasted it. Give me another few years of this and a quick end. That'll do.%SPEECH_OFF%The two are in fine spirits for days afterwards.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_old_age_event.Option3
    {
        en = "Old, and still here."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_old_age_event.Resolve
    {
        en = "Resolve"
        ru = "решимости"
    }
    // context: ::SSU.Strings.ssu_blade_old_age_event.Mood
    {
        en = "Bonded with {1}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_duel_event.Text1
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{The company has made a ring out of packs and bedrolls, and %master% is standing in the middle of it with a sword in hand, rolling a stiff shoulder. %other% stands across from %them_master%, looking a good deal less relaxed.%SPEECH_ON%Captain! Tell this one I won't break. We've been arguing about a parry for two days now, and there's only one way to settle a thing like that.%SPEECH_OFF%The rest of the company is already placing bets. They look to you to see what sort of duel this is going to be.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_duel_event.Option1
    {
        en = "Blunted blades only."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_duel_event.Option2
    {
        en = "First blood, and not a drop more."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_duel_event.Option3
    {
        en = "Save it for the enemy."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_duel_event.Text2
    {
        // Text2 = "[img]gfx/ui/events/event_05.png[/img]{They go at it with blunted practice blades until the light is gone. Nobody keeps score after the first dozen touches. %master% stops the bout again and again to show how a guard was opened, and %other% gives back a few surprises that make the old %swordsman_master% grunt and nod.\n\nBoth are bruised and both are grinning by the end of it, and both will fight a little better for it.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_05.png[/img]{They go at it with blunted practice blades until the light is gone. Nobody keeps score after the first dozen touches. %master% stops the bout again and again to show how a guard was opened, and %other% gives back a few surprises that make the old %swordsman_master% grunt and nod.\n\nBoth are bruised and both are grinning by the end of it, and both will fight a little better for it.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_duel_event.Text3
    {
        en = "[img]gfx/ui/events/event_05.png[/img]{Sharp steel makes for a short duel. The two circle for a long while, test each other twice, and then it's over in a single exchange that most of the company doesn't even see.\n\n%winner% steps back with a lowered blade. %loser% is looking at a line of red and swearing, more at the mistake than at the pain.%SPEECH_ON%There. You saw it? Good. You won't do that again.%SPEECH_OFF%%winner% learned that the old tricks still work. %loser% learned where %their_loser% guard was open, and will carry the cut and the doubt for a while.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_duel_event.Option4
    {
        en = "Well fought."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_duel_event.MeleeSkill
    {
        en = "Melee Skill"
        ru = "навыка ближнего боя"
    }
    // context: ::SSU.Strings.ssu_blade_duel_event.MeleeDefense
    {
        en = "Melee Defense"
        ru = "защиты в ближнем бою"
    }
    // context: ::SSU.Strings.ssu_blade_duel_event.Wounded
    {
        en = " suffers light wounds"
        ru = ""
    }
    // context: ::SSU.Strings.legend_swordmaster_fav_enemy_event.Text
    {
        en = "[img]gfx/ui/events/event_134.png[/img]{Word of the company has gotten around. A lean, young, and eager looking %child_enemy% is waiting in the road with a sword already drawn.%SPEECH_ON%So it's true. A whole company of relics.%SPEECH_OFF%%They_enemy% looks your swordmasters over one by one, like a buyer at a horse market. %randombrother% spits.%SPEECH_ON%Go home, whelp. Every one of these 'relics' was killing better swordsmen than you before your father was born.%SPEECH_OFF%The young prick only smiles.%SPEECH_ON%My name is %enemy%. Remember it. They tell many tales of the old masters that ride with you, but I didn't come to hear stories. I came to beat one of them, and I want %chosen%. In the glory of my name, I demand a fight to life or death!%SPEECH_OFF%Their blade comes up and points at %chosen%.\n\nYour swordmasters have all been this young and this stupid once, and they know exactly how this conversation ends. | A lean, young, and red-faced %child_enemy% is standing in the road with a sword drawn, shaking with something that isn't fear.%SPEECH_ON%Which one of you old goats is %chosen%?%SPEECH_OFF%Every head in the company turns to look at %chosen%, who squints at the youth without a flicker of recognition.%SPEECH_ON%My name is %enemy%. Twenty years ago you wintered in my mother's house. She fed you, she mended your clothes, she warmed your bed, and come spring you were gone without a word. She sat at that window until the day she died.%SPEECH_OFF%%randombrother% lets out a low whistle. %chosen% scratches %their_champion% chin and thinks about it for a long, long while.%SPEECH_ON%You'll have to narrow it down some.%SPEECH_OFF%The company howls with laughter. The young %child_enemy% does not.%SPEECH_ON%I'll narrow it down with steel, you wrinkled old lecher. In my mother's name, I demand a fight to life or death!%SPEECH_OFF%There's little doubt as to how this ends. | A lean, young %child_enemy% steps into the road ahead of the company, sword in hand, with the look of someone who has practiced this moment in front of a mirror.%SPEECH_ON%%chosen%! My name is %enemy%. Fifteen years ago, you killed my father in a duel outside the gates of %randomtown%. I was there. I watched. I've trained every day since, and today you die.%SPEECH_OFF%%chosen% looks the youth up and down.%SPEECH_ON%Outside the gates, you say. Was he the fat fark with three chins, or the one that howled as I crushed their balls with my boot?%SPEECH_OFF%%randombrother% chokes on a mouthful of water. The young %child_enemy% goes white, then red.%SPEECH_ON%He was the finest swordsman in the province!%SPEECH_OFF%%chosen% shrugs.%SPEECH_ON%Aye. They all are.%SPEECH_OFF%Their blade comes up and points at %chosen%.%SPEECH_ON%In my father's name, I demand a fight to life or death!%SPEECH_OFF%Your swordmasters have all killed somebody's father at one time or another, and they know exactly how this conversation ends.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_teaches_perk_event.Text1
    {
        // Text1 = "[img]gfx/ui/events/event_05.png[/img]{%teacher% has been watching %student% drill for most of the morning, arms folded, saying nothing. That's usually a bad sign. This time, the old %swordsman_teacher% finally grunts and walks over.%SPEECH_ON%You've got the basics. Better than the basics, and I didn't think I'd say that to anyone in this company who still has all their teeth.%SPEECH_OFF%%student% lowers %their_student% blade, not sure if that was praise.%SPEECH_ON%There are three things my own master showed me that I've never shown anyone. I'm too old to take them to the grave out of spite. I'll teach you one. One, mind you. The rest you can earn like I did.%SPEECH_OFF%%teacher% looks over at you.%SPEECH_ON%Well, captain? Which one does this one need?%SPEECH_OFF%}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_05.png[/img]{%teacher% has been watching %student% drill for most of the morning, arms folded, saying nothing. That's usually a bad sign. This time, the old %swordsman_teacher% finally grunts and walks over.%SPEECH_ON%You've got the basics. Better than the basics, and I didn't think I'd say that to anyone in this company who still has all their teeth.%SPEECH_OFF%%student% lowers %their_student% blade, not sure if that was praise.%SPEECH_ON%There are three things my own master showed me that I've never shown anyone. I'm too old to take them to the grave out of spite. I'll teach you one. One, mind you. The rest you can earn like I did.%SPEECH_OFF%%teacher% looks over at you.%SPEECH_ON%Well, captain? Which one does this one need?%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_teaches_perk_event.OptionTeach
    {
        en = "Teach %them_student% the {1}."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_teaches_perk_event.OptionDecline
    {
        en = "Not today. There's work to be done."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_teaches_perk_event.Text2
    {
        // Text2 = "[img]gfx/ui/events/event_05.png[/img]{It takes the rest of the day and most of the next. %teacher% doesn't explain much. %They_teacher% shows the movement once, slowly, then makes %student% repeat it until the light is gone, correcting a foot here and an elbow there with the flat of a practice blade.\n\nBy the second evening, %student% does it without thinking. %teacher% watches three clean repetitions in a row, nods once, and goes to find something to drink.%SPEECH_ON%Good. Now don't embarrass me with it.%SPEECH_OFF%}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_05.png[/img]{It takes the rest of the day and most of the next. %teacher% doesn't explain much. %They_teacher% shows the movement once, slowly, then makes %student% repeat it until the light is gone, correcting a foot here and an elbow there with the flat of a practice blade.\n\nBy the second evening, %student% does it without thinking. %teacher% watches three clean repetitions in a row, nods once, and goes to find something to drink.%SPEECH_ON%Good. Now don't embarrass me with it.%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_teaches_perk_event.OptionDone
    {
        en = "Now put it to good use."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_teaches_perk_event.Learns
    {
        en = "{1} learns {2}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_teaches_perk_event.MoodStudent
    {
        en = "Learned from {1}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_teaches_perk_event.MoodTeacher
    {
        en = "Has taught {1} something"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_leaves_event.Text
    {
        // Text = "[img]gfx/ui/events/event_17.png[/img]{%swordmaster% finds you before the company breaks camp. %They_swordmaster% is already packed, and sets a heavy purse down in front of you before you can ask.%SPEECH_ON%That's every crown I've got left, near enough. I didn't spend much. What's there to spend it on at our age?%SPEECH_OFF%You look at the purse, and then at %swordmaster%.%SPEECH_ON%I've listened to you tell that story about the tree more times than I can count, captain. At first I took you for a liar. Then I watched you fight. Nobody our age can move like that.%SPEECH_OFF%The old %swordsman_swordmaster% looks down at a pair of hands that have started to shake in the mornings.%SPEECH_ON%I know there was no water left for the rest of us. I know it took you forty years. I don't have forty years, but I've got your directions, and that's more than you had. If I find it, I'll find you after. If I don't, well, keep the crowns and drink to me.%SPEECH_OFF%There's no use talking an old fool with a sword out of anything. You know that better than most.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_17.png[/img]{%swordmaster% finds you before the company breaks camp. %They_swordmaster% is already packed, and sets a heavy purse down in front of you before you can ask.%SPEECH_ON%That's every crown I've got left, near enough. I didn't spend much. What's there to spend it on at our age?%SPEECH_OFF%You look at the purse, and then at %swordmaster%.%SPEECH_ON%I've listened to you tell that story about the tree more times than I can count, captain. At first I took you for a liar. Then I watched you fight. Nobody our age can move like that.%SPEECH_OFF%The old %swordsman_swordmaster% looks down at a pair of hands that have started to shake in the mornings.%SPEECH_ON%I know there was no water left for the rest of us. I know it took you forty years. I don't have forty years, but I've got your directions, and that's more than you had. If I find it, I'll find you after. If I don't, well, keep the crowns and drink to me.%SPEECH_OFF%There's no use talking an old fool with a sword out of anything. You know that better than most.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_leaves_event.Option
    {
        en = "Farewell. Mind the whispers."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_returns_event.Text
    {
        // Text = "[img]gfx/ui/events/event_76.png[/img]{You come across a stranger standing in the path, sword on one shoulder, waiting for the company to come to %them_swordmaster%. The sentries don't know the face. Neither do you, not at first.\n\nIt's a stance you recognize. Nobody else stands like that. But the stoop is gone from %their_swordmaster% back, the tremor is gone from %their_swordmaster% hands, and the arm that comes up in greeting is as steady as a stone.%SPEECH_ON%I know you said it was ugly, captain. But you really undersold just how ugly.%SPEECH_OFF%%swordmaster% grins at you with a face thirty years younger than the one that left.%SPEECH_ON%Took some finding. Your directions are shite. But it was there, and it wept for me the same as it wept for you, and here I am.%SPEECH_OFF%The others crowd around, staring, poking at arms that have no business being that solid. %swordmaster% lets them for a while, then looks back to you.%SPEECH_ON%I gave you my crowns, so I reckon my place is still paid for. Got room for one more?%SPEECH_OFF%}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_76.png[/img]{You come across a stranger standing in the path, sword on one shoulder, waiting for the company to come to %them_swordmaster%. The sentries don't know the face. Neither do you, not at first.\n\nIt's a stance you recognize. Nobody else stands like that. But the stoop is gone from %their_swordmaster% back, the tremor is gone from %their_swordmaster% hands, and the arm that comes up in greeting is as steady as a stone.%SPEECH_ON%I know you said it was ugly, captain. But you really undersold just how ugly.%SPEECH_OFF%%swordmaster% grins at you with a face thirty years younger than the one that left.%SPEECH_ON%Took some finding. Your directions are shite. But it was there, and it wept for me the same as it wept for you, and here I am.%SPEECH_OFF%The others crowd around, staring, poking at arms that have no business being that solid. %swordmaster% lets them for a while, then looks back to you.%SPEECH_ON%I gave you my crowns, so I reckon my place is still paid for. Got room for one more?%SPEECH_OFF%}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_returns_event.Option
    {
        en = "Welcome back to the %companyname%!"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_returns_event.Young
    {
        en = "{1} is no longer Old"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_returns_event.Healed
    {
        en = "{1} is healed of all injuries"
        ru = ""
    }
    // context: ::SSU.Strings.fountain_of_youth_event.Text
    {
        en = "[img]gfx/ui/events/event_114.png[/img]{You stand at the edge of the clearing once more. The grotesque tree is right where you left it, its heads swaying idly from side to side. A few of them turn to look at you. Most don't bother.%SPEECH_ON%Him. Again. Old. No. Not. Old.%SPEECH_OFF%You crouch beneath the earthen overhang. The puddle is gone, and the dirt where it sat is cracked and dry. You wait a good while for a drop to fall. None does.%SPEECH_ON%Drank. All. Yes. None. Left. None.%SPEECH_OFF%The faces ripple from pity to boredom to something that might be amusement. Whatever the tree had to give, it has already given it to you.}"
        ru = ""
    }
    // context: ::SSU.Strings.fountain_of_youth_event.Option
    {
        en = "Nothing left to take."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_mocks_hedge_knight_event.Text
    {
        // Text = "[img]gfx/ui/events/event_05.png[/img]{%hedgeknight% the hedge knight is hammering away at a practice post, each blow heavy enough to make the thing lean. %swordmaster% watches from a tree stump, chewing on a heel of bread.%SPEECH_ON%Remarkable. All that steel on your back, and it's still not as thick as your skull.%SPEECH_OFF%The hedge knight stops mid-swing. %swordmaster% carries on.%SPEECH_ON%No, go on, don't let me stop you. It's a fine way to fight. Stand there like a fencepost and let them hit you until they get tired. I knew a cow that fought the same way. Delicious, he was.%SPEECH_OFF%A few of the others snicker. %hedgeknight% turns, slowly, a full head taller than the old %swordsman_swordmaster% and twice as wide.%SPEECH_ON%Say that again, old-%person_swordmaster%.%SPEECH_OFF%%swordmaster% stands, dusts off the crumbs, and taps the hedge knight on the breastplate with one finger. Once at the armpit. Once at the throat. Once below the belt.%SPEECH_ON%That's three times I'd have killed you while you were still winding up. Against anyone worth their salt, that armor doesn't make you harder to kill, it just makes you slow to die. You need to move your damn feet.%SPEECH_OFF%%hedgeknight% doesn't say a word for the rest of the day, and is in a foul temper besides. But the next time %they_hedgeknight% takes to the practice post, you notice that %their_hedgeknight% feet are moving.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_05.png[/img]{%hedgeknight% the hedge knight is hammering away at a practice post, each blow heavy enough to make the thing lean. %swordmaster% watches from a tree stump, chewing on a heel of bread.%SPEECH_ON%Remarkable. All that steel on your back, and it's still not as thick as your skull.%SPEECH_OFF%The hedge knight stops mid-swing. %swordmaster% carries on.%SPEECH_ON%No, go on, don't let me stop you. It's a fine way to fight. Stand there like a fencepost and let them hit you until they get tired. I knew a cow that fought the same way. Delicious, he was.%SPEECH_OFF%A few of the others snicker. %hedgeknight% turns, slowly, a full head taller than the old %swordsman_swordmaster% and twice as wide.%SPEECH_ON%Say that again, old-%person_swordmaster%.%SPEECH_OFF%%swordmaster% stands, dusts off the crumbs, and taps the hedge knight on the breastplate with one finger. Once at the armpit. Once at the throat. Once below the belt.%SPEECH_ON%That's three times I'd have killed you while you were still winding up. Against anyone worth their salt, that armor doesn't make you harder to kill, it just makes you slow to die. You need to move your damn feet.%SPEECH_OFF%%hedgeknight% doesn't say a word for the rest of the day, and is in a foul temper besides. But the next time %they_hedgeknight% takes to the practice post, you notice that %their_hedgeknight% feet are moving.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_mocks_hedge_knight_event.Option
    {
        en = "The old-timer's not wrong."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_mocks_hedge_knight_event.Mood
    {
        en = "Was humiliated in front of the company"
        ru = "Был унижен перед компанией"
    }
    // context: ::SSU.Strings.ssu_blade_north_and_south_event.Text
    {
        // Text = "[img]gfx/ui/events/event_26.png[/img]{You find %swordmaster% and %bladedancer% sharing a wineskin by the fire, an unlikely pair if ever there was one.%SPEECH_ON%Snow. Up to here, six months of the year. You'd train in a barn with your breath freezing in front of your face, and if your fingers stuck to the hilt, well, that was one way to keep a grip.%SPEECH_OFF%The blade dancer shudders at the very thought.%SPEECH_ON%I learned on sand so hot it'd blister your feet through your boots. We danced because standing still would cook you. My group moved with the seasons, and whoever couldn't keep up was left for the birds.%SPEECH_OFF%%swordmaster% nods and passes the skin.%SPEECH_ON%Did my fighting for a count, mostly. Fat little man. Never held a sword in his life, but he had a great many opinions on how I ought to hold mine.%SPEECH_OFF%%bladedancer% laughs so hard that the wine nearly comes back up.%SPEECH_ON%Mine was a vizier! Perfumed like a brothel, and he paid in promises. So, snow or sand, it makes no difference?%SPEECH_OFF%The old %swordsman_swordmaster% takes the skin back and raises it.%SPEECH_ON%None at all. Pricks, the lot of them.%SPEECH_OFF%They drink to that, and then to a few other things. North and south, it turns out, have more in common than either of them would've guessed.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_26.png[/img]{You find %swordmaster% and %bladedancer% sharing a wineskin by the fire, an unlikely pair if ever there was one.%SPEECH_ON%Snow. Up to here, six months of the year. You'd train in a barn with your breath freezing in front of your face, and if your fingers stuck to the hilt, well, that was one way to keep a grip.%SPEECH_OFF%The blade dancer shudders at the very thought.%SPEECH_ON%I learned on sand so hot it'd blister your feet through your boots. We danced because standing still would cook you. My group moved with the seasons, and whoever couldn't keep up was left for the birds.%SPEECH_OFF%%swordmaster% nods and passes the skin.%SPEECH_ON%Did my fighting for a count, mostly. Fat little man. Never held a sword in his life, but he had a great many opinions on how I ought to hold mine.%SPEECH_OFF%%bladedancer% laughs so hard that the wine nearly comes back up.%SPEECH_ON%Mine was a vizier! Perfumed like a brothel, and he paid in promises. So, snow or sand, it makes no difference?%SPEECH_OFF%The old %swordsman_swordmaster% takes the skin back and raises it.%SPEECH_ON%None at all. Pricks, the lot of them.%SPEECH_OFF%They drink to that, and then to a few other things. North and south, it turns out, have more in common than either of them would've guessed.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_north_and_south_event.Option
    {
        en = "To absent employers."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_cheers_retired_soldier_event.Text
    {
        // Text = "[img]gfx/ui/events/event_26.png[/img]{%soldier% the retired soldier has been staring into the fire for the better part of an hour. When %swordmaster% sits down beside %them_soldier%, %they_soldier% doesn't look up.%SPEECH_ON%Twenty years in the line. I had a pension, a cot, and a dog. What in the hells am I doing out here? I'm too old for this shite. Took me half the farkin' morning just to get my boots on.%SPEECH_OFF%%swordmaster% snorts.%SPEECH_ON%Too old. I've got scars older than you. I've got a toothache older than you.%SPEECH_OFF%The soldier scoffs but the old %swordsman_swordmaster% leans in.%SPEECH_ON%Listen. You know what the young ones have got that we don't? Knees. That's all. Everything else, we've got more of. You've stood in more shieldwalls than this lot have had hot dinners, and you walked away from every one of them. That's not luck. Nobody's that lucky for twenty years.%SPEECH_OFF%%soldier% is quiet for a moment before letting out a sigh.%SPEECH_ON%The dog was a real bastard, to be fair.%SPEECH_OFF%%swordmaster% claps %them_soldier% on the shoulder.%SPEECH_ON%There you go.%SPEECH_OFF%By the time the fire burns low, the two of them are trading stories about sergeants they've hated. The soldier laces %their_soldier% boots the next morning without a word of complaint.}",
        mode = "pattern"
        en = "[img]gfx/ui/events/event_26.png[/img]{%soldier% the retired soldier has been staring into the fire for the better part of an hour. When %swordmaster% sits down beside %them_soldier%, %they_soldier% doesn't look up.%SPEECH_ON%Twenty years in the line. I had a pension, a cot, and a dog. What in the hells am I doing out here? I'm too old for this shite. Took me half the farkin' morning just to get my boots on.%SPEECH_OFF%%swordmaster% snorts.%SPEECH_ON%Too old. I've got scars older than you. I've got a toothache older than you.%SPEECH_OFF%The soldier scoffs but the old %swordsman_swordmaster% leans in.%SPEECH_ON%Listen. You know what the young ones have got that we don't? Knees. That's all. Everything else, we've got more of. You've stood in more shieldwalls than this lot have had hot dinners, and you walked away from every one of them. That's not luck. Nobody's that lucky for twenty years.%SPEECH_OFF%%soldier% is quiet for a moment before letting out a sigh.%SPEECH_ON%The dog was a real bastard, to be fair.%SPEECH_OFF%%swordmaster% claps %them_soldier% on the shoulder.%SPEECH_ON%There you go.%SPEECH_OFF%By the time the fire burns low, the two of them are trading stories about sergeants they've hated. The soldier laces %their_soldier% boots the next morning without a word of complaint.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_cheers_retired_soldier_event.Option
    {
        en = "May old soldiers never die."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_blade_cheers_retired_soldier_event.Mood
    {
        en = "Inspired by {1}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_afarit_stone_skill.Description
    {
        en = "Propel a blessed stone towards a target with your sling. Neither distance nor cover will turn it aside, and the desert rises wherever it lands. Can not be used while engaged in melee."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_afarit_stone_skill.Tooltip1
    {
        en = "Ignores all hit chance penalties from range and cover"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_afarit_stone_skill.Tooltip2
    {
        en = "Summons an allied [color=%positive%]Ifrit[/color] next to the target on a hit, or within 2 tiles of it on a miss"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_afarit_stone_skill.Log
    {
        en = "{1} rises from the ground"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_reload_bolas_skill.Description
    {
        en = "Ready another bundle of bolas to be fired. Can not be used while engaged in melee."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_shoot_bolas_skill.Name
    {
        en = "Shoot Bolas"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_shoot_bolas_skill.Description
    {
        en = "A quick pull of the trigger to launch poisoned bolas. Must be reloaded after each shot to be able to fire again."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_shoot_bolas_skill.Tooltip1
    {
        en = "Inflicts [color=%negative%]Goblin Poison[/color] if it deals damage to Hitpoints"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_shoot_bolas_skill.Tooltip2
    {
        en = "Applies [color=%negative%]Constrained[/color] on a hit to the body"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_shoot_bolas_skill.Ammo
    {
        en = "Has [color=%positive%]{1}[/color] bolas left"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_shoot_bolas_skill.NoAmmo
    {
        en = "[color=%negative%]No bolas left[/color]"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oasis_paradise_location.Text
    {
        en = "A green oasis ringed by walls of rock, with a great stone monument rising from the middle of it. Figures kneel in the sand around its base."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oasis_paradise_location.Name
    {
        en = "Oasis Paradise"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oasis_paradise_enter_event.Text
    {
        en = "[img]gfx/ui/events/event_170.png[/img]{The dunes fall away and there it is, an oasis so green it hurts to look at after days of sand. Walls of rock ring it on all sides, as if the desert itself had cupped its hands around the water. In the middle of it stands a monument of weathered stone, taller than any tower you've seen in the south, and around its base kneel dozens of nomads with their foreheads pressed to the ground.\n\nYou are still counting them when a voice calls down from the cliffs. A figure stands on the rocks above with a bow hanging loose from one hand.%SPEECH_ON%No further, crownling. This is holy ground, and it is not yours to walk on. Drink from your own skins and turn your men around. You will not be asked again.%SPEECH_OFF%The praying has stopped. Every head by the water has turned to look at you.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oasis_paradise_enter_event.OptionFight
    {
        en = "We go where we please."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oasis_paradise_enter_event.OptionLeave
    {
        en = "We'll leave you to your prayers."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oasis_paradise_enter_event.TextFight
    {
        en = "[img]gfx/ui/events/event_153.png[/img]{You tell the scout that the %companyname% has never needed permission to walk anywhere. He does not answer you. He looks to the monument instead, and so do all the others.\n\nThe ground moves. Sand runs out from under your boots like water down a drain, and the men stagger as the dunes behind you sink and the land ahead rears up into a slope that was not there a moment ago. When it stops you are standing ankle-deep in the oasis, and the nomads are looking down at you from high ground with their slings already turning.\n\nThen the monument opens its eyes. It tears itself out of the earth, shedding rock the size of wagons, and the sand around it stands up with it, heap after heap rising into shapes with arms and heads and far too much purpose. %randombrother% uses the opportunity to share some choice words about you and your mother. You instead draw your weapon.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oasis_paradise_enter_event.TextVictory
    {
        en = "[img]gfx/ui/events/event_160.png[/img]{The thing that was a monument lies in pieces across the slope, and the sand that marched beside it is only sand again. The water of the oasis has gone the color of rust. The nomads who could still run have run, and the ones who could not are being looked over by the men for anything worth carrying.\n\n%randombrother% sits down heavily at the water's edge and scrubs grit out of his hair.%SPEECH_ON%Holy ground, eh?%SPEECH_OFF%Nobody laughs. The wind picks up, and for a moment you could swear the dunes are watching you leave.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oasis_paradise_enter_event.OptionVictory
    {
        en = "Take what we can carry."
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oasis_paradise_enter_event.TextDefeat
    {
        en = "[img]gfx/ui/events/event_170.png[/img]{You get the men out, those of them who can still be gotten out. Nobody follows. When you look back from the top of the last dune, the slope has already sunk flat again and the monument stands in the middle of the oasis as if it had never moved, with the nomads kneeling around it once more.}"
        ru = ""
    }
    // context: ::SSU.Strings.ssu_oasis_paradise_enter_event.OptionDefeat
    {
        en = "We will be back."
        ru = ""
    }
    // FILE: scripts\!mods_preload\mod_sellswords.nut
    // context: ::SSU.SellswordsPerk
    {
        en = "Student"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().page.::SSU.Mod.ModSettings.addPage()
    {
        en = "General"
        ru = "Общие"
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsEnable.page.addEnumSetting()
    {
        en = "Enabled until destroyed"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsEnable.page.addEnumSetting()
    {
        en = "Enabled"
        ru = "Включено"
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsEnable.page.addEnumSetting()
    {
        en = "Disabled"
        ru = "Отключено"
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Back to Basics"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Backstabber"
        ru = "Спинорез"
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Berserker"
        ru = "Берсерк"
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Dodge"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Fortified Mind"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Freedom of Movement"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Mind Over Body"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Near Death Experience"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Nine Lives"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Pathfinder"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Quick Hands"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Steel Brow"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Tactical Maneuvers"
        ru = ""
    }
    // context: ::SSU.HooksMod.queue().settingSellswordsPerk.page.addEnumSetting()
    {
        en = "Underdog"
        ru = ""
    }
    // FILE: scripts\arena\compositions\ssu_desperados_arena_composition.nut
    // context: ssu_desperados_arena_composition.generateDisplayName.m.DisplayName
    {
        // this.m.DisplayName = ::MSU.Array.rand(::BDP.Arena.CompositionNames.SsuDesperados) + " of " + ::MSU.Array.rand(titles);
        mode = "pattern"
        en = "<::MSU.Array.rand(::BDP.Arena.CompositionNames.SsuDesperados)> of <::MSU.Array.rand(titles)>"
        ru = ""
    }
    // FILE: scripts\arena\compositions\ssu_hashshashins_arena_composition.nut
    // context: ssu_hashshashins_arena_composition.generateDisplayName.m.DisplayName
    {
        // this.m.DisplayName = ::MSU.Array.rand(::BDP.Arena.CompositionNames.SsuHashshashins) + " of " + ::MSU.Array.rand(titles);
        mode = "pattern"
        en = "<::MSU.Array.rand(::BDP.Arena.CompositionNames.SsuHashshashins)> of <::MSU.Array.rand(titles)>"
        ru = ""
    }
    // FILE: scripts\arena\compositions\ssu_orc_warlock_arena_composition.nut
    // context: ssu_orc_warlock_arena_composition.generateDisplayName.m.DisplayName
    {
        // this.m.DisplayName = ::MSU.Array.rand(::BDP.Arena.CompositionNames.SsuOrcWarlock) + " of " + ::MSU.Array.rand(titles);
        mode = "pattern"
        en = "<::MSU.Array.rand(::BDP.Arena.CompositionNames.SsuOrcWarlock)> of <::MSU.Array.rand(titles)>"
        ru = ""
    }
    // FILE: scripts\contracts\contracts\ssu_destroy_rebellions_contract.nut
    // context: ssu_destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "A rebel host is marching on %s. Its lords will pay well to see it broken.",
        mode = "pattern"
        en = "A rebel host is marching on %s. Its lords will pay well to see it broken."
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "A hedge knight has raised his banner against %s, and every cutthroat in the land has flocked to it.",
        mode = "pattern"
        en = "A hedge knight has raised his banner against %s, and every cutthroat in the land has flocked to it."
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "Rebels mean to put %s to the torch. Crowns await the company that stops them.",
        mode = "pattern"
        en = "Rebels mean to put %s to the torch. Crowns await the company that stops them."
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "The lords of %s have a rebellion on their hands and too few swords to put it down.",
        mode = "pattern"
        en = "The lords of %s have a rebellion on their hands and too few swords to put it down."
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "There is talk of open revolt around %s. Somebody will have to cut it short.",
        mode = "pattern"
        en = "There is talk of open revolt around %s. Somebody will have to cut it short."
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.create.m.DescriptionTemplates
    {
        // "Outlaws and deserters have risen up against %s under the banner of a disgraced knight."
        mode = "pattern"
        en = "Outlaws and deserters have risen up against %s under the banner of a disgraced knight."
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.createStates.m.States.push().ID
    {
        en = "Offer"
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Beat down the uprising of the rebellions at %townname% and its outskirts"
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.createStates.m.States.push().end.party.f.spawnEntity()
    {
        en = "Rebels"
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.createStates.m.States.push().ID
    {
        en = "Running"
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.createStates.m.States.push().update.Contract.setScreen()
    {
        en = "Militia1"
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        // "Return to " + this.Contract.m.Home.getName()
        mode = "pattern"
        en = "Return to <this.Contract.m.Home.getName()>"
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.createStates.m.States.push().update.Contract.setScreen()
    {
        en = "Failure1"
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.createScreens.m.Screens.push().Options.getResult.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation()
    {
        // this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationNobleContractSuccess, "Defended " + this.Flags.get("ObjectiveName") + " against rebellions");
        mode = "pattern"
        en = "Defended <this.Flags.get(ObjectiveName)> against rebellions"
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.createScreens.m.Screens.push().Options.getResult.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation()
    {
        // this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationNobleContractFail, "Failed to defend " + this.Flags.get("ObjectiveName") + " against rebellions");
        mode = "pattern"
        en = "Failed to defend <this.Flags.get(ObjectiveName)> against rebellions"
        ru = ""
    }
    // context: ssu_destroy_rebellions_contract.onPrepareVariables._vars.push()
    {
        en = "reward"
        ru = ""
    }
    // FILE: scripts\contracts\contracts\ssu_explore_treasures_contract.nut
    // context: ssu_explore_treasures_contract.create.m.DescriptionTemplates
    {
        // "Barbarians have made off with a relic sacred to %s. A famed prize awaits whoever brings it home.",
        mode = "pattern"
        en = "Barbarians have made off with a relic sacred to %s. A famed prize awaits whoever brings it home."
        ru = ""
    }
    // context: ssu_explore_treasures_contract.create.m.DescriptionTemplates
    {
        // "A sacred relic has been stolen from %s, and its people will pay to have it back.",
        mode = "pattern"
        en = "A sacred relic has been stolen from %s, and its people will pay to have it back."
        ru = ""
    }
    // context: ssu_explore_treasures_contract.create.m.DescriptionTemplates
    {
        // "The folk of %s have lost their holy relic to raiders, and their nerve along with it.",
        mode = "pattern"
        en = "The folk of %s have lost their holy relic to raiders, and their nerve along with it."
        ru = ""
    }
    // context: ssu_explore_treasures_contract.create.m.DescriptionTemplates
    {
        // "Raiders carried off the pride of %s in the night. There is talk of a famed trophy in their camp as well.",
        mode = "pattern"
        en = "Raiders carried off the pride of %s in the night. There is talk of a famed trophy in their camp as well."
        ru = ""
    }
    // context: ssu_explore_treasures_contract.create.m.DescriptionTemplates
    {
        // "Without its relic, %s fears for the harvest. Crowns and plunder for the company that recovers it.",
        mode = "pattern"
        en = "Without its relic, %s fears for the harvest. Crowns and plunder for the company that recovers it."
        ru = ""
    }
    // context: ssu_explore_treasures_contract.create.m.DescriptionTemplates
    {
        // "A relic stolen from %s sits in a barbarian camp, beside a prize worth a good deal more."
        mode = "pattern"
        en = "A relic stolen from %s sits in a barbarian camp, beside a prize worth a good deal more."
        ru = ""
    }
    // context: ssu_explore_treasures_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Recover %item% from %location%"
        ru = ""
    }
    // context: ssu_explore_treasures_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "The famed %prizetype% %prizename% is yours to keep"
        ru = ""
    }
    // context: ssu_explore_treasures_contract.createStates.m.States.push().onDestinationAttacked.p.CombatID
    {
        en = "BHattack"
        ru = ""
    }
    // context: ssu_explore_treasures_contract.createScreens.m.Screens.push().ID
    {
        en = "Approaching"
        ru = ""
    }
    // context: ssu_explore_treasures_contract.createScreens.m.Screens.push().Options.getResult.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation()
    {
        en = "Procured an artifact important for the war effort"
        ru = ""
    }
    // context: ssu_explore_treasures_contract.onPrepareVariables._vars.push()
    {
        en = "prizename"
        ru = ""
    }
    // context: ssu_explore_treasures_contract.onPrepareVariables._vars.push()
    {
        en = "prizetype"
        ru = ""
    }
    // context: ssu_explore_treasures_contract.onPrepareVariables._vars.push()
    {
        en = "location"
        ru = ""
    }
    // context: ssu_explore_treasures_contract.onPrepareVariables._vars.push()
    {
        en = "item"
        ru = ""
    }
    // context: ssu_explore_treasures_contract.onPrepareVariables._vars.push()
    {
        en = "direction"
        ru = ""
    }
    // FILE: scripts\contracts\contracts\ssu_purge_infection_contract.nut
    // context: ssu_purge_infection_contract.create.logDebug()
    {
        // this.logDebug("------raze_attached_location_contract getAttachedLocations's nunm: " + s.getAttachedLocations().len());
        mode = "pattern"
        en = "------raze_attached_location_contract getAttachedLocations's nunm: <s.getAttachedLocations().len()>"
        ru = ""
    }
    // context: ssu_purge_infection_contract.create.m.DescriptionTemplates
    {
        // "A plague has taken hold at %s, and those it kills do not stay down.",
        mode = "pattern"
        en = "A plague has taken hold at %s, and those it kills do not stay down."
        ru = ""
    }
    // context: ssu_purge_infection_contract.create.m.DescriptionTemplates
    {
        // "Necromancers are breeding a horde out of the sick at %s. They must not be allowed to leave.",
        mode = "pattern"
        en = "Necromancers are breeding a horde out of the sick at %s. They must not be allowed to leave."
        ru = ""
    }
    // context: ssu_purge_infection_contract.create.m.DescriptionTemplates
    {
        // "The dead walk at %s. A noble house wants the place burned clean, and the culprits with it.",
        mode = "pattern"
        en = "The dead walk at %s. A noble house wants the place burned clean, and the culprits with it."
        ru = ""
    }
    // context: ssu_purge_infection_contract.create.m.DescriptionTemplates
    {
        // "Something worse than sickness is spreading from %s, and it is being spread on purpose.",
        mode = "pattern"
        en = "Something worse than sickness is spreading from %s, and it is being spread on purpose."
        ru = ""
    }
    // context: ssu_purge_infection_contract.create.m.DescriptionTemplates
    {
        // "The infected of %s must be put to the torch before the rot reaches the next town.",
        mode = "pattern"
        en = "The infected of %s must be put to the torch before the rot reaches the next town."
        ru = ""
    }
    // context: ssu_purge_infection_contract.create.m.DescriptionTemplates
    {
        // "Necromancers have turned %s into a nursery for the dead. Purge it, and let none of them escape."
        mode = "pattern"
        en = "Necromancers have turned %s into a nursery for the dead. Purge it, and let none of them escape."
        ru = ""
    }
    // context: ssu_purge_infection_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        // "Purge the scourge at " + this.Flags.get("DestinationName") + " near " + this.Flags.get("SettlementName"),
        mode = "pattern"
        en = "Purge the scourge at <this.Flags.get(DestinationName)> near <this.Flags.get(SettlementName)>"
        ru = ""
    }
    // context: ssu_purge_infection_contract.createStates.m.States.push().start.Contract.m.BulletpointsObjectives
    {
        en = "Do not let any necromancers escape"
        ru = ""
    }
    // context: ssu_purge_infection_contract.createStates.m.States.push().update.Contract.setScreen()
    {
        en = "Done"
        ru = ""
    }
    // context: ssu_purge_infection_contract.createStates.m.States.push().onDestinationAttacked.p.CombatID
    {
        en = "PURGEEE"
        ru = ""
    }
    // context: ssu_purge_infection_contract.createScreens.m.Screens.push().Options.getResult.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation()
    {
        en = "Purged the infection"
        ru = ""
    }
    // context: ssu_purge_infection_contract.createScreens.m.Screens.push().Options.getResult.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation()
    {
        en = "Failed to purge the infection"
        ru = ""
    }
    // context: ssu_purge_infection_contract.onPrepareVariables._vars.push()
    {
        en = "settlementname"
        ru = ""
    }
    // context: ssu_purge_infection_contract.onPrepareVariables._vars.push()
    {
        en = "noblehousename"
        ru = ""
    }
    // FILE: scripts\encounters\events\ssu_anatomist_recruit_encounter.nut
    // context: ssu_anatomist_recruit_encounter.createScreens.m.Screens.push().ID
    {
        en = "A"
        ru = ""
    }
    // context: ssu_anatomist_recruit_encounter.createScreens.m.Screens.push().Options.getResult
    {
        en = "B"
        ru = ""
    }
    // context: ssu_anatomist_recruit_encounter.createScreens.m.Screens.push().Options.getResult
    {
        en = "D"
        ru = ""
    }
    // context: ssu_anatomist_recruit_encounter.createScreens.m.Screens.push().Options.getResult
    {
        en = "C"
        ru = ""
    }
    // context: ssu_anatomist_recruit_encounter.onPrepareVariables._vars.push()
    {
        en = "anatomist"
        ru = ""
    }
    // FILE: scripts\entity\tactical\enemies\ssu_afarit.nut
    // context: ssu_afarit.onDeath._tile.Properties.set()
    {
        en = "Corpse"
        ru = ""
    }
    // FILE: scripts\entity\tactical\enemies\ssu_brigand_captain.nut
    // context: ssu_brigand_captain.generateName.vars
    {
        en = "randomname"
        ru = ""
    }
    // context: ssu_brigand_captain.generateName.vars
    {
        en = "randomtown"
        ru = ""
    }
    // FILE: scripts\entity\tactical\enemies\ssu_dryad_lindy.nut
    // context: ssu_dryad_lindy.onRender.moveSpriteOffset()
    {
        en = "injury"
        ru = ""
    }
    // FILE: scripts\entity\tactical\enemies\ssu_dryad_lindy_tail.nut
    // context: ssu_dryad_lindy_tail.onDamageReceived.worsenMood()
    {
        en = "Suffered an injury"
        ru = "Получил травму"
    }
    // FILE: scripts\entity\tactical\enemies\ssu_goblinwarrior.nut
    // context: ssu_goblinwarrior.onInit.parts
    {
        en = "background"
        ru = ""
    }
    // context: ssu_goblinwarrior.onInit.parts
    {
        en = "quiver"
        ru = ""
    }
    // context: ssu_goblinwarrior.onInit.parts
    {
        en = "shaft"
        ru = ""
    }
    // context: ssu_goblinwarrior.onInit.parts
    {
        en = "dirt"
        ru = ""
    }
    // FILE: scripts\entity\tactical\enemies\ssu_necromancer.nut
    // context: ssu_necromancer.create.m.Flags.add()
    {
        en = "Necro"
        ru = ""
    }
    // FILE: scripts\entity\tactical\enemies\ssu_orc_grunt.nut
    // context: ssu_orc_grunt.onDeath.corpse.CorpseName
    {
        en = "An Orc Grunt"
        ru = ""
    }
    // FILE: scripts\entity\tactical\enemies\ssu_orc_packleader.nut
    // context: ssu_orc_packleader.onDeath.corpse.CorpseName
    {
        en = "An Orc Packleader"
        ru = ""
    }
    // FILE: scripts\entity\tactical\enemies\ssu_orc_pillager.nut
    // context: ssu_orc_pillager.onDeath.corpse.CorpseName
    {
        en = "An Orc Warrior"
        ru = ""
    }
    // FILE: scripts\entity\tactical\enemies\ssu_orc_vanguard.nut
    // context: ssu_orc_vanguard.onDeath.corpse.CorpseName
    {
        en = "An Orc Slaughterer"
        ru = ""
    }
    // FILE: scripts\entity\tactical\enemies\ssu_orc_warlock.nut
    // context: ssu_orc_warlock.onDeath.corpse.CorpseName
    {
        en = "The Orc Warlock"
        ru = ""
    }
    // FILE: scripts\entity\tactical\humans\ssu_abjectfighter.nut
    // context: ssu_abjectfighter.create.m.Flags.add()
    {
        en = "slave"
        ru = ""
    }
    // FILE: scripts\entity\tactical\ssu_necro_ghost_player.nut
    // context: ssu_necro_ghost_player.create.m.Flags.add()
    {
        en = "undead"
        ru = ""
    }
    // context: ssu_necro_ghost_player.setDemonHoundAttributes.m.Flags.add()
    {
        en = "skeleton"
        ru = ""
    }
    // context: ssu_necro_ghost_player.setBansheeAttributes.m.Flags.add()
    {
        en = "ghost"
        ru = ""
    }
    // FILE: scripts\entity\tactical\ssu_necro_undead_player.nut
    // context: ssu_necro_undead_player.kill.logDebug()
    {
        // this.logDebug(this.getName() + " has fallen and can\'t get up.");
        mode = "pattern"
        en = "<this.getName()> has fallen and can't get up."
        ru = ""
    }
    // context: ssu_necro_undead_player.kill.logDebug()
    {
        // this.logDebug(this.getName() + " has died.");
        mode = "pattern"
        en = "<this.getName()> has died."
        ru = ""
    }
    // context: ssu_necro_undead_player.kill.bro.worsenMood()
    {
        // bro.worsenMood(0.5, this.getName() + " died in battle");
        mode = "pattern"
        en = "<this.getName()> died in battle"
        ru = ""
    }
    // context: ssu_necro_undead_player.onDeath.killedBy
    {
        en = "Devoured by a Nachzehrer"
        ru = ""
    }
    // context: ssu_necro_undead_player.onDeath.killedBy
    {
        en = "Devoured by a Kraken"
        ru = ""
    }
    // context: ssu_necro_undead_player.onDeath.killedBy
    {
        en = "Committed Suicide"
        ru = ""
    }
    // context: ssu_necro_undead_player.onDeath.killedBy
    {
        en = "Killed in battle"
        ru = ""
    }
    // context: ssu_necro_undead_player.onDeath.killedBy
    {
        en = "Beheaded"
        ru = ""
    }
    // context: ssu_necro_undead_player.onDeath.killedBy
    {
        en = "Disemboweled"
        ru = ""
    }
    // context: ssu_necro_undead_player.onDeath.killedBy
    {
        en = "Gutted"
        ru = ""
    }
    // context: ssu_necro_undead_player.onDeath.killedBy
    {
        // killedBy = killedBy + (" by " + _killer.getKilledName());
        mode = "pattern"
        en = "<killedBy> by <_killer.getKilledName()>"
        ru = ""
    }
    // context: ssu_necro_undead_player.onResurrected.bro.improveMood()
    {
        // bro.improveMood(0.5, this.getName() + " resurrected in battle");
        mode = "pattern"
        en = "<this.getName()> resurrected in battle"
        ru = ""
    }
    // FILE: scripts\events\events\dlc6\location\ssu_necro_sunken_library_event.nut
    // context: ssu_necro_sunken_library_event.onPrepareVariables._vars.push()
    {
        en = "dude"
        ru = ""
    }
    // FILE: scripts\events\events\special\ssu_check_difficulty_event.nut
    // context: ssu_check_difficulty_event.create.m.Screens.push().Options.getResult
    {
        en = "D1"
        ru = ""
    }
    // context: ssu_check_difficulty_event.create.m.Screens.push().Options.getResult
    {
        en = "D2"
        ru = ""
    }
    // context: ssu_check_difficulty_event.create.m.Screens.push().Options.getResult
    {
        en = "D3"
        ru = ""
    }
    // context: ssu_check_difficulty_event.create.m.Screens.push().Options.getResult
    {
        en = "D4"
        ru = ""
    }
    // context: ssu_check_difficulty_event.create.m.Screens.push().Options.getResult
    {
        en = "D5"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_blade_cheers_retired_soldier_event.nut
    // context: ssu_blade_cheers_retired_soldier_event.create.m.Screens.push().start.List.push().World.Assets.getOrigin().teach()
    {
        en = "Bravery"
        ru = "Храбрость"
    }
    // context: ssu_blade_cheers_retired_soldier_event.onPrepareVariables._vars.push()
    {
        en = "swordmaster"
        ru = ""
    }
    // context: ssu_blade_cheers_retired_soldier_event.onPrepareVariables._vars.push()
    {
        en = "soldier"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_blade_duel_event.nut
    // context: ssu_blade_duel_event.onPrepareVariables._vars.push()
    {
        en = "master"
        ru = ""
    }
    // context: ssu_blade_duel_event.onPrepareVariables._vars.push()
    {
        en = "other"
        ru = ""
    }
    // context: ssu_blade_duel_event.onPrepareVariables._vars.push()
    {
        en = "winner"
        ru = ""
    }
    // context: ssu_blade_duel_event.onPrepareVariables._vars.push()
    {
        en = "loser"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_blade_intro_event.nut
    // context: ssu_blade_intro_event.onPrepareVariables._vars.push()
    {
        en = "blade"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_blade_north_and_south_event.nut
    // context: ssu_blade_north_and_south_event.onPrepareVariables._vars.push()
    {
        en = "bladedancer"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_blade_old_age_event.nut
    // context: ssu_blade_old_age_event.onPrepareVariables._vars.push()
    {
        en = "first"
        ru = ""
    }
    // context: ssu_blade_old_age_event.onPrepareVariables._vars.push()
    {
        en = "second"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_blade_teaches_perk_event.nut
    // context: ssu_blade_teaches_perk_event.onPrepareVariables._vars.push()
    {
        en = "teacher"
        ru = ""
    }
    // context: ssu_blade_teaches_perk_event.onPrepareVariables._vars.push()
    {
        en = "student"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_companion_event.nut
    // context: ssu_companion_event.onPrepareVariables._vars.push()
    {
        en = "recruit"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_dryad_event.nut
    // context: ssu_dryad_event.onPrepareVariables._vars.push()
    {
        en = "home"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_dryad_tree_enter_event.nut
    // context: ssu_dryad_tree_enter_event.::inherit().create.m.Screens.push().Options.getResult._event.registerToShowAfterCombat()
    {
        en = "Defeat"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_gladiators_end_event.nut
    // context: ssu_gladiators_end_event.onPrepareVariables._vars.push()
    {
        en = "gladiator"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_necro_recruit_undead_event.nut
    // context: ssu_necro_recruit_undead_event.onPrepareVariables._vars.push()
    {
        en = "joiner"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_oasis_paradise_enter_event.nut
    // context: ssu_oasis_paradise_enter_event.::inherit().create.m.Screens.push().Options.getResult
    {
        en = "Fight"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_sellswords_intro_event.nut
    // context: ssu_sellswords_intro_event.onPrepareVariables._vars.push()
    {
        en = "bro1"
        ru = ""
    }
    // context: ssu_sellswords_intro_event.onPrepareVariables._vars.push()
    {
        en = "bro2"
        ru = ""
    }
    // context: ssu_sellswords_intro_event.onPrepareVariables._vars.push()
    {
        en = "bro3"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_volunteer_event.nut
    // context: ssu_volunteer_event.create.m.Screens.push().ID
    {
        en = "Nobles"
        ru = ""
    }
    // context: ssu_volunteer_event.create.m.Screens.push().Options.getResult._event.m.Dude.worsenMood()
    {
        en = "Lost a battle and was taken a captive"
        ru = ""
    }
    // FILE: scripts\items\accessory\ssu_militia_armband_item.nut
    // context: ssu_militia_armband_item.getTooltip.result.push().type
    {
        en = "image"
        ru = ""
    }
    // FILE: scripts\items\legend_armor\chain\ssu_armor_hauberk_sleevless_named.nut
    // context: ssu_armor_hauberk_sleevless_named.create.m.NameList
    {
        en = "Mercenary Coat"
        ru = ""
    }
    // context: ssu_armor_hauberk_sleevless_named.create.m.NameList
    {
        en = "Sellsword's Hide"
        ru = ""
    }
    // context: ssu_armor_hauberk_sleevless_named.create.m.NameList
    {
        en = "Layered Armor"
        ru = ""
    }
    // context: ssu_armor_hauberk_sleevless_named.create.m.NameList
    {
        en = "Plated Coat"
        ru = ""
    }
    // context: ssu_armor_hauberk_sleevless_named.create.m.ArmorDescription
    {
        en = "Includes a sleevless mail hauberk made from the highest quality materials and boasts precious decorations and ornaments."
        ru = ""
    }
    // FILE: scripts\items\legend_armor\cloak\ssu_necro_embalmbed_soldier_body.nut
    // context: ssu_necro_embalmbed_soldier_body.create.m.ArmorDescription
    {
        en = "An ancient piece of armor, designed to protect the torso from attacks."
        ru = ""
    }
    // FILE: scripts\items\legend_armor\cloak\ssu_necro_lorekeeper_body.nut
    // context: ssu_necro_lorekeeper_body.::inherit().create.m.ArmorDescription
    {
        en = "A ancient cloak offers extra protection"
        ru = ""
    }
    // FILE: scripts\items\legend_armor\plate\ssu_adorned_heavy_plate.nut
    // context: ssu_adorned_heavy_plate.create.m.ArmorDescription
    {
        en = "Includes a heavy chainmail hauberk worn under a thick riveted jacket and reinforced with vambraces. Adorned with trophies and lovingly maintained despite its extensive use, this is the armor of a true questing knight."
        ru = ""
    }
    // FILE: scripts\items\legend_armor\plate\ssu_adorned_mail_shirt.nut
    // context: ssu_adorned_mail_shirt.create.m.ArmorDescription
    {
        en = "Includes a heavy mail shirt covered by a quilted surcoat. An impressive and well-maintained piece, adorned with trophies and holy symbols."
        ru = ""
    }
    // FILE: scripts\items\legend_armor\plate\ssu_adorned_warriors_plate.nut
    // context: ssu_adorned_warriors_plate.create.m.ArmorDescription
    {
        en = "Includes a long mail shirt covered by a riveted leather gambeson. Heavily worn from extensive use, but adorned with relics and well-maintained."
        ru = ""
    }
    // FILE: scripts\items\legend_armor\plate\ssu_leather_lamellar_harness_heavy_rotten.nut
    // context: ssu_leather_lamellar_harness_heavy_rotten.create.m.ArmorDescription
    {
        en = "Includes worn and smelly heavy armor made of thick overlapping metal plates that cover most of the upper body."
        ru = ""
    }
    // FILE: scripts\items\legend_armor\plate\ssu_leather_lamellar_heavy_rotten.nut
    // context: ssu_leather_lamellar_heavy_rotten.create.m.ArmorDescription
    {
        en = "Includes a heavy lamellar armor of decaying plated steel."
        ru = ""
    }
    // FILE: scripts\items\legend_armor\plate\ssu_named_heraldic_mail.nut
    // context: ssu_named_heraldic_mail.create.m.NameList
    {
        en = "Heraldic Plate"
        ru = ""
    }
    // context: ssu_named_heraldic_mail.create.m.NameList
    {
        en = "Splendor"
        ru = "Великолепие"
    }
    // context: ssu_named_heraldic_mail.create.m.NameList
    {
        en = "Grandiosity"
        ru = "Грандиозность"
    }
    // context: ssu_named_heraldic_mail.create.m.NameList
    {
        en = "Pageantry"
        ru = "Пышность"
    }
    // context: ssu_named_heraldic_mail.create.m.NameList
    {
        en = "Swank"
        ru = "Щегольство"
    }
    // context: ssu_named_heraldic_mail.create.m.NameList
    {
        en = "Duty"
        ru = "Долг"
    }
    // context: ssu_named_heraldic_mail.create.m.NameList
    {
        en = "Honor"
        ru = "Честь"
    }
    // context: ssu_named_heraldic_mail.create.m.NameList
    {
        en = "Noble Plate"
        ru = ""
    }
    // FILE: scripts\items\legend_armor\plate\ssu_named_noble_mail_armor.nut
    // context: ssu_named_noble_mail_armor.create.m.NameList
    {
        en = "Reinforced Mail"
        ru = "Усиленная кольчуга"
    }
    // context: ssu_named_noble_mail_armor.create.m.NameList
    {
        en = "Nightcloak"
        ru = "Ночной плащ"
    }
    // context: ssu_named_noble_mail_armor.create.m.NameList
    {
        en = "Noble Mail"
        ru = "Благородная кольчуга"
    }
    // context: ssu_named_noble_mail_armor.create.m.NameList
    {
        en = "Fencing Mail"
        ru = ""
    }
    // FILE: scripts\items\legend_armor\plate\ssu_named_plated_mail_hauberk.nut
    // context: ssu_named_plated_mail_hauberk.create.m.NameList
    {
        en = "Harness"
        ru = "Доспех"
    }
    // context: ssu_named_plated_mail_hauberk.create.m.NameList
    {
        en = "Ward"
        ru = "Оберег"
    }
    // context: ssu_named_plated_mail_hauberk.create.m.NameList
    {
        en = "Defense"
        ru = "Защита"
    }
    // context: ssu_named_plated_mail_hauberk.create.m.NameList
    {
        en = "Barrier"
        ru = "Преграда"
    }
    // context: ssu_named_plated_mail_hauberk.create.m.NameList
    {
        en = "Plate Armor"
        ru = ""
    }
    // context: ssu_named_plated_mail_hauberk.create.m.NameList
    {
        en = "Plated Vest"
        ru = ""
    }
    // context: ssu_named_plated_mail_hauberk.create.m.NameList
    {
        en = "Lifesaver"
        ru = "Спаситель"
    }
    // FILE: scripts\items\legend_armor\tabard\ssu_horn_tabard.nut
    // context: ssu_horn_tabard.create.m.ArmorDescription
    {
        en = "Segments of horn plate provide additional protection."
        ru = "Сегменты роговой пластины дают дополнительную защиту."
    }
    // FILE: scripts\items\legend_armor\tabard\ssu_necro_embalmbed_priest_body.nut
    // context: ssu_necro_embalmbed_priest_body.create.m.ArmorDescription
    {
        en = "An ancient dressing for the priests of a civilisation long past."
        ru = ""
    }
    // FILE: scripts\items\legend_helmets\helm\ssu_named_conic_helmet.nut
    // context: ssu_named_conic_helmet.create.m.NameList
    {
        en = "Conic Feathered Helmet"
        ru = ""
    }
    // context: ssu_named_conic_helmet.create.m.NameList
    {
        en = "Iron Mask"
        ru = ""
    }
    // context: ssu_named_conic_helmet.create.m.NameList
    {
        en = "Warlord's Helm"
        ru = ""
    }
    // context: ssu_named_conic_helmet.create.m.NameList
    {
        en = "Iron Visage"
        ru = ""
    }
    // context: ssu_named_conic_helmet.create.m.NameList
    {
        en = "Steel Countenance"
        ru = "Стальной лик"
    }
    // FILE: scripts\items\legend_helmets\helm\ssu_named_nordic_helmet.nut
    // context: ssu_named_nordic_helmet.create.m.NameList
    {
        en = "Sea Raider Helmet"
        ru = ""
    }
    // context: ssu_named_nordic_helmet.create.m.NameList
    {
        en = "Owl Helmet"
        ru = ""
    }
    // context: ssu_named_nordic_helmet.create.m.NameList
    {
        en = "Decorated Nordic Helmet"
        ru = ""
    }
    // context: ssu_named_nordic_helmet.create.m.NameList
    {
        en = "Chieftain Helmet"
        ru = ""
    }
    // context: ssu_named_nordic_helmet.create.m.NameList
    {
        en = "Engraved Nordic Helmet"
        ru = ""
    }
    // context: ssu_named_nordic_helmet.create.m.NameList
    {
        en = "Nordic Noble Helmet"
        ru = ""
    }
    // FILE: scripts\items\legend_helmets\helm\ssu_named_red_and_gold_band_helmet.nut
    // context: ssu_named_red_and_gold_band_helmet.create.m.NameList
    {
        en = "Splinted Helmet"
        ru = ""
    }
    // context: ssu_named_red_and_gold_band_helmet.create.m.NameList
    {
        en = "Segmented Helmet"
        ru = ""
    }
    // context: ssu_named_red_and_gold_band_helmet.create.m.NameList
    {
        en = "Crown of the Sand King"
        ru = ""
    }
    // context: ssu_named_red_and_gold_band_helmet.create.m.NameList
    {
        en = "Blazing Dome"
        ru = "Пылающий купол"
    }
    // context: ssu_named_red_and_gold_band_helmet.create.m.NameList
    {
        en = "Nomad's Crown"
        ru = "Корона кочевника"
    }
    // context: ssu_named_red_and_gold_band_helmet.create.m.NameList
    {
        en = "Splinted Feathered Helmet"
        ru = ""
    }
    // FILE: scripts\items\legend_helmets\helm\ssu_named_steppe_helmet_with_mail.nut
    // context: ssu_named_steppe_helmet_with_mail.create.m.NameList
    {
        en = "Steppe Helmet"
        ru = ""
    }
    // context: ssu_named_steppe_helmet_with_mail.create.m.NameList
    {
        en = "Decorated Nasal Helmet"
        ru = ""
    }
    // context: ssu_named_steppe_helmet_with_mail.create.m.NameList
    {
        en = "Headdress Helmet"
        ru = ""
    }
    // context: ssu_named_steppe_helmet_with_mail.create.m.NameList
    {
        en = "Horsehair Helmet"
        ru = ""
    }
    // FILE: scripts\items\legend_helmets\vanity\ssu_dryad_mask.nut
    // context: ssu_dryad_mask.updateVariant.variant
    {
        en = "archer"
        ru = ""
    }
    // context: ssu_dryad_mask.updateVariant.variant
    {
        en = "warrior"
        ru = ""
    }
    // context: ssu_dryad_mask.updateVariant.variant
    {
        en = "shaman"
        ru = ""
    }
    // context: ssu_dryad_mask.updateVariant.variant
    {
        en = "tamer"
        ru = ""
    }
    // FILE: scripts\items\legend_helmets\vanity\ssu_necro_lorekeeper_head.nut
    // context: ssu_necro_lorekeeper_head.::inherit().create.m.ArmorDescription
    {
        en = "A Headpiece from ancient time offers both physical and mental protection."
        ru = ""
    }
    // FILE: scripts\items\weapons\named\ssu_named_arquebus.nut
    // context: ssu_named_arquebus.createRandomName
    {
        // return this.getRandomCharacterName(this.Const.Strings.SouthernNamesLast) + "\'s " + this.m.NameList[this.Math.rand(0, this.m.NameList.len() - 1)];
        mode = "pattern"
        en = "<this.getRandomCharacterName(this.Const.Strings.SouthernNamesLast)>'s <this.m.NameList[this.Math.rand(0, this.m.NameList.len()-1)]>"
        ru = ""
    }
    // context: ssu_named_arquebus.createRandomName
    {
        // return this.getRandomCharacterName(this.Const.Strings.NomadChampionStandalone) + "\'s " + this.m.NameList[this.Math.rand(0, this.m.NameList.len() - 1)];
        mode = "pattern"
        en = "<this.getRandomCharacterName(this.Const.Strings.NomadChampionStandalone)>'s <this.m.NameList[this.Math.rand(0, this.m.NameList.len()-1)]>"
        ru = ""
    }
    // FILE: scripts\scenarios\world\ssu_necro_lorekeeper_scenario.nut
    // context: ssu_necro_lorekeeper_scenario.onSpawnPlayer.n.addPlayerRelation()
    {
        en = "Wary of necromancers"
        ru = "Насторожен по отношению к некромантам"
    }
    // context: ssu_necro_lorekeeper_scenario.onSpawnPlayer.n.addPlayerRelation()
    {
        en = "To whom it may concern, my nuts hang"
        ru = "К сведению всех заинтересованных: мои яйца болтаются"
    }
    // context: ssu_necro_lorekeeper_scenario.onGenerateBro.bro.improveMood()
    {
        en = "I feel strange...but in a good way!"
        ru = ""
    }
    // context: ssu_necro_lorekeeper_scenario.onGenerateBro.bro.worsenMood()
    {
        en = "Is terrified for their life"
        ru = ""
    }
    // FILE: scripts\scenarios\world\ssu_sellswords_scenario.nut
    // context: ssu_sellswords_scenario.onSpawnAssets.bro.improveMood()
    {
        en = "A brand new day"
        ru = ""
    }
    // FILE: scripts\skills\actives\ssu_bone_cleaver_flurry.nut
    // context: ssu_bone_cleaver_flurry.create.m.KilledString
    {
        en = "Cleaved"
        ru = "Рассечён"
    }
    // FILE: scripts\skills\actives\ssu_bone_cleaver_slash.nut
    // context: ssu_bone_cleaver_slash.create.m.KilledString
    {
        en = "Rent"
        ru = ""
    }
    // FILE: scripts\skills\actives\ssu_earth_hammer_smite_skill.nut
    // context: ssu_earth_hammer_smite_skill.create.m.KilledString
    {
        en = "Crushed"
        ru = "Раздавлен"
    }
    // context: ssu_earth_hammer_smite_skill.onUse.Tactical.spawnAttackEffect()
    {
        en = "uproot"
        ru = ""
    }
    // FILE: scripts\skills\actives\ssu_fire_shell.nut
    // context: ssu_fire_shell.create.m.KilledString
    {
        en = "Blown to bits"
        ru = ""
    }
    // FILE: scripts\skills\actives\ssu_fire_shot.nut
    // context: ssu_fire_shot.getTooltip.ret.push().text.::SSU.text()
    {
        // text = ::SSU.text(::SSU.Strings.ssu_firearms.HitChance, accuracy >= 0 ? "%positive%" : "%negative%", accuracy >= 0 ? "+" + accuracy : accuracy, -3 + this.m.AdditionalHitChance)
        en = "%positive%"
        ru = ""
    }
    // context: ssu_fire_shot.getTooltip.ret.push().text.::SSU.text()
    {
        // text = ::SSU.text(::SSU.Strings.ssu_firearms.HitChance, accuracy >= 0 ? "%positive%" : "%negative%", accuracy >= 0 ? "+" + accuracy : accuracy, -3 + this.m.AdditionalHitChance)
        en = "%negative%"
        ru = ""
    }
    // FILE: scripts\skills\actives\ssu_ghost_spear_strike.nut
    // context: ssu_ghost_spear_strike.create.m.KilledString
    {
        en = "Chopped"
        ru = "Разрублен"
    }
    // FILE: scripts\skills\actives\ssu_jab.nut
    // context: ssu_jab.create.m.KilledString
    {
        en = "Impaled"
        ru = "Пронзён"
    }
    // FILE: scripts\skills\actives\ssu_rapid_shots.nut
    // context: ssu_rapid_shots.getTooltip.ret.push().text.::SSU.text()
    {
        // text = accuracy == 0 ? ::SSU.text(::SSU.Strings.ssu_firearms.HitChancePerTile, -3 + this.m.AdditionalHitChance) : ::SSU.text(::SSU.Strings.ssu_firearms.HitChance, accuracy >= 0 ? "%positive%" : "%negative%", accuracy >= 0 ? "+" + accuracy : accuracy, -3 + this.m.AdditionalHitChance)
        mode = "pattern"
        en = "<::SSU.text(::SSU.Strings.ssu_firearms.HitChance, %positive%, + + accuracy, -3 + this.m.AdditionalHitChance)>"
        ru = ""
    }
    // context: ssu_rapid_shots.getTooltip.ret.push().text.::SSU.text()
    {
        // text = accuracy == 0 ? ::SSU.text(::SSU.Strings.ssu_firearms.HitChancePerTile, -3 + this.m.AdditionalHitChance) : ::SSU.text(::SSU.Strings.ssu_firearms.HitChance, accuracy >= 0 ? "%positive%" : "%negative%", accuracy >= 0 ? "+" + accuracy : accuracy, -3 + this.m.AdditionalHitChance)
        mode = "pattern"
        en = "<::SSU.text(::SSU.Strings.ssu_firearms.HitChance, %positive%, accuracy, -3 + this.m.AdditionalHitChance)>"
        ru = ""
    }
    // context: ssu_rapid_shots.getTooltip.ret.push().text.::SSU.text()
    {
        // text = accuracy == 0 ? ::SSU.text(::SSU.Strings.ssu_firearms.HitChancePerTile, -3 + this.m.AdditionalHitChance) : ::SSU.text(::SSU.Strings.ssu_firearms.HitChance, accuracy >= 0 ? "%positive%" : "%negative%", accuracy >= 0 ? "+" + accuracy : accuracy, -3 + this.m.AdditionalHitChance)
        mode = "pattern"
        en = "<::SSU.text(::SSU.Strings.ssu_firearms.HitChance, %negative%, + + accuracy, -3 + this.m.AdditionalHitChance)>"
        ru = ""
    }
    // context: ssu_rapid_shots.getTooltip.ret.push().text.::SSU.text()
    {
        // text = accuracy == 0 ? ::SSU.text(::SSU.Strings.ssu_firearms.HitChancePerTile, -3 + this.m.AdditionalHitChance) : ::SSU.text(::SSU.Strings.ssu_firearms.HitChance, accuracy >= 0 ? "%positive%" : "%negative%", accuracy >= 0 ? "+" + accuracy : accuracy, -3 + this.m.AdditionalHitChance)
        mode = "pattern"
        en = "<::SSU.text(::SSU.Strings.ssu_firearms.HitChance, %negative%, accuracy, -3 + this.m.AdditionalHitChance)>"
        ru = ""
    }
    // FILE: scripts\skills\effects\ssu_flaming_arrows_effect.nut
    // context: ssu_flaming_arrows_effect.onApply.p.Type
    {
        en = "fire"
        ru = ""
    }
    // context: ssu_flaming_arrows_effect.onApply.p.Tooltip
    {
        en = "Fire rages here, melting armor and flesh alike"
        ru = ""
    }
    // FILE: scripts\skills\effects\ssu_fob_effect.nut
    // context: ssu_fob_effect.getName
    {
        // return this.m.Name + " (x" + this.m.Count + ")";
        mode = "pattern"
        en = "<this.m.Name> (x<this.m.Count>)"
        ru = ""
    }
    // FILE: scripts\skills\effects\ssu_phantom_strike_effect.nut
    // context: ssu_phantom_strike_effect.getName
    {
        // return this.m.Stacks > 0 ? this.m.Name + " (x" + this.m.Stacks + ")" : this.m.Name;
        mode = "pattern"
        en = "<this.m.Name> (x<this.m.Stacks>)"
        ru = ""
    }
    // FILE: scripts\skills\effects\ssu_sequence_wurm_effect.nut
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "fat"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "bleeder"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "ailing"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "fragile"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "asthmatic"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "clubfooted"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "clumsy"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded.actor.getSkills().removeByID()
    {
        // actor.getSkills().removeByID("trait." + trait);
        mode = "pattern"
        en = "trait.<trait>"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "tough"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "strong"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "quick"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "dexterous"
        ru = ""
    }
    // context: ssu_sequence_wurm_effect.onStrainAdded
    {
        en = "athletic"
        ru = ""
    }
    // FILE: scripts\events\events\ssu_blade_mocks_hedge_knight_event.nut
    // context: ssu_blade_mocks_hedge_knight_event.create.m.Screens.push().ID
    {
        en = "A"
        ru = ""
    }
    // context: ssu_blade_mocks_hedge_knight_event.onPrepareVariables._vars.push()
    {
        en = "swordmaster"
        ru = ""
    }
    // context: ssu_blade_mocks_hedge_knight_event.onPrepareVariables._vars.push()
    {
        en = "hedgeknight"
        ru = ""
    }
    // FILE: mod_sellswords\strings.nut
    // context: ::SSU.Strings.tooltip_events.Tooltip7
    {
        en = "Reserves/Fighting Status"
        ru = ""
    }
]
::Rosetta.add(rosetta, pairs);
