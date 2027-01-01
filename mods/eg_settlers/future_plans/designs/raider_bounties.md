# Raider Bounties

Add a bounty hunting system with collectible raider drops and tiered rewards such as medkits and rare or valuable items.

Possibly integrate or extent existing guards system such that each guard or a specialize guard "supervisor" are the interfaces for bounty offers.

Raiders would be updated to have some 0-1 probability of dropping a "head", or some other less gruesome abstraction of proof of work by the player. Could even be varying levels of rarity depending on the raider type and difficulty, but maybe too much work. These "heads" would be submitted to some settlement entity, either guard or other.

Options:
1. Every guard opens a dialog box that provides a "mission" to fetch n number of raider "heads" (just some abstraction of proof of work). Player returns to either that same guard or any guard and submits proof of work and receives a reward.
	1. Unsure if code and game currently has ability to issue "missions".
2. Every guard opens a trade window and accepts submission of proof of work, with no dialog.
	1. Less new work, can use existing trade infrastructure.
3. New item, bounty board, that performs the role of either 1 or 2.
4. Specialized guard or completely new profession of bounty master or some other cool title, who offers missions in the manner of either 1 or 2.
	1. Optionally, this new profession is also originator of all other guards. This would work well with guards having patrols around a certain area emanating from a more realistic single point, like a guard tower or office or similar, as opposed to the restrictive and unrealistic and inconvenient hard radius approach.
5. Skip everything else and just add a new mission type to the existing settlement Job Board.
	1. Least work, least immersive, least exciting, least diagetic.

## Tasks

- [ ] Select one bounty interface from the options above and record the choice with its player turn-in flow. #size/S
- [ ] Choose the proof item name and description. #size/S
- [ ] Define bounty tiers and assign each of the four raider types to a tier. #size/S
- [ ] Set a proof drop chance and quantity for `raiders:pirate`. #size/S
- [ ] Set a proof drop chance and quantity for `raiders:plundererstick`. #size/S
- [ ] Set a proof drop chance and quantity for `raiders:plunderercrossbow`. #size/S
- [ ] Set a proof drop chance and quantity for `raiders:plundererflask`. #size/S
- [ ] Set the proof turn-in count for each bounty tier. #size/S
- [ ] Register the chosen proof item in the mod that owns the bounty feature. #size/S
- [ ] Add the configured proof drops to the four base raider definitions while retaining their existing gold drops. #size/S
- [ ] Update `eg_raider_tweaks` so its drop overrides retain the configured proof drops. #size/S
- [ ] Set the reward item and quantity for each bounty tier. Existing candidate: `eg_settlers:medkit`. #size/S
- [ ] Set the completion limit and reset rule for bounty offers. #size/S
- [ ] Add offer selection and display to the chosen bounty interface. #size/M
- [ ] Add proof submission and item consumption to the chosen bounty interface. #size/M
- [ ] Deliver the configured reward after a valid submission. #size/S
- [ ] Reject submissions that exceed the configured completion limit. #size/S
- [ ] Verify configured proof drops with `eg_raider_tweaks` disabled. #size/S
- [ ] Verify configured proof drops with `eg_raider_tweaks` enabled. #size/S
- [ ] Verify a valid proof submission through the chosen interface. #size/S
- [ ] Verify an invalid proof submission leaves the input and reward unchanged. #size/S
- [ ] Verify a submission past the completion limit does not grant another reward. #size/S
