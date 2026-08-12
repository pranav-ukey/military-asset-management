import { useEffect, useState } from "react";
import api from "./services/api";

function App() {
  const [metrics, setMetrics] = useState(null);
  const [baseId, setBaseId] = useState("1");
  const [equipmentTypeId, setEquipmentTypeId] = useState("1");
  const [quantity, setQuantity] = useState("");
  const [message, setMessage] = useState("");
  const [sourceBaseId, setSourceBaseId] = useState("1");
  const [destinationBaseId, setDestinationBaseId] = useState("2");
  const [transferEquipmentTypeId, setTransferEquipmentTypeId] = useState("1");
  const [transferQuantity, setTransferQuantity] = useState("");
  const [transferMessage, setTransferMessage] = useState("");
  const [personnelName, setPersonnelName] = useState("");
  const [assignmentQuantity, setAssignmentQuantity] = useState("");
  const [assignmentMessage, setAssignmentMessage] = useState("");

  const [expenditureQuantity, setExpenditureQuantity] = useState("");
  const [expenditureMessage, setExpenditureMessage] = useState("");
  const [token, setToken] = useState(localStorage.getItem("token"));
  const [username, setUsername] = useState("");
  const [password, setPassword] = useState("");
  const [filterBaseId, setFilterBaseId] = useState("");
  const [filterEquipmentTypeId, setFilterEquipmentTypeId] = useState("");
  const [showMovement, setShowMovement] = useState(false);
  const [startDate, setStartDate] = useState("");
  const [endDate, setEndDate] = useState("");
  const [logs, setLogs] = useState(null);
  const [showLogs, setShowLogs] = useState(false);

  const loadDashboard = async () => {
    try {
      const params = {};

      if (filterBaseId) {
        params.baseId = filterBaseId;
      }

      if (filterEquipmentTypeId) {
        params.equipmentTypeId = filterEquipmentTypeId;
      }

      if (startDate) {
        params.startDate = startDate;
      }

      if (endDate) {
        params.endDate = endDate;
      }

      const response = await api.get("/assets/dashboard", { params });
      setMetrics(response.data);
    } catch (error) {
      console.error(error);
    }
  };

  const loadLogs = async () => {
    try {
      const response = await api.get("/logs");
      setLogs(response.data);
      setShowLogs(true);
    } catch (error) {
      console.error(error);
    }
  };

  useEffect(() => {
    loadDashboard();
  }, [filterBaseId, filterEquipmentTypeId, startDate, endDate]);

  const handlePurchase = async (e) => {
    e.preventDefault();

    try {
      await api.post("/purchases", {
        baseId: Number(baseId),
        equipmentTypeId: Number(equipmentTypeId),
        quantity: Number(quantity),
      });

      setMessage("Purchase recorded successfully");
      setQuantity("");
      loadDashboard();
    } catch (error) {
      setMessage(
        error.response?.data?.message || "Purchase failed"
      );
    }
  };

  const handleTransfer = async (e) => {
    e.preventDefault();

    try {
      await api.post("/transfers", {
        sourceBaseId: Number(sourceBaseId),
        destinationBaseId: Number(destinationBaseId),
        equipmentTypeId: Number(transferEquipmentTypeId),
        quantity: Number(transferQuantity),
      });

      setTransferMessage("Transfer completed successfully");
      setTransferQuantity("");
      loadDashboard();
    } catch (error) {
      setTransferMessage(
        error.response?.data?.error ||
          error.response?.data?.message ||
          "Transfer failed"
      );
    }
  };

  const handleAssignment = async (e) => {
    e.preventDefault();

    try {
      await api.post("/usage/assignments", {
        baseId: Number(baseId),
        equipmentTypeId: Number(equipmentTypeId),
        personnelName,
        quantity: Number(assignmentQuantity),
      });

      setAssignmentMessage("Assignment recorded successfully");
      setPersonnelName("");
      setAssignmentQuantity("");
      loadDashboard();
    } catch (error) {
      setAssignmentMessage(
        error.response?.data?.error ||
          error.response?.data?.message ||
          "Assignment failed"
      );
    }
  };

  const handleExpenditure = async (e) => {
    e.preventDefault();

    try {
      await api.post("/usage/expenditures", {
        baseId: Number(baseId),
        equipmentTypeId: Number(equipmentTypeId),
        quantity: Number(expenditureQuantity),
      });

      setExpenditureMessage("Expenditure recorded successfully");
      setExpenditureQuantity("");
      loadDashboard();
    } catch (error) {
      setExpenditureMessage(
        error.response?.data?.error ||
          error.response?.data?.message ||
          "Expenditure failed"
      );
    }
  };

  const logout = () => {
    localStorage.removeItem("token");
    setToken(null);
  };

  if (!token) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-gray-100">
        <form
          onSubmit={async (e) => {
            e.preventDefault();

            try {
              const response = await api.post("/auth/login", {
                username,
                password,
              });

              localStorage.setItem("token", response.data.token);
              setToken(response.data.token);
            } catch (error) {
              setMessage(
                error.response?.data?.message || "Login failed"
              );
            }
          }}
          className="w-full max-w-sm bg-white p-6 rounded shadow"
        >
          <h1 className="text-2xl font-bold mb-6">
            Military Asset Management
          </h1>

          <input
            className="w-full border p-2 mb-3 rounded"
            placeholder="Username"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
          />

          <input
            className="w-full border p-2 mb-3 rounded"
            type="password"
            placeholder="Password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />

          <button
            type="submit"
            className="w-full bg-blue-600 text-white p-2 rounded"
          >
            Login
          </button>

          {message && <p className="mt-3">{message}</p>}
        </form>
      </div>
    );
  }

  if (!metrics) {
    return <div className="p-6">Loading dashboard...</div>;
  }

  return (
    <div className="min-h-screen bg-gray-100 p-6">
      <div className="flex justify-between mb-6">
        <h1 className="text-2xl font-bold">
          Military Asset Management
        </h1>

        <button
          onClick={logout}
          className="bg-red-600 text-white px-4 py-2 rounded"
        >
          Logout
        </button>
      </div>

      <div className="bg-white p-5 rounded shadow mb-6">
        <h2 className="font-bold mb-3">Filters</h2>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
          <input
            className="border p-2 rounded"
            type="number"
            placeholder="Filter by Base ID"
            value={filterBaseId}
            onChange={(e) => setFilterBaseId(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="number"
            placeholder="Filter by Equipment Type ID"
            value={filterEquipmentTypeId}
            onChange={(e) => setFilterEquipmentTypeId(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="date"
            value={startDate}
            onChange={(e) => setStartDate(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="date"
            value={endDate}
            onChange={(e) => setEndDate(e.target.value)}
          />

        </div>

        <button
          type="button"
          className="mt-3 bg-gray-600 text-white px-4 py-2 rounded"
          onClick={() => {
            setFilterBaseId("");
            setFilterEquipmentTypeId("");
            setStartDate("");
            setEndDate("");
          }}
        >
          Clear Filters
        </button>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
        <div className="bg-white p-5 rounded shadow">
          <p className="text-gray-500">Opening Balance</p>
          <p className="text-2xl font-bold">{metrics.openingBalance}</p>
        </div>

        <div
          onClick={() => setShowMovement(true)}
          className="bg-white p-5 rounded shadow cursor-pointer"
        >
          <p className="text-gray-500">
            Net Movement (Click for details)
          </p>

          <p className="text-2xl font-bold">
            {metrics.netMovement}
          </p>
        </div>

        <div className="bg-white p-5 rounded shadow">
          <p className="text-gray-500">Closing Balance</p>
          <p className="text-2xl font-bold">{metrics.closingBalance}</p>
        </div>

        <div className="bg-white p-5 rounded shadow">
          <p className="text-gray-500">Expended</p>
          <p className="text-2xl font-bold">{metrics.expended}</p>
        </div>
      </div>

      <button
        onClick={loadLogs}
        className="mb-6 bg-gray-700 text-white px-4 py-2 rounded"
      >
        View Historical Logs
      </button>

      {showLogs && logs && (
        <div className="bg-white p-5 rounded shadow mb-6">
          <h2 className="text-lg font-bold mb-4">
            Historical Logs
          </h2>

          <h3 className="font-bold mb-2">Purchases</h3>

          {logs.purchases.map((purchase) => (
            <div key={`purchase-${purchase.id}`} className="border-b py-2">
              Purchase | {purchase.equipmentType.name} | Quantity:{" "}
              {purchase.quantity} | Base: {purchase.base.name} |{" "}
              {new Date(purchase.date).toLocaleString()}
            </div>
          ))}

          <h3 className="font-bold mt-5 mb-2">Transfers</h3>

          {logs.transfers.map((transfer) => (
            <div key={`transfer-${transfer.id}`} className="border-b py-2">
              Transfer | {transfer.equipmentType.name} | Quantity:{" "}
              {transfer.quantity} | {transfer.sourceBase.name} →{" "}
              {transfer.destinationBase.name} |{" "}
              {new Date(transfer.timestamp).toLocaleString()}
            </div>
          ))}
        </div>
      )}

      {showMovement && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center">
          <div className="bg-white p-6 rounded shadow w-full max-w-md">
            <h2 className="text-xl font-bold mb-4">
              Net Movement Breakdown
            </h2>

            <p>Purchases: {metrics.purchases}</p>
            <p>Transfers In: {metrics.transfersIn}</p>
            <p>Transfers Out: {metrics.transfersOut}</p>

            <hr className="my-3" />

            <p className="font-bold">
              Net Movement: {metrics.netMovement}
            </p>

            <button
              onClick={() => setShowMovement(false)}
              className="mt-4 bg-gray-700 text-white px-4 py-2 rounded"
            >
              Close
            </button>
          </div>
        </div>
      )}

      <form
        onSubmit={handlePurchase}
        className="bg-white p-5 rounded shadow mt-6"
      >
        <h2 className="text-lg font-bold mb-4">Record Purchase</h2>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input
            className="border p-2 rounded"
            type="number"
            placeholder="Base ID"
            value={baseId}
            onChange={(e) => setBaseId(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="number"
            placeholder="Equipment Type ID"
            value={equipmentTypeId}
            onChange={(e) => setEquipmentTypeId(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="number"
            min="1"
            placeholder="Quantity"
            value={quantity}
            onChange={(e) => setQuantity(e.target.value)}
          />
        </div>

        <button
          type="submit"
          className="mt-4 bg-blue-600 text-white px-4 py-2 rounded"
        >
          Record Purchase
        </button>

        {message && <p className="mt-3">{message}</p>}
      </form>

      <form
        onSubmit={handleTransfer}
        className="bg-white p-5 rounded shadow mt-6"
      >
        <h2 className="text-lg font-bold mb-4">Transfer Assets</h2>

        <div className="grid grid-cols-1 md:grid-cols-4 gap-3">
          <input
            className="border p-2 rounded"
            type="number"
            placeholder="Source Base ID"
            value={sourceBaseId}
            onChange={(e) => setSourceBaseId(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="number"
            placeholder="Destination Base ID"
            value={destinationBaseId}
            onChange={(e) => setDestinationBaseId(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="number"
            placeholder="Equipment Type ID"
            value={transferEquipmentTypeId}
            onChange={(e) => setTransferEquipmentTypeId(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="number"
            min="1"
            placeholder="Quantity"
            value={transferQuantity}
            onChange={(e) => setTransferQuantity(e.target.value)}
          />
        </div>

        <button
          type="submit"
          className="mt-4 bg-green-600 text-white px-4 py-2 rounded"
        >
          Transfer
        </button>

        {transferMessage && (
          <p className="mt-3">{transferMessage}</p>
        )}
      </form>

      <form
        onSubmit={handleAssignment}
        className="bg-white p-5 rounded shadow mt-6"
      >
        <h2 className="text-lg font-bold mb-4">Assign Assets</h2>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input
            className="border p-2 rounded"
            placeholder="Personnel Name"
            value={personnelName}
            onChange={(e) => setPersonnelName(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="number"
            placeholder="Base ID"
            value={baseId}
            onChange={(e) => setBaseId(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="number"
            min="1"
            placeholder="Quantity"
            value={assignmentQuantity}
            onChange={(e) => setAssignmentQuantity(e.target.value)}
          />
        </div>

        <button
          type="submit"
          className="mt-4 bg-purple-600 text-white px-4 py-2 rounded"
        >
          Assign
        </button>

        {assignmentMessage && (
          <p className="mt-3">{assignmentMessage}</p>
        )}
      </form>

      <form
        onSubmit={handleExpenditure}
        className="bg-white p-5 rounded shadow mt-6"
      >
        <h2 className="text-lg font-bold mb-4">Record Expenditure</h2>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-3">
          <input
            className="border p-2 rounded"
            type="number"
            placeholder="Base ID"
            value={baseId}
            onChange={(e) => setBaseId(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="number"
            placeholder="Equipment Type ID"
            value={equipmentTypeId}
            onChange={(e) => setEquipmentTypeId(e.target.value)}
          />

          <input
            className="border p-2 rounded"
            type="number"
            min="1"
            placeholder="Quantity"
            value={expenditureQuantity}
            onChange={(e) => setExpenditureQuantity(e.target.value)}
          />
        </div>

        <button
          type="submit"
          className="mt-4 bg-orange-600 text-white px-4 py-2 rounded"
        >
          Record Expenditure
        </button>

        {expenditureMessage && (
          <p className="mt-3">{expenditureMessage}</p>
        )}
      </form>

      <div className="bg-white p-5 rounded shadow mt-6">
        <h2 className="text-lg font-bold mb-3">
          Net Movement Breakdown
        </h2>

        <p>Purchases: {metrics.purchases}</p>
        <p>Transfers In: {metrics.transfersIn}</p>
        <p>Transfers Out: {metrics.transfersOut}</p>
        <p>Assigned: {metrics.assigned}</p>
      </div>
    </div>
  );
}

export default App;