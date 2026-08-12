const prisma = require("../config/prisma");

const createAssignment = async (req, res) => {
  try {
    const { baseId, equipmentTypeId, personnelName, quantity } = req.body;

    if (!baseId || !equipmentTypeId || !personnelName || !quantity || quantity <= 0) {
      return res.status(400).json({
        message: "All assignment fields are required",
      });
    }

    const assignment = await prisma.$transaction(async (tx) => {
      const asset = await tx.asset.findUnique({
        where: {
          baseId_equipmentTypeId: {
            baseId: Number(baseId),
            equipmentTypeId: Number(equipmentTypeId),
          },
        },
      });

      if (!asset || asset.quantity < Number(quantity)) {
        throw new Error("Insufficient assets at base");
      }

      const result = await tx.assignment.create({
        data: {
          baseId: Number(baseId),
          equipmentTypeId: Number(equipmentTypeId),
          personnelName,
          quantity: Number(quantity),
          assignedBy: req.user.userId,
        },
      });

      await tx.asset.update({
        where: {
          baseId_equipmentTypeId: {
            baseId: Number(baseId),
            equipmentTypeId: Number(equipmentTypeId),
          },
        },
        data: {
          quantity: {
            decrement: Number(quantity),
          },
        },
      });

      await tx.auditLog.create({
        data: {
          userId: req.user.userId,
          action: "ASSIGNMENT",
          details: `Assigned ${quantity} items to ${personnelName}`,
        },
      });

      return result;
    });

    res.status(201).json({
      message: "Assignment recorded successfully",
      assignment,
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

const createExpenditure = async (req, res) => {
  try {
    const { baseId, equipmentTypeId, quantity } = req.body;

    if (!baseId || !equipmentTypeId || !quantity || quantity <= 0) {
      return res.status(400).json({
        message: "baseId, equipmentTypeId and positive quantity are required",
      });
    }

    const expenditure = await prisma.$transaction(async (tx) => {
      const asset = await tx.asset.findUnique({
        where: {
          baseId_equipmentTypeId: {
            baseId: Number(baseId),
            equipmentTypeId: Number(equipmentTypeId),
          },
        },
      });

      if (!asset || asset.quantity < Number(quantity)) {
        throw new Error("Insufficient assets at base");
      }

      const result = await tx.expenditure.create({
        data: {
          baseId: Number(baseId),
          equipmentTypeId: Number(equipmentTypeId),
          quantity: Number(quantity),
          recordedBy: req.user.userId,
        },
      });

      await tx.asset.update({
        where: {
          baseId_equipmentTypeId: {
            baseId: Number(baseId),
            equipmentTypeId: Number(equipmentTypeId),
          },
        },
        data: {
          quantity: {
            decrement: Number(quantity),
          },
        },
      });

      await tx.auditLog.create({
        data: {
          userId: req.user.userId,
          action: "EXPENDITURE",
          details: `Expended ${quantity} items of equipment type ${equipmentTypeId}`,
        },
      });

      return result;
    });

    res.status(201).json({
      message: "Expenditure recorded successfully",
      expenditure,
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

module.exports = {
  createAssignment,
  createExpenditure,
};