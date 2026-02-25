const express = require('express');
const router = express.Router();
const { protect } = require('../middleware/auth');
const userController = require('../controllers/userController');

// All routes require authentication
router.use(protect);

// @route   GET /api/users/profile
// @desc    Get current user profile
router.get('/profile', userController.getProfile);

// @route   PUT /api/users/profile
// @desc    Update user profile
router.put('/profile', userController.updateProfile);

// @route   GET /api/users/leaderboard
// @desc    Get leaderboard
router.get('/leaderboard', userController.getLeaderboard);

// @route   GET /api/users/:id
// @desc    Get user by ID
router.get('/:id', userController.getUser);

module.exports = router;
