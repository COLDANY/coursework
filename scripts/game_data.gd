class_name GameData

const SPRITES := "res://assets/My_assets/"
const FLASH_SPRITE := SPRITES + "towerDefense_tile298.png"

const START_GOLD := 100
const START_LIVES := 10

const ENEMIES := {
	"basic": {"speed": 90.0, "hp": 6, "reward": 6, "color": Color.RED, "sprite": SPRITES + "towerDefense_tile245.png"},
	"fast": {"speed": 170.0, "hp": 4, "reward": 5, "color": Color.ORANGE, "sprite": SPRITES + "towerDefense_tile246.png"},
}

const TOWERS := {
	"basic": {"name": "Стрелок", "cost": 50, "attack_range": 180.0, "damage": 1,
		"rate": 2.0, "slow": 1.0, "slow_time": 0.0, "color": Color.ROYAL_BLUE, "sprite": SPRITES + "towerDefense_tile250.png"},
	"frost": {"name": "Заморозка", "cost": 70, "attack_range": 150.0, "damage": 1,
		"rate": 1.5, "slow": 0.5, "slow_time": 2.0, "color": Color.CYAN, "sprite": SPRITES + "towerDefense_tile249.png"},
}

const WAVES := [
	[{"kind": "basic", "num": 6, "interval": 1.3}],
	[{"kind": "basic", "num": 8, "interval": 1.1}],
	[{"kind": "basic", "num": 6, "interval": 1.0}, {"kind": "fast", "num": 6, "interval": 0.8}],
	[{"kind": "fast", "num": 8, "interval": 0.7}, {"kind": "basic", "num": 8, "interval": 0.9}],
	[{"kind": "basic", "num": 12, "interval": 0.8}, {"kind": "fast", "num": 12, "interval": 0.6}],
]