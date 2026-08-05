import * as brevo from '@getbrevo/brevo';

const apiInstance = new brevo.TransactionalEmailsApi();
apiInstance.setApiKey(
  brevo.TransactionalEmailsApiApiKeys.apiKey,
  process.env.BREVO_API_KEY || ''
);

interface SendEmailParams {
  to: string;
  toName?: string;
  subject: string;
  htmlContent: string;
  textContent?: string;
}

export async function sendEmail({
  to,
  toName,
  subject,
  htmlContent,
  textContent,
}: SendEmailParams): Promise<boolean> {
  try {
    const sendSmtpEmail = new brevo.SendSmtpEmail();

    sendSmtpEmail.sender = {
      name: 'PharmAssist',
      email: process.env.BREVO_SENDER_EMAIL || 'no-reply@example.com',
    };

    sendSmtpEmail.to = [
      {
        email: to,
        name: toName || to,
      },
    ];

    sendSmtpEmail.subject = subject;
    sendSmtpEmail.htmlContent = htmlContent;

    if (textContent) {
      sendSmtpEmail.textContent = textContent;
    }

    await apiInstance.sendTransacEmail(sendSmtpEmail);
    console.log(`[Email] Sent to ${to}: ${subject}`);
    return true;
  } catch (error) {
    console.error('[Email] Failed to send:', error);
    return false;
  }
}

export async function sendVerificationEmail(
  email: string,
  firstName: string | null,
  token: string,
  language: string = 'de'
): Promise<boolean> {
  const baseUrl = process.env.NEXT_PUBLIC_APP_URL || 'http://localhost:3000';
  const verifyUrl = `${baseUrl}/${language}/auth/verify?token=${token}`;

  const templates = {
    de: {
      subject: 'Bestätigen Sie Ihre E-Mail-Adresse',
      greeting: firstName ? `Hallo ${firstName}` : 'Hallo',
      message: 'Vielen Dank für Ihre Registrierung bei PharmAssist. Bitte bestätigen Sie Ihre E-Mail-Adresse, indem Sie auf den folgenden Link klicken:',
      button: 'E-Mail bestätigen',
      expiry: 'Dieser Link ist 24 Stunden gültig.',
      ignore: 'Falls Sie diese E-Mail nicht angefordert haben, können Sie sie ignorieren.',
    },
    en: {
      subject: 'Verify your email address',
      greeting: firstName ? `Hello ${firstName}` : 'Hello',
      message: 'Thank you for registering with PharmAssist. Please verify your email address by clicking the link below:',
      button: 'Verify Email',
      expiry: 'This link is valid for 24 hours.',
      ignore: 'If you did not request this email, you can safely ignore it.',
    },
    he: {
      subject: 'אמת את כתובת האימייל שלך',
      greeting: firstName ? `שלום ${firstName}` : 'שלום',
      message: 'תודה שנרשמת ל-PharmAssist. אנא אמת את כתובת האימייל שלך על ידי לחיצה על הקישור הבא:',
      button: 'אמת אימייל',
      expiry: 'קישור זה תקף ל-24 שעות.',
      ignore: 'אם לא ביקשת אימייל זה, אתה יכול להתעלם ממנו.',
    },
  };

  const t = templates[language as keyof typeof templates] || templates.de;

  const htmlContent = `
<!DOCTYPE html>
<html dir="${language === 'he' ? 'rtl' : 'ltr'}">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${t.subject}</title>
</head>
<body style="font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f4f5; margin: 0; padding: 40px 20px;">
  <div style="max-width: 560px; margin: 0 auto; background: white; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); overflow: hidden;">
    <div style="background: linear-gradient(135deg, #14b8a6 0%, #0f766e 100%); padding: 32px; text-align: center;">
      <h1 style="color: white; margin: 0; font-size: 24px; font-weight: 600;">PharmAssist</h1>
    </div>
    <div style="padding: 40px;">
      <p style="font-size: 18px; color: #1f2937; margin: 0 0 16px;">${t.greeting},</p>
      <p style="font-size: 16px; color: #4b5563; line-height: 1.6; margin: 0 0 32px;">${t.message}</p>
      <div style="text-align: center; margin: 32px 0;">
        <a href="${verifyUrl}" style="display: inline-block; background: linear-gradient(135deg, #14b8a6 0%, #0f766e 100%); color: white; text-decoration: none; padding: 14px 32px; border-radius: 8px; font-weight: 600; font-size: 16px;">${t.button}</a>
      </div>
      <p style="font-size: 14px; color: #6b7280; margin: 24px 0 8px;">${t.expiry}</p>
      <p style="font-size: 14px; color: #9ca3af; margin: 0;">${t.ignore}</p>
    </div>
    <div style="background: #f9fafb; padding: 24px; text-align: center; border-top: 1px solid #e5e7eb;">
      <p style="font-size: 12px; color: #9ca3af; margin: 0;">&copy; ${new Date().getFullYear()} PharmAssist. All rights reserved.</p>
    </div>
  </div>
</body>
</html>
  `.trim();

  const textContent = `
${t.greeting},

${t.message}

${verifyUrl}

${t.expiry}

${t.ignore}

---
PharmAssist
  `.trim();

  return sendEmail({
    to: email,
    toName: firstName || undefined,
    subject: t.subject,
    htmlContent,
    textContent,
  });
}
