Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673194;
	b=YpV1JjggZ8mNDx1BEHn+Zv0ED/qxgGMSe9xv3+m9Y2P2EnEO/7ioAAhKFzdQyuNYvCFr
	 sNAbrRTrnhuiDU7F7CkKZcuS7rDy40jdr+TmF87n1dlk1PPl2AKzraUdjV8JBe0k6vxO6
	 dO1tjAZJFcRGGYFziq2RxWMbum3Jyfrrdgl0ruHHdhrTM61vRiOLu29L9Jf0IICgquJdx
	 nhn1k+G4F12Ll5c6iHHrqc+debXFLqnPB5tMBAcpVjlpPDWCOkNcu4uaIrrWMAybPvktp
	 nmxSooEKWlICxKMiXDcfA5g697rpCWwGUwAqZbbV5KoDv1UqWg5j2qokw5jGpQG6qKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673194;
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
	bh=Cts3DB/uf5+vRhkHqA+2cdJvO+NLIlgF48tdsz5e2DM=;
	b=Vx6lylpuHxBxZcQhUO8OWIpwDD5CPWJacG36lJMbdEp4wT5gx2l+/cyFZIYRRYmz0XRk
	 rku8x8PqVXZSXGPF3XpFibsjmAj2Z9acWNcIe2XxaGfy4LBJYmo48HTFtXhQ88qSuQrAY
	 2rdoLOU09gD71T2gLv7qQQq0zX8G2yRa1LsvFEOJSb4L6H/HeKMloJ2is6ajd9eu+JaUm
	 vhLxJx5TLxi+DycS8Hb7LL/dqeX2aPpcDL/WnHRvFgBzYnnbeos/bcfcRC+O/ZPlQ7EO0
	 haS6gRr12iwcFcF1Ht3AAWUpPBgrgXQfX9Vwe+/yp6nrvfEFX0cNwdaexyYzxNy/3pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HHfrfEyx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.1
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011001.outbound.protection.outlook.com [40.93.194.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2237F606A31C;
	Mon,  7 Dec 2026 19:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2237F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HHfrfEyx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MsUYYviRD7TPEKasoWOgMwD4LrbPjYeoBbX1+QzJAEORe1d+9rYMifPsbGSHuN2oa13UXpF41u1N4zR3kEgUyqHKK4em0RnNXFhTRPc7ok5FswgtMBmpnA9653GFjajM+4Z1zeJdPrOZgvjAg5RGERbq2+v3BAg2b5vMigV/oD+Uxt9rbxhEiyv+ZTwAJKHFZZ1ikpMcmTupecc3cxFcfqzQJtViYyPpVpVNymzP431UvJd3YINu7uUJYDpeiJZaIQBJ8gJry9EcG8QG8etSc4pzEPNk37WKmBmJiH7atkgb6Dj0Fa/yfzKsjztzTEfwv51TRX/fz6DUnuI6pn9d2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cts3DB/uf5+vRhkHqA+2cdJvO+NLIlgF48tdsz5e2DM=;
 b=a/2N45MdjBsj59J+PS9zIgSS/PhGDYiqPPDMOIUOwtyR+TTEKp/e19/AJ2WyRTNsAHVy4MGegIjVVf/qQpcGKgboMg3qt9UpWd8IL414aANv4q63bh0QLIl8RH4wmDMuxH6dxkehj7rFmK4ZbdPhWif2TRZQLTu2+HgrNUaVSjGfa1vznUu0wr6evKzMqn93j/vfFJU0GeLIzP9KF2N30GEbrj8smI7xWP90ASqw56S2QDJORfKPUiCis0uabVFT157R0B0+MbMaixPjU6wmlO5qI67I0wGVbyZ9XxtLbKGm8Lxr1uxoxRTtxK048ua62GRZyeARk9wSBDFdpxpZRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cts3DB/uf5+vRhkHqA+2cdJvO+NLIlgF48tdsz5e2DM=;
 b=HHfrfEyx0OYxj2WH9xwjPBLXRjD8nqctz4I+hjxgalNja7J5TX3OHVv9P/aSTJTHRkIbQ2skTjvzI1nr2NyCREfZYESxO1immiyUt4nD7OAjX95vkKh8egyTygVXOf5Dv4y6LwkmeNDJSGAzBfdGqgP0bQK1rRp08ixspZeVDnE=
Received: from CH2PR10CA0002.namprd10.prod.outlook.com (2603:10b6:610:4c::12)
 by MN2PR12MB4334.namprd12.prod.outlook.com (2603:10b6:208:1d1::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:53:07 +0000
Received: from DS4PEPF000001C3.namprd21.prod.outlook.com
 (2603:10b6:610:4c:cafe::24) by CH2PR10CA0002.outlook.office365.com
 (2603:10b6:610:4c::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 19:53:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS4PEPF000001C3.mail.protection.outlook.com (10.167.23.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 7 Dec 2026 19:53:06 +0000
Received: from nigeria-2635-os.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 13:53:04 -0600
From: Ashish Kalra <Ashish.Kalra@amd.com>
To: Joerg Roedel <joro@8bytes.org>, Herbert Xu <herbert@gondor.apana.org.au>
CC: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Vasant Hegde
	<vasant.hegde@amd.com>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, "David S . Miller" <davem@davemloft.net>, "Tom
 Lendacky" <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>,
	Borislav Petkov <bp@alien8.de>, <linux-coco@lists.linux.dev>,
	<iommu@lists.linux.dev>, <linux-crypto@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 3/3] crypto/ccp: Complete SNP shutdown cleanup if IOMMU reclaim fails
Date: Mon, 7 Dec 2026 19:52:48 +0000
Message-ID: <a36b36be7c5a26cf681d68a7b03e8e56be7af508.1796672218.git.ashish.kalra@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C3:EE_|MN2PR12MB4334:EE_
X-MS-Office365-Filtering-Correlation-Id: ca5e041e-dd41-4450-baf4-08df549bb615
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|7416014|11063799006|22082099003|18002099003|261021121427099003|261021123027099003|10067099003|56012099006|261021135927099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	ITdeNgzybAJZfRD7jCB85xWe3maIxKfbBZBEtYPVwHRR6w8VMPOlT1jrW7biJ2WtWPZLijl7ENV3Wqw+HXVOrUBFnWNLs8pjTC+FiCWNVbcEWL6C8ikt6zxZK4OMsdKIaTLI0n7oahZ3KQ40jQSZAAYREaib9Fcc4zKDF0nrcyqCSUuJa2rK8pOLHytU8JFjcilOVDv7548Yx572AbUpVXpCMYjuyRdeWBmxkbX7TopKm1/HUFHvpmj/SUgtdJFmkW88CvGh7KRZxovZQZt4TTsTRVUGdgQVMRSZWsqfz2DGeSnifTWZbtNT2+pqVZqbJpB6Rt4zlyxhyB1voGiJN2kfubZc8tNjaboa67okqU2H+YlFD4fORTskAEcxALJRjLK9Kgt24ic0sh2JCrzR1PGl859U2AEygrJiDI6TZOs8RjvHqaHjlfHT8s8+YRCRb69DwP0Pz49IiZP4bh78/+A11E+f5OJpb1ofWe8SqcehXDLiJ7faq4ioeMEeT/NuRPQexvjnEkVW9FS+EwdPAkXfCR5dE+OyTnNte39CfDAuMisyrtNtA/D7VFfPLjFePL60HZSninEA/xDpzJEAVhkNYIyl+P2UcO1NMwhioyTpuigVGJCXgpSxIa+3G7FBD0qMAIdTKfemzG/C+kp3ed15VPPksZp3h7eT9C9hgIOA8gffxulNEDLko6b4cMFoQRqxW/N04BDF0qdU6/tACA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(7416014)(11063799006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(10067099003)(56012099006)(261021135927099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9ozqVeOzBpz23E2NopCopPWFrvWesJHIvNsEUZ4vAnhaqWRw1BE+6mKQWjAWazutklAhXXVJoX4nd33jR6ulPUOR3VYq0lrb3XLQPOYTKYixmRTl57SAxUr3Ttl9f/u7dcfkCa0s6klY9306drE2Re6UY7APbXU6PKX1lrIDOpIrOZ3eK9zUtzXVi6bYlr4qRBPEbQ6log0P5oFQUWNsU9XSRpu3yaoOp8NxklKGM8ceL+ZvNnMjibD2wQC51sWfdiToSZ8sNB3ye+SqYBLkOBxx44w5UQzhDw4VDwI+pvHG8Kazz7wAdWh+Y9H5DAW+NZtSZtgGJOTGbXNvwGTiajt5oQDL3VDoDK3LOkIga9IdQtzTjPvZUOm9thWSIYBtHtW+2BvWu+maYbaiPj3aEXewbH5N1OrotburVUH29FxYFVyO29v4EqXETLAUU1xn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:53:06.0687
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ca5e041e-dd41-4450-baf4-08df549bb615
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C3.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4334

From: Ashish Kalra <ashish.kalra@amd.com>

When amd_iommu_snp_disable() fails after a successful SNP_SHUTDOWN_EX,
__sev_snp_shutdown_locked() returns early, leaving sev->snp_initialized
set and the SNP panic notifier registered.

Every later shutdown attempt then re-issues SNP_SHUTDOWN_EX and fails
again in the IOMMU step, and once the ccp module is unloaded, the panic
notifier list points into freed memory.

The firmware is already shut down at this point, so report the IOMMU
failure but still complete the shutdown cleanup.

Fixes: f366a8dac1b8 ("iommu/amd: Clean up RMP entries for IOMMU pages during SNP shutdown")
Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
Reviewed-by: Vasant Hegde <vasant.hegde@amd.com>
Cc: stable@vger.kernel.org
---
 drivers/crypto/ccp/sev-dev.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index 52fb208b71ab..feca628c3621 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -2280,12 +2280,13 @@ static int __sev_snp_shutdown_locked(int *error, bool panic)
 		 * firmware now transitions these pages to Reclaim state and hypervisor
 		 * needs to transition these pages to shared state. SNP Firmware
 		 * version 1.53 and above are needed for kexec boot.
+		 *
+		 * The firmware is already shut down, so complete the cleanup
+		 * below even if this fails.
 		 */
 		ret = amd_iommu_snp_disable();
-		if (ret) {
+		if (ret)
 			dev_err(sev->dev, "SNP IOMMU shutdown failed\n");
-			return ret;
-		}
 	}
 
 	snp_leak_hv_fixed_pages();
-- 
2.43.0

