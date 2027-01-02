# Space Exploration & Starships Modpack

An integrated spaceflight, celestial colonization, orbital logistics, and starship engineering suite for Evergrowth / Luanti.

---

## Modpack Architecture

```
mods/space_modpack/
├── jumpdrive/             # Upstream Jumpdrive core (engine, power buffers, fleet digilines)
├── jumpdrive_tweaks/      # Dynamic backbone tracker, selective hull jumps, fuel tanks, ISRU pipes, beacons
├── other_worlds/          # Celestial space layers, planetary biomes, asteroids, ore deposits
├── other_worlds_tweaks/   # Orbital solar curves, water-fed TA4 electrolyzer hook, gravity monoids
├── spacesuit/             # Spacesuit armor, pressure envelopes, air canisters
├── spacesuit_tweaks/      # Cold-gas EVA Thrusters, auto-refueling, zero-g fall mitigation
├── vacuum/                # Vacuum air physics, pressure loss, hull sealing
├── vacuum_tweaks/         # Vacuum sealing hooks and node integrations
```

Standalone regression test suites live at repository root under `tests/space_modpack/`.

---

## Starship Engineering & Scaling Mechanics

### 1. Mass Scaling & Energy Formulation

In classical rocketry, Tsiolkovsky's rocket equation is exponential ($m_0 = m_f \cdot e^{\Delta v / v_e}$), creating the "tyranny of the rocket equation" where adding propellant exponentially increases required launch mass.

In Evergrowth, Jumpdrive starship mechanics scale **sub-linearly with the cube root of solid hull node count** ($N^{1/3}$):

- **Effective Radius ($R$)**:
  $$R = \mathrm{clamp}\left(\lceil N^{1/3} \cdot 1.2 \rceil,\, 1,\, 25\right)$$
- **Jump Energy Demand**:
  $$\text{Energy (EU)} = 10 \cdot \text{Distance (m)} \cdot R$$
- **Propellant Conversion Ratio**:
  $$1\text{ Unit Propellant} = 400\text{ EU} \quad (\text{Fuel to EU Ratio})$$
- **Propellant Required per Jump**:
  $$\text{Fuel Units} = \left\lceil\frac{10 \cdot \text{Distance} \cdot R}{400}\right\rceil = \left\lceil\frac{\text{Distance} \cdot R}{40}\right\rceil$$

### 2. Vessel Classes & Fuel Consumption

| Class | Solid Nodes ($N$) | Effective Radius ($R$) | Fuel / $1,000\text{m}$ Jump | Fuel / $4,000\text{m}$ Orbital Climb | Tank Equivalent ($5,000\text{u}$ / tank) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Scout / Probe** | $100$ | $6$ | $150\text{ u}$ | $600\text{ u}$ | $0.12\text{ tanks}$ |
| **Refinery Explorer** | $300$ | $8$ | $200\text{ u}$ | $800\text{ u}$ | $0.16\text{ tanks}$ |
| **Cruiser / Habitat** | $800$ | $12$ | $300\text{ u}$ | $1,200\text{ u}$ | $0.24\text{ tanks}$ |
| **Heavy Dreadnought** | $3,000$ | $18$ | $450\text{ u}$ | $1,800\text{ u}$ | $0.36\text{ tanks}$ |
| **Maximum Hull Cap** | $\ge 9,260$ | $25$ | $625\text{ u}$ | $2,500\text{ u}$ | $0.50\text{ tanks}$ |

The 737-node reference ship has $R=11$. Its 1,190 m ascent to low orbit costs 328 hydrogen; a 4,000 m jump costs 1,100, and a 20,000 m jump costs 5,500.

### Surface Launch Boundary

Place `jumpdrive_tweaks:ship_stand` blocks at the bottom of the ship's landing feet, all at the same height and one node above the launchpad. The stands move with the ship; blocks below their row stay at the launch site. Surface launches require at least one valid stand, with the engine and backbone above it. Disconnect ground-connected TechAge fuel pipes and electrical cables before launch; onboard network lines can move with the ship.

### 3. Anti-Rocket Equation Scaling Advantage

