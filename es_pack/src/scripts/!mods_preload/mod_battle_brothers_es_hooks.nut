// The Spanish pack's own hooks: they pass through Rosetta texts that the game
// composes in Squirrel and that no hook of the upstream runtime intercepts
// (scenario menu, titles of the active contract panel, main menu notice,
// retinue, town subtitle, harbor, Morale bar, the dialog for entering combat
// and, since Batch 3, the whole tavern, the interior screens of the town
// buildings, the time of day on the map and the pause message). Strings with no
// registered pair are shown in English, like the rest of the pack: these hooks
// do not break with game updates.
//
// With Rosetta 0.5.0 the copies that the release already has were removed (the
// policy is to remove against a release, never against master): events and
// contracts (its global wrapper of ::buildTextFromTemplate translates the same
// raw template that our buildText intercepted; checked that _text arrives intact
// in event.nut:383 and contract.nut:603), the combat result screen, the loading
// tips, the map labels, the faction descriptions (they go through the template
// engine during world generation, that is, through the same wrapper) and the
// template of the harbor ship. Keeping a copy next to the wrapper is not
// harmless redundancy: the second pass retranslates text that is already in
// Spanish and a greedy rule can corrupt it (the "goza de" failure mode). That is
// why the removal is tied to the 0.5.0 require below: with an older runtime,
// these screens would go dark. What is left of Batch 2 is in Suor's plan
// (docs/more-hooks-plan.md) but not in a release: each piece will be removed
// when a release has it.
if (!("Rosetta" in getroottable())) return;

// Probe for Case 3 (campaign and scenario titles in the main menu): the upstream
// hooks of starting_scenario and of the tooltip exist and are finalized in time,
// but in play it comes out in English and with no NOT FOUND in the log. To
// probe: set to true, start the game, open the campaign selector and move the
// mouse over a DLC banner, then look at log.html. Off by default and with no
// effect at all: it neither translates nor writes anything to the log.
local SONDA_CASO3 = false;

local def = {
    ID = "mod_battle_brothers_es_hooks"
    Name = "Battle Brothers en Español (hooks)"
    Version = "6.0.0"
}
local mod = ::Hooks.register(def.ID, def.Version, def.Name);
mod.require("mod_rosetta >= 0.5.0");

// Modern Hooks applies the hooks of each class in registration order, and
// Legends registers its own in its queue, which goes after this one. Where
// Legends replaces the function without calling the original, or calls it and
// then rewrites in English what was translated, the hook has to be registered
// after theirs: porFueraDeLegends (outside Legends) stores it, and the queue at
// the end of the file, which asks for >mod_legends, registers it. Without
// Legends, the two queues are at the same level in the MH graph and run in the
// order in which they are queued, so the base game does not change. The probe
// sq_probe_cadena_legends.nut watches the list.
local tardios = [];
local porFueraDeLegends = function (_src, _f) { tardios.push([_src, _f]); };

