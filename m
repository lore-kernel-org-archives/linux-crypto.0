Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673195;
	b=mV4H4rX+COwg8tD7PVdXeK5NtncgRofcqj1mc7/rwoEAhUKkAL1MrTAG8KnqhxKe6cIs
	 srWhQY5PHCTKBCMO7244aIyT3O9Q8BJYTo+DBVKa0t8jKGC3KwR199PI02dqgOk2reVLG
	 7DlB7L2AQC4WkDZPnYgEYwkyqcdInZ5HStco3+CWp9RKciBmGPzRri+YPs8H8Qf6g06np
	 msZYJDZX2WIUI0YDEIVezVVHeiX4E7mu37n0u3WER0GLvq0FcOlkXGWMrR5sxn3NVHbYx
	 Z7Aerlt0z/wQxzUBqhrfh3OXvgoT9l/OUEzrQqUYwGJcDXHzFCwo+sH0KY0o4ZUQVsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673195;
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
	bh=2y853SKH+fKmAU9a9nP0Np7OyUu3TcFl7zrDqzfqtwU=;
	b=BYMMzM8d0Z8q8sYCOAcol55WeSIHBgbApn3nONHV07PxiU42/zxSipPincJwOLKbc9xc
	 LaMHQjN/d+F/BfCo7BwDyDNRyHUy7aqwYj3vPLE4TVTklfhK7/gDHU2EcDRSuxCGs6f74
	 3PRuuLqgFAP5uB0tic6+I3f9YViHz7yjKlqFZRLqok8z8UbI+WPpONyq1z/M44HpDL8Yp
	 O08dRJxEATnu9FfAgEUL2TxM8BQKO67LpvkrVBUVMUSMKzA4pskgxAS+L6LiVj/xthOlA
	 XxlPC40Phbkz9M15o+cxNPg4tuta5nhiSrmOgSMuHvHQ0X7lwnFipQ6ytQGn0Ws6B+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CtCvgu22;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.40
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013040.outbound.protection.outlook.com [40.93.201.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC70606A33C;
	Mon,  7 Dec 2026 19:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC70606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CtCvgu22
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AN9l6Kou5esnD6XHBIQaK68Y4TcEpC4GiKmx4nd8jhNSuQEpAcSeIgF2erwcZqeJLvIKI3xKJ69WmkUcUqYJ5qqJNAgSZ5W+0+5w0Hl6wPwxT91T9KfgRBitlfTNev1qagSktW9tabCl6kmlRUc6uhButt/DCpzFWQMnMUwmlUStNlT/bFlJZvaWdMMKG1nZhnU8E9yWx/lB9yF2sYtWFVQRa7gYemjXp72wPptIKVcw9YAlVKcJDlad7wH9owPbGiNAUC2gNImI7qKnF+sE1/kbEqhoQt6czPxEzIMd8mQ5+fSI8LzEZrOsMZoJHL0yqeV9z8AIwB71fzX3kAldUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2y853SKH+fKmAU9a9nP0Np7OyUu3TcFl7zrDqzfqtwU=;
 b=Za4lPrF27ENXYc5la+IQGDOKnlw0LFjkVfXH/A33FpBshsZzvxKUcaIa5JqNDjoM+LcihfmBB7P+8LiSSBgkcFYAb+Z8RCkf5DJb4Wfcw5Kb2MnWY/9t2IOQfjbV4tWUXwmgDsCKbsbk9tSx2WVWWmJMvLJf6pCcPVMbQtZjuTvwAlu0NQxZuMRZ5vhWxpl/zJH4TEgJcuiQBhkPJ9IWSDoYvBi8l/LPG7r/u2osFdgw396x3lIc10GbY2EyzKUY7WpDI7tbe5WI0R/vhm+ZGKfqLYeo0zWeZ8IvfSPE5pFwvti7Gfd+ehBwipte+lzkDE57kNA1kg3AzOEkyLyqxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2y853SKH+fKmAU9a9nP0Np7OyUu3TcFl7zrDqzfqtwU=;
 b=CtCvgu22DcCK/YPIihvf2Mg/GEHPTGEfDb+udvaGrp6CUy+PbDqi9HrU5QWC/otWXjggza5NV/DtIP9Cbl174JYGAgKgnB0WDLG7PoDSNQcKwWIg+o/vLGIzBcRc0OtZpuN+SRJ5yGmoXvIqalXF4bIRNVG7AWPoEEcdVjzl04c=
Received: from CH2PR10CA0022.namprd10.prod.outlook.com (2603:10b6:610:4c::32)
 by DM6PR12MB4235.namprd12.prod.outlook.com (2603:10b6:5:220::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:53:04 +0000
Received: from DS4PEPF000001C3.namprd21.prod.outlook.com
 (2603:10b6:610:4c:cafe::1a) by CH2PR10CA0022.outlook.office365.com
 (2603:10b6:610:4c::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 19:53:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS4PEPF000001C3.mail.protection.outlook.com (10.167.23.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 7 Dec 2026 19:53:04 +0000
Received: from nigeria-2635-os.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 13:53:03 -0600
From: Ashish Kalra <Ashish.Kalra@amd.com>
To: Joerg Roedel <joro@8bytes.org>, Herbert Xu <herbert@gondor.apana.org.au>
CC: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Vasant Hegde
	<vasant.hegde@amd.com>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, "David S . Miller" <davem@davemloft.net>, "Tom
 Lendacky" <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>,
	Borislav Petkov <bp@alien8.de>, <linux-coco@lists.linux.dev>,
	<iommu@lists.linux.dev>, <linux-crypto@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 2/3] iommu/amd: Remove the RMP lookup and PSMASH from IOMMU page reclaim
Date: Mon, 7 Dec 2026 19:52:47 +0000
Message-ID: <0a37c21b85824ac37df88bc733493d7c6be085a4.1796672218.git.ashish.kalra@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C3:EE_|DM6PR12MB4235:EE_
X-MS-Office365-Filtering-Correlation-Id: 13363af2-5166-492d-41f4-08df549bb512
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|7416014|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ex7mEsik23pbHVZ7gpxLsd32hgjfJWZ1Tq28FxZWRX1GFK7/9+ZV6myiUcdnyfVlSR5IY8zC/qB91QgKL+R6IoTW8GpXPAM6PWMv6471VDMtGkmNOpgBboL7rsa53ScdApTCYXGCyISvr59/zynOo4qsfQHXrqItcOpo1QGgMWlPpBgylc7L78Gx8L1bRHanWmRxK3q0yxaTVE9WxTm2lu5gP/eaxTLfCJR+rU05KIqxWPlxwbYa6PxrepClrMC/mF/Ki3WPQpdJkzrXgtNzPE5ukRfB736v1RPdhMwS/S8KonxgekKeuXch4ccKm02617PmjFefhYxPojxvJiljQCidOYsITJaZVlTuTBnBH6WpiptDVCuxhcYsdw/5lQZp1WzTtsUOf88jTcabm0FnEb5Ts+eiRTLRto9MJmkFuzlEYXiKDGQ8VF9aor63dwg8bhISsdueb2WFC1+xPhK1k6w5mvJM4PmakbYQ70ZmvKcfhvDiwYtNyGPzIBAO/if7v+tcyKMU/ZjQt/4gkEGO2JMAhaJXClAbB54/nbn//SNGpdHlYfTKbUhvTCXAKbhLFkcvf8bCf4hVXzdVOo8kRzZUh/vyg3aV6WAgG1bPyksv3zWc7iNYh7yyiBc87M28pB357b+/nMyyPQxBgpgzbEsj5TpM6uuBJBQZyMbzlwvuCH3vmJJJmQB9OWnTvAMyoky0gQUBnZ6vgwtZtrwFsw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gGmClmd9mLzPa2UwyEcsoxiH0bj6xr6UogIENlPnt/PA323FGfx+jFVeUZFqPtV57VHpLRcFmy491uhfUrmF5deDmKKrUZw+8tbecVL+Ldu9C1urdbVmW1r+3Ajf+rc7i2HP+p0WyJAIw9Z954+oYX9M5xHz87W0iZMZ60AKoAigUDgP20//Ebp8S3nagRV5iXV7RTzP5ScuWjJQHm7uP1RZqYYLwlhPkRYsqNqPTmaqGFrL8zKEexLDCH9+E/4E4C/x9mNrQBZ5jX/JlsTy1lfEVrdQX5ruAjX3AL4oXRxIuP9nLxpg8ILBafYeffiW0ZA8C1SUlh1Mtb5HQSIGUR1ZmIGR7A5OdJsXxD5WpJ1t9GNr6zgpNnVbR0hz/ISIIuwBPMBueeHkZdib00Q1y4STBsIvd/mQZsH9bhQXo/QJ0g0MvVmAiQW7EKBeMm8p
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:53:04.3689
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 13363af2-5166-492d-41f4-08df549bb512
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C3.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4235

From: Ashish Kalra <ashish.kalra@amd.com>

iommu_page_make_shared() looks up the RMP entry of 2MB-aligned pages,
fails if the page is not assigned, and PSMASHes the entry if it is a 2MB
RMP entry.

The SNP firmware only creates 4K RMP entries for the IOMMU buffers it
takes ownership of, so there is never a 2MB RMP entry to split. With
only the firmware-owned buffers being reclaimed, the assigned check is
not needed either.

Remove the RMP lookup and the PSMASH and transition each page directly.

Suggested-by: Tom Lendacky <thomas.lendacky@amd.com>
Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
---
 drivers/iommu/amd/init.c | 27 ---------------------------
 1 file changed, 27 deletions(-)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 3d07b7129a41..28344a1a36bf 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -4193,33 +4193,6 @@ static int iommu_page_make_shared(void *page)
 	/* Cbit maybe set in the paddr */
 	pfn = __sme_clr(paddr) >> PAGE_SHIFT;
 
-	if (!(pfn % PTRS_PER_PMD)) {
-		int ret, level;
-		bool assigned;
-
-		ret = snp_lookup_rmpentry(pfn, &assigned, &level);
-		if (ret) {
-			pr_warn("IOMMU PFN %lx RMP lookup failed, ret %d\n", pfn, ret);
-			return ret;
-		}
-
-		if (!assigned) {
-			pr_warn("IOMMU PFN %lx not assigned in RMP table\n", pfn);
-			return -EINVAL;
-		}
-
-		if (level > PG_LEVEL_4K) {
-			ret = psmash(pfn);
-			if (!ret)
-				goto done;
-
-			pr_warn("PSMASH failed for IOMMU PFN %lx huge RMP entry, ret: %d, level: %d\n",
-				pfn, ret, level);
-			return ret;
-		}
-	}
-
-done:
 	return rmp_make_shared(pfn, PG_LEVEL_4K);
 }
 
-- 
2.43.0

