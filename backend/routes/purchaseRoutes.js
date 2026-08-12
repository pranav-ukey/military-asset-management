const express = require("express");
const authenticateToken = require("../middlewares/authMiddleware");
const { authorizeRoles } = require("../middlewares/rbacMiddleware");
const { createPurchase } = require("../controllers/purchaseController");

const router = express.Router();

router.post(
  "/",
  authenticateToken,
  authorizeRoles("ADMIN", "LOGISTICS_OFFICER"),
  createPurchase
);

module.exports = router;