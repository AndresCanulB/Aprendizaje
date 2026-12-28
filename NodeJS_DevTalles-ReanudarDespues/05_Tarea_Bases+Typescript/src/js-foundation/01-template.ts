type emailTemplateType = string;

export const emailTemplate: emailTemplateType = `
<div>
    <h1>Hi, {{name}}</h1>
    <p>Thank you for your order.</p>
    <p>Order ID: {{orderId}}</p>
</div>
`;
