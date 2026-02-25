const WalkingSession = require('../models/WalkingSession');
const User = require('../models/User');

// @desc    Get all sessions for current user
exports.getSessions = async (req, res) => {
  try {
    const sessions = await WalkingSession.find({ user: req.user._id })
      .populate('territoriesCaptured')
      .sort({ startTime: -1 });

    res.json({
      success: true,
      count: sessions.length,
      sessions
    });
  } catch (error) {
    console.error('Get sessions error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Get active session
exports.getActiveSession = async (req, res) => {
  try {
    const session = await WalkingSession.findOne({
      user: req.user._id,
      isActive: true
    }).populate('territoriesCaptured');

    res.json({
      success: true,
      session
    });
  } catch (error) {
    console.error('Get active session error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Get single session
exports.getSession = async (req, res) => {
  try {
    const session = await WalkingSession.findById(req.params.id)
      .populate('territoriesCaptured');

    if (!session) {
      return res.status(404).json({
        success: false,
        message: 'Session not found'
      });
    }

    // Check ownership
    if (session.user.toString() !== req.user._id.toString()) {
      return res.status(403).json({
        success: false,
        message: 'Not authorized to view this session'
      });
    }

    res.json({
      success: true,
      session
    });
  } catch (error) {
    console.error('Get session error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Start new walking session
exports.startSession = async (req, res) => {
  try {
    // Check if user already has an active session
    const existingSession = await WalkingSession.findOne({
      user: req.user._id,
      isActive: true
    });

    if (existingSession) {
      return res.status(400).json({
        success: false,
        message: 'You already have an active session'
      });
    }

    const session = await WalkingSession.create({
      user: req.user._id,
      startTime: Date.now()
    });

    res.status(201).json({
      success: true,
      session
    });
  } catch (error) {
    console.error('Start session error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Update session
exports.updateSession = async (req, res) => {
  try {
    const session = await WalkingSession.findById(req.params.id);

    if (!session) {
      return res.status(404).json({
        success: false,
        message: 'Session not found'
      });
    }

    // Check ownership
    if (session.user.toString() !== req.user._id.toString()) {
      return res.status(403).json({
        success: false,
        message: 'Not authorized to update this session'
      });
    }

    const { distance, pathCoordinates, territoriesCaptured } = req.body;

    if (distance !== undefined) session.distance = distance;
    if (pathCoordinates) session.pathCoordinates = pathCoordinates;
    if (territoriesCaptured) session.territoriesCaptured = territoriesCaptured;

    session.calculatePoints();
    await session.save();

    res.json({
      success: true,
      session
    });
  } catch (error) {
    console.error('Update session error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    End walking session
exports.endSession = async (req, res) => {
  try {
    const session = await WalkingSession.findById(req.params.id);

    if (!session) {
      return res.status(404).json({
        success: false,
        message: 'Session not found'
      });
    }

    // Check ownership
    if (session.user.toString() !== req.user._id.toString()) {
      return res.status(403).json({
        success: false,
        message: 'Not authorized to end this session'
      });
    }

    if (!session.isActive) {
      return res.status(400).json({
        success: false,
        message: 'Session is already ended'
      });
    }

    session.endSession();
    session.calculatePoints();
    await session.save();

    // Update user stats
    await User.findByIdAndUpdate(req.user._id, {
      $inc: {
        totalPoints: session.pointsEarned,
        totalDistance: session.distance
      }
    });

    // Update user level
    const user = await User.findById(req.user._id);
    user.updateLevel();
    await user.save();

    res.json({
      success: true,
      session,
      message: `Session ended! You earned ${session.pointsEarned} points`
    });
  } catch (error) {
    console.error('End session error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};
