const mongoose = require('mongoose');

const walkingSessionSchema = new mongoose.Schema({
  user: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true
  },
  startTime: {
    type: Date,
    required: true,
    default: Date.now
  },
  endTime: {
    type: Date
  },
  distance: {
    type: Number,
    default: 0
  },
  pointsEarned: {
    type: Number,
    default: 0
  },
  pathCoordinates: [{
    lat: Number,
    lng: Number,
    timestamp: Date
  }],
  territoriesCaptured: [{
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Territory'
  }],
  isActive: {
    type: Boolean,
    default: true
  },
  duration: {
    type: Number, // in seconds
    default: 0
  }
}, {
  timestamps: true
});

// Calculate duration when session ends
walkingSessionSchema.methods.endSession = function() {
  this.endTime = new Date();
  this.isActive = false;
  this.duration = Math.floor((this.endTime - this.startTime) / 1000);
};

// Calculate points based on distance (10 points per km)
walkingSessionSchema.methods.calculatePoints = function() {
  this.pointsEarned = Math.floor(this.distance * 10);
};

module.exports = mongoose.model('WalkingSession', walkingSessionSchema);
