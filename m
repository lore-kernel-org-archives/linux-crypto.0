Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798594455;
	b=xl/w50yln90+cvReysCGh3MnLRmk0K24wbSU1CuND1BeDdbogEHWQgLecIHLfGZn76lI
	 eKxVw06MibON0KaINfnycBYXT8RjEJox7Ti/QSUQA4K5THXgtbOi9M1CHV8Xjd/9E01kY
	 VIkbNoJJ1mTEgk36Oozn1+gWx86aW9UCrF0gl9SzZmBcMLYD6VQWuVO6+SDY23gr/3AUK
	 a0sre/HAMwFSZvqztldENINsXfnYZMKN0yAkHOIku78y4F5W6JLFll3RBBW+3ja0uA/1p
	 Z5OveE7O0BWQ8cPBmVJK9xtWWSZ76EzNeVSJCqEu1khAoM5jY4kBmc58ocF6uwtO/OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594455;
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
	bh=bD3KG+t00bW9XocU6NxLr/8qe2rIVI2HeWnsimXPUBo=;
	b=1YyoRlIDDR84f9BFypMrWHfq3eVTuk0thqGNIlm4JEJXLf1XtfRLC785wGGQNfMfNYTE
	 KoNA8ArZv5Q7vJqAEflP62kC9bG8vkVVxgwFb1NlPqwQ4TL0TbCCpww1yOPeaRGLSBDxk
	 v6Hzfd4iSzaLNWVV0yvShhXfEDuKcoFTuHhtVebgjgHBCMiwtt52l3CeZCmNk+eLQQ8j9
	 gucWTBUuTJwz9iBR9UnpFXRFUNVtqhrUfP+Fektd8op7UziQU+MGkxzUG1tWBjaxUBSHA
	 s0wihgpwiyL3BmUgNtSxK6laU5cKt+Zzapc5exBA6ColE8IyqIke2WRX8mNtkfPxi+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z6vp2J6c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.32
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010032.outbound.protection.outlook.com [52.101.61.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B52606A31F;
	Wed, 30 Dec 2026 01:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z6vp2J6c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vPdUNdXK4M4kSQ3pAx7WlUhN6gjfC+UQvO3MWAg43pIg+xq3MSADqIblOXGowrpNtccijt/bcNQjHhrgomAjZ9BGf7auWUFuJwckOZdQKxVG+p1Y/vqan5/nl3tt7AySSYIWiQUfuKnOJwHZrxdOBAQUxpdeacpHUDILnLgtaXsq4sWfB3c9UAhJQ3pHJWj06ChgFPAWelO3UOowjWDBpaxzibf37Hg++izXM4oYPpVnIYRvMNBSXXMtT+miMLqxxF/koyqSYPlXSHBvqGGNBzq0xLdbK2UPWB9Vj4iBW2OBp+ZMt9LlFHoQUikTEubvXH6aV+nA7jXhD+YQ9g6iXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bD3KG+t00bW9XocU6NxLr/8qe2rIVI2HeWnsimXPUBo=;
 b=gyiak6Iji+gEhyWrtxG3rfQCiVg0qPePgDoY4XesIHtGfWUANxBE5Gm9ecQyIkw4Avhf04af8aJREMkqnushT9HqIkP8QPE5z9D1ApOGabqDTxkx92co2Th8f8nPf/+4+/yK6WGt9756W0gKLbLbjtHzxcSMKGWyI4UqID7/l3C+QYzrV6VCGzzL7j128VEKWSreBH7NUlEUllGMCRuthgYBt2h4NbGkZy1JVqYo2q5/Oqw/WdfSap/bScP5q7cydTAu4aftmq7AxCFXt9aSJk46/+LZCM9uV3elw599FtTUKBc8XfYvBR8q3xfjv1sTZbYrGzdrLHn0WK1h53AdLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bD3KG+t00bW9XocU6NxLr/8qe2rIVI2HeWnsimXPUBo=;
 b=Z6vp2J6ca0/anSAp7ibo7e1x9dx9uLwpmoENXMz1VI2ISNeiUV3awxGxJysnYe4GN5HLY8f0L3h1NO8pF42b96+GYRTlK5dfZDP5M7z5ll5Tv1Mosy8cyWtzUPNA6GNUxhulXqf0r7J6ftrkc66tyOX9QOTb9gID3LL8HtR5USI=
Received: from CH0PR03CA0314.namprd03.prod.outlook.com (2603:10b6:610:118::29)
 by FT1PR12MB628874.namprd12.prod.outlook.com (2603:10b6:170:a::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 01:34:08 +0000
Received: from DSM2EPF0000000F.namprd02.prod.outlook.com
 (2603:10b6:610:118:cafe::a9) by CH0PR03CA0314.outlook.office365.com
 (2603:10b6:610:118::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 01:34:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DSM2EPF0000000F.mail.protection.outlook.com (10.167.23.9) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 01:34:08 +0000
Received: from aiemdee (10.180.168.240) by satlexmb10.amd.com (10.181.42.219)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 19:33:50 -0600
From: Alexey Kardashevskiy <aik@amd.com>
To: <x86@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
	<linux-crypto@vger.kernel.org>, Thomas Gleixner <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, "Sean
 Christopherson" <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
	"Tom Lendacky" <thomas.lendacky@amd.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>, Aneesh Kumar K.V
	<aneesh.kumar@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner
	<lukas@wunner.de>, Jonathan Cameron <jic23@kernel.org>, Kuppuswamy
 Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, "Tycho Andersen
 (AMD)" <tycho@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, Eric Biggers
	<ebiggers@kernel.org>, Michael Roth <michael.roth@amd.com>, "Luiz Augusto von
 Dentz" <luiz.von.dentz@intel.com>, Simon Horman <horms@kernel.org>, Stephen
 Hemminger <stephen@networkplumber.org>, "Jakub Kicinski" <kuba@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, Randy Dunlap <rdunlap@infradead.org>, Alex
 Williamson <alex@shazbot.org>, Vinod Koul <vkoul@kernel.org>, "Christophe
 Leroy (CS GROUP)" <chleroy@kernel.org>, Vladimir Oltean
	<vladimir.oltean@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Takashi Iwai <tiwai@suse.de>, Sanyog Kale <sanyog.r.kale@intel.com>, Timur
 Tabi <timur@freescale.com>, Rijo Thomas <Rijo-john.Thomas@amd.com>, Alistair
 Francis <alistair.francis@wdc.com>, Stepan Ionichev <sozdayvek@gmail.com>,
	Alper Ak <alperyasinak1@gmail.com>, "Pratik R. Sampat" <prsampat@amd.com>,
	<linux-coco@lists.linux.dev>, "Santosh Shukla" <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>, Ackerley Tng
	<ackerleytng@google.com>, Fuad Tabba <tabba@google.com>, "Xu Yilun"
	<yilun.xu@linux.intel.com>, Alexey Kardashevskiy <aik@amd.com>,
	<aik@ozlabs.ru>
Subject: [PATCH kernel v2 4/5] crypto/ccp/tio: Let KVM create and destroy the SEV-TIO host TSM
Date: Wed, 30 Dec 2026 12:30:36 +1100
Message-ID: <20261230013037.2314048-5-aik@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261230013037.2314048-1-aik@amd.com>
References: <20261230013037.2314048-1-aik@amd.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000F:EE_|FT1PR12MB628874:EE_
X-MS-Office365-Filtering-Correlation-Id: c1ebf311-6fa3-44c2-af38-08df6614ffb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|7416014|82310400026|261223233116899003|18002099003|22082099003|261026135527099003|10067099003|261021130227099003|261021133027099003|261021135927099003|261021121427099003|261021123027099003|261009223027099003|261022113327099003|261022115727099003|261022075727099003|261026130827099003|261026121527099003|261102130727099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|6133799003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	ojSkyXWPdc4zwW+/wVRgUKCIyolWg6YPkz19Wh3BV5ibIMyf+vN8j5vX0sn864sfpMDEvqKqdGsD1zRV/xzY0FDF1ByjDD/tP0befH8P6U7ZXdU0YylW9b1n2qMCVOPM+dtZXpoIJfR+hZADgFshx+mpN3r+N7sYEr7AdY/gH9rgEj+UyymdK7GzoBzySOaxzdvYdDvDb2/dohYuSTAExVN3XDeRFL6DAlBhv4th5xOTETTxDKChf2NEp2DLPHbnw2WL14ksh0wjR0m4QtuxEoj1anDQFa5BBSTq37WF1s6j1+EjH6ADNQqxcXvOQT3acZ/SqyAXkFvpf73jwETKq0OqGSZOU91W5IzhNxoMnyqM5X3v5Q5KLB2QuH86Y12JO0dppf3L6UtrYXeKsTD5mNlMxT7AV/ToyWfY5cIKABqayYNXYPzDcpDk1ir8hAV/2qaPTmX6382YQNhyH3ZyCL0vBdjJIxnahlmrdLEBkRCnBgSg6T/AwsvMY1bsvxdB585NNTl1mJx8j22yazQbxwuLl4DMIWxzpNZqqZEjKo9a1KJscz6tDLjZJEwiHCJ/bLWYoG8uCDTtp5y6Yu/vbUZi7ow9OH6ViyjAUPXrfUXTifJnluuS5JbDpcLARA3vDsUsE2JiAvWvyBtPXUaz3PZ5GzP+KGljxk8jE+5+KCheN8qUVSm7wI2WYpgIVSCP+AUPtTF+Hwoqqz11fxgPGA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(7416014)(82310400026)(261223233116899003)(18002099003)(22082099003)(261026135527099003)(10067099003)(261021130227099003)(261021133027099003)(261021135927099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022113327099003)(261022115727099003)(261022075727099003)(261026130827099003)(261026121527099003)(261102130727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(6133799003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	on4ALLMUzA6V4OeLNcRo6PUjmXO3tWALH7rm6Z8n0iAO+xMD2USA3Aj55EHY2rV1EnA4AZ4xpd3H8edz8++/0oj7Ip3XP4ZNmlBW6Q/Xd5A+Y87OEXB0+ru2vc8jNTB08Ek9blLdu5CL6m8FhAk1x1GWJIysA8Z2Dp7w6g/fMKEEbpvh+PmmoXHyK7K/rq/25XPJouKQ3D4xDQlMjragb4FxRXxCWXQQ3513qqmrxLO4m7+0keQRWmDpbD8uO5ziBRJ9Tz2+5Hdox/T1keQfypgmoNn2BIbBIaiPdgflm7Pmy/eFXr1jKG2w14x9m1lTUUsu+DLzj+toNZENL3/dMSMHM1/GgORYsj9kmuyru1bwK5Ylgk01cJ4AtWPSgjoxJtdPmxIOEpO5fqNFCUqa8ttSKODkmqj1dH+glPEnuSMxK5aJ0Ixbd5tIJHG4T76g
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 01:34:08.4897
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c1ebf311-6fa3-44c2-af38-08df6614ffb9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF0000000F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB628874

At the moment the TIO feature is enabled when SNP is enabled. Which
works fine as long as it is the same module but these are quite
distinct, require separation with bits moving the new attestation
subsystem.

Separate the TIO code from the rest of the CCP driver.

Replace locked helpers (where lock is sev_cmd_mutex) with unlocked
helpers. Make __snp_alloc_firmware_pages, __snp_free_firmware_pages
and __sev_do_cmd_locked static again as they are not needed now.

Add sev_tio_host_mutex to serialize the TSM setup.

Instead of carrying sev_device around (which KVM cannot do), add
sev_get_device() to allow the TIO setup code find the CCP device.

For the time being let KVM trigger the TIO setup, just like it does
so for SNP.

Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
---
 arch/x86/include/asm/sev.h       |  9 +++++
 drivers/crypto/ccp/sev-dev-tio.h |  2 +-
 drivers/crypto/ccp/sev-dev.h     |  8 +---
 arch/x86/kvm/svm/sev.c           |  4 ++
 drivers/crypto/ccp/sev-dev-tio.c | 14 +++----
 drivers/crypto/ccp/sev-dev-tsm.c | 39 ++++++++++++++++----
 drivers/crypto/ccp/sev-dev.c     | 32 ++++++++++------
 7 files changed, 73 insertions(+), 35 deletions(-)

diff --git a/arch/x86/include/asm/sev.h b/arch/x86/include/asm/sev.h
index c7ea9845351e3..e86a4fba7cff1 100644
--- a/arch/x86/include/asm/sev.h
+++ b/arch/x86/include/asm/sev.h
@@ -687,4 +687,13 @@ static inline void snp_enable_rmpopt(void) {}
 static inline void snp_shutdown(void) {}
 #endif
 
+#if IS_ENABLED(CONFIG_PCI_TSM) && IS_ENABLED(CONFIG_CRYPTO_DEV_SP_PSP)
+/* Exported by ccp, called by KVM when SEV-SNP is initialized and before the PSP is shut down */
+void sev_tio_host_init(void);
+void sev_tio_host_uninit(void);
+#else
+static inline void sev_tio_host_init(void) { }
+static inline void sev_tio_host_uninit(void) { }
+#endif
+
 #endif
diff --git a/drivers/crypto/ccp/sev-dev-tio.h b/drivers/crypto/ccp/sev-dev-tio.h
index ac10835612aaa..5105dee02390e 100644
--- a/drivers/crypto/ccp/sev-dev-tio.h
+++ b/drivers/crypto/ccp/sev-dev-tio.h
@@ -117,7 +117,7 @@ struct tio_host {
 
 #define tsm_dev_to_tio_host(tsmdev)	((struct tio_host *)dev_get_drvdata(&(tsmdev)->dev))
 
-int sev_tio_init_locked(struct sev_tio_status *t);
+int sev_tio_init(struct sev_tio_status *t);
 int sev_tio_continue(struct tio_dsm_data *dev_data);
 
 int sev_tio_dev_create(struct tio_dsm_data *dev_data, u16 device_id, u16 root_port_id,
diff --git a/drivers/crypto/ccp/sev-dev.h b/drivers/crypto/ccp/sev-dev.h
index 137424f3c5cac..affb7a7419156 100644
--- a/drivers/crypto/ccp/sev-dev.h
+++ b/drivers/crypto/ccp/sev-dev.h
@@ -69,18 +69,12 @@ struct sev_device {
 int sev_dev_init(struct psp_device *psp);
 void sev_dev_destroy(struct psp_device *psp);
 
-int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret);
-
 void sev_pci_init(void);
 void sev_pci_exit(void);
 
 struct page *snp_alloc_hv_fixed_pages(unsigned int num_2mb_pages);
 void snp_free_hv_fixed_pages(struct page *page);
 
-void sev_tsm_init_locked(struct sev_device *sev);
-void sev_tsm_uninit(struct sev_device *sev);
-
-struct page *__snp_alloc_firmware_pages(gfp_t gfp_mask, int order, bool locked);
-void __snp_free_firmware_pages(struct page *page, int order, bool locked);
+struct device *sev_get_device(void);
 
 #endif /* __SEV_DEV_H */
diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index b90c5f14c1ac9..ae246914c9734 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -3231,6 +3231,9 @@ void __init sev_hardware_setup(void)
 			snp_supported_policy_bits = sev_get_snp_policy_bits() &
 						    KVM_SNP_POLICY_MASK_VALID;
 			nr_ciphertext_hiding_asids = init_args.max_snp_asid;
+
+			/* SEV-TIO is optional, ignore the result */
+			sev_tio_host_init();
 		}
 
 		/*
@@ -3299,6 +3302,7 @@ void sev_hardware_unsetup(void)
 	misc_cg_set_capacity(MISC_CG_RES_SEV, 0);
 	misc_cg_set_capacity(MISC_CG_RES_SEV_ES, 0);
 
+	sev_tio_host_uninit();
 	sev_platform_shutdown();
 }
 
diff --git a/drivers/crypto/ccp/sev-dev-tio.c b/drivers/crypto/ccp/sev-dev-tio.c
index 63acddc02be70..2bd90a2e7d3bc 100644
--- a/drivers/crypto/ccp/sev-dev-tio.c
+++ b/drivers/crypto/ccp/sev-dev-tio.c
@@ -701,7 +701,7 @@ static int spdm_ctrl_alloc(struct tio_dsm_data *dev_data)
 	return ret;
 }
 
-int sev_tio_init_locked(struct sev_tio_status *t)
+int sev_tio_init(struct sev_tio_status *t)
 {
 	struct sev_tio_status *tio_status;
 	struct sev_data_tio_status data_status = {
@@ -709,14 +709,12 @@ int sev_tio_init_locked(struct sev_tio_status *t)
 	};
 	int ret, psp_ret;
 
-	struct page *page = __snp_alloc_firmware_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
-						       0, true);
-	tio_status = page ? page_address(page) : NULL;
+	tio_status = snp_alloc_firmware_page(GFP_KERNEL_ACCOUNT | __GFP_ZERO);
 	if (!tio_status)
 		return -ENOMEM;
 
 	data_status.status_paddr = __psp_pa(tio_status);
-	ret = __sev_do_cmd_locked(SEV_CMD_TIO_STATUS, &data_status, &psp_ret);
+	ret = sev_do_cmd(SEV_CMD_TIO_STATUS, &data_status, &psp_ret);
 	if (ret)
 		goto free_exit;
 
@@ -738,18 +736,18 @@ int sev_tio_init_locked(struct sev_tio_status *t)
 
 	struct sev_data_tio_init ti = { .length = sizeof(ti) };
 
-	ret = __sev_do_cmd_locked(SEV_CMD_TIO_INIT, &ti, &psp_ret);
+	ret = sev_do_cmd(SEV_CMD_TIO_INIT, &ti, &psp_ret);
 	if (ret)
 		goto free_exit;
 
-	ret = __sev_do_cmd_locked(SEV_CMD_TIO_STATUS, &data_status, &psp_ret);
+	ret = sev_do_cmd(SEV_CMD_TIO_STATUS, &data_status, &psp_ret);
 	if (ret)
 		goto free_exit;
 
 	memcpy(t, tio_status, sizeof(*t));
 
 free_exit:
-	__snp_free_firmware_pages(page, 0, true);
+	snp_free_firmware_page(tio_status);
 	return ret;
 }
 
diff --git a/drivers/crypto/ccp/sev-dev-tsm.c b/drivers/crypto/ccp/sev-dev-tsm.c
index a178d86a4daca..263682e3ee8a5 100644
--- a/drivers/crypto/ccp/sev-dev-tsm.c
+++ b/drivers/crypto/ccp/sev-dev-tsm.c
@@ -341,6 +341,9 @@ static const struct pci_tsm_ops sev_tsm_ops = {
 	.disconnect = dsm_disconnect,
 };
 
+/* Serializes sev_tio_host_init() and sev_tio_host_uninit() */
+static DEFINE_MUTEX(sev_tio_host_mutex);
+
 static int match_sev_tio_tsm(struct device *dev, const void *data)
 {
 	struct tsm_dev *tsmdev = container_of(dev, struct tsm_dev, dev);
@@ -356,33 +359,46 @@ static struct tsm_dev *sev_tio_find_tsm(struct device *psp)
 	return dev ? container_of(dev, struct tsm_dev, dev) : NULL;
 }
 
-void sev_tsm_init_locked(struct sev_device *sev)
+/*
+ * Called by KVM after SEV-SNP is initialized. Creates the TSM device, does nothing
+ * if it exists already. Returns -ENODEV if there is no SEV-TIO.
+ */
+void sev_tio_host_init(void)
 {
 	struct tio_host *host __free(kfree) = kzalloc_obj(*host);
 	struct sev_tio_status *t;
 	struct tsm_dev *tsmdev;
+	struct device *dev;
 	int ret;
 
 	if (!host)
 		return;
 
 	t = &host->status;
-	tsmdev = sev_tio_find_tsm(sev->dev);
+	guard(mutex)(&sev_tio_host_mutex);
+
+	dev = sev_get_device();
+	if (!dev)
+		return;
+
+	tsmdev = sev_tio_find_tsm(dev);
 	if (WARN_ON(tsmdev)) {
 		put_device(&tsmdev->dev);
 		return;
 	}
 
 	t = &host->status;
-	ret = sev_tio_init_locked(t);
+	ret = sev_tio_init(t);
 	if (ret) {
 		pr_warn("SEV-TIO STATUS failed with %d\n", ret);
 		goto error_exit;
 	}
 
-	tsmdev = tsm_register(sev->dev, &sev_tsm_ops);
-	if (IS_ERR(tsmdev))
+	tsmdev = tsm_register(dev, &sev_tsm_ops);
+	if (IS_ERR(tsmdev)) {
+		ret = PTR_ERR(tsmdev);
 		goto error_exit;
+	}
 
 	dev_set_drvdata(&tsmdev->dev, no_free_ptr(host));
 
@@ -402,13 +418,21 @@ void sev_tsm_init_locked(struct sev_device *sev)
 	pr_err("Failed to enable SEV-TIO: ret=%d en=%d initdone=%d SEV=%d\n",
 	       ret, t->tio_en, t->tio_init_done, boot_cpu_has(X86_FEATURE_SEV));
 }
+EXPORT_SYMBOL_GPL(sev_tio_host_init);
 
-void sev_tsm_uninit(struct sev_device *sev)
+/* Called by KVM before the PSP is shut down */
+void sev_tio_host_uninit(void)
 {
+	struct device *dev = sev_get_device();
 	struct tsm_dev *tsmdev;
 	struct tio_host *host;
 
-	tsmdev = sev_tio_find_tsm(sev->dev);
+	guard(mutex)(&sev_tio_host_mutex);
+
+	if (!dev)
+		return;
+
+	tsmdev = sev_tio_find_tsm(dev);
 	if (!tsmdev)
 		return;
 
@@ -418,3 +442,4 @@ void sev_tsm_uninit(struct sev_device *sev)
 	put_device(&tsmdev->dev);
 	kfree(host);
 }
+EXPORT_SYMBOL_GPL(sev_tio_host_uninit);
diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index 2916d6ce78605..327d312a8017b 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -390,6 +390,12 @@ static int sev_write_init_ex_file_if_required(int cmd_id)
 	return sev_write_init_ex_file();
 }
 
+/*
+ * snp_reclaim_pages() needs __sev_do_cmd_locked(), and __sev_do_cmd_locked()
+ * needs snp_reclaim_pages(), so a forward declaration is needed.
+ */
+static int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret);
+
 int snp_reclaim_pages(unsigned long paddr, unsigned int npages, bool locked)
 {
 	int ret, err, i;
@@ -450,7 +456,7 @@ static int rmp_mark_pages_firmware(unsigned long paddr, unsigned int npages, boo
 	return rc;
 }
 
-struct page *__snp_alloc_firmware_pages(gfp_t gfp_mask, int order, bool locked)
+static struct page *__snp_alloc_firmware_pages(gfp_t gfp_mask, int order, bool locked)
 {
 	unsigned long npages = 1ul << order, paddr;
 	struct sev_device *sev;
@@ -485,7 +491,7 @@ void *snp_alloc_firmware_page(gfp_t gfp_mask)
 }
 EXPORT_SYMBOL_GPL(snp_alloc_firmware_page);
 
-void __snp_free_firmware_pages(struct page *page, int order, bool locked)
+static void __snp_free_firmware_pages(struct page *page, int order, bool locked)
 {
 	struct sev_device *sev = psp_master->sev_data;
 	unsigned long paddr, npages = 1ul << order;
@@ -855,7 +861,7 @@ static int snp_reclaim_cmd_buf(int cmd, void *cmd_buf)
 	return 0;
 }
 
-int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret)
+static int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret)
 {
 	struct cmd_buf_desc desc_list[CMD_BUF_DESC_MAX] = {0};
 	struct psp_device *psp = psp_master;
@@ -1035,6 +1041,17 @@ int sev_do_cmd(int cmd, void *data, int *psp_ret)
 }
 EXPORT_SYMBOL_GPL(sev_do_cmd);
 
+/* Returns the PSP device, to be the parent of the SEV-TIO host TSM device */
+struct device *sev_get_device(void)
+{
+	struct psp_device *psp = psp_master;
+
+	if (!psp || !psp->sev_data)
+		return NULL;
+
+	return ((struct sev_device *)psp->sev_data)->dev;
+}
+
 static int __sev_init_locked(int *error)
 {
 	struct sev_data_init data;
@@ -1652,9 +1669,6 @@ static int __sev_snp_init_locked(int *error, unsigned int max_snp_asid)
 	atomic_notifier_chain_register(&panic_notifier_list,
 				       &snp_panic_notifier);
 
-	if (data.tio_en)
-		sev_tsm_init_locked(sev);
-
 	sev_es_tmr_size = SNP_TMR_SIZE;
 
 	snp_enable_rmpopt();
@@ -2933,12 +2947,6 @@ static void __sev_firmware_shutdown(struct sev_device *sev, bool panic)
 
 static void sev_firmware_shutdown(struct sev_device *sev)
 {
-	/*
-	 * Calling without sev_cmd_mutex held as TSM will likely try disconnecting
-	 * IDE and this ends up calling sev_do_cmd() which locks sev_cmd_mutex.
-	 */
-	sev_tsm_uninit(sev);
-
 	/*
 	 * Remove the sysfs interface before taking the sev_cmd_mutex.
 	 * sysfs_remove_group() waits for in-flight _show()/_store() handlers
-- 
2.55.0