mod.queue(">mod_rosetta", function () {
    local _ = ::Rosetta._;
    local simpleGetter = @(__original) function () {
        return _(__original());
    }

    // Case 2: the titles "Objectives" and "Payment" of the ACTIVE contract
    // panel, which calls getUIBulletpoints directly
    // (world_active_contract_panel_module.nut:54) without going through the
    // getUIList that 0.5.0 hooks. The texts of the items go through buildText,
    // that is, through the global wrapper of the runtime. Only the titles are
    // missing here. On the negotiation screen getUIList calls in here and its
    // listHook retranslates the title that is already in Spanish: an expected
    // double _(), which costs one NOT FOUND of "Objetivos"/"Pago" in the log and
    // nothing else (they are literal pairs, no greedy rule can match them).
    mod.hook("scripts/contracts/contract", function (q) {
        q.getUIBulletpoints = @(__original) function (_objectives = true, _payment = true) {
            local ret = __original(_objectives, _payment);
            foreach (r in ret)
                if ("title" in r) r.title = _(r.title);
            return ret;
        }
    })

    // The two campaign intros (early_access and southern_quickstart) are titled
    // "The " + name of the company, already concatenated, so the pair of "The
    // %companyname%" does not match and "The Los Focalistas" came out ("Los
    // Focalistas" is a company name). In Spanish the title is the name as it is,
    // without translating it.
    //
    // The same in the effects list of six events: "X leaves the " or "X joins
    // the " + the name (desertion, the bastard and the assassin, the disowned
    // noble, the mercenary who leaves...). A rule "<a:str> leaves the <b:str>"
    // swallowed any sentence with "leaves the". Here only the one that ends
    // exactly in the name of the company is touched.
    local VERBOS = [[" leaves the ", " deja a "], [" joins the ", " se une a "]];
    mod.hook("scripts/events/event", function (q) {
        q.getUITitle = @(__original) function () {
            local nombre = ::World.Assets.getName();
            return this.m.Title == "The " + nombre ? nombre : __original();
        }
        q.getUIList = @(__original) function () {
            local ret = __original();
            local nombre = ::World.Assets.getName();
            foreach (list in ret)
                foreach (item in list.items) {
                    if (typeof item.text != "string") continue;
                    foreach (v in VERBOS) {
                        local cola = v[0] + nombre;
                        if (item.text.len() > cola.len() && ::std.Str.endswith(item.text, cola)) {
                            item.text = item.text.slice(0, -cola.len()) + v[1] + nombre;
                            break;
                        }
                    }
                }
            return ret;
        }
    })

    // Case 6: the main menu notice. The literal is embedded in
    // main_menu_screen.connect(), so it is allowed to connect and the translated
    // MOTD is pushed again. If the game changes the literal, the pair does not
    // match and nothing is pushed again: the vanilla text stays, in English.
    mod.hook("scripts/ui/screens/menu/main_menu_screen", function (q) {
        q.connect = @(__original) function () {
            local ret = __original();
            local motd = "Battle Brothers is a challenging game. Losses and comebacks are part of the gameplay.\n\nIt's recommended that you start with 'Beginner' difficulty and the tutorial origin!";
            local es = _(motd);
            if (es != motd && this.m.JSHandle != null)
                this.m.JSHandle.asyncCall("setMOTD", es);
            return ret;
        }
    })

    // Batch 2, written on 25 Aug 2026 with the tracing from the case notes. All
    // the pairs that these hooks use already exist in the corpus: here only the
    // text paths are opened.

    // Case 3b: the "Escenarios" (scenarios) menu of the main menu (tactical
    // demos). The names and descriptions are embedded in main_menu_state, they
    // do not come from the tactical scenario_*.nut files, and the UI module only
    // passes them along. No subclasses of main_menu_state: hook and not
    // hookTree.
    mod.hook("scripts/states/main_menu_state", function (q) {
        q.scenario_menu_module_onQueryData = @(__original) function () {
            local ret = __original();
            foreach (r in ret) {
                if ("name" in r) r.name = _(r.name);
                if ("description" in r) r.description = _(r.description);
            }
            return ret;
        }
    })

    // Case 10: retinue screen. The getters of follower feed the hiring screen
    // (retinue_manager.getFollowersForUI) and the tooltip already hooked by
    // upstream. None of the 18 subclasses redefines them, so a hook on the base.
    // The wrappers return copies (map creates a new array and the Requirements
    // are cloned) so as not to change the state of the follower, which the game
    // rewrites on each update.
    mod.hook("scripts/retinue/follower", function (q) {
        q.getName = simpleGetter;
        q.getDescription = simpleGetter;
        q.getEffects = @(__original) function () {
            return __original().map(_);
        }
        q.getRequirements = @(__original) function () {
            return __original().map(function (r) {
                local c = clone r;
                if ("Text" in c) c.Text = _(c.Text);
                return c;
            });
        }
    })
    // The title and the subtitle of the main retinue panel are embedded in the
    // screen module itself. Legends 20 rewrites them in English after the
    // original ("Camping Tools"), so this hook goes outside theirs.
    porFueraDeLegends("scripts/ui/screens/world/modules/world_campfire_screen/campfire_main_dialog_module", function (q) {
        q.queryData = @(__original) function () {
            local ret = __original();
            if (ret != null) {
                if ("Title" in ret) ret.Title = _(ret.Title);
                if ("SubTitle" in ret) ret.SubTitle = _(ret.SubTitle);
            }
            return ret;
        }
    })

    // Case 11: the subtitle of the town screen. settlement has two fields that
    // are almost twins: m.Description (long, with a period) travels through the
    // map tooltip, already hooked, and m.UIDescription (short) only comes out
    // through getUIInformation, which nobody intercepts. The Title is the proper
    // name of the settlement and passes untouched. No subclasses that redefine
    // the method: hook.
    mod.hook("scripts/entity/world/settlement", function (q) {
        q.getUIInformation = @(__original) function () {
            local ret = __original();
            if (ret != null && "SubTitle" in ret) ret.SubTitle = _(ret.SubTitle);
            return ret;
        }
        // Batch 3 (Case 21): the local rumors of the settlement (m.Rumors points
        // to the arrays RumorsXSettlement/RumorsItems* by reference) are mixed
        // with the general ones in the tavern. They are translated here, with
        // the raw template (%settlement% intact) against its literal pair,
        // before the tavern composes them and buildText fills them in.
        q.getRumors = @(__original) function () {
            return __original().map(_);
        }
    })

    // Case 12: the harbor screen. getUITravelRoster composes title, subtitle,
    // "Sail to X" (it matches the corpus pattern) and the background text of
    // each destination, and none of that goes through Rosetta. The random
    // description of the ship is no longer touched here: it is composed with
    // buildTextFromTemplate and the global wrapper of 0.5.0 translates the raw
    // template, which is exactly what our removed copy did.
    // port_oriental_building inherits the method without redefining it: hook.
    // The Fantasy Brothers portal copies the method without inheriting from this
    // building: fantasybro.nut gives it the same function
    // (::BattleBrothersEs.destinos).
    local destinos = function (ret) {
        if (ret == null) return ret;
        if ("Title" in ret) ret.Title = _(ret.Title);
        if ("SubTitle" in ret) ret.SubTitle = _(ret.SubTitle);
        if ("Roster" in ret) {
            foreach (r in ret.Roster) {
                if ("ListName" in r) r.ListName = _(r.ListName);
                // BackgroundText = description of the destination + "<br><br>" +
                // the description of the ship, which already arrives in Spanish
                // through the buildTextFromTemplate wrapper of the runtime. What
                // is missing is the first half, which is used raw here without
                // going through the map tooltip.
                if ("BackgroundText" in r) {
                    local sep = r.BackgroundText.find("<br><br>");
                    r.BackgroundText = sep == null ? _(r.BackgroundText)
                        : _(r.BackgroundText.slice(0, sep)) + r.BackgroundText.slice(sep);
                }
            }
        }
        return ret;
    };
    mod.hook("scripts/entity/world/settlements/buildings/port_building", function (q) {
        q.getUITravelRoster = @(__original) function () {
            return destinos(__original());
        }
    })

    // Case 13 (factions), removed with 0.5.0: merging the template with the real
    // names goes through buildTextFromTemplate, so the global wrapper of the
    // runtime translates it in the same window that our copy used (and with the
    // same limitation: new campaigns only, the saved ones have the merged text
    // in English inside the save).

    // Case 14: the label of the Morale bar ("Steady"). It comes from
    // Const.MoraleStateName, read by index, so the table is not touched (the
    // lesson of ArmorStateName): the two consumers are intercepted, the
    // character screen (data_helper) and the initiative bar of tactical combat.
    // The tooltip of the mood icon is already translated through the generic
    // tooltip text path.
    mod.hook("scripts/ui/global/data_helper", function (q) {
        q.addStatsToUIData = @(__original) function (_entity, _target) {
            __original(_entity, _target);
            if ("moraleLabel" in _target) _target.moraleLabel = _(_target.moraleLabel);
        }
    })
    mod.hook("scripts/ui/screens/tactical/modules/turn_sequence_bar/turn_sequence_bar", function (q) {
        q.convertEntityToUIData = @(__original) function (_entity, isLastEntity = false) {
            local ret = __original(_entity, isLastEntity);
            if (ret != null && "moraleLabel" in ret) ret.moraleLabel = _(ret.moraleLabel);
            return ret;
        }
    })

    // Case 15: the map dialog for entering combat (central text and the "Fall
    // back!"/"Flee!" button). All the callers (contracts, events, world AI)
    // converge on world_combat_dialog.show, which is the real sq-js boundary, a
    // flat table like loading_screen: hook.
    mod.hook("scripts/ui/screens/world/world_combat_dialog", function (q) {
        q.show = @(__original) function (_entities, _allyBanners, _enemyBanners, _allowDisengage, _allowFormationPicking, _text, _image, _disengageText = "Cancel") {
            // Added on 29 Aug: the troop list too. world_state.nut:2351 composes
            // each Name as "A " + EntityName or as quantity + EntityNamePlural,
            // and nobody looks that table up in Rosetta: in play "A few Brigand
            // Thugs" came out under a text already in Spanish. The quantity
            // patterns of the corpus ("A few <troops:t>") resolve the name
            // inside. The row is copied so as not to change the one of the game.
            if (typeof _entities == "array") {
                local trad = [];
                foreach (e in _entities) {
                    if (typeof e == "table" && "Name" in e) {
                        local c = clone e;
                        c.Name = _(c.Name);
                        trad.push(c);
                    } else trad.push(e);
                }
                _entities = trad;
            }
            return __original(_entities, _allyBanners, _enemyBanners, _allowDisengage, _allowFormationPicking, _(_text), _image, _(_disengageText));
        }
    })

    // Case 16: the connector of the list of brothers ("A, B and C") that
    // asset_manager.getAllBrotherNames() composes at runtime and that travels
    // embedded in the prose of events. No data rule can see it from the inside
    // (the piece arrives already composed with proper names), so the connector
    // is translated in the composition itself. The comma stays as it is.
    mod.hook("scripts/states/world/asset_manager", function (q) {
        q.getAllBrotherNames = @(__original) function () {
            return ::std.Str.replace(__original(), " and ", " y ");
        }
    })

    // Case 18: the ambition text of the top bar of the map. ambition_manager
    // pushes getUIText() to TopbarAmbitionModule.setText
    // (ambition_manager.nut:311,319,507) and from there it goes straight to JS:
    // neither the ambition literals with a pair nor their variants with progress
    // "(n/8)" went through Rosetta. It is translated at the boundary. The final
    // parenthesis ("(0/4)", "(Almost Over)") is split off by the rule for
    // concatenations (piezas.nut). No subclasses: hook.
    mod.hook("scripts/ui/screens/world/modules/topbar/world_screen_topbar_ambition_module", function (q) {
        q.setText = @(__original) function (_text) {
            return __original(::Rosetta._(_text));
        }
    })

    // Case 17: the famed lindwurm shield. Its createRandomName returns only the
    // prefix WITH A TRAILING SPACE (named_lindwurm_shield.nut:43, unlike the
    // base class, which concatenates prefix
    // + " " + noun), and the Rosetta lookup is exact: the six prefixes already translated in the
    // corpus (Piel de dragón, Escama de wyrm...) did not match because of that
    // space. Trimming it here also fixes the cosmetic defect of vanilla. The
    // translation is done by the item getName of the runtime, as always. No
    // subclasses: hook. It only reaches names generated after installing the
    // pack. Those saved in the campaign keep their space and stay in English.
    mod.hook("scripts/items/shields/named/named_lindwurm_shield", function (q) {
        q.createRandomName = @(__original) function () {
            return strip(__original());
        }
    })

    // Famed items, as a proper name (piezas.nut). The classes that all of them
    // inherit from. Those that Legends adds go in legends.nut.
    foreach (clase in ["weapons/named/named_weapon", "shields/named/named_shield", "armor/named/named_armor", "helmets/named/named_helmet"])
        mod.hookTree("scripts/items/" + clase, ::BattleBrothersEs.enganchaPieza);

    // Batch 3, written on 29 Aug 2026 with what came out of the QA session of 28
    // Aug. The interior screens of the town buildings compose their
    // Title/SubTitle (and more) in the queryData of each world_town_screen
    // module and nothing goes through Rosetta. All the pairs already exist in
    // the corpus (checked one by one). Same style as Batch 2: translate at the
    // sq-js boundary, without touching tables read by index.

    // Case 19: the tavern. queryData composes title, subtitle, the payment texts
    // (patterns with a price) and the rumor. onQueryRumor and onDrink return the
    // paid rumor and the result of the round. The rumor arrives as an envelope
    // "intro\n\n[color]rumor[/color]\n\n" and is matched by the envelope pattern
    // of the corpus (the intro with :t; the rumor piece arrives ALREADY in
    // Spanish because of Case 20 and goes raw). The lines of the round ("X is
    // now drunk", "X gets eager") match their corpus patterns. The name of the
    // brother already arrives translated and the rules insert it raw.
    local trTavern = function (ret) {
        if (ret == null) return ret;
        foreach (k in ["Title", "SubTitle", "Rumor", "LeftInfo", "RightInfo"])
            if (k in ret && ret[k] != null) ret[k] = _(ret[k]);
        if ("Drink" in ret && ret.Drink != null) {
            if ("Intro" in ret.Drink) ret.Drink.Intro = _(ret.Drink.Intro);
            if ("Result" in ret.Drink)
                foreach (r in ret.Drink.Result)
                    if ("Text" in r) r.Text = _(r.Text);
        }
        return ret;
    };
    mod.hook("scripts/ui/screens/world/modules/world_town_screen/town_tavern_dialog_module", function (q) {
        q.queryData = @(__original) function () { return trTavern(__original()); }
        q.onQueryRumor = @(__original) function () { return trTavern(__original()); }
        q.onDrink = @(__original) function () { return trTavern(__original()); }
    })

    // Case 20: the arrays of tavern rumors. The game picks the rumor from
    // Const.Strings.Rumors* and passes it through buildText BEFORE returning it,
    // so it reaches the envelope already filled in (%randomfemalename% replaced)
    // and no literal pair can match it. The arrays are translated only once, on
    // first use (with Rosetta already active), raw template against literal
    // pair, which is the same design that events and contracts use with the
    // runtime wrapper. They are read by value (extend and random pick), never by
    // index, so changing them breaks nothing. PayTavernRumorsIntro stays IN
    // ENGLISH on purpose: the :t of the envelope pattern resolves it, and
    // translating it beforehand would kill that :t (the lesson of the guard).
    // Update of 29 Aug: the fixed list of five tables fell short. The tavern
    // also mixes in RumorsItemsOrcs/Goblins/Bandits/Undead/Barbarians/Nomads
    // (arrays of arrays, indexed by category) and the Rumors*Settlement of each
    // terrain. In play two rumors of RumorsItemsBandits came out in English (QA
    // 29 Aug). Now Const.Strings is traversed and EVERYTHING that starts with
    // "Rumors" is translated, with one level of nesting.
    //
    // Correction of 30 Aug: the idea of leaving PayTavernRumorsIntro in English
    // so that the :t of the envelope pattern would resolve it was wrong. That
    // pattern, "<intro:str>\n\n[color=#bcad8c]\x22<rumor:str>\x22[/color]\n\n",
    // can NEVER match, and not because of the guard but because of the index.
    // The runtime files each rule under the first word of its pattern
    // (_ruleKey), and this one has no literal word, only punctuation, so the key
    // it gets is "[color=#" and no real string generates it (strings do have
    // their tags removed before their keys are taken). The rule ends up filed in
    // a drawer that nobody opens. In play the intro always came out in English
    // ("The innkeeper rings a bell...", QA 30 Aug) with the rumor already in
    // Spanish next to it.
    //
    // So the intro is translated like everything else, and the envelope is split
    // by hand on returning from getRumor, which is deterministic and does not
    // depend on the rule index. Two of the intros are not in any table: they are
    // written directly in tavern_building (the free rumor and the "there is
    // nothing more to tell" one).
    //
    // The situation rumors are the other gap: the tavern mixes the
    // Const.Strings.Rumors* with settlement.getRumors() and
    // situation.getRumors(), which come from each live situation of the world
    // and are not in Const. That is where the one about raided roads came out in
    // English ("The guardsmen are doing what they can...").
    local SEPARADOR = "\n\n[color=#bcad8c]\"";
    local rumorArraysDone = false;
    local function traducirArray(_a) {
        foreach (i, s in _a) {
            if (typeof s == "string") _a[i] = _(s);
            else if (typeof s == "array")
                foreach (j, t in s) if (typeof t == "string") s[j] = _(t);
        }
    }
    local function traducirRumores() {
        if (rumorArraysDone) return;
        rumorArraysDone = true;
        // The two intros go separately: they do not start with "Rumors". The one
        // of the drinking round is a text on its own. The one of the paid rumor
        // is the envelope.
        traducirArray(::Const.Strings.PayTavernRoundIntro);
        traducirArray(::Const.Strings.PayTavernRumorsIntro);
        foreach (key, val in ::Const.Strings) {
            if (typeof key != "string" || key.len() < 6 || key.slice(0, 6) != "Rumors") continue;
            if (typeof val == "array") traducirArray(val);
        }
    }
    // The split envelope: intro + separator + rumor + closing. The rumor already
    // comes translated from the table and with its %vars% replaced, so only the
    // intro is touched, which is literal and has a pair.
    local function traducirIntro(_t) {
        if (typeof _t != "string") return _t;
        local i = _t.find(SEPARADOR);
        if (i == null) return _(_t);          // just "The patrons talk about this and that."
        local intro = _t.slice(0, i);
        local tr = _(intro);
        return tr == intro ? _t : tr + _t.slice(i);
    }
    // Legends 20 replaces getRumor without calling the original: this hook goes
    // outside theirs.
    porFueraDeLegends("scripts/entity/world/settlements/buildings/tavern_building", function (q) {
        q.getRumor = @(__original) function (_isPaidFor = false) {
            traducirRumores();
            local ret = __original(_isPaidFor);
            return traducirIntro(ret);
        }
    })
    // The rumors that each situation and each settlement contributes. They are
    // translated in the getter, on a copy, because the array lives in the
    // situation and we do not want to save it translated in the campaign.
    local trRumores = @(__original) function () {
        local ret = __original();
        if (typeof ret != "array") return ret;
        local out = [];
        foreach (r in ret) out.push(typeof r == "string" ? _(r) : r);
        return out;
    };
    mod.hookTree("scripts/entity/world/settlements/situations/situation", function (q) {
        q.getRumors = trRumores;
    })
    mod.hookTree("scripts/entity/world/settlement", function (q) {
        q.getRumors = trRumores;
    })

    // Case 22: the rest of the interior screens of the town. Each module
    // composes Title/SubTitle in its own query (different names per module,
    // checked in vanilla): taxidermist in queryBlueprints (onCraft reuses that
    // method, so it is covered), temple, training hall and barber in
    // queryRosterInformation, and the market in queryShopInformation (there
    // Title/SubTitle come from the getName and getDescription of the shop). The
    // harbor is already covered by Case 12.
    local trTitles = function (ret) {
        if (ret != null) {
            if ("Title" in ret) ret.Title = _(ret.Title);
            if ("SubTitle" in ret) ret.SubTitle = _(ret.SubTitle);
        }
        return ret;
    };
    mod.hook("scripts/ui/screens/world/modules/world_town_screen/town_taxidermist_dialog_module", function (q) {
        q.queryBlueprints = @(__original) function () { return trTitles(__original()); }
    })
    // The temple is hooked whole in Case 36, further down: besides the title it
    // has the list of injuries, and this way the method is wrapped only once.
    // The training hall also has the three exercises, which the module puts in
    // Roster[i].Training with their raw name: in play the list came out in
    // English ("Sparring Fight", "Veteran's Lessons", "Rigorous Schooling") with
    // the tooltips in Spanish next to it, since those go by id (QA 30 Aug).
    mod.hook("scripts/ui/screens/world/modules/world_town_screen/town_training_dialog_module", function (q) {
        q.queryRosterInformation = @(__original) function () {
            local ret = trTitles(__original());
            if (ret != null && "Roster" in ret && typeof ret.Roster == "array") {
                foreach (e in ret.Roster) {
                    if (typeof e != "table" || !("Training" in e)) continue;
                    foreach (t in e.Training)
                        if (typeof t == "table" && "name" in t) t.name = _(t.name);
                }
            }
            return ret;
        }
    })
    mod.hook("scripts/ui/screens/world/modules/world_town_screen/town_barber_dialog_module", function (q) {
        q.queryRosterInformation = @(__original) function () { return trTitles(__original()); }
    })
    mod.hook("scripts/ui/screens/world/modules/world_town_screen/town_shop_dialog_module", function (q) {
        q.queryShopInformation = @(__original) function () { return trTitles(__original()); }
    })

    // Case 23: the time of day in the map label ("Dawn", "Midday"...). The
    // datasource module of the topbar takes it from
    // Const.Strings.World.TimeOfDay by index and pushes it to JS. The table is
    // not changed permanently (the lesson of ArmorStateName): it is changed only
    // during the call, so the wrapper does not duplicate the vanilla logic and
    // survives its changes. The eight values have a pair. The word "Day" of the
    // same label is composed in the JS layer and is handled separately (case
    // notes, ui layer).
    mod.hook("scripts/ui/screens/world/modules/topbar/world_screen_topbar_datasource_module", function (q) {
        q.updateTimeInformation = @(__original) function () {
            local orig = ::Const.Strings.World.TimeOfDay;
            ::Const.Strings.World.TimeOfDay = orig.map(_);
            __original();
            ::Const.Strings.World.TimeOfDay = orig;
        }
    })

    // Case 24: the central pause message of the map ("PAUSED" and "(Press
    // Spacebar)"), which world_state pushes through showMessage straight to JS.
    // The two pairs exist. Legends wraps this hook from the outside and arrives
    // here with _secondary turned into a list (the notice and the camp report),
    // so each line is translated.
    mod.hook("scripts/ui/screens/world/modules/topbar/world_screen_topbar_daytime_module", function (q) {
        q.showMessage = @(__original) function (_primary, _secondary) {
            local sec = typeof _secondary == "array" ? _secondary.map(@(s) _(s)) : _(_secondary);
            return __original(_(_primary), sec);
        }
    })

    // Case 25: the Factions and relations screen (QA 28 Aug, point 5).
    // convertFactionsToUIData composes the renown of the laurel and the
    // reputation of the scales (BusinessReputation/MoralReputation, with a
    // pair), and for each faction the name ("House X" matches the corpus
    // pattern, "Free City of X" its own), the motto (the list in strings.nut is
    // whole in the corpus) and the relation ("Neutral", "Friendly"..., with a
    // pair). The description is NOT touched on purpose: it already arrives in
    // Spanish through the world generation wrapper (or merged in English inside
    // the save) and passing it through the rules again is the failure mode of
    // the re-render. Legends 20 replaces the function without calling the
    // original (this hook goes outside theirs) and adds the traits of each noble
    // house (Traits[].Name, "Ambitious"...).
    porFueraDeLegends("scripts/ui/screens/world/world_relations_screen", function (q) {
        q.convertFactionsToUIData = @(__original) function () {
            local ret = __original();
            if (ret == null) return ret;
            if ("BusinessReputation" in ret) ret.BusinessReputation = _(ret.BusinessReputation);
            // "Cruel" shares its pair with the prefix of a legendary weapon,
            // which goes in lowercase ("Hacha cruel", "cruel axe"). The
            // reputation is a label and starts with a capital.
            if ("MoralReputation" in ret) {
                local t = _(ret.MoralReputation);
                ret.MoralReputation = t.len() > 0 ? t.slice(0, 1).toupper() + t.slice(1) : t;
            }
            if ("Factions" in ret) {
                foreach (f in ret.Factions) {
                    if ("Name" in f) f.Name = _(f.Name);
                    if ("Motto" in f) f.Motto = _(f.Motto);
                    if ("Relation" in f) f.Relation = _(f.Relation);
                    // The description HAS been touched since 29 Aug. The earlier
                    // caution was for fear of the re-render of a greedy rule
                    // over text already translated, but in play it was seen that
                    // each village is a faction and its description ("A village
                    // living off of lumber...") came out in English with the
                    // pair filled in. The greedy rule behind that fear (the one
                    // of the " by " of the obituary) no longer exists.
                    if ("Description" in f) f.Description = _(f.Description);
                    if ("Traits" in f && typeof f.Traits == "array")
                        foreach (t in f.Traits)
                            if (typeof t == "table" && "Name" in t) t.Name = _(t.Name);
                }
            }
            return ret;
        }
    })

    // Case 26: the renown "Unknown" under the laurel of the retinue (QA 28 Aug,
    // point 14) and of any other screen that shows the Assets: it travels in
    // convertAssetsInformationToUIData of data_helper. Same file as Case 14. It
    // is added to the hook in a separate registration so as not to mix methods.
    mod.hook("scripts/ui/global/data_helper", function (q) {
        q.convertAssetsInformationToUIData = @(__original) function () {
            local ret = __original();
            if (ret != null && "BusinessReputation" in ret) ret.BusinessReputation = _(ret.BusinessReputation);
            return ret;
        }
    })

    // Case 27: the data of the perk tree that are pushed to JS. The dialog for
    // unlocking a perk (ui layer) shows _perk.Name and _perk.Tooltip just as
    // they arrive from convertPerksToUIData, which returns Const.Perks.Perks
    // raw. The mouse-over tooltip goes by another channel (already hooked by
    // upstream) and that is why it was seen in Spanish while the dialog came out
    // in English. A translated COPY is returned (rows and perks cloned) so as
    // not to change the table, which others read by index and by ID.
    mod.hook("scripts/ui/global/data_helper", function (q) {
        local trPerk = function (p) {
            local c = clone p;
            if ("Name" in c) c.Name = _(c.Name);
            if ("Tooltip" in c) c.Tooltip = _(c.Tooltip);
            return c;
        };
        q.convertPerksToUIData = @(__original) function () {
            local ret = __original();
            if (typeof ret != "array") return ret;
            return ret.map(@(row) typeof row == "array" ? row.map(trPerk) : row);
        }
        q.convertPerkToUIData = @(__original) function (_perkId) {
            local ret = __original(_perkId);
            if (ret != null) {
                if ("name" in ret) ret.name = _(ret.name);
                if ("description" in ret) ret.description = _(ret.description);
            }
            return ret;
        }
    })

    // Case 28: the VALUES that fill in the %placeholders% of events, contracts,
    // ambitions and rumors. The global wrapper of ::buildTextFromTemplate in the
    // runtime translates the TEMPLATE, but the values travel separately and
    // arrive raw: the tutorial gives the task of hunting "%boss%" and there the
    // game puts Flags.get("BossName"), that is, "Hoggart the Weasel" in the
    // middle of the Spanish prose, with the pair "Hoggart la Comadreja" filled
    // in and unused (QA 29 Aug, first window of "La última batalla", "the last
    // battle"). The same route serves the names of the bandit leaders, the
    // champion titles, the noble houses, the terrain and the directions. The
    // global is wrapped again, in a chain: each wrapper captures the current
    // value and calls the previous one, so the order with respect to the runtime
    // makes no difference (whether the template or the values are translated
    // first, the result is the same). A NEW list is built and that of the caller
    // is not changed, since in generateName it is the same one on each draw. The
    // risk of translating blindly has been measured: the 966 literals of the
    // name tables of the game (character_names.nut and world_location_names.nut)
    // are all in the corpus, 551 as an identity pair (first names, which stay
    // intact) and 407 with the nickname translated on purpose. Those that are
    // not prose are left out by key: the name of the company is written by the
    // player, and SPEECH_ON, OOC and the images are markup.
    local crudas = {
        companyname = true, SPEECH_ON = true, SPEECH_OFF = true,
        OOC = true, OOC_OFF = true, terrainImage = true, townImage = true
    };
    // And the other half of the same problem: the screens that the game COMPOSES
    // by concatenation. In the payment negotiation, negotiation_templates.nut
    // assigns the opening block (which ends in "}") and then CONCATENATES the
    // payment block (which starts with "{"). The corpus has the two halves as
    // separate pairs, because that is how the extractor saw them, but the
    // runtime receives the concatenation and matches neither. That is why the
    // window of "¿De cuánto dinero estamos hablando?" ("How much money are we
    // talking about?") came out whole in English (QA 29 Aug) while the rest of
    // the contract was in Spanish. It is cut at the boundary "}{" or "} {" and
    // the cut is only accepted if BOTH halves translate: if one has no pair, the
    // text is left as it is and no half sentence is stitched.
    local function partirYTraducir(_t) {
        local a = _t.find("} {"), b = _t.find("}{");
        local corte = null;
        if (a != null) corte = a + 2;
        if (b != null && (corte == null || b + 1 < corte)) corte = b + 1;
        if (corte == null) return _t;
        local uno = _t.slice(0, corte), dos = _t.slice(corte);
        local t1 = _(uno), t2 = _(dos);
        if (t1 != uno && t2 != dos) return t1 + t2;
        return _t;
    }

    // Some values arrive colored whole ("[color=#6f91c9]Direwolves[/color]",
    // with Const.UI.getColorized in the Legends contracts) and so do not match
    // the pair of the name: if the whole value does not translate, what is
    // inside is translated. And those that are a composed name + title
    // ("%barbarianname%", Case 44). The name of a noble house sometimes arrives
    // on its own (getNameOnly), and on its own it is the literal of something
    // else: "Lance" is also a weapon. It is looked up as "House X", which has
    // its own rules, and what follows "Casa " is returned. The noble who escapes
    // from the caravan arrives composed, "Ulrich von X", and the rule supplies
    // the particle: "Ulrich de Gris", "Ulrich von Kaltenborn".
    local deCasa = {
        noblehouse = true, noblehouse1 = true, noblehouse2 = true, noblehousename = true,
        othernoblehouse = true, randomnoblehouse = true, enemynoblehouse = true
    };
    local function traduceCasa(_v) {
        if (_v.find("House ") == 0) return _(_v);
        local t = _("House " + _v);
        return t.find("Casa ") == 0 ? t.slice(5) : _v;
    }
    local function traduceValor(_v) {
        local von = _v.find(" von ");
        if (von != null && _v.find(" ") == von) return _v.slice(0, von + 1) + _(_v.slice(von + 1));
        local t = _(_v);
        if (t == _v && "BattleBrothersEs" in getroottable() && "traduceTitulo" in ::BattleBrothersEs)
            t = ::BattleBrothersEs.traduceTitulo(_v);
        if (t != _v || _v.find("[color=") != 0 || _v.len() < 16 || _v.slice(-8) != "[/color]") return t;
        local i = _v.find("]"), dentro = _v.slice(i + 1, -8);
        local td = _(dentro);
        return td != dentro ? _v.slice(0, i + 1) + td + "[/color]" : _v;
    }

    local buildTextFromTemplate = ::buildTextFromTemplate;
    ::buildTextFromTemplate = function (_text, _vars) {
        local vars = [];
        foreach (v in _vars) {
            if (typeof v == "array" && v.len() == 2 && typeof v[1] == "string"
                    && v[1] != "" && !(v[0] in crudas))
                vars.push([v[0], v[0] in deCasa ? traduceCasa(v[1]) : traduceValor(v[1])]);
            else
                vars.push(v);
        }
        local texto = typeof _text == "string" ? partirYTraducir(_text) : _text;
        return buildTextFromTemplate(texto, vars);
    }

    // Case 29: the two full-screen dialogs of tactical combat. They are served
    // by tactical_dialog_screen.show with five separate strings (title,
    // subtitle, body and the two buttons) and none goes through Rosetta: in play
    // the one of "The Enemy Retreats", with its "It's over" and its "Run them
    // down!", came out whole in English (QA 29 Aug). The same hook covers the
    // one for retreating yourself ("Retreat From Combat"), which has not been
    // seen yet. The five pairs already exist in the corpus, including the two
    // long bodies of Const.Strings.UI.
    mod.hook("scripts/ui/screens/tactical/tactical_dialog_screen", function (q) {
        q.show = @(__original) function (_title, _subTitle, _text, _yesButton, _noButton, _yesCallback, _noCallback = null) {
            return __original(_(_title), _(_subTitle), _(_text), _(_yesButton), _(_noButton), _yesCallback, _noCallback);
        }
    })

    // Case 43: the last button of the combat menu. tactical_state chooses the
    // text ("Quit", or "Quit & Retire" in ironman) and passes it to
    // tactical_menu_screen.show, which sends it to JS without going through
    // Rosetta: in ironman "Quit & Retire" came out among the buttons in Spanish.
    // The two pairs exist.
    mod.hook("scripts/ui/screens/menu/tactical_menu_screen", function (q) {
        q.show = @(__original) function (_isRetreatAllowed, _isQuitAllowed, _quitText) {
            return __original(_isRetreatAllowed, _isQuitAllowed, typeof _quitText == "string" ? _(_quitText) : _quitText);
        }
    })

    // Case 44: champion names with the title attached. Almost all the titles of
    // the game go separately, in m.Title, and are translated when read. But
    // there are names that the game composes in English and saves in m.Name,
    // which nobody translates: "Mukhtar the Desert Raider" came out in combat
    // (QA 29 Oct). They are:
    //   - the champions of the spawn tables: world_entity_common (addTroop and
    //     addUnitsToCombat, and their copies in Legends) names them
    //     generateName(NameList) + " " + TitleList[...], and setupEntity passes it to the
    //     character with setName (tactical_entity_manager.nut:2146);
    //   - the nomad leader (name + NomadChampionTitles) and the noble (NobleTitles + name),
    //     which set it themselves in create;
    //   - the template values %randomvizier% (character_background) and %barbarianname%
    //     (drive_away_barbarians_contract), which go through Case 28.
    // All the titles have a pair. What has none is the concatenation. It is
    // translated in setupEntity, which every character that enters combat goes
    // through, instead of in each generateName: Legends replaces that of the
    // noble whole and would take the hook with it. The lists are read from
    // Const.Strings on first use (all the "*Titles", with those of Legends), not
    // from a fixed table.
    local titulos = null;
    local function traduceTitulo(_s) {
        if (typeof _s != "string" || _s == "") return _s;
        if (titulos == null) {
            titulos = [];
            foreach (k, v in ::Const.Strings)
                if (typeof v == "array" && k.len() > 6 && k.slice(-6) == "Titles")
                    foreach (x in v)
                        if (typeof x == "string" && x != "") titulos.push(x);
        }
        foreach (x in titulos) {
            local n = x.len();
            if (_s.len() <= n + 1) continue;
            if (_s.slice(-n - 1) == " " + x) {
                local tx = _(x);
                if (tx != x) return _(_s.slice(0, -n - 1)) + " " + tx;
            }
            else if (_s.slice(0, n + 1) == x + " ") {
                local tx = _(x);
                if (tx != x) return tx + " " + _(_s.slice(n + 1));
            }
        }
        return _s;
    }
    if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
    ::BattleBrothersEs.traduceTitulo <- traduceTitulo;
    ::BattleBrothersEs.destinos <- destinos;
    mod.hook("scripts/entity/tactical/tactical_entity_manager", function (q) {
        q.setupEntity = @(__original) function (_e, _t) {
            __original(_e, _t);
            try {
                // The troop name (a champion) can also be a separate name of the
                // list with its own pair ("The Sandstorm"). That of the ordinary
                // character is not touched: it is its type ("Brigand Raider"),
                // which is translated when read and which some code compares.
                local n = _e.getNameOnly(), t = traduceTitulo(n);
                if (t == n && ("Name" in _t) && _t.Name != "") t = _(n);
                if (t != n) _e.setName(t);
            } catch (e) {}
        }
    })

    // Case 30: the tooltip of the ambition button. ambition.getButtonTooltip
    // returns the rows already composed and nobody looks them up in Rosetta: in
    // play the labels "Your Task" and "Your Reward" and the two bodies came out
    // in English, even with the ambition already accepted and its line in
    // Spanish (QA 29 Aug). The body of the task arrives with "\n\n" attached at
    // the end (ambition.nut:115), so if the pair does not match it is tried
    // again without that tail, which is then put back. hookTree and not hook:
    // getButtonTooltip is redefined by three classes (the base, no_ambition and
    // oath_ambition), so a hook on the base left the oaths of the Juramentados
    // (Oathtakers) origin in English. Each class builds its table from scratch
    // and does not call the one above, so there is no double pass.
    mod.hookTree("scripts/ambitions/ambition", function (q) {
        local trCola = function (s) {
            local t = _(s);
            if (t != s) return t;
            if (s.len() > 2 && s.slice(s.len() - 2) == "\n\n") {
                local nucleo = s.slice(0, s.len() - 2);
                local tn = _(nucleo);
                if (tn != nucleo) return tn + "\n\n";
            }
            return s;
        };
        q.getButtonTooltip = @(__original) function () {
            local ret = __original();
            if (typeof ret != "array") return ret;
            foreach (fila in ret)
                if (typeof fila == "table" && "text" in fila) fila.text = trCola(fila.text);
            return ret;
        }
    })

    // Case 31: the notices of the character screen. They are twenty-three
    // strings ("Sin puntos de acción suficientes", "No hay espacio en la
    // bolsa"...: not enough action points, no room in the bag) that
    // helper_convertErrorToUIData returns in a table, without going through
    // Rosetta. All of them have always had a pair. Only the text path was
    // missing. From the window sweep of 29 Aug, which listed the 134 points
    // where the game pushes text to the interface and found this one to have the
    // most unhooked strings.
    mod.hook("scripts/ui/screens/character/character_screen", function (q) {
        q.helper_convertErrorToUIData = @(__original) function (_errorCode) {
            local ret = __original(_errorCode);
            if (ret != null && "error" in ret) ret.error = _(ret.error);
            return ret;
        }
    })

    // Case 32: the hit factors of the attack tooltip. On moving the mouse over
    // an enemy with a weapon equipped, the game lists why your chance to hit is
    // higher or lower: "Rodeado" (surrounded), "Armado con escudo" (armed with a
    // shield), "Distancia de 2" (distance of 2). It comes from
    // skill.getHitFactors(_targetTile), which returns rows with icon and text
    // and does not go through any translated getter. The thirty-odd pairs have
    // always been in the corpus, including the pattern of the distance. Only the
    // text path was missing (QA 30 Aug). hookTree and not hook: the subclasses
    // of skill redefine getHitFactors to add their own factors (those of ranged
    // weapons, above all).
    mod.hookTree("scripts/skills/skill", function (q) {
        q.getHitFactors = @(__original) function (_targetTile) {
            local ret = __original(_targetTile);
            if (typeof ret != "array") return ret;
            foreach (fila in ret)
                if (typeof fila == "table" && "text" in fila) fila.text = _(fila.text);
            return ret;
        }
    })

    // Case 33: the origin in the tooltip of a map party. party.getTooltip
    // composes "From " + faction.getName(), and the corpus pattern translates
    // the "From" but leaves the name raw, because a :t there would kill the rule
    // as soon as the faction was a village with no pair (the identity guard). So
    // the name is translated here, before the row reaches the generic tooltip
    // text path, and the pattern finds the work done: "Desde Ciudad estado de
    // Al-Anwar" instead of "Desde City State of Al-Anwar" (QA 30 Aug). It works
    // the same for the "Hired by X" of the mercenaries.
    //
    // Legends attaches to the name of a noble house its motto and its traits, in
    // the same row ("House Grey\n[i]\"I soar\"[/i]\nAmbitious, ..."), and in the
    // tooltip of the settlements, to the "Relations: Friendly" row. Since
    // hookTree runs after its hook, everything arrives here together: it is
    // translated line by line, and each trait by its pair.
    local function traduceFaccion(_s) {
        local lineas = split(_s, "\n"), ret = _(lineas[0]);
        for (local i = 1; i < lineas.len(); i++) {
            local l = lineas[i];
            if (l.len() > 7 && l.slice(0, 3) == "[i]" && l.slice(-4) == "[/i]")
                l = "[i]" + _(l.slice(3, -4)) + "[/i]";
            else
                l = ::std.Str.join(", ", ::std.Str.split(", ", l).map(@(x) traduceValor(x)));
            ret += "\n" + l;
        }
        return ret;
    }
    mod.hookTree("scripts/entity/world/settlement", function (q) {
        q.getTooltip = @(__original) function () {
            local ret = __original();
            if (typeof ret != "array") return ret;
            foreach (fila in ret)
                if (typeof fila == "table" && "text" in fila && typeof fila.text == "string"
                        && fila.text.find("Relations: ") == 0 && fila.text.find("\n") != null)
                    fila.text = traduceFaccion(fila.text);
            return ret;
        }
    })
    local PREFIJOS = ["From ", "Hired by "];
    mod.hookTree("scripts/entity/world/party", function (q) {
        q.getTooltip = @(__original) function () {
            local ret = __original();
            if (typeof ret != "array") return ret;
            foreach (fila in ret) {
                if (typeof fila != "table" || !("text" in fila)) continue;
                local t = fila.text;
                if (typeof t != "string") continue;
                foreach (p in PREFIJOS) {
                    if (t.len() <= p.len() || t.slice(0, p.len()) != p) continue;
                    fila.text = p + traduceFaccion(t.slice(p.len()));
                    break;
                }
            }
            return ret;
        }
    })

    // Case 35: the tooltip of the tile effects of combat (fire, miasma and
    // smoke). It came out of the sweep of cobertura_datos.py, not from play.
    // tactical_state builds the table of the effect with its Tooltip inside and
    // passes it to spawnEffectOnTile, which ends in
    // Tactical.Entities.addTileEffect, which is native: the text goes to the
    // engine without passing through any tooltip query, so no runtime hook sees
    // it. It is translated at the only point where the table is in Squirrel and
    // already complete. A single hook covers the three effects and those that
    // any mod adds, because all of them come in through here. The three pairs
    // had been in the corpus from the start. Legends 20 replaces
    // spawnEffectOnTile without calling the original: this hook goes outside
    // theirs.
    porFueraDeLegends("scripts/states/tactical_state", function (q) {
        q.spawnEffectOnTile = @(__original) function (_tile, _effectType, _effect, _particles) {
            if (typeof _effect == "table" && "Tooltip" in _effect
                    && typeof _effect.Tooltip == "string")
                _effect.Tooltip = _(_effect.Tooltip);
            return __original(_tile, _effectType, _effect, _particles);
        }
    })

    // Case 34: the label that the engine draws over the map. It is the only
    // place in the game where the Spanish comes out as mojibake: "CompaÃ±Ã­a
    // Azote de Orcos". The same name, in the tooltip, comes out right (checked
    // in the QA of 30 Aug by looking at both at once), so it is neither the
    // corpus nor the text path: it is the renderer.
    //
    // The label is not HTML interface. It comes from addLabel("name"), which is
    // a text object of the engine, and the engine reads the string byte by byte
    // as cp1252: each byte of the UTF-8 gives it one glyph, and that is why the
    // ñ (C3 B1) is seen as "Ã±". The guess, then, is that if it is given the
    // string ALREADY in cp1252 it draws it right. Only the label is given it.
    // getName() still returns UTF-8 and the tooltip never notices.
    //
    // Correction of 31 Aug: the first version hooked only the onInit of party
    // and location, and in play the mojibake was still the same. The label is
    // not written once: world_entity.updateStrength REWRITES it from getName()
    // each time the troops of the party change (world_entity.nut:427 and :431),
    // and onDeserialize sets it again on loading (:765). So the conversion of
    // onInit was overwritten within a few seconds. Now it is hooked in the three
    // places where the game writes label.Text, which is where it belongs.
    //
    // The map font has the glyphs: it was checked by opening the atlas. If gaps
    // still came out, the way out would be to fold the accented letters
    // (Compania).
    local function aLatin1(_s) {
        if (typeof _s != "string") return _s;
        local n = _s.len(), i = 0, hay = false;
        // updateStrength is called constantly and for every party on the map, so
        // a cheap sweep goes first: if there is no UTF-8 lead byte, no new
        // string is built. Names without an accent mark return here.
        while (i < n) {
            local c = _s[i];
            if (c < 0) c += 256;
            if (c == 0xC2 || c == 0xC3) { hay = true; break; }
            i++;
        }
        if (!hay) return _s;
        local out = "";
        i = 0;
        while (i < n) {
            local c = _s[i];
            if (c < 0) c += 256;
            if ((c == 0xC2 || c == 0xC3) && i + 1 < n) {
                local d = _s[i + 1];
                if (d < 0) d += 256;
                out += format("%c", c == 0xC2 ? d : d + 0x40);
                i += 2;
            } else {
                out += format("%c", c);
                i++;
            }
        }
        return out;
    }
    // legends.nut needs it for the label that Legends writes in setSize. It
    // looks it up when calling it, so it makes no difference which queue runs
    // first.
    if (!("BattleBrothersEs" in getroottable())) ::BattleBrothersEs <- {};
    ::BattleBrothersEs.aLatin1 <- aLatin1;
    // Idempotent for practical purposes: after converting, the ñ is a single
    // byte 0xF1 and no longer triggers the sweep, so passing twice breaks
    // nothing. getLabel is native to the engine and what it does if the label
    // does not exist is not documented, so it goes with a safety net: if
    // something fails, the name stays as it was and does not take the onInit of
    // the entity down with it.
    local function arreglaRotulo(_e) {
        try {
            if (!_e.hasLabel("name")) return;
            local l = _e.getLabel("name");
            if (l != null) l.Text = aLatin1(l.Text);
        } catch (e) {}
    }
    local ponerRotulo = @(__original) function () {
        __original();
        arreglaRotulo(this);
    };
    mod.hookTree("scripts/entity/world/party", function (q) {
        q.onInit = ponerRotulo;
    })
    mod.hookTree("scripts/entity/world/location", function (q) {
        q.onInit = ponerRotulo;
    })
    // The two that were missing. They are hooked on world_entity, which is where
    // they are defined: party and location inherit them, and the subclasses that
    // redefine onDeserialize (party, location, settlement) chain with the base,
    // so the conversion comes in all the same. player_party redefines
    // updateStrength and does not touch the label, so the player's company goes
    // through onInit and onDeserialize, which is how the game writes it.
    mod.hook("scripts/entity/world/world_entity", function (q) {
        q.updateStrength = @(__original) function () {
            __original();
            arreglaRotulo(this);
        }
        q.onDeserialize = @(__original) function (_in) {
            __original(_in);
            arreglaRotulo(this);
        }
    })

    // Case 42: the region names of the map ("Northern Reaches"). They do not
    // belong to the engine: buildLabels picks each name in Squirrel from
    // Const.Strings.TerrainRegionNames and passes it to World.spawnRegionText,
    // which is native. With the same trick as Case 23, the table is replaced
    // only during the call by its version in Spanish and in cp1252, like the
    // label of Case 34. The same name also goes to World.State.m.Regions, where
    // the contracts read it from ("%worldmapregion%"), so on returning it is
    // given back the UTF-8.
    //
    // The engine saves the label with the campaign and nobody calls
    // spawnRegionText again on loading: in campaigns started before, the map
    // stays in English. Their Regions are translated on loading, so that the
    // contracts say the same in every campaign.
    mod.hook("scripts/mapgen/templates/world/worldmap_generator", function (q) {
        q.buildLabels = @(__original) function (_rect) {
            local orig = ::Const.Strings.TerrainRegionNames;
            local utf8 = {};
            ::Const.Strings.TerrainRegionNames = orig.map(@(lista) lista.map(function (n) {
                local es = _(n);
                local r = aLatin1(es);
                utf8[r] <- es;
                return r;
            }));
            local ret;
            try {
                ret = __original(_rect);
            } catch (e) {
                ::Const.Strings.TerrainRegionNames = orig;
                throw e;
            }
            ::Const.Strings.TerrainRegionNames = orig;
            // With a safety net in case another mod rewrites buildLabels and
            // leaves another shape.
            if (typeof ::World.State.m.Regions == "array")
                foreach (r in ::World.State.m.Regions)
                    if (typeof r == "table" && "Name" in r && r.Name in utf8) r.Name = utf8[r.Name];
            return ret;
        }
    })
    // Only what is in the English table is translated: a new campaign already
    // saves the names in Spanish and passing them again would only fill the log
    // with NOT FOUND.
    mod.hook("scripts/states/world_state", function (q) {
        q.onDeserialize = @(__original) function (_in) {
            __original(_in);
            local en = {};
            foreach (lista in ::Const.Strings.TerrainRegionNames)
                foreach (n in lista) en[n] <- true;
            if (typeof this.m.Regions == "array")
                foreach (r in this.m.Regions)
                    if (typeof r == "table" && "Name" in r && r.Name in en) r.Name = _(r.Name);
        }
    })

    // Batch 4, written on 31 Aug 2026 with what came out of the fourth QA pass.

    // Case 36: the injury names of the temple screen, which came out in English
    // ("Pierced Hand", "Injured Shoulder") while the same name, in the tooltip
    // of the character, came out in Spanish (QA 31 Aug). The pairs were all
    // there.
    //
    // The module asks for inj.getNameOnly(), which returns m.Name as it is. The
    // getName of skill, which is the one upstream hooks, does not go through
    // there. It is the same hole that is already in the upstream backlog as the
    // getNameOnly issue.
    //
    // It is plugged HERE and not in getNameOnly on purpose. Translating the
    // getter would break the combat log: actor.nut composes "... y sufre " ("...
    // and suffers ") + getNameOnly() and the corpus pattern resolves that piece
    // with :t, which only knows how to translate English. If it arrives already
    // in Spanish, the guard brings down the whole rule and the line comes out in
    // English. The same with the two contracts that write "X suffers Y". The
    // narrow text path touches none of that.
    local trLesiones = function (_e) {
        if (typeof _e != "table" || !("Injuries" in _e)) return;
        if (typeof _e.Injuries != "array") return;
        foreach (inj in _e.Injuries)
            if (typeof inj == "table" && "name" in inj) inj.name = _(inj.name);
    };
    mod.hook("scripts/ui/screens/world/modules/world_town_screen/town_temple_dialog_module", function (q) {
        // The title and the subtitle came from Case 22. They are wrapped here so
        // as not to chain two hooks on the same method.
        q.queryRosterInformation = @(__original) function () {
            local ret = trTitles(__original());
            if (ret != null && "Roster" in ret && typeof ret.Roster == "array")
                foreach (e in ret.Roster) trLesiones(e);
            return ret;
        }
        // After the treatment is paid for, the module returns the entry of the
        // brother with the list of injuries he has left, by the same
        // untranslated route.
        q.onTreatInjury = @(__original) function (_data) {
            local ret = __original(_data);
            if (ret != null && "Entity" in ret) trLesiones(ret.Entity);
            return ret;
        }
    })

    // Case 37: the repeated ordinal of the noble parties. It is not a
    // translation failure but DAMAGE that the translation does to the game, and
    // the QA of 31 Aug saw it: two parties called "Primer Regimiento de Tarwa"
    // ("1st Regiment of Tarwa") at once.
    //
    // faction.getUniqueName builds "1st X", "2nd X"... and to know which one is
    // free it compares u.getName() with the candidate IN ENGLISH
    // (faction.nut:512). With the pack installed, getName() returns the name
    // already translated, so the comparison never matches, the counter stays at
    // zero and all the parties are born "1st". It happens to any Rosetta
    // language, not only to ours.
    //
    // The translation is switched off during that call instead of rewriting the
    // loop: this way the comparison is English against English again, and the
    // day the game changes the algorithm we still inherit it. The window is a
    // closed loop that only calls getName, and it is restored too if something
    // throws.
    mod.hook("scripts/factions/faction", function (q) {
        q.getUniqueName = @(__original) function (_name) {
            local activa = ::Rosetta.active;
            ::Rosetta.active = null;
            local ret;
            try {
                ret = __original(_name);
            } catch (e) {
                ::Rosetta.active = activa;
                throw e;
            }
            ::Rosetta.active = activa;
            return ret;
        }
    })

    // Case 38: the "Causa" (cause) column of the obituary.
    // player.getObituaryInfo composes the cause as verb + " by " + name of the
    // killer (player.nut:1146) and saves it in the campaign. The name arrives
    // translated because it comes from getKilledName, but the verb and the
    // connector " by " do not go through Rosetta and nobody looks at them
    // afterwards. In play: "Impaled by un auxiliar antiguo", "Bled to death",
    // "Left to die" (QA 31 Aug).
    //
    // It is translated on the screen and not at the moment of death, for two
    // reasons: it also reaches the fallen who are already saved in the campaign,
    // and it covers the causes that do not come from player.nut (tactical_state
    // sets "Left to die" and several events set their own). The 39 verbs of
    // KilledString and the 12 complete causes have a pair. Only "Killed in a
    // duel" was missing, and it was added to the corpus with this batch.
    //
    // First the whole string is tried, which resolves those that have no killer
    // ("Devoured by a Nachzehrer" has its own pair). If not, it is split at the
    // LAST " by " and the head is translated. If the head has no pair nothing is
    // touched, which is better than stitching half a sentence.
    //
    // Since Rosetta 0.6.0 (818eff5) getKilledString goes through Rosetta, so new
    // deaths are saved with the verb already in Spanish and the "by" of the game
    // in English: "Asaltado by un bandido". That head has no English pair, but
    // it is the value of one of ours, and then changing the connector is enough.
    // The set of values is built once, on opening the screen.
    //
    // The verbs have to fit in the column with the name of the killer after
    // them, so in 5.2.0 the long ones were shortened ("Golpeado hasta la muerte"
    // is "Muerto a golpes"). The fallen from before have the long form saved in
    // the campaign. VIEJAS (old ones) changes it when showing it.
    mod.hook("scripts/ui/screens/world/world_obituary_screen", function (q) {
        local POR = " by ";
        local VIEJAS = {
            ["Apaleado hasta la muerte"] = "Apaleado",
            ["Mordido en pedazos"] = "Muerto a bocados",
            ["Murió desangrado"] = "Desangrado",
            ["Volado en pedazos"] = "Hecho pedazos",
            ["Talado"] = "Descuartizado",
            ["Degollado"] = "Hendido",
            ["Golpeado hasta la muerte"] = "Muerto a golpes",
            ["Aporreado hasta la muerte"] = "Aporreado",
            ["Tajeado"] = "Acuchillado",
            ["Murió por un hechizo"] = "Hechizado",
            ["Murió envenenado"] = "Envenenado",
            ["Murió mientras dormía"] = "Muerto en sueños",
            ["Asustado de muerte"] = "Muerto de miedo",
            ["Martillado hasta la muerte"] = "Muerto a martillazos",
            ["Muerto a mazazos"] = "Muerto a martillazos",
            ["Machacado hasta la muerte"] = "Machacado",
            ["Desgarrado en pedazos"] = "Hecho trizas",
            ["Elegantemente tajeado"] = "Rebanado",
            ["Convertido en un alfiletero"] = "Acribillado",
            ["Azotado hasta la muerte"] = "Azotado",
            ["Aporreado como un tambor"] = "Muerto a tamborazos",
            ["A tamborazos"] = "Muerto a tamborazos",
            ["A laudazos"] = "Muerto a laudazos",
            ["Aplastado por enredaderas"] = "Aplastado entre lianas",
            ["Flagelado hasta la muerte"] = "Flagelado",
            ["Murió con el paso del tiempo"] = "Muerto de vejez",
            ["Murió por veneno de araña de espalda roja"] = "Envenenado",
            ["Se desintegró"] = "Desintegrado"
        };
        local traducidos = null;
        local esTraduccion = function (_s) {
            if (traducidos == null) {
                traducidos = {};
                foreach (en, es in ::Rosetta.maps.es.strs) traducidos[es] <- true;
            }
            return _s in traducidos;
        };
        local trCausa = function (_s) {
            if (typeof _s != "string" || _s == "") return _s;
            local t = _(_s);
            if (t != _s) return t;
            if (_s in VIEJAS) return VIEJAS[_s];
            local corte = null, i = 0;
            while (true) {
                local j = _s.find(POR, i);
                if (j == null) break;
                corte = j;
                i = j + 1;
            }
            if (corte == null) return _s;
            local verbo = _s.slice(0, corte), matador = _s.slice(corte + POR.len());
            local tv = verbo in VIEJAS ? VIEJAS[verbo] : _(verbo);
            if (tv == verbo && !esTraduccion(verbo)) return _s;
            // The killer already comes in Spanish in campaigns played with the
            // pack. It is passed through anyway in case the fallen is from
            // before it was installed.
            return tv + " por " + _(matador);
        };
        q.convertFallenToUIData = @(__original) function () {
            local ret = __original();
            if (ret == null || !("Fallen" in ret) || typeof ret.Fallen != "array")
                return ret;
            local caidos = [];
            foreach (f in ret.Fallen) {
                if (typeof f != "table" || !("KilledBy" in f)) {
                    caidos.push(f);
                    continue;
                }
                // A copy: the array is the one that lives in the statistics of
                // the campaign and we do not want to save the translation inside
                // the save.
                local c = clone f;
                c.KilledBy = trCausa(c.KilledBy);
                caidos.push(c);
            }
            ret.Fallen = caidos;
            return ret;
        }
    })

    // Case 39: the end-of-campaign screen (the defeat and the five retirement
    // ones). The epilogue came out whole in English with the "Salir" (quit)
    // button next to it, and the score as "0 Points" (QA 31 Aug).
    //
    // The text did go through the template engine, that is, through the runtime
    // wrapper, but it never matched: getGameFinishData attaches a "\n\n" to the
    // end (asset_manager.nut:1724) just before building it, and the literal
    // lookup is exact. With the tail, no corpus pair could match. It was seen in
    // the log: "partial fail for {And so it ends...}\n\n", so it arrived whole
    // and with two extra line breaks.
    //
    // The retirement ones also have another seam: the text is the concatenation
    // of a template block, two brother endings that addBrotherEnding returns
    // ALREADY built and in Spanish, and another template block. The corpus has
    // each block separately, which is how the extractor saw them, and the
    // concatenation matches none. Since the brother endings cannot be told from
    // the rest once concatenated, they are marked on leaving addBrotherEnding
    // and here the text is split at the marker: the marked fragments pass intact
    // (they are already translated) and each raw fragment is built separately,
    // trimming the tail of the seam and putting it back afterwards. This way
    // each block reaches Rosetta as the corpus has it and is translated only
    // once, without a second pass over text that is already Spanish. Only the
    // FINAL edge is trimmed, which is the only thing the game adds (the "\n\n"
    // of asset_manager.nut:1724). The initial one is part of the block: the
    // eight closing paragraphs start with "\n\n{...}", that is how the corpus
    // has them, and removing it left the last paragraph of the retirement in
    // English (QA of 18 Oct).
    local MARCA = format("%c", 1);
    local recorta = function (_s) {
        local b = _s.len();
        while (b > 0 && _s[b - 1] <= ' ') b--;
        return [_s.slice(0, b), _s.slice(b)];
    };
    mod.hook("scripts/states/world/asset_manager", function (q) {
        q.getGameFinishData = @(__original) function (_gameWon) {
            local ret = __original(_gameWon);
            // "0 Points", which goes separately from the text and matches its
            // pattern.
            if (ret != null && "Score" in ret) ret.Score = _(ret.Score);
            return ret;
        }
        q.addBrotherEnding = @(__original) function (_brothers, _excludedBackgrounds, _isPositive) {
            local r = __original(_brothers, _excludedBackgrounds, _isPositive);
            return typeof r == "string" && r != "" ? MARCA + r + MARCA : r;
        }
        q.buildGameFinishText = @(__original) function (_text) {
            if (typeof _text != "string") return __original(_text);
            local out = "", i = 0, n = _text.len();
            while (i < n) {
                local a = _text.find(MARCA, i);
                local crudo = a == null ? _text.slice(i) : _text.slice(i, a);
                if (crudo != "") {
                    local p = recorta(crudo);
                    out += p[0] == "" ? crudo : __original(p[0]) + p[1];
                }
                if (a == null) break;
                local b = _text.find(MARCA, a + 1);
                if (b == null) {
                    out += _text.slice(a + 1);
                    break;
                }
                out += _text.slice(a + 1, b);
                i = b + 1;
            }
            return out;
        }
    })

    // Case 40: the "Tu tarea" ("Your Task") text of the ambitions and of the
    // oaths, which came out whole in English. It is the same mechanism as Case
    // 39 and came out of the same log: getButtonTooltip writes getTooltipText()
    // + "\n\n" (ambitions/ambition.nut:114 and
    // ambitions/oaths/oath_ambition.nut:31) and the literal lookup is exact, so
    // with that tail no pair matches. In the log of 31 Aug there are four, with
    // the two extra line breaks attached at the end ("Discover a ruin, camp or
    // other hostile location...\n\n").
    //
    // getTooltipText is hooked, which is where the piece comes from and which
    // only those two builders use: this way the corpus sees the string just as
    // it has it. It also gives their turn to the two ambitions that compose the
    // text (the list of supplies of the retinue and the one of settlements to
    // visit), whose recursive rules <ret:t> could not match with the tail
    // either.
    mod.hookTree("scripts/ambitions/ambition", function (q) {
        q.getTooltipText = @(__original) function () {
            return _(__original());
        }
    })

    // Case 41: the weapon type of the tooltip. It comes from m.Categories
    // ("Polearm, Two-Handed"), and the corpus had each combination as a pair.
    // MSU and Legends rebuild it with more types ("Axe/Polearm, Two-Handed") and
    // sometimes repeat them ("Staff/Staff/Polearm/Polearm, Two-Handed"), and
    // those concatenations did not match (QA 24 Oct). Each type is translated
    // with this table, taken from the pairs that already existed. The single
    // words of the corpus do not work, they are item names ("Polearm" =
    // "Alabarda"). Repeated ones are removed. If some type is not in the table,
    // the row is left as it was.
    local TIPOS_ARMA = {
        Axe = "Hacha", Bow = "Arco", Cleaver = "Cuchilla", Crossbow = "Ballesta", Dagger = "Daga",
        Firearm = "Arma de fuego", Flail = "Mayal", Hammer = "Martillo", Mace = "Maza",
        ["Musical Instrument"] = "Instrumento musical", Polearm = "Arma de asta", Sling = "Honda",
        Spear = "Lanza", Staff = "Bastón", Sword = "Espada", ["Throwing Weapon"] = "Arma arrojadiza",
        Throwing = "Arma arrojadiza",  // this is how Fantasy Brothers writes it
        Whip = "Látigo",
        ["Mystic Staff"] = "Bastón místico"  // added by Legends (config/weapon_types.nut)
    };
    local MANOS = {["One-Handed"] = "Una mano", ["Two-Handed"] = "Dos manos"};
    local function traduceCategorias(_c) {
        local i = _c.find(", ");
        if (i == null) return _c in MANOS ? MANOS[_c] : null;  // golem weapons do not state the type
        local manos = _c.slice(i + 2);
        if (!(manos in MANOS)) return null;
        local tipos = [], vistos = {};
        foreach (t in split(_c.slice(0, i), "/")) {
            if (!(t in TIPOS_ARMA)) return null;
            if (t in vistos) continue;
            vistos[t] <- true;
            tipos.push(TIPOS_ARMA[t]);
        }
        local ret = tipos.reduce(@(a, b) a + "/" + b) + ", " + MANOS[manos];
        if ("BattleBrothersEs" in getroottable() && "Hechos" in ::BattleBrothersEs) ::BattleBrothersEs.Hechos[ret] <- true;
        return ret;
    }
    mod.hookTree("scripts/items/weapons/weapon", function (q) {
        q.getTooltip = @(__original) function () {
            local ret = __original();
            local c = this.m.Categories;
            if (typeof c == "string" && c != "")
                foreach (fila in ret)
                    if ("text" in fila && fila.text == c) {
                        local es = traduceCategorias(c);
                        if (es != null) fila.text = es;
                    }
            return ret;
        }
    })

    // Probe for Case 3: it wraps the same points that upstream already hooks
    // (rosetta/hooks.nut:158-161 and :122) to see whether the query reaches
    // them. It translates nothing, it only writes to the log. The boundary hooks
    // of Case 3 are NOT written until this probe gives its answer.
    if (SONDA_CASO3) {
        mod.hookTree("scripts/scenarios/world/starting_scenario", function (q) {
            q.getName = @(__original) function () {
                local ret = __original();
                ::logInfo("rosetta-es sonda3: starting_scenario.getName -> " + ret);
                return ret;
            }
            q.getDescription = @(__original) function () {
                ::logInfo("rosetta-es sonda3: starting_scenario.getDescription dispara");
                return __original();
            }
        })
        mod.hook("scripts/ui/screens/tooltip/tooltip_events", function (q) {
            q.onQueryUIElementTooltipData = @(__original) function (_entityId, _elementId, _elementOwner) {
                ::logInfo("rosetta-es sonda3: onQueryUIElementTooltipData elementId=" + _elementId);
                return __original(_entityId, _elementId, _elementOwner);
            }
        })
    }
})

// The hooks that have to go outside those of Legends (see porFueraDeLegends,
// above).
mod.queue(">mod_rosetta", ">mod_legends", function () {
    foreach (h in tardios) mod.hook(h[0], h[1]);
})
