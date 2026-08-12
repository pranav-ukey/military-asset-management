const express = require("express");
const authenticateToken = require("../middlewares/authMiddleware");
const { authorizeRoles } = require("../middlewares/rbacMiddleware");
const {
  createAssignment,
  createExpenditure,
} = require("../controllers/usageController");

const router = express.Router();

router.post(
  "/assignments",
  authenticateToken,
  authorizeRoles("ADMIN", "BASE_COMMANDER"),
  createAssignment
);

router.post(
  "/expenditures",
  authenticateToken,
  authorizeRoles("ADMIN", "BASE_COMMANDER", "LOGISTICS_OFFICER"),
  createExpenditure
);

module.exports = router;