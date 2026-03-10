final projectsMockJson = {
  "statusCode" : 200,
  "message" : "Projects fetched successfully!!",
  "data": [
    {
      "id": 1,
      "projectName": "Web Redesign - Acme Corp",
      "icon": "folder",
      "iconColor": "primary",
      "price": 2450.0,
      "statusList": [
        {"status": "2 Pending", "color": "statusPending"},
        {"status": "1 Paid", "color": "statusSuccess"}
      ],
      "invoices": [
        {
          "invoiceNumber": "INV-2023-001",
          "dueDate": "Due Oct 24, 2023",
          "amount": 1200.0,
          "status": "PENDING",
          "statusColor": "statusPending"
        },
        {
          "invoiceNumber": "INV-2023-004",
          "dueDate": "Due Oct 28, 2023",
          "amount": 850.0,
          "status": "PAID",
          "statusColor": "statusSuccess"
        },
        {
          "invoiceNumber": "INV-2023-007",
          "dueDate": "Due Nov 15, 2023",
          "amount": 400.0,
          "status": "PENDING",
          "statusColor": "statusPending"
        }
      ]
    },
    {
      "id": 2,
      "projectName": "Branding - Creative Studio",
      "icon": "palette",
      "iconColor": "statusPurple",
      "price": 1800.0,
      "statusList": [
        {"status": "3 Paid", "color": "statusSuccess"}
      ],
      "invoices": [
        {
          "invoiceNumber": "INV-2023-002",
          "dueDate": "Due Sep 10, 2023",
          "amount": 600.0,
          "status": "PAID",
          "statusColor": "statusSuccess"
        },
        {
          "invoiceNumber": "INV-2023-005",
          "dueDate": "Due Sep 20, 2023",
          "amount": 600.0,
          "status": "PAID",
          "statusColor": "statusSuccess"
        },
        {
          "invoiceNumber": "INV-2023-008",
          "dueDate": "Due Oct 01, 2023",
          "amount": 600.0,
          "status": "PAID",
          "statusColor": "statusSuccess"
        }
      ]
    },
    {
      "id": 3,
      "projectName": "Consulting - Solo Founder",
      "icon": "person",
      "iconColor": "statusError",
      "price": 500.0,
      "statusList": [
        {"status": "1 Overdue", "color": "statusError"}
      ],
      "invoices": [
        {
          "invoiceNumber": "INV-2023-003",
          "dueDate": "Due Aug 15, 2023",
          "amount": 500.0,
          "status": "OVERDUE",
          "statusColor": "statusError"
        }
      ]
    },
    {
      "id": 4,
      "projectName": "Mobile App - TechFlow",
      "icon": "smartphone",
      "iconColor": "statusInfo",
      "price": 0.0,
      "statusList": [
        {"status": "2 Draft", "color": "textDisabled"}
      ],
      "invoices": [
        {
          "invoiceNumber": "INV-2023-009",
          "dueDate": "Due Dec 01, 2023",
          "amount": 0.0,
          "status": "DRAFT",
          "statusColor": "textDisabled"
        },
        {
          "invoiceNumber": "INV-2023-010",
          "dueDate": "Due Dec 15, 2023",
          "amount": 0.0,
          "status": "DRAFT",
          "statusColor": "textDisabled"
        }
      ]
    },
    {
      "id": 5,
      "projectName": "Database Migration",
      "icon": "data_array",
      "iconColor": "statusSuccess",
      "price": 800.0,
      "statusList": [
        {"status": "Completed", "color": "statusSuccess"}
      ],
      "invoices": []
    }
  ],
  "invoices.json": [
    {
      "invoiceNumber": "INV-2023-001",
      "projectId": 1,
      "dueDate": "Due Oct 24, 2023",
      "amount": 1200.0,
      "status": "PENDING",
      "statusColor": "statusPending"
    },
    {
      "invoiceNumber": "INV-2023-004",
      "projectId": 1,
      "dueDate": "Due Oct 28, 2023",
      "amount": 850.0,
      "status": "PAID",
      "statusColor": "statusSuccess"
    },
    {
      "invoiceNumber": "INV-2023-007",
      "projectId": 1,
      "dueDate": "Due Nov 15, 2023",
      "amount": 400.0,
      "status": "PENDING",
      "statusColor": "statusPending"
    },
    {
      "invoiceNumber": "INV-2023-002",
      "projectId": 2,
      "dueDate": "Due Sep 10, 2023",
      "amount": 600.0,
      "status": "PAID",
      "statusColor": "statusSuccess"
    },
    {
      "invoiceNumber": "INV-2023-005",
      "projectId": 2,
      "dueDate": "Due Sep 20, 2023",
      "amount": 600.0,
      "status": "PAID",
      "statusColor": "statusSuccess"
    },
    {
      "invoiceNumber": "INV-2023-008",
      "projectId": 2,
      "dueDate": "Due Oct 01, 2023",
      "amount": 600.0,
      "status": "PAID",
      "statusColor": "statusSuccess"
    },
    {
      "invoiceNumber": "INV-2023-003",
      "projectId": 3,
      "dueDate": "Due Aug 15, 2023",
      "amount": 500.0,
      "status": "OVERDUE",
      "statusColor": "statusError"
    },
    {
      "invoiceNumber": "INV-2023-009",
      "projectId": 4,
      "dueDate": "Due Dec 01, 2023",
      "amount": 0.0,
      "status": "DRAFT",
      "statusColor": "textDisabled"
    },
    {
      "invoiceNumber": "INV-2023-010",
      "projectId": 4,
      "dueDate": "Due Dec 15, 2023",
      "amount": 0.0,
      "status": "DRAFT",
      "statusColor": "textDisabled"
    }
  ]
};
