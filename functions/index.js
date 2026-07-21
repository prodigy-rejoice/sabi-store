const functions = require('firebase-functions');
const admin = require('firebase-admin');
const crypto = require('crypto');

admin.initializeApp();
const db = admin.firestore();

exports.monnifyWebhook = functions.https.onRequest(async (req, res) => {
  if (req.method !== 'POST') {
    return res.status(405).send('Method Not Allowed');
  }

  const secretKey = process.env.MONNIFY_SECRET_KEY || 'XGDDYNLRXLV8LXDZ5TDKK6FR16E1U46Y';
  const monnifySignature = req.headers['monnify-signature'];

  const rawBody = typeof req.rawBody === 'string' 
    ? req.rawBody 
    : JSON.stringify(req.body);

  const calculatedSignature = crypto
    .createHmac('sha512', secretKey)
    .update(rawBody)
    .digest('hex');

  if (monnifySignature && monnifySignature !== calculatedSignature) {
    return res.status(401).json({ error: 'Invalid Monnify Signature' });
  }

  const body = req.body || {};
  const eventType = body.eventType;
  const eventData = body.eventData || body.responseBody || {};

  if (eventType === 'SUCCESSFUL_TRANSACTION' || eventType === 'TRANSACTION_SUCCESS') {
    const transactionRef = eventData.transactionReference || eventData.paymentReference || `TXN_${Date.now()}`;
    const amountPaid = parseFloat(eventData.amountPaid || eventData.amount || 0);
    const payerName = eventData.payerName || eventData.customerName || 'Bank Transfer';
    const paidOn = eventData.paidOn || new Date().toISOString();

    await db.collection('incoming_payments').doc(transactionRef).set({
      id: transactionRef,
      title: `Transfer from ${payerName}`,
      amount: amountPaid,
      timestamp: paidOn,
      isMatched: false,
      isBankTransfer: true,
      rawEvent: body,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
  }

  return res.status(200).json({ status: 'success' });
});
