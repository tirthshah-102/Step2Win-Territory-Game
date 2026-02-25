const express = require('express');
const router = express.Router();
const { protect } = require('../middleware/auth');
const territoryController = require('../controllers/territoryController');

// All routes require authentication
router.use(protect);

// @route   GET /api/territories
// @desc    Get all territories
router.get('/', territoryController.getTerritories);

// @route   GET /api/territories/nearby
// @desc    Get nearby territories
router.get('/nearby', territoryController.getNearbyTerritories);

// @route   GET /api/territories/user/:userId
// @desc    Get territories by user
router.get('/user/:userId', territoryController.getUserTerritories);

// @route   GET /api/territories/:id
// @desc    Get single territory
router.get('/:id', territoryController.getTerritory);

// @route   POST /api/territories
// @desc    Create new territory
router.post('/', territoryController.createTerritory);

// @route   DELETE /api/territories/:id
// @desc    Delete territory
router.delete('/:id', territoryController.deleteTerritory);

module.exports = router;
