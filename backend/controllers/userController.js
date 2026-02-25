const User = require('../models/User');

// @desc    Get current user profile
exports.getProfile = async (req, res) => {
  try {
    const user = await User.findById(req.user._id);

    res.json({
      success: true,
      user: {
        id: user._id,
        email: user.email,
        username: user.username,
        totalPoints: user.totalPoints,
        totalDistance: user.totalDistance,
        totalTerritories: user.totalTerritories,
        level: user.level,
        joinDate: user.joinDate,
        lastActive: user.lastActive
      }
    });
  } catch (error) {
    console.error('Get profile error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Update user profile
exports.updateProfile = async (req, res) => {
  try {
    const { username } = req.body;

    // Check if username is already taken
    if (username) {
      const existingUser = await User.findOne({
        username,
        _id: { $ne: req.user._id }
      });

      if (existingUser) {
        return res.status(400).json({
          success: false,
          message: 'Username is already taken'
        });
      }
    }

    const user = await User.findByIdAndUpdate(
      req.user._id,
      { username },
      { new: true, runValidators: true }
    );

    res.json({
      success: true,
      user: {
        id: user._id,
        email: user.email,
        username: user.username,
        totalPoints: user.totalPoints,
        totalDistance: user.totalDistance,
        totalTerritories: user.totalTerritories,
        level: user.level
      }
    });
  } catch (error) {
    console.error('Update profile error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Get leaderboard
exports.getLeaderboard = async (req, res) => {
  try {
    const { limit = 10, sortBy = 'totalPoints' } = req.query;

    const users = await User.find()
      .sort({ [sortBy]: -1 })
      .limit(parseInt(limit))
      .select('username totalPoints totalDistance totalTerritories level');

    res.json({
      success: true,
      count: users.length,
      users
    });
  } catch (error) {
    console.error('Get leaderboard error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Get user by ID
exports.getUser = async (req, res) => {
  try {
    const user = await User.findById(req.params.id)
      .select('username totalPoints totalDistance totalTerritories level joinDate');

    if (!user) {
      return res.status(404).json({
        success: false,
        message: 'User not found'
      });
    }

    res.json({
      success: true,
      user
    });
  } catch (error) {
    console.error('Get user error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};