- **Fuel Storage**: Adds $+5,000\text{ units}$ of capacity linearly ($O(k)$) per `jumpdrive_tweaks:fuel_tank` node.
- **ISRU Refinery Overhead**: An entire onboard refinery (Electrolyzer + Ice Melter + Inverter + Battery + 6 Solar Carriers + 12 Solar Wings + 2 Fuel Tanks) adds only $+29\text{ nodes}$.
- **Marginal Cost**: Adding $+29\text{ nodes}$ to a 250-node ship does not increase $R$ ($R=8 \to 8$, $+0\text{ fuel}$ penalty). Even across tier transitions ($R=8 \to 9$), the marginal jump cost is $+25\text{ units}$ for a $1,000\text{m}$ jump, versus $+10,000\text{ units}$ added propellant storage.
- **Result**: Larger, self-sufficient starships have vastly greater operational range and endurance margins than minimal hulls.

---

## In-Situ Resource Utilization (ISRU) Closed Loop

The space exploration pipeline enables perpetual deep-space exploration without planetary resupply:

```
[ Comet Ice Mining ] 
        │
        ▼
[ Thermal Ice Melter ]  (jumpdrive_tweaks:ice_melter)
        │ Pure Liquid Water
        ▼
[ TechAge Liquid Pipes ] (techage:pipe)
        │
        ▼
[ TA4 Space Electrolyzer ] (techage:ta4_electrolyzer) ◄── [ Orbital Solar Array ] (techage:ta4_solar_carrier)
        │ Hydrogen Gas (H2)
        ▼
[ Spacecraft Fuel Tank ] (jumpdrive_tweaks:fuel_tank)
        │ Direct Propellant Feed
        ▼
[ Starship Jumpdrive ] (jumpdrive:engine)
```

### Power Generation & Production Rates
- **Orbital Solar Output**:
  - Low Orbit ($Y = 1,000\text{m}$): $100\%$ ($3.00\text{ kU / carrier}$)
  - Asteroid Belt ($Y = 5,000\text{m}$): $90\%$ ($2.70\text{ kU / carrier}$)
  - Mars Orbit ($Y = 6,000\text{m}$): $75\%$ ($2.25\text{ kU / carrier}$)
  - Deep Space ($Y \ge 7,000\text{m}$): $40\%$ ($1.20\text{ kU / carrier}$)
- **TA4 Space Electrolyzer**:
  - Input: $35\text{ power units}$ / $2\text{s cycle}$, $1\text{ unit liquid water}$.
- **Fast Refuel**: Direct hydrogen canister loading (`techage:cylinder_large_hydrogen` for 5,000 units, `techage:cylinder_small_hydrogen` for 1,000 units) allows instant manual tank replenishment.

## Navigation & Wayfinding Systems

1. **Orbital Waypoint Presets**: Jumpdrive console provides direct trajectory presets for Low Orbit ($Y=1,200$), Asteroids ($Y=5,200$), Mars Orbit ($Y=6,200$), Deep Space ($Y=10,000$), and Void ($Y=20,000$).
2. **Ship Transponder Beacon (`jumpdrive_tweaks:beacon`)**:
   - In-world 3D HUD waypoint displaying real-time vessel direction and distance.
   - Automatically migrates coordinates during jump execution.
   - Filtered to orbital altitudes ($Y \ge 1,000$) to prevent HUD clutter upon death or surface return.
3. **Quantum Recall Tether (`jumpdrive_tweaks:quantum_tether`)**:
   - Tunable quantum recall device.
   - Teleports stranded astronauts back to tuned beacon positions within $5,000\text{m}$.

---

## EVA Thruster & Life Support

- **EVA Thruster (`spacesuit_tweaks:eva_thruster`)**: Compressed-gas propulsion item with zero-inventory-drag usage. Auto-refuels in flight from carried air bottles or airtanks.
- **Orbital Zero-G Fall Mitigation**: Disables collision damage from high vertical falls while operating in space ($Y \ge 1,000$).

---

## Test Automation Suite

Standalone regression test suites validate all mechanics without requiring an active Minetest server:

```bash
# Run Starship Backbone Tracker & Geometry Test Suite
luajit tests/space_modpack/test_ship_tracker.lua

# Run ISRU Refinery, Ice Melter & Solar Generation Suite
luajit tests/space_modpack/test_isru.lua

# Run EVA Thruster & Propellant Management Suite
luajit tests/space_modpack/test_eva_thruster.lua

# Run Procedural Space Derelicts Test Suite
luajit tests/space_modpack/test_derelicts.lua
```
