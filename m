Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985626;
	b=ciSE7EPToPaWPTrcqGO0+XMwApFlc7eUPaWAIxlbovIDES0svLQnlJW4Z1iooNmgzKFF
	 AS5SUXdgm3RLSxzyVrBkHpQ8grGZDmLPrUVGFViv0bZ0GEmD1tSKWzHVXcCK5+dg2Ncyy
	 o0C5dn4c6YRPfBavYO6MH6MTdXOke4mh1QBtfzt0e6X9MWphutHsgumi57Mjv/BlfVp1O
	 M03E8wnpq5memclz4nHfPn8H8RIdG7uX7EO26YNeR63xrS6RaCElsKqo9ugTKQS/8uI/k
	 Q/xXw55HhY4kUFCURXuQQKYw5xZibcK4qmoj+zDtEC9QPgDqzSlp24ImV2gVgDVndZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985626;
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
	bh=eadCE7pxp+il5fD9uNPk1FbMYF2/84W9uWkLokXbdM4=;
	b=QEUPI3x0M5EdZUfX/ifRV7c6VKvquB7lHSKSv/FHmhUWV/1Z8Bs/3ggWuDIinsjCksvN
	 xYLvXi1fe2wyQO/oO21MVYreZksVM3fDLPrEWbGqoHxlVf4YLo90rExNlBXsXH3Xatbfo
	 Fpl8hH96VlADAlucQsXcaLSG7DyhA/1dXBvLS0owXJD+jizt6r3FEYyLFMNmomxkjDtmc
	 c3WdGT4cqHc/aaJNhJ0nzuQRltdMlXVzLpypXawp3PnVrPWKzEoKoMt5P6tovB6Q+KTG5
	 ccF7SNLJS7Fsj1V98dv5hpCVyUgVvWD2r7O5RUVOyPUf4gSPFR78D/a7J4rTmFrd4WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p5JPopMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.30
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012030.outbound.protection.outlook.com [40.107.209.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DE4606A31A;
	Fri, 11 Dec 2026 10:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p5JPopMs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FDAif1bJeQ9VmR1qN6X2s1pd5X1A288g2GzbdvKseD347PWVRy/WnvMmC6vNeb8gmSIUOstx2Ad46khzidRkhKMDTNvuMuCJQ1wO/Pk5dxJiBXHdnGFEkYvRtN+Y2fRs+/YFtvIrVHt2sslBYbx5649tI7+Ag36aaNQ9NWvELQP3Zq3s1YZNErubVdv0EX4zdmHOR29Anj2vdleXLdcgLaEw17MFTyc4kZaC3L+4aUoCTglPPujh80+7vdg4HSt5gZZao8MwxpexR9mhKnjUGGrYCo8Uaw/Pu8k0WhPRTsJjhQh6yedNX/EukSlDDLvcdkLE5sRG7B02cS3uH4f7fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eadCE7pxp+il5fD9uNPk1FbMYF2/84W9uWkLokXbdM4=;
 b=OKzGxTaycJpGx0w4j4mWaguBJoTpBrfbQPEbdc3kChu4j/EiaftGyTKfjEbT6RKP7ye1ddxnni5azwc2mGDr5c7231XVH+7mlcc9sVNnPKeqbfH1pzBfdCwhTPpl3hNDv+v2ubJkYHFCpNAo1sv4svUs3Fq5SPU/4QMEl8PFXztZhM5eWidI6ROlbKLo7QJ7Y04p75kvf0z229QMkBeWKYkE4eECNUdpQJAy1J8ImCNNIQMwFzCWQCuQq1iNmEe3pJZ4YqctXjeB1NhBCVaH6wPyfOxsbM2smJ9ycswaX9Xzg1D86QIu6xNqHIvpRYduV8e+r3/Vq+lYJ7k5PiKEkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eadCE7pxp+il5fD9uNPk1FbMYF2/84W9uWkLokXbdM4=;
 b=p5JPopMss1RXrvI7oiqFn6QRXKFT1tjmA5iHS0wYm/JioYb6sMb/NHKtwVn6VHIhF0zI0jZ8OvRiVD/H/aquH630N4uHj4CIPojDU+A0nMf/CVPyIsNnwKasZssFyCWcOEMg1gDISEJHpK56VErS91enlyiMsVOQOqbxXPsngLk=
Received: from CY5PR13CA0028.namprd13.prod.outlook.com (2603:10b6:930::25) by
 LV8PR12MB9449.namprd12.prod.outlook.com (2603:10b6:408:204::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Fri, 11 Dec 2026 10:40:20 +0000
Received: from EA8PEPF00000008.namprd05.prod.outlook.com
 (2603:10b6:930:0:cafe::76) by CY5PR13CA0028.outlook.office365.com
 (2603:10b6:930::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Fri, 11
 Dec 2026 10:40:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 EA8PEPF00000008.mail.protection.outlook.com (10.167.249.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 10:40:19 +0000
Received: from aiemdee.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 04:40:05 -0600
From: Alexey Kardashevskiy <aik@amd.com>
To: <x86@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
	<linux-security-module@vger.kernel.org>, <linux-crypto@vger.kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, Sean Christopherson <seanjc@google.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, Aneesh Kumar K.V <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>, Jiri Pirko
	<jiri@resnulli.us>, Tom Lendacky <thomas.lendacky@amd.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>, "Steven Rostedt (VMware)"
	<rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski
	<kuba@kernel.org>, Vincent Donnefort <vdonnefort@google.com>, Randy Dunlap
	<rdunlap@infradead.org>, "Tycho Andersen (AMD)" <tycho@kernel.org>, "Ard
 Biesheuvel" <ardb@kernel.org>, Eric Biggers <ebiggers@kernel.org>, "Michael
 Roth" <michael.roth@amd.com>, Liam Merwick <liam.merwick@oracle.com>, "Pavan
 Kumar Paluri" <papaluri@amd.com>, Joerg Roedel <jroedel@suse.de>, "Pratik R.
 Sampat" <prsampat@amd.com>, <linux-coco@lists.linux.dev>, Santosh Shukla
	<santosh.shukla@amd.com>, Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>, Fuad Tabba <tabba@google.com>, "Xu
 Yilun" <yilun.xu@linux.intel.com>, Alexey Kardashevskiy <aik@amd.com>,
	<aik@ozlabs.ru>
Subject: [PATCH kernel 3/4] crypto/ccp/tio: Let KVM create and destroy the SEV-TIO host TSM
Date: Fri, 11 Dec 2026 21:38:12 +1100
Message-ID: <20261211103813.3880585-4-aik@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211103813.3880585-1-aik@amd.com>
References: <20261211103813.3880585-1-aik@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb08.amd.com
 (10.181.42.217)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000008:EE_|LV8PR12MB9449:EE_
X-MS-Office365-Filtering-Correlation-Id: f2eb73c7-82cb-4784-8cbe-08df57732726
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|5023799004|6133799003|11063799006|3023799007|261009223027099003|18002099003|22082099003|261021133027099003|261021121427099003|56012099006|261102123227099003|261021135927099003|261022113327099003|261028144727099003|261026121527099003|261021130227099003|261026130827099003|261022105027099003|261022075727099003|261022115727099003|261102130727099003|261021123027099003|261026135527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gf14wTCAcnJtYcQkSeUvdJ9JSu9w8t9kBVkJRDQV48lshYrU+lSfd8CSLhtbvrj0ZHTNnj61+xmP5nsch8I0vEGx85oLHWswdXHfoUvhLKcrBeN7/Z505atK91pCo7ydJ+zxzRZWkROkb5AGCI8VSw/fnMpAI0PuY659TF8UHM3iy0P8uAMjbQ65jiRWSUoGAOIt7+RGN2EzSxaCuugDDqrkjtxyqvn54WvzCBLYV8zl0m51Y5y8+oB8VaXKGrXWRNUlux087dNGthcnCbwYn8l/ZaGgmGp16B2wC4QZdywoD5ptq+Q4JHAOzBhRrLfHyBseFn1APk+VuVFus/f0EfazKa0uCk1fWZpJ7fLxjwuOFpg6KAdyZl6H84qDZfONcWahRKzuzb9lvGGQj+fq8/AwnX2UfjPQcLxwiaiXmvke2cu+ZQmJvLxmXXUjpHOYSH/loCeZoZGa87lLGiKMCIuflROlOdBXYdDrDNVjOjI1JlQ+S3Ft0K7UAKvv40ldFJBG43tiH+3N3eQRhNkSm0lTGJyFpbLXp850LuJoFY+ukqmQi/kJMUMC0e7w73/hZXfSubhC6R+GtmHJbXKalwv58b/CH1gAgODNiqVZO7xpLmSHGENZoun+OxlT2Hsx1zxnn1wh3ElTIniZE22x2Ezgg+9beDs8Y6AmbvrwBlfXgJbxNpTq7HT90jsUpZR4f7D45ClRtFC0EB/794LaPA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(5023799004)(6133799003)(11063799006)(3023799007)(261009223027099003)(18002099003)(22082099003)(261021133027099003)(261021121427099003)(56012099006)(261102123227099003)(261021135927099003)(261022113327099003)(261028144727099003)(261026121527099003)(261021130227099003)(261026130827099003)(261022105027099003)(261022075727099003)(261022115727099003)(261102130727099003)(261021123027099003)(261026135527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rY2O5TuXmrqzz0Odmmtr0upvudek5McSGcn9vWZ/a9yGu0THUNtBxzS5dRrQfDO+58hgh5jR8NJDD63X+9jgy19EUxi1vISeqYUqlnJThBHAB+ko8jvfmIcnqPmFGvkLEQ8MIdfpx1k/x4FCf75EjYpaqa2VfGY/acPkgLfYOnx/V5XQ26hFZJqzcAshS7Mphl6kTIynt+VNgZCoCIJCCO1rEJKHoDSkPPdZJ00qAXU6SwAYMnp+0TXBj3+KAbBBrMDdtus/89SYF4bG/EUbdJdzBTQpfgpOhBTCTjnhCibqimKhzoA/nggNPhxsax1BeYLuEKtq0RybCAi9R1F5YD0YByocXXv8E+sKjw9/S7OETIpEwSrLJfW8s1jm+iT0FuB2bOoiECqJCGHjtflqlp9eGrdRsrr+KLiVlHeVJ7OnLdKLqDxXAzP+W1nWEMST
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:40:19.8789
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2eb73c7-82cb-4784-8cbe-08df57732726
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000008.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9449

ccp creates the TSM device from __sev_snp_init_locked() with sev_cmd_mutex
held, so the TIO commands have to use __sev_do_cmd_locked() and the status
page has to be allocated by a special path to avoid a deadlock in
snp_reclaim_pages(). The TSM is also destroyed from sev_firmware_shutdown().

Make the creation and destruction an interface of the TSM code instead:
sev_tio_host_init() and sev_tio_host_uninit(), called by KVM from
sev_hardware_setup() once SEV-SNP is initialized and from
sev_hardware_unsetup() before the PSP is shut down. They are called without
sev_cmd_mutex held so the TIO commands use sev_do_cmd() and the status page
comes from snp_alloc_firmware_page(), and the init/uninit calls are removed
from sev-dev.c. sev_tio_host_init() does nothing if the TSM device exists
already, and sev_tio_init() does not fail if TIO_INIT has been done already
(it survives kvm_amd reloads).

__sev_do_cmd_locked() is not used outside of sev-dev.c anymore, make it
static again.

The PSP device is returned by the new sev_get_device() as it is not known
to the TSM code anymore.

Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
---
 arch/x86/include/asm/sev.h       |  9 +++
 drivers/crypto/ccp/sev-dev-tio.h |  4 +-
 drivers/crypto/ccp/sev-dev.h     |  5 +-
 arch/x86/kvm/svm/sev.c           |  4 +
 drivers/crypto/ccp/sev-dev-tio.c | 11 +--
 drivers/crypto/ccp/sev-dev-tsm.c | 81 ++++++++++++++------
 drivers/crypto/ccp/sev-dev.c     | 46 +++++------
 7 files changed, 99 insertions(+), 61 deletions(-)

diff --git a/arch/x86/include/asm/sev.h b/arch/x86/include/asm/sev.h
index c7ea9845351e3..adfdaee4450e2 100644
--- a/arch/x86/include/asm/sev.h
+++ b/arch/x86/include/asm/sev.h
@@ -687,4 +687,13 @@ static inline void snp_enable_rmpopt(void) {}
 static inline void snp_shutdown(void) {}
 #endif
 
+#if IS_ENABLED(CONFIG_PCI_TSM) && IS_ENABLED(CONFIG_CRYPTO_DEV_SP_PSP)
+/* Exported by ccp, called by KVM when SEV-SNP is initialized and before the PSP is shut down */
+int sev_tio_host_init(void);
+void sev_tio_host_uninit(void);
+#else
+static inline int sev_tio_host_init(void) { return -ENODEV; }
+static inline void sev_tio_host_uninit(void) { }
+#endif
+
 #endif
diff --git a/drivers/crypto/ccp/sev-dev-tio.h b/drivers/crypto/ccp/sev-dev-tio.h
index f3e3fbc2192b4..c00864b211de4 100644
--- a/drivers/crypto/ccp/sev-dev-tio.h
+++ b/drivers/crypto/ccp/sev-dev-tio.h
@@ -115,10 +115,10 @@ struct tio_host {
 	struct sev_tio_status status;
 };
 
-/* Set by sev_tsm_init_locked(), see dsm_probe() for when it is not set yet */
+/* Set by sev_tio_host_init(), see dsm_probe() for when it is not set yet */
 #define tsm_dev_to_tio_host(tsmdev)	((struct tio_host *)dev_get_drvdata(&(tsmdev)->dev))
 
-int sev_tio_init_locked(void *tio_status_page);
+int sev_tio_init(void *tio_status_page);
 int sev_tio_continue(struct tsm_dsm_tio *dev_data);
 
 int sev_tio_dev_create(struct tsm_dsm_tio *dev_data, u16 device_id, u16 root_port_id,
diff --git a/drivers/crypto/ccp/sev-dev.h b/drivers/crypto/ccp/sev-dev.h
index 7e288c499a270..affb7a7419156 100644
--- a/drivers/crypto/ccp/sev-dev.h
+++ b/drivers/crypto/ccp/sev-dev.h
@@ -69,15 +69,12 @@ struct sev_device {
 int sev_dev_init(struct psp_device *psp);
 void sev_dev_destroy(struct psp_device *psp);
 
-int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret);
-
 void sev_pci_init(void);
 void sev_pci_exit(void);
 
 struct page *snp_alloc_hv_fixed_pages(unsigned int num_2mb_pages);
 void snp_free_hv_fixed_pages(struct page *page);
 
-void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page);
-void sev_tsm_uninit(struct sev_device *sev);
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
index c8c00e4acc1a0..3d237a573c421 100644
--- a/drivers/crypto/ccp/sev-dev-tio.c
+++ b/drivers/crypto/ccp/sev-dev-tio.c
@@ -700,7 +700,7 @@ static int spdm_ctrl_alloc(struct tsm_dsm_tio *dev_data)
 	return ret;
 }
 
-int sev_tio_init_locked(void *tio_status_page)
+int sev_tio_init(void *tio_status_page)
 {
 	struct sev_tio_status *tio_status = tio_status_page;
 	struct sev_data_tio_status data_status = {
@@ -709,7 +709,7 @@ int sev_tio_init_locked(void *tio_status_page)
 	int ret, psp_ret;
 
 	data_status.status_paddr = __psp_pa(tio_status_page);
-	ret = __sev_do_cmd_locked(SEV_CMD_TIO_STATUS, &data_status, &psp_ret);
+	ret = sev_do_cmd(SEV_CMD_TIO_STATUS, &data_status, &psp_ret);
 	if (ret)
 		return ret;
 
@@ -720,16 +720,17 @@ int sev_tio_init_locked(void *tio_status_page)
 	if (!tio_status->tio_en && !tio_status->tio_init_done)
 		return -ENOENT;
 
+	/* TIO_INIT survives the module reload, it is done once per SNP_INIT */
 	if (tio_status->tio_init_done)
-		return -EBUSY;
+		return 0;
 
 	struct sev_data_tio_init ti = { .length = sizeof(ti) };
 
-	ret = __sev_do_cmd_locked(SEV_CMD_TIO_INIT, &ti, &psp_ret);
+	ret = sev_do_cmd(SEV_CMD_TIO_INIT, &ti, &psp_ret);
 	if (ret)
 		return ret;
 
-	ret = __sev_do_cmd_locked(SEV_CMD_TIO_STATUS, &data_status, &psp_ret);
+	ret = sev_do_cmd(SEV_CMD_TIO_STATUS, &data_status, &psp_ret);
 	if (ret)
 		return ret;
 
diff --git a/drivers/crypto/ccp/sev-dev-tsm.c b/drivers/crypto/ccp/sev-dev-tsm.c
index 097d694b64e8c..567d0b2a5d2df 100644
--- a/drivers/crypto/ccp/sev-dev-tsm.c
+++ b/drivers/crypto/ccp/sev-dev-tsm.c
@@ -218,7 +218,7 @@ static struct pci_tsm *tio_pf0_probe(struct pci_dev *pdev, struct tsm_dev *tsmde
 static struct pci_tsm *dsm_probe(struct tsm_dev *tsmdev, struct pci_dev *pdev)
 {
 	/*
-	 * tsm_register() makes the TSM device visible before sev_tsm_init_locked() can set its
+	 * tsm_register() makes the TSM device visible before sev_tio_host_init() can set its
 	 * driver data (the TIO status, see tsm_dev_to_tio_host()), so a device connected in this
 	 * short window must be refused as the PSP commands need the status.
 	 */
@@ -345,6 +345,9 @@ static const struct pci_tsm_ops sev_tsm_ops = {
 	.disconnect = dsm_disconnect,
 };
 
+/* Serializes sev_tio_host_init() and sev_tio_host_uninit() */
+static DEFINE_MUTEX(sev_tio_host_mutex);
+
 static int match_sev_tio_tsm(struct device *dev, const void *data)
 {
 	struct tsm_dev *tsmdev = container_of(dev, struct tsm_dev, dev);
@@ -353,7 +356,7 @@ static int match_sev_tio_tsm(struct device *dev, const void *data)
 	       tsmdev->pci_ops == &sev_tsm_ops;
 }
 
-/* Finds the TSM device which sev_tsm_init_locked() created under the PSP, takes a reference */
+/* Finds the TSM device which sev_tio_host_init() created under the PSP, takes a reference */
 static struct tsm_dev *sev_tio_find_tsm(struct device *psp)
 {
 	struct device *dev = device_find_child(psp, NULL, match_sev_tio_tsm);
@@ -361,35 +364,58 @@ static struct tsm_dev *sev_tio_find_tsm(struct device *psp)
 	return dev ? container_of(dev, struct tsm_dev, dev) : NULL;
 }
 
-void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
+/*
+ * Called by KVM after SEV-SNP is initialized. Creates the TSM device, does nothing
+ * if it exists already. Returns -ENODEV if there is no SEV-TIO.
+ */
+int sev_tio_host_init(void)
 {
-	struct tio_host *host = kzalloc_obj(*host);
+	struct tio_host *host;
 	struct sev_tio_status *t;
 	struct tsm_dev *tsmdev;
+	struct device *dev;
+	void *status_page;
 	int ret;
 
-	if (!host)
-		return;
+	guard(mutex)(&sev_tio_host_mutex);
 
-	t = &host->status;
+	dev = sev_get_device();
+	if (!dev)
+		return -ENODEV;
 
-	tsmdev = sev_tio_find_tsm(sev->dev);
-	if (WARN_ON(tsmdev)) {
+	tsmdev = sev_tio_find_tsm(dev);
+	if (tsmdev) {
 		put_device(&tsmdev->dev);
+		return 0;
+	}
+
+	host = kzalloc_obj(*host);
+	status_page = snp_alloc_firmware_page(GFP_KERNEL_ACCOUNT | __GFP_ZERO);
+	if (!host || !status_page) {
+		ret = -ENOMEM;
 		goto free_exit;
 	}
 
-	ret = sev_tio_init_locked(tio_status_page);
+	t = &host->status;
+
+	ret = sev_tio_init(status_page);
 	if (ret) {
-		pr_warn("SEV-TIO STATUS failed with %d\n", ret);
-		goto error_exit;
+		/* No SEV-TIO support or it is disabled, not an error */
+		if (ret != -ENOENT)
+			pr_warn("SEV-TIO STATUS failed with %d\n", ret);
+		ret = ret == -ENOENT ? -ENODEV : ret;
+		goto free_exit;
 	}
 
-	tsmdev = tsm_register(sev->dev, &sev_tsm_ops);
-	if (IS_ERR(tsmdev))
-		goto error_exit;
+	memcpy(t, status_page, sizeof(*t));
 
-	memcpy(t, tio_status_page, sizeof(*t));
+	tsmdev = tsm_register(dev, &sev_tsm_ops);
+	if (IS_ERR(tsmdev)) {
+		ret = PTR_ERR(tsmdev);
+		pr_err("Failed to enable SEV-TIO: ret=%d en=%d initdone=%d SEV=%d\n",
+		       ret, t->tio_en, t->tio_init_done, boot_cpu_has(X86_FEATURE_SEV));
+		goto free_exit;
+	}
 
 	/*
 	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
@@ -408,21 +434,31 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
 		  t->devctx_size, t->tdictx_size,
 		  t->tio_crypto_alg);
 
-	return;
+	host = NULL;
+	ret = 0;
 
-error_exit:
-	pr_err("Failed to enable SEV-TIO: ret=%d en=%d initdone=%d SEV=%d\n",
-	       ret, t->tio_en, t->tio_init_done, boot_cpu_has(X86_FEATURE_SEV));
 free_exit:
+	if (status_page)
+		snp_free_firmware_page(status_page);
 	kfree(host);
+
+	return ret;
 }
+EXPORT_SYMBOL_GPL(sev_tio_host_init);
 
-void sev_tsm_uninit(struct sev_device *sev)
+/* Called by KVM before the PSP is shut down */
+void sev_tio_host_uninit(void)
 {
+	struct device *dev = sev_get_device();
 	struct tio_host *host;
 	struct tsm_dev *tsmdev;
 
-	tsmdev = sev_tio_find_tsm(sev->dev);
+	guard(mutex)(&sev_tio_host_mutex);
+
+	if (!dev)
+		return;
+
+	tsmdev = sev_tio_find_tsm(dev);
 	if (!tsmdev)
 		return;
 
@@ -432,3 +468,4 @@ void sev_tsm_uninit(struct sev_device *sev)
 	put_device(&tsmdev->dev);
 	kfree(host);
 }
+EXPORT_SYMBOL_GPL(sev_tio_host_uninit);
diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index 07dc237bcdabc..2511d4f3272e6 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -385,6 +385,12 @@ static int sev_write_init_ex_file_if_required(int cmd_id)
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
@@ -850,7 +856,7 @@ static int snp_reclaim_cmd_buf(int cmd, void *cmd_buf)
 	return 0;
 }
 
-int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret)
+static int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret)
 {
 	struct cmd_buf_desc desc_list[CMD_BUF_DESC_MAX] = {0};
 	struct psp_device *psp = psp_master;
@@ -1030,6 +1036,17 @@ int sev_do_cmd(int cmd, void *data, int *psp_ret)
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
@@ -1647,27 +1664,6 @@ static int __sev_snp_init_locked(int *error, unsigned int max_snp_asid)
 	atomic_notifier_chain_register(&panic_notifier_list,
 				       &snp_panic_notifier);
 
-	if (data.tio_en) {
-		struct page *page;
-
-		/*
-		 * This executes with the sev_cmd_mutex held so down the stack
-		 * snp_reclaim_pages(locked=false) might be needed (which is extremely
-		 * unlikely) but will cause a deadlock.
-		 * Instead of exporting __snp_alloc_firmware_pages(), allocate a page
-		 * for this one call here.
-		 */
-		page = __snp_alloc_firmware_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
-						  0, true);
-		if (page) {
-			void *tio_status = page_address(page);
-
-			sev_tsm_init_locked(sev, tio_status);
-
-			__snp_free_firmware_pages(page, 0, true);
-		}
-	}
-
 	sev_es_tmr_size = SNP_TMR_SIZE;
 
 	snp_enable_rmpopt();
@@ -3001,12 +2997,6 @@ static void __sev_firmware_shutdown(struct sev_device *sev, bool panic)
 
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

