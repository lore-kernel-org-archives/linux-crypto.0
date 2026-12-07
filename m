Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673188;
	b=1HgAOQySjz0BoNLOdoufIeoevXcfSNPrtWXzNqpfmiO+yOKVr6ggZoKO96UrIMIGWonl
	 vrToOtZrWRlNkxGdS0e/QPrDvmIMKhMrJNnc8stLrE7WoQf1XVhyjQ0ZkjXznmkU9M5Qz
	 tlsQn7Hkyj1t/rQpzSnA7UEh7rmFBNKRIYtYBph8OhFZAnz3Jkl8fHOVCLIBFy+G4Q7Um
	 RK05fhY7ZJ3KRQUbmNBVnuT3h8ni9hnbpgkOJ9Mx68sUh2+DBxAmV7pFCn8e73cBmaM6h
	 9QCShFeLeSPyzxuhd50WrbMFEk9tur0F1teHHRoi2NHMei6IprEPdeuGnLHCZYwlc3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673188;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=DlEOjXzVr1NNYHL/fqqX8P4l4NSUndM06IW/zBtWYyY=;
	b=2R0x9ms4Bw61Q/txveZN0xSG14swCU/TTsAW4lTxhbnRY0U6Hx2Iync9eO6gz0oSazdE
	 TSEOFGxDmFgecee89RKnlXUzl8TjeASo4dMMgZJrrEzHrl2cP8BYs5YkklA7Pu/SF5ECY
	 NpbW0RfVVd7m/i65+gdpjNzhX/tm0TcfmJSdnL2rELCMxa/tGdZQpDWQ6vkqEEgMtbcHc
	 FRL1rcn4Cw7mpxN4mW89hUmIHieLfVnjf5A/fZQbvAV7jefQe8tpGI/Va1kbHL/J3rLkF
	 pR70bSspvDtvuVfLnvhZ7QUXxsDFZL/lsOGwkGs0vEfiSaH2h3RJxrtE5y2yE/jodoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A33ohv65;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.44
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013044.outbound.protection.outlook.com [40.93.196.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BBF606A31D;
	Mon,  7 Dec 2026 19:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43BBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A33ohv65
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GH7MOio6Z/lXLs+qbKo+gKHHfZTMrHPWN5zph7fwcZuqdO06/ixG4ioxIjpu8AtkuKMRjo5G4ALPD0nA0mofdUoGWQR0mvyOjDHfn5Owi9h/2MsG/rArt8EqkI8kYXDz5PcYH3092vcCjborHINC/7X3dn0Ajn1y6u8FItWFrl9+VSECWJqJWmxrg4xWVQGJg2416HIw9mBaZu0eZsXrceavaBeKK60mjrEq7RcltC+a8hiXZMF2UxdT51LfgWh/xxy3Os/GcW5aQLaFkMnX+0c6I3U0XI1QaBzN72XW/9iaOL1qs/f2NiG1Bb/8Q84DTbhBP8peI1O3VMqxmvDEmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DlEOjXzVr1NNYHL/fqqX8P4l4NSUndM06IW/zBtWYyY=;
 b=aJ/8EGf0DgMBSMn/N3XC31aRjfd2hPTZjRNHE95mBE6j+4NTf5SK0PTGXKslXmJXPX4Xf+cRuzYRw6qNQrvHmwMtYTYVDHzj8u05G+ZfI721LbSUKUxELVLVUZZI778FWuptvYk3w1dgn9Hv+DUW/6/HUC41yixXgd5yH9tjUd1W4KYeVTeVHhce7S1JvjIW9F0LpB/A9kHujzck/yQSixcDfKIzJscwVa/4QOyNbJATPcFwcYjWPEqDyEhYQV6sJgvnPe6Yj90ntzHM+ziRdGPgIP9aUpA0FLceHCQI2k31fEvRtl5JpBspoW1JRaO3AfJqNa9XnGeNyHGPySSAQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DlEOjXzVr1NNYHL/fqqX8P4l4NSUndM06IW/zBtWYyY=;
 b=A33ohv65mf6wPfq9HrTAKw4Fy+2qp7WwFDdq6OC7ytvxdpcHnUx0SXmgNh5BoaSJ3D8pq9fFTLOAgCh7kXlCN6rRhNr5WXHKZt8BStLc/EKUimiBEbHjSixGgNBCK2AOJ9TEvakLiPsNpdxgQt2Gm2LQVaHpjBIZ+RYGHToMcB4=
Received: from CH2PR10CA0018.namprd10.prod.outlook.com (2603:10b6:610:4c::28)
 by FT1PR12MB628874.namprd12.prod.outlook.com (2603:10b6:170:a::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:53:04 +0000
Received: from DS4PEPF000001C3.namprd21.prod.outlook.com
 (2603:10b6:610:4c:cafe::68) by CH2PR10CA0018.outlook.office365.com
 (2603:10b6:610:4c::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 19:53:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS4PEPF000001C3.mail.protection.outlook.com (10.167.23.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 7 Dec 2026 19:53:03 +0000
Received: from nigeria-2635-os.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 13:53:02 -0600
From: Ashish Kalra <Ashish.Kalra@amd.com>
To: Joerg Roedel <joro@8bytes.org>, Herbert Xu <herbert@gondor.apana.org.au>
CC: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Vasant Hegde
	<vasant.hegde@amd.com>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, "David S . Miller" <davem@davemloft.net>, "Tom
 Lendacky" <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>,
	Borislav Petkov <bp@alien8.de>, <linux-coco@lists.linux.dev>,
	<iommu@lists.linux.dev>, <linux-crypto@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 1/3] iommu/amd: Reclaim only the IOMMU logs owned by the SNP firmware
Date: Mon, 7 Dec 2026 19:52:46 +0000
Message-ID: <5b78b7367cb0bc1f27ddf477cc71a0e844aeeafe.1796672218.git.ashish.kalra@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796672218.git.ashish.kalra@amd.com>
References: <cover.1796672218.git.ashish.kalra@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C3:EE_|FT1PR12MB628874:EE_
X-MS-Office365-Filtering-Correlation-Id: 4616dc82-d2af-4f23-bdfe-08df549bb4a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	bkHHOjRXGHBwtfPNll9HT8WkqoVIqwnID4PSFiLot8/Mqr4GVhKGv4N1c0o8ydDLSXwxaFACwMy+IvyfwIHbKTXM9VSgSPbkbEbpQJoH77OkpnnYninxJdDSl7Qg438j9Pk2kjCqxSR9BgIMjQd2zCxSZQyo/lhb9mpLqylhCgIfbwcUMZ8rqtnjnrjqxyaXyWb94ricLTyc+L198HHT2WvTxoaEOBSObs3HvvIfuIIWIVKdCUQzc0NjzrqnGc72dZf5j6+izP7LqhiD2pZgbbvN4bys4hAeHOk9yLhQ1ErznvOB3aVJzIZ6Qclb1hvMekt4KDzp92hHiLpOBOsr7Awl0ZR++3HVZAaRcnuz6BYlIK0NxSMB+iFCf+w8pslnxhdTuX+/Cp62HFhV3kWWJn+YstAwrC1FxkHZOYTg0dTnOU9s8ti90c90oQmBx2hPQX5S/2WoILyZwXJrbkrVwSZ6XuEMYmi9H4PHAUkYv0ZQ8Z6NmlfhfKttyPNQSEkuF9MFMcQEpTV0WJtsKE/+zyr+te/fSI8gPd1GWnqGVt3FQIuEIXLRX1xR+l5TXFGWIBy+2n9aPZqGnqPIOG6F6Id7312T4EjWnsezSc/rQEzl3W/9DwefDP6sc9HCJRGvdIu6zWsKiWGyX9Qk7kAWfzbSQCveUueXkMdeeDhvIrJkmdgq9VWWliWfVNVLgHxUjUCAsNVPQ2+M7wxnKBl9og==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	a6iLTK3UBTjvY6m5rUMn1trUEAgiCdOdFEsQ4xSSBDApUCAm55IKwaykcq8wRnmsb3cF+5kEKkjc/95DPP6CoZX8stt/H0LTxEMIHog6V78PJIhJqaZszo0WaGEgDsWXO8GBrhBMEWXjiK3+wqULutcRcC2c+jWUhGvJLlYQNBQNltaFEnQrA0i6aHjEjwIKAwRxRCAvNlAsSL5rku/8UlR2OvO3xy4TllwWKe54QYMJCycZOLibfjyJMpNPH9wUSd3PAafy46VtmGDteflEPLehXwMe9dn1AMk51196Q+R3t4/P9lvD9MB3gJD+dtER19+UtNLZSTj8mnHQwJBe8nzjQNmpi/vaFnqFb4A6QaYRvO8m5684h9OgU52CGFVnYav06PMqx5FcoAwtQGh63RA+urluIsB4sQIXlcdQ71fraWfOIeI5xT47yrJMUdmp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:53:03.6274
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4616dc82-d2af-4f23-bdfe-08df549bb4a5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C3.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB628874

From: Ashish Kalra <ashish.kalra@amd.com>

At SNP_INIT, the SNP firmware takes ownership of the IOMMU event log, PPR
log and completion wait buffer pages that are programmed into the IOMMU,
and amd_iommu_snp_disable() transitions them back to shared after
SNP_SHUTDOWN_EX.

However, the PPR log is allocated for every IOMMU that supports PPR but
is only programmed into the IOMMU when amd_iommu_gt_ppr_supported() is
true. On systems whose IOMMUs support PPR but not guest translation, the
PPR log is never owned by the firmware, and reclaiming it fails when it
starts on a 2MB boundary:

  AMD-Vi: IOMMU PFN 11b800 not assigned in RMP table
  ccp 0000:01:00.5: SNP IOMMU shutdown failed

Only reclaim the event log and PPR log if the IOMMU's base address
register for the log points to the buffer. These registers are locked
while SNP is enabled in the IOMMU, so they match what the firmware took
ownership of.

Fixes: f366a8dac1b8 ("iommu/amd: Clean up RMP entries for IOMMU pages during SNP shutdown")
Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
Cc: stable@vger.kernel.org
---
 drivers/iommu/amd/init.c | 37 +++++++++++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 58f63298493b..3d07b7129a41 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -4240,6 +4240,19 @@ static int iommu_make_shared(void *va, size_t size)
 	return 0;
 }
 
+/* Check whether the log base address register at @offset points to @buf */
+static bool iommu_log_buffer_in_use(struct amd_iommu *iommu, void *buf, u32 offset)
+{
+	u64 base;
+
+	if (!buf)
+		return false;
+
+	base = readq(iommu->mmio_base + offset) & PM_ADDR_MASK;
+
+	return base == (iommu_virt_to_phys(buf) & PM_ADDR_MASK);
+}
+
 int amd_iommu_snp_disable(void)
 {
 	struct amd_iommu *iommu;
@@ -4248,14 +4261,26 @@ int amd_iommu_snp_disable(void)
 	if (!amd_iommu_snp_en)
 		return 0;
 
+	/*
+	 * The SNP firmware takes ownership of the IOMMU logs whose locations are
+	 * programmed into the IOMMU when SNP is initialized, and those base
+	 * address registers are locked while SNP is enabled in the IOMMU. A log
+	 * is allocated but not necessarily programmed (e.g. the PPR log when it
+	 * is not used), so only reclaim a log if its base address register
+	 * points to it.
+	 */
 	for_each_iommu(iommu) {
-		ret = iommu_make_shared(iommu->evt_buf, amd_iommu_evtlog_size);
-		if (ret)
-			return ret;
+		if (iommu_log_buffer_in_use(iommu, iommu->evt_buf, MMIO_EVT_BUF_OFFSET)) {
+			ret = iommu_make_shared(iommu->evt_buf, amd_iommu_evtlog_size);
+			if (ret)
+				return ret;
+		}
 
-		ret = iommu_make_shared(iommu->ppr_log, amd_iommu_pprlog_size);
-		if (ret)
-			return ret;
+		if (iommu_log_buffer_in_use(iommu, iommu->ppr_log, MMIO_PPR_LOG_OFFSET)) {
+			ret = iommu_make_shared(iommu->ppr_log, amd_iommu_pprlog_size);
+			if (ret)
+				return ret;
+		}
 
 		ret = iommu_make_shared((void *)iommu->cmd_sem, PAGE_SIZE);
 		if (ret)
-- 
2.43.0

