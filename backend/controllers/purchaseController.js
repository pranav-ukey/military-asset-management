const prisma = require("../config/prisma");

const createPurchase = async (req, res) => {
  try {
    const { baseId, equipmentTypeId, quantity } = req.body;

    if (!baseId || !equipmentTypeId || !quantity || quantity <= 0) {
      return res.status(400).json({
        message: "baseId, equipmentTypeId and positive quantity are required",
      });
    }

    const purchase = await prisma.$transaction(async (tx) => {
      const result = await tx.purchase.create({
        data: {
          baseId: Number(baseId),
          equipmentTypeId: Number(equipmentTypeId),
          quantity: Number(quantity),
          createdBy: req.user.userId,
        },
      });

      await tx.asset.upsert({
        where: {
          baseId_equipmentTypeId: {
            baseId: Number(baseId),
            equipmentTypeId: Number(equipmentTypeId),
          },
        },
        update: {
          quantity: {
            increment: Number(quantity),
          },
        },
        create: {
          baseId: Number(baseId),
          equipmentTypeId: Number(equipmentTypeId),
          quantity: Number(quantity),
        },
      });

      await tx.auditLog.create({
        data: {
          userId: req.user.userId,
          action: "PURCHASE",
          details: `Purchased ${quantity} items of equipment type ${equipmentTypeId} for base ${baseId}`,
        },
      });

      return result;
    });

    res.status(201).json({
      message: "Purchase recorded successfully",
      purchase,
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

module.exports = { createPurchase };