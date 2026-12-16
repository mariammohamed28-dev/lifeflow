import {
  onDocumentCreated,
} from "firebase-functions/v2/firestore";

import {
  initializeApp,
} from "firebase-admin/app";

import {
  getFirestore,
  Timestamp,
} from "firebase-admin/firestore";

import {
  getMessaging,
} from "firebase-admin/messaging";

import * as logger from "firebase-functions/logger";

initializeApp();

const db = getFirestore();

const messaging = getMessaging();

const ALL_USERS_TOPIC = "all_users";

const NOTIFICATION_TYPE = "blood_request_created";

const RETENTION_DAYS = 90;

// ========================================
// 1. Create Firestore Notification
// ========================================

export const createBloodRequestNotification =
  onDocumentCreated(
    "requests/{requestId}",

    async (event) => {

      const data = event.data?.data();

      if (!data) return;

      const requestId = event.params.requestId;

      // Only New Active Requests

      if (data.status !== "Active") {
        return;
      }

      const bloodType = data.bloodType;

      const hospitalName = data.hospitalName;

      const numberOfUnits = data.numberOfUnits;

      // Validate Request Data

      if (
        typeof bloodType !== "string" ||
        bloodType.trim().length === 0 ||

        typeof hospitalName !== "string" ||
        hospitalName.trim().length === 0 ||

        typeof numberOfUnits !== "number" ||
        !Number.isInteger(numberOfUnits) ||
        numberOfUnits <= 0
      ) {
        logger.warn("Invalid blood request", {
          requestId,
        });

        return;
      }

      const notificationRef =
        db.collection("notifications").doc(requestId);

      await db.runTransaction(async (transaction) => {

        const existing =
          await transaction.get(notificationRef);

        // Prevent Duplicate Notification Documents

        if (existing.exists) return;

        const now = Timestamp.now();

        const expiresAt = Timestamp.fromMillis(
          now.toMillis() +
          RETENTION_DAYS * 24 * 60 * 60 * 1000
        );

        transaction.create(notificationRef, {

          type: NOTIFICATION_TYPE,

          title: "New blood request",

          body: "A new blood request is available.",

          requestId: requestId,

          bloodType: bloodType,

          hospitalName: hospitalName,

          numberOfUnits: numberOfUnits,

          createdAt: now,

          expiresAt: expiresAt,

        });
      });

      logger.info("Notification processed", {
        requestId,
      });
    }
  );

// ========================================
// 2. Send FCM Push Notification
// ========================================

export const sendBloodRequestPush =
  onDocumentCreated(
    "notifications/{notificationId}",

    async (event) => {

      const data = event.data?.data();

      if (!data) return;

      if (data.type !== NOTIFICATION_TYPE) {
        return;
      }

      const notificationId =
        event.params.notificationId;

      const requestId = data.requestId;

      if (
        typeof requestId !== "string" ||
        requestId !== notificationId
      ) {
        return;
      }

      // Prevent Real FCM During Emulator Testing

      if (
        process.env.FUNCTIONS_EMULATOR === "true" ||
        process.env.FIRESTORE_EMULATOR_HOST
      ) {
        logger.info("Simulated FCM Notification", {
          notificationId,
          requestId,
          topic: ALL_USERS_TOPIC,
        });

        return;
      }

      try {

        const messageId = await messaging.send({

          topic: ALL_USERS_TOPIC,

          notification: {

            title: "New blood request",

            body: "A new blood request is available.",

          },

          data: {

            type: NOTIFICATION_TYPE,

            requestId: requestId,

            notificationId: notificationId,

          },

          android: {

            priority: "high",

            notification: {

              channelId: "blood_requests",

              sound: "default",

              tag: notificationId,

            },

          },

        });

        logger.info("FCM Notification Sent", {
          messageId,
          notificationId,
        });

      } catch (error) {

        logger.error("FCM Notification Failed", {
          notificationId,
          error,
        });

        throw error;
      }
    }
  );