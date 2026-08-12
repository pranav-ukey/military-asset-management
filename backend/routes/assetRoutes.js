const express = require("express");
const authenticateToken = require("../middlewares/authMiddleware");
const { getDashboardMetrics } = require("../controllers/assetController");

const router = express.Router();

router.get(
  "/dashboard",
  authenticateToken,
  getDashboardMetrics
);

module.exports = router;