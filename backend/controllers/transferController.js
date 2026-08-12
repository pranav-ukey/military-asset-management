const prisma = require("../config/prisma");

const createTransfer = async (req, res) => {
  try {
    const {
      sourceBaseId,
      destinationBaseId,
      equipmentTypeId,
      quantity,
    } = req.body;

    if (
      !sourceBaseId ||
      !destinationBaseId ||
      !equipmentTypeId ||
      !quantity ||
      quantity <= 0
    ) {
      return res.status(400).json({
        message:
          "sourceBaseId, destinationBaseId, equipmentTypeId and positive quantity are required",
      });
    }

    if (sourceBaseId === destinationBaseId) {
      return res.status(400).json({
        message: "Source and destination bases must be different",
      });
    }

    const transfer = await prisma.$transaction(async (tx) => {
      const sourceAsset = await tx.asset.findUnique({
        where: {
          baseId_equipmentTypeId: {
            baseId: Number(sourceBaseId),
            equipmentTypeId: Number(equipmentTypeId),
          },
        },
      });

      if (!sourceAsset || sourceAsset.quantity < Number(quantity)) {
        throw new Error("Insufficient assets at source base");
      }

      const result = await tx.transfer.create({
        data: {
          sourceBaseId: Number(sourceBaseId),
          destinationBaseId: Number(destinationBaseId),
          equipmentTypeId: Number(equipmentTypeId),
          quantity: Number(quantity),
          initiatedBy: req.user.userId,
        },
      });

      await tx.asset.update({
        where: {
          baseId_equipmentTypeId: {
            baseId: Number(sourceBaseId),
            equipmentTypeId: Number(equipmentTypeId),
          },
        },
        data: {
          quantity: {
            decrement: Number(quantity),
          },
        },
      });

      await tx.asset.upsert({
        where: {
          baseId_equipmentTypeId: {
            baseId: Number(destinationBaseId),
            equipmentTypeId: Number(equipmentTypeId),
          },
        },
        update: {
          quantity: {
            increment: Number(quantity),
          },
        },
        create: {
          baseId: Number(destinationBaseId),
          equipmentTypeId: Number(equipmentTypeId),
          quantity: Number(quantity),
        },
      });

      await tx.auditLog.create({
        data: {
          userId: req.user.userId,
          action: "TRANSFER",
          details: `Transferred ${quantity} items of equipment type ${equipmentTypeId} from base ${sourceBaseId} to base ${destinationBaseId}`,
        },
      });

      return result;
    });

    res.status(201).json({
      message: "Transfer completed successfully",
      transfer,
    });
  } catch (error) {
    res.status(500).json({
      error: error.message,
    });
  }
};

module.exports = { createTransfer };    