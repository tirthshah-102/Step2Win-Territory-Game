const Territory = require('../models/Territory');
const User = require('../models/User');

// @desc    Get all territories
exports.getTerritories = async (req, res) => {
  try {
    const territories = await Territory.find({ isActive: true })
      .populate('owner', 'username')
      .sort({ capturedAt: -1 });

    res.json({
      success: true,
      count: territories.length,
      territories
    });
  } catch (error) {
    console.error('Get territories error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Get nearby territories
exports.getNearbyTerritories = async (req, res) => {
  try {
    const { lat, lng, radius = 5000 } = req.query; // radius in meters

    if (!lat || !lng) {
      return res.status(400).json({
        success: false,
        message: 'Latitude and longitude are required'
      });
    }

    const territories = await Territory.find({ isActive: true })
      .populate('owner', 'username');

    // Filter by distance
    const nearbyTerritories = territories.filter(territory => {
      const distance = territory.calculateDistance(parseFloat(lat), parseFloat(lng));
      return distance <= parseFloat(radius);
    });

    res.json({
      success: true,
      count: nearbyTerritories.length,
      territories: nearbyTerritories
    });
  } catch (error) {
    console.error('Get nearby territories error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Get territories by user
exports.getUserTerritories = async (req, res) => {
  try {
    const territories = await Territory.find({
      owner: req.params.userId,
      isActive: true
    }).sort({ capturedAt: -1 });

    res.json({
      success: true,
      count: territories.length,
      territories
    });
  } catch (error) {
    console.error('Get user territories error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Get single territory
exports.getTerritory = async (req, res) => {
  try {
    const territory = await Territory.findById(req.params.id)
      .populate('owner', 'username');

    if (!territory) {
      return res.status(404).json({
        success: false,
        message: 'Territory not found'
      });
    }

    res.json({
      success: true,
      territory
    });
  } catch (error) {
    console.error('Get territory error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Create new territory
exports.createTerritory = async (req, res) => {
  try {
    const { centerLat, centerLng, radius, boundaryPoints, pointsEarned, color, name } = req.body;

    if (!centerLat || !centerLng) {
      return res.status(400).json({
        success: false,
        message: 'Center coordinates are required'
      });
    }

    const territory = await Territory.create({
      owner: req.user._id,
      centerLat,
      centerLng,
      radius: radius || 100,
      boundaryPoints: boundaryPoints || [],
      pointsEarned: pointsEarned || 0,
      color: color || '#4CAF50',
      name: name || 'Territory'
    });

    // Update user stats
    await User.findByIdAndUpdate(req.user._id, {
      $inc: { totalTerritories: 1, totalPoints: pointsEarned || 0 }
    });

    res.status(201).json({
      success: true,
      territory
    });
  } catch (error) {
    console.error('Create territory error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};

// @desc    Delete territory
exports.deleteTerritory = async (req, res) => {
  try {
    const territory = await Territory.findById(req.params.id);

    if (!territory) {
      return res.status(404).json({
        success: false,
        message: 'Territory not found'
      });
    }

    // Check ownership
    if (territory.owner.toString() !== req.user._id.toString()) {
      return res.status(403).json({
        success: false,
        message: 'Not authorized to delete this territory'
      });
    }

    territory.isActive = false;
    await territory.save();

    res.json({
      success: true,
      message: 'Territory deleted successfully'
    });
  } catch (error) {
    console.error('Delete territory error:', error);
    res.status(500).json({
      success: false,
      message: 'Server error'
    });
  }
};
