const mongoose = require('mongoose');

const territorySchema = new mongoose.Schema({
  owner: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true
  },
  centerLat: {
    type: Number,
    required: true
  },
  centerLng: {
    type: Number,
    required: true
  },
  radius: {
    type: Number,
    required: true,
    default: 100
  },
  boundaryPoints: [{
    lat: Number,
    lng: Number
  }],
  capturedAt: {
    type: Date,
    default: Date.now
  },
  pointsEarned: {
    type: Number,
    default: 0
  },
  isActive: {
    type: Boolean,
    default: true
  },
  color: {
    type: String,
    default: '#4CAF50'
  },
  name: {
    type: String,
    default: 'Territory'
  }
}, {
  timestamps: true
});

// Index for geospatial queries
territorySchema.index({ centerLat: 1, centerLng: 1 });

// Method to check if a point is within this territory
territorySchema.methods.containsPoint = function(lat, lng) {
  const distance = this.calculateDistance(lat, lng);
  return distance <= this.radius;
};

// Calculate distance from center
territorySchema.methods.calculateDistance = function(lat, lng) {
  const R = 6371000; // Earth's radius in meters
  const dLat = (lat - this.centerLat) * Math.PI / 180;
  const dLng = (lng - this.centerLng) * Math.PI / 180;
  
  const a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
            Math.cos(this.centerLat * Math.PI / 180) * Math.cos(lat * Math.PI / 180) *
            Math.sin(dLng / 2) * Math.sin(dLng / 2);
  
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return R * c;
};

module.exports = mongoose.model('Territory', territorySchema);
