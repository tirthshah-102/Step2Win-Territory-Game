const express = require('express');
const router = express.Router();
const { protect } = require('../middleware/auth');
const sessionController = require('../controllers/sessionController');

// All routes require authentication
router.use(protect);

// @route   GET /api/sessions
// @desc    Get all sessions for current user
router.get('/', sessionController.getSessions);

// @route   GET /api/sessions/active
// @desc    Get active session for current user
router.get('/active', sessionController.getActiveSession);

// @route   GET /api/sessions/:id
// @desc    Get single session
router.get('/:id', sessionController.getSession);

// @route   POST /api/sessions
// @desc    Start new walking session
router.post('/', sessionController.startSession);

// @route   PUT /api/sessions/:id
// @desc    Update session (add coordinates, end session)
router.put('/:id', sessionController.updateSession);

// @route   POST /api/sessions/:id/end
// @desc    End walking session
router.post('/:id/end', sessionController.endSession);

module.exports = router;
