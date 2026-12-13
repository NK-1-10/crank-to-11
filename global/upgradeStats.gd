extends Node

var stats = {
	0: {
		1: {"dmg": 1, "speed": 300, "amount": 1, "split": false, "explosionRange": 30},
		2: {"dmg": 1, "speed": 400, "amount": 2, "split": false, "explosionRange": 30},
		3: {"dmg": 1, "speed": 400, "amount": 3, "split": false, "explosionRange": 30},
		4: {"dmg": 2, "speed": 400, "amount": 3, "split": false, "explosionRange": 30},
		5: {"dmg": 3, "speed": 400, "amount": 3, "split": false, "explosionRange": 30},
		6: {"dmg": 3, "speed": 400, "amount": 4, "split": false, "explosionRange": 30},
		7: {"dmg": 3, "speed": 500, "amount": 5, "split": false, "explosionRange": 30},
		8: {"dmg": 4, "speed": 500, "amount": 6, "split": true, "explosionRange": 30},
		9: {"dmg": 5, "speed": 500, "amount": 7, "split": true, "explosionRange": 30},
		10: {"dmg": 7, "speed": 500, "amount": 7, "split": true, "explosionRange": 30},
		11: {"dmg": 5, "speed": 600, "amount": 20, "split": true, "explosionRange": 30}
	},
	1: {
		1: {
			"dmg": 3, "amount": 1, "range": 30, "scale": 1
		},
		2: {
			"dmg": 3, "amount": 2, "range": 30, "scale": 1
		},
		3: {
			"dmg": 3, "amount": 2, "range": 30, "scale": 1.2
		},
		4: {
			"dmg": 3, "amount": 2, "range": 40, "scale": 1.4
		},
		5: {
			"dmg": 3, "amount": 3, "range": 40, "scale": 1.4
		},
		6: {
			"dmg": 3, "amount": 3, "range": 40, "scale": 1.5
		},
		7: {
			"dmg": 5, "amount": 3, "range": 45, "scale": 1.5
		},
		8: {
			"dmg": 5, "amount": 3, "range": 50, "scale": 1.5
		},
		9: {
			"dmg": 5, "amount": 3, "range": 55, "scale": 1.5
		},
		10: {
			"dmg": 5, "amount": 5, "range": 60, "scale": 2
		},
		11: {
			"dmg": 10, "amount": 10, "range": 80, "scale": 2.5
		},
	},
	2: {
		1: {
			"dmg": 5, "amount": 1, "width": 30, "scale": 1
		},
		2: {
			"dmg": 5, "amount": 1, "width": 30, "scale": 1.1
		},
		3: {
			"dmg": 5, "amount": 1, "width": 30, "scale": 1.2
		},
		4: {
			"dmg": 5, "amount": 1, "width": 30, "scale": 1.3
		},
		5: {
			"dmg": 5, "amount": 1, "width": 30, "scale": 1.4
		},
		6: {
			"dmg": 5, "amount": 1, "width": 30, "scale": 1.5
		},
		7: {
			"dmg": 5, "amount": 1, "width": 30, "scale": 1.8
		},
		8: {
			"dmg": 5, "amount": 2, "width": 30, "scale": 2
		},
		9: {
			"dmg": 5, "amount": 3, "width": 30, "scale": 2
		},
		10: {
			"dmg": 5, "amount": 5, "width": 30, "scale": 2.5
		},
		11: {
			"dmg": 5, "amount": 15, "width": 30, "scale": 3
		},
	},
	3: [0, 5, 10, 20, 40, 65, 100, 150, 220, 300, 500, 1500]
}
