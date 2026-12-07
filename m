Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673257;
	b=zv4svnlC0puBPEVLI4xcx6ONU7MAitCaF8UkrjeuvduCnp9BaPuoH5RwTaWiw7aMLZtS
	 xxUCcYbaDErVYHrBl6zNP+EaUqzCU2jnxMjC3bGRz4GeHYbxYPSmiLooG2iCqWM2dYLh2
	 wAsaw8QzAaXD9G79s3m8DF2dXU9tsYIq73kbXqh6ftjogkr3phM72cQp/njbma56D5y9x
	 fuaC3XACXwXiGjgtVF1hzy9sS5JPFR3GbanWctWJ62gkW3axiK/UmCU+ITMwfZEb1u63a
	 O0QO+rhqiL52BThnNTxvqRCXtUnzh9ZPyEltqn6DFWnEnh1DmKdlStKhBz9uQ97EKHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673257;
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
	bh=wZqrt/n4vZlZXwJ1UFRrZKVSm+g6F1IBOCBdlfXgSbU=;
	b=qr0Y0jFxY3O/9E3X/AnAPFvxyz0ubPkzgH9uUTafis/WDBThNwDwsa8c/1HYtHdAXXaS
	 LPTC6gdAEOeRcL2wVoos1ugHElFLLWyS4Lh67Fo/GFhi7PO3dYwZpWjSY0Uuol5qPwg5W
	 Q/EUFE/DIQh0Cr/CVp9cHdHC/ots/+F9XD9zSTDDGDgNCoVSGDJGdO3IRxx5o7tNC97vQ
	 dGjWcO9c9q3rEw0ZLnHZ+fO8Pg/dCvIkX/CJ4VN/PrtOeBPVwvkag/G/kmPq6BI9Gwdd/
	 hEnqwnyNcfqHUTXjXHB4gQl1PwV50N0JG+hPgKvn0y33j+AT1qyiP1NZJupO5NYJ9fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qnomwop3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.11
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012011.outbound.protection.outlook.com [40.93.195.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42377606A31D;
	Mon,  7 Dec 2026 19:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42377606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qnomwop3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MchntIspNgbdJY5YLcCXPS4zcnjzn8g3kddW7dP33YNAY+x6zLRVmDcB+wfbB41xrwgTZJ3Bn4FOM1n/bj6mxvdV/q302a7V918rtD1H4G5CCh0/6fPIuMege6hkeHHdvoMclpJxmJQjQO3XdKCXYGL4eeG8frqSEzmMMKOoOexBdm/8W/DuQJL9hnNwjBzakVv9m63iaQ+/Ft8gPgSP/oqOBmIgcl74yZGzPvNduE9jHMCe7/Piclu2vEYZQ8dON9g1cKKBFQkk3mTcpB1ZXU183BJPbiOeUbBIRZUzc8yAHgKl+V45DBe2o3aJUIe9ZVxeJXWDQ6LbDxsXUyb9PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wZqrt/n4vZlZXwJ1UFRrZKVSm+g6F1IBOCBdlfXgSbU=;
 b=fvEE7jJR64HIZxOCSL4BA8yoytnZVTlNDMsZRzYP520mdLVQbhhg8PetJVKJkOBrNjW2GfqdR5iN16uELeZsAXhzxzR4cNNen8nRW2HGiR863Lc4BDth/1lxfY4WnYnFPSvoutz8gkO6/Tqa+YXljp0TJsufK2tta1Ojrmsu+ebd9rEhsb8oK9OTwjzdnxPTdcuhZlyKrAyyx6y6Auxf/KTUm93L4ITXZkse3W3ua6dVxR7O6/+JG+UwC2PttTMuZWVP9h+hn40ae/vzFtOeWb1CX5DXooByfqKsVSHybW7k7AtUdocV46YC832e0xF9jZxlY4e/IPGWbXJ04Kzhew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wZqrt/n4vZlZXwJ1UFRrZKVSm+g6F1IBOCBdlfXgSbU=;
 b=Qnomwop3/4q6YtXuL3qsj8aIrgRusd/wLqy+fcKIQhioTt/RR0eEs3IH+tnMJLpvNzpsQIK5zIILjqLWER68acWj6V3uXPmOi5GHAYPHk4R8Kl2sEdtZeb0gkjM67yMnuFPiHOY048rxR6lBcp9GpSRl3eKgQKw4CpVM3CEaOM8=
Received: from CH2PR10CA0030.namprd10.prod.outlook.com (2603:10b6:610:4c::40)
 by LV0PR12MB549960.namprd12.prod.outlook.com (2603:10b6:408:3b6::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 19:53:03 +0000
Received: from DS4PEPF000001C3.namprd21.prod.outlook.com
 (2603:10b6:610:4c:cafe::6e) by CH2PR10CA0030.outlook.office365.com
 (2603:10b6:610:4c::40) with Microsoft SMTP Server (version=TLS1_3,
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
 15.21.662.0 via Frontend Transport; Mon, 7 Dec 2026 19:53:02 +0000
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
Subject: [PATCH 0/3] Fix SNP shutdown failure in amd_iommu_snp_disable()
Date: Mon, 7 Dec 2026 19:52:45 +0000
Message-ID: <cover.1796672218.git.ashish.kalra@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C3:EE_|LV0PR12MB549960:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d033e73-d7a2-40a0-7c97-08df549bb435
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261021135927099003|261022075727099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	lY2se3rVHaxyuSjxpL9J79tp04qvalSXJy5suXCalJRcm+jZSkqzffMqW0c8TVMKbdLttCezn4oEnz7njlB4SKnBwjc6xf6KkwsRFTMS7wmIrJrbqUvEAp2Xrr5wOsVdN7Wf7Op9L/WohGL6UJbzYFaYBCT9dLZ9h+hkpiteFS7fv+DekHCt751Q8+6HkYHIoMr3Oeo92Hg21lmnSBlOHinvXipBi+vmi570WfqPx8xwHZutZYr9srj6EpZECvBUS/7vRPdCawxv/hIVzyWXZl9HrGXvdWT2Vk5TxvdiBpIq0Ah5Xc7IpTMe08yIcaNCotPq2lMaLJ1n86rSBUB3ny7m1xDp5XVhGuwjGgnLrwziKZnqiNCOFtDd/6OQssc7pWGskWPu19xkEqrJxaJjsDc4lDPpQNtw+aKigWk9ZnEVKSp4QEPkV3914Rqxlkqja5vItkM6Ck55Oldn+GIOGOKAvFM+rT4G/qEmBxCKI+FDr8DqyxmjaMNC0Cos3LuHk5ENXGt3cAzeHa+v47evzHF88Ei4oKmdbPI1hayvXae7QqGQdJtpo82z/S96sqon1Wjs7GBGCcZCidKqJR4OUKOFjj6YYw34jduDqRDj476raE3QTiomNW6gtzS81pg9r/0m6Y+YNRYRsgFXKDtChyNtPRkJcqujStdoWxfbnwmvCLco4dIVEkgqvsIdDuIeaFRDwAOrtzXQYlXNhw1Xow==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	u+sHHaK357uMljEUzg50v5YwSpNmCvobAaenrw1jvykwpuzznXfIsJRBIKyKwZhZmEQOWcxuhmHr+MivzA0NtaJB2hroYA9Ikb58DKqYXKOJhBNKKQDwngtQTuYqYhLVN8UVpiUWn9MJh+BwbOfym3hRWr05Gu1XM2jQ2aEzGsvPYg2PvjgoRbZGLM3uSl1U3UK5rqiAo2FLoOcpoB61EWlTf+AKAgJcQ05H8Pcs5KputARjKoWxstCqKEIeoh952ItCcZYfCGFjNcoHvQyBiL97ph8UTlCIjhm340XiKT3fxmVGHNpqESv64k/hkZPRpr7abGOnUKaFfXe/FaSbQyi7cvgE+KMrCwylR+LQxaeS78QdFa5FdB1OCCPz8rBvlxCH60wwYTC/NR3uR12HN93E9h4RHf+0dD0Hmrvr6fq7Kk4ut89w+JW5pvLAltCp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:53:02.9390
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d033e73-d7a2-40a0-7c97-08df549bb435
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C3.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB549960

From: Ashish Kalra <ashish.kalra@amd.com>

On systems whose IOMMUs support PPR but not guest translation, SNP
shutdown (e.g. on ccp module unload) intermittently fails in the IOMMU
step:

  AMD-Vi: IOMMU PFN 11b800 not assigned in RMP table
  ccp 0000:01:00.5: SNP IOMMU shutdown failed

The PPR log is allocated on these systems but never programmed into the
IOMMU, so the SNP firmware never takes ownership of it, and reclaiming it
fails whenever it happens to start on a 2MB boundary. The failure also
leaves the ccp driver with SNP marked as initialized and the SNP panic
notifier still registered.

Patch 1 only reclaims the IOMMU logs the firmware owns. Patch 2 removes
the RMP lookup and PSMASH, which are not needed. Patch 3 completes the
SNP shutdown cleanup in ccp even if the IOMMU step fails.

Tested on Bergamo with repeated ccp/kvm_amd unload/reload cycles across
multiple boots, where the unpatched kernel failed intermittently.

Ashish Kalra (3):
  iommu/amd: Reclaim only the IOMMU logs owned by the SNP firmware
  iommu/amd: Remove the RMP lookup and PSMASH from IOMMU page reclaim
  crypto/ccp: Complete SNP shutdown cleanup if IOMMU reclaim fails

 drivers/crypto/ccp/sev-dev.c |  7 ++--
 drivers/iommu/amd/init.c     | 64 +++++++++++++++++-------------------
 2 files changed, 35 insertions(+), 36 deletions(-)


base-commit: d40169131a939bd22f44888ff15c5ba96d59cdd6
-- 
2.43.0

