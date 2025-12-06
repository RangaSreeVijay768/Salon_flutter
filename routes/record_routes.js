import express from "express";
import { createRecord, deleteRecord, getAllRecords, getRecordsByDate, getRecordsByPaymentStatus, getRecordsByPaymentType, updateRecord } from "../controllers/record_controllers.js";

const router = express.Router();
router.post("/create", createRecord);
router.get("/getAll", getAllRecords);
router.get("/getByDate", getRecordsByDate);
router.get("/getByPaymentType", getRecordsByPaymentType);
router.get("/getByPaymentStatus", getRecordsByPaymentStatus);
router.put("/update/:id", updateRecord);
router.delete("/delete/:id", deleteRecord);


export default router;
