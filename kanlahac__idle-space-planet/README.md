
# Idle Space Planet

Idle Space Planet is an open-source video game where a planet that generates resources must defend itself from continuous attacks while increasing its production.

## Table of Contents

1. [Local Execution](#local-execution)
2. [Game Features](#game-features)
3. [Structure](#structure)
4. [Software Used](#software-used)
5. [License](#license)

## Local execution

1. Clone this repository:

   > git clone https://github.com/kanlahac/idle-space-planet.git

2. Install Godot 4.3 from the [Godot website](https://godotengine.org/).

3. Open the project with Godot and load the main scene:

    >`scenes/main.tscn`

## Game Features

- **Resource Generation:** The planet constantly produces essential resources.
- **Defense:** Implement defensive strategies to repel waves of enemies.
- **Production Enhancement:** Increase the planet's production capacity over time.
- **Interactive Gameplay:** Make strategic decisions to balance defense and production.



## Structure

In this section, you will find the basics on how the project was planned and developed, the intention of this section is to serve as a guide for you and provide a global understanding of how it is designed.

The project is divided into different parts or systems.

- 🏗️ **Production system:**

    * Total value.
    * Production Rate.
    * Every 3 seconds the production rate amount is added to the total value.
    * Build a factory.
        + Add 1 to the production rate amount.
        + Build cost increases exponentially.

- 🛡️ **Defense system:**

    * Build turrets.
        + Build cost increases exponentially.
        + Life.
        + Damage.
        + Rate of fire.
	* The damage received by the planet will be deducted from the total value.

- 🚨 **Enemies system:**
	* Soft enemy.
		+ Life.
		+ Damage.
		+ Constant spawn, increases by number of turrets.
	* Hard enemy.
		+ Life.
		+ Damage.
		+ Rate of fire.
		+ Spawn every 60 seconds.	

- 🔬 **Research:**
    * Turret damage x2, last 30 seconds.
    * Turret life x2, last 20 seconds.
    * Turret orbit speed x2, last 10 seconds.
    * Turret rate of fire x2, last 10 seconds.
  
## Software used

- [Godot - 4.3](https://godotengine.org/)
- [Krita - 5.2.6](https://krita.org/)
- [Inkscape - 1.4](https://inkscape.org/)
- [Apostrophe - 3.2](https://apps.gnome.org/Apostrophe/)

## License

This project is licensed under the MIT License. See the [LICENSE](./LICENSE) file for details.

