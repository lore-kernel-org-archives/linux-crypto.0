Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797884687;
	b=cPyBZyToxxRsLwrZU5qnji/k9jJcx4lM9HDeJwlATKltqrKTmSs4QkXPi6HMK+lGeDuU
	 vrgwxc9PeLEtF92+VHLJL+37HkWqqtRMIYd0nrnlfTKzsl1pIkf3X8fBbVXqlE5mMz7U0
	 KPvEb1CjIodkZUxZzLMZzzGPH6yaALOLkaWOIxtiRpGZkTsVygeaBB7+2yiFlxZ4rP+MM
	 48wP3MaLkFYe9IlYwYOrWim23r8oWANg5vna2Qn3FVbgg+K6I3B2ZNGDHLvlEGShYg6dP
	 n1eeaJGz22EIrPseLnIwfXkMKOLQlg7YyNs4FMZJF2YFwez0GLgk/hFYyrHQfBNjpxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884687;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=21VuyJsNaMF4iGdkd62PrUReg8J37Sokn5oHyDt9tOs=;
	b=DfnJ2Tihm7CMD4mw5fACp0NDrLEOhfIC0vFnx3grknyMSluaHskEWGZwQrmkgly8yhFV
	 WwYcsloOZVATKTLqFcBOkJxBPbxPgBmUl2vFA212xf+2fdolzDk6ryvamTjIrwCxhHFNb
	 zZqIz8fHVShiamzokSjqiR2r4MVlA3AvTqRO7ASYLPMh701SseFcvt13rAVyc34zr7+Es
	 PPYM1ebVHVjjSI4HpX6+aXRwFQ5wN5H6iOftJhG457tWnjRalwngmKPvkO5ZpgbBVYWfL
	 RmDxZmQjVARca90OlKnc/Q6mQyL/yngPo/xzbYXTi62AZOd+9hCXeL+Ejo4BcQ8oglw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HuUVD7vQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.67
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012067.outbound.protection.outlook.com [40.107.200.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963A8606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 20:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 963A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HuUVD7vQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fP+naFo5K95Z03E8eQ/bjqIXVAWe1Rb+WYZe0VDewDIoy/C3rhBmCtRtvuH/yIg3AW0Ib+XpvrbYCP0yLQqprl43LE0G41vkAFnSLvTyDK+cifE7mIUZCkeTqyyhBfLAJLHAkIvjzLTTlFb9iETI/RJZn16lcWOSEpSLMuUx07JFxnHEBUuppZpMogGTMPs4xWprjpA65aAICJ+zHXvDBUHUdmlqL1Ap+xPupyGdgiPgBf/TCDn3JxCiXUU95laxkVfLhJgFDPOAuEvnwMSrR5Y7rBGnCfuM2e8udzgJdplpe/EBcbEb4oDBoj1LwgjtA7JQpN/zj1bhI986MagDPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=21VuyJsNaMF4iGdkd62PrUReg8J37Sokn5oHyDt9tOs=;
 b=mDVS3x9ukys07Eb5wPdgYMb9hEKp6HZ2Fuxhw/vK76cjGDMPcgpkSoZ4C+ZkXPF1wFZhRzd0fjiu80T8cGpp5neAW8dZQnqVr4dFzBOkGmhxgQ1YXOKJSpbQ+SKE+p9kgjupRiGRHbXnkGNT51bMtyXf+/XxQ95vL1GXYMMybca/kWx51gyTYam7YWqa1PhfA7DJX4Z96JuZwlILgAyDA/uA8CQlVAFvDbN0+cilIr5OCKpiUcyX02leHlkVPpW4rFYvR+/OgqayqxV9oGSY13EAETXPdoaw4iQiEU0W4yZpcYy67iQi9AAbtHOTlEp2lr1jdcP4s/sruEf+Inwiyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=21VuyJsNaMF4iGdkd62PrUReg8J37Sokn5oHyDt9tOs=;
 b=HuUVD7vQm2zM4Hz6ifKXtSYVexdd/bNPYNeOwZMejkBlXcxREz4TTmyJqA8EnZ+oBvX/GKi+gyNQ22I4FH2DIexQUpdLbYc0uxrr8J812RFd3eV/Wactkw9JEJV1dc/xKj7vuvQ4rEIKbb5xc5bNWmDXwJs3xx6i+lZMSjSlqeQ=
Received: from CH0PR03CA0293.namprd03.prod.outlook.com (2603:10b6:610:e6::28)
 by CH3PR12MB9097.namprd12.prod.outlook.com (2603:10b6:610:1a6::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 20:24:42 +0000
Received: from BL2PEPF000352CA.namprd02.prod.outlook.com
 (2603:10b6:610:e6:cafe::a8) by CH0PR03CA0293.outlook.office365.com
 (2603:10b6:610:e6::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 20:24:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL2PEPF000352CA.mail.protection.outlook.com (10.167.249.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 20:24:42 +0000
Received: from vivian-PowerEdge-R740.amd.com (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 21 Dec 2026 14:24:41 -0600
From: Ying Li <yingli12@amd.com>
To: <linux-crypto@vger.kernel.org>, Rijo Thomas <Rijo-john.Thomas@amd.com>,
	Mario Limoncillo <Mario.Limonciello@amd.com>, Alex Deucher
	<Alexander.Deucher@amd.com>
CC: Tong Qiu <Tong.Qiu@amd.com>, Richard Liang <Richardqi.Liang@amd.com>,
	"YING LI" <yingli12@amd.com>
Subject: [PATCH 0/1] crypto: add SAE decompression support
Date: Mon, 21 Dec 2026 15:24:25 -0500
Message-ID: <20261221202426.3881130-1-yingli12@amd.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CA:EE_|CH3PR12MB9097:EE_
X-MS-Office365-Filtering-Correlation-Id: f2e3d33f-fb07-4cc1-ac01-08df5fa0721b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|261028144727099003|10067099003|261021121427099003|261026140227099003|261009221227099003|261009221727099003|261009223027099003|261009220027099003|261009223327099003|261022105027099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	YZjpvgcceWKIF0RM4kFJQzMVd9iggxVWewtac41qugz5s3hUxZ6IyEv+SdIeeCIjkNqFXvTpuXWRbGl4rEqC2w7xip7Tbyq4UVLXw8IqDoCiot8YyboWV+sIK3gMzlHBnlm4Z/dhEpRD3lXMwh6P7xbVP2IgqZxM+dweASPPJP9KjTRv6aIDwidGNO6L+90ffk/OpezQlOV8CsPrHIHhyap9pm9rSs4tvm8CRFtx9nTWHAeGdIh+9O74GIWa2I+LY14bGtkicPNBqPnWAbP9xTbOpilfUtqEsIMClMuiZAJClUlXEkoz78kICNkCgGkg5wRNVBMBAcsbNwon97sV+biLmtGI9UnnHcwUBvEZjwcQwyncoeu0JF967ETyE8CyxF95ME4X0a67uTllfUHA4CIesn0n4G2n0TOU3dHWOPE46InOrFaQan6pH01MQB0o37yJtbnxTO1oHHoOHV7bOs6OHRIH7FIIe1H+t/8WvcmE4i3SSLP3NpqVJFYR62GnAGS68dgE7xuDQ+uBBma1w8Y5p64dcTnBlO7hFvzeQBw/d+IEX3JY3Iatg1maDpZLr1amH1N/N8e8hzga5bXShIF++dCwczbkISwQpqaqHI+FEVYydmYRJrTdhzrhhuyo6YV3K7imr54EBd+EQjaKHq1T72EDjzrGvC/aSgZXCRUfpfGRen2iyRjMXdMLio03+LJDkb88x/8M2G9a9LX05Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261026140227099003)(261009221227099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009223327099003)(261022105027099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iMoVX/da8kU17aRa8W3bcpZLmbS3OpoLP29asiWU7Zxvzc2q/cRd3ipGrEpK1xbLGRDtjjTYQspraVDIia95++LEaHm062g/5DDEPCz/LhcrwnxyUeGH2MSWx7FRToe5aZkEwuJ7h2TRW6iM/i3Wv4cldS2V0i1G21vk3i0NVgHKnc8ZTD3oKK6z3E8aj7fAnWxQweps4WEx4PEod41jaR8MC95b+yMUcZJhITR02Fe4nbcULncZJLvA1Ngsnvp7jYYL/7lyQqX+WpQ6Bm5WsOlX4GNsS+DNRSZcHdxPzSh6J4eNWnqw3tTkjoH0XN1nvEA+CWxlbys05VlyGEmEk5lILPwNQpBFBh7W+cXa6Grnhqn/Z2sWbOjLAUigZv0vKrHSness6k3RWXvgf3zuv+czxQIwRqhJ/8mRDeQ8GRNobKfFy8x+3XicVQtXbcFF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 20:24:42.3280
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2e3d33f-fb07-4cc1-ac01-08df5fa0721b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9097

crypto/sae: Add AMD Storage Acceleration Engine driver support
 
Add Linux kernel driver support for the AMD Storage Acceleration
Engine (SAE), a PCIe-based hardware accelerator designed to
offload data decompression operations from the CPU.
 
SAE provides hardware acceleration for storage-related workloads,
including Z-standard (ZSTD) decompression through the integrated
Decompression Accelerator Engine (DAE).
 
The driver provides the kernel interface for SAE device
initialization, firmware management, command submission,
memory management, and power control.

Ying Li (1):
  Add drivers/crypto/sae support

 drivers/crypto/Kconfig                  |   1 +
 drivers/crypto/sae/Kconfig              |  11 +
 drivers/crypto/sae/Makefile             |  32 +
 drivers/crypto/sae/README.md            | 184 ++++++
 drivers/crypto/sae/inc/amdsae.h         | 193 ++++++
 drivers/crypto/sae/inc/amdsae_aspmbox.h |  98 +++
 drivers/crypto/sae/inc/amdsae_pmfw_if.h | 148 +++++
 drivers/crypto/sae/inc/amdsae_service.h | 286 +++++++++
 drivers/crypto/sae/src/amdsae_drv.c     | 822 ++++++++++++++++++++++++
 drivers/crypto/sae/src/amdsae_fops.c    |  99 +++
 drivers/crypto/sae/src/amdsae_fw.c      | 140 ++++
 drivers/crypto/sae/src/amdsae_ioctl.c   | 269 ++++++++
 drivers/crypto/sae/src/amdsae_mmap.c    | 173 +++++
 drivers/crypto/sae/src/amdsae_pmfw_if.c | 522 +++++++++++++++
 drivers/crypto/sae/src/amdsae_sysfs.c   | 256 ++++++++
 15 files changed, 3234 insertions(+)
 create mode 100644 drivers/crypto/sae/Kconfig
 create mode 100644 drivers/crypto/sae/Makefile
 create mode 100644 drivers/crypto/sae/README.md
 create mode 100644 drivers/crypto/sae/inc/amdsae.h
 create mode 100644 drivers/crypto/sae/inc/amdsae_aspmbox.h
 create mode 100644 drivers/crypto/sae/inc/amdsae_pmfw_if.h
 create mode 100644 drivers/crypto/sae/inc/amdsae_service.h
 create mode 100644 drivers/crypto/sae/src/amdsae_drv.c
 create mode 100644 drivers/crypto/sae/src/amdsae_fops.c
 create mode 100644 drivers/crypto/sae/src/amdsae_fw.c
 create mode 100644 drivers/crypto/sae/src/amdsae_ioctl.c
 create mode 100644 drivers/crypto/sae/src/amdsae_mmap.c
 create mode 100644 drivers/crypto/sae/src/amdsae_pmfw_if.c
 create mode 100644 drivers/crypto/sae/src/amdsae_sysfs.c

-- 
2.43.0

