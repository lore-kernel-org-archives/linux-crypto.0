Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798594425;
	b=NztU6IiW4xPpbLaVuuS3ARuASLdWwk3EKaVX35Bu/0XRNhTQmQYVqVhOpTtrKgONbSWV
	 ixG7VAh4n5jNxOx6UEekmEePzd1zQ4zJyG4PaSxU8dmnGF2M1Px7XXs7afraxwYykYK3b
	 2rmIPNKug6wUzRKYYC8X9/8rnsc0nifAQs8QHTpkMlxZhhF4ZMuDHqsuReXhpXrOwyt42
	 cxo1OWkzg1wBfkKXgdJmIeVM78o5oATzgCY7fs90sqxcLrVTmVdq9pyN0kvQIqmM19nH9
	 KgkW03v0a4/h5+kBz3Yre+VaWfLn18iaSh7UuoKKgXwi7albKGXlsr185OkDbrTdYrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594425;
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
	bh=bXwaZba2Et66pGj6lZk29Jo4rN/D2lSlAQHhC/txj64=;
	b=pQ5sltSlS/U4HeRBXPoLh2avMX4ruKbTpy1H0FiABusfdpgyH+j7Kmu9YIb40jVOIkAw
	 HTFx1isLinw6uECDz/wVWV1nAeqfWRGw3Oly4sa29elM8DberFa0wdLJswR66SVB+Gq7+
	 0cG4Pxpj6vJAOvOj4Pwd+eAiMfjQ+hGW+Sk1OLSWf9ZVEqUVH+szs3DxKTidh2uaj+bwL
	 g6wEhVn/iFycXG2okCQyP8QkqMjWBHpqbIpJnYfEN9HGdm/mB7gt2w/A4Hc6UcnGf26Ji
	 mZMsNTXVlJk9y7W3d3cSEME9ouKDDgMEdwvdRu73FIhYcTratf8jnSlVMVVlFY0Rc4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Dtt7yPe+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.18
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011018.outbound.protection.outlook.com [40.93.194.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFF0606A684;
	Wed, 30 Dec 2026 01:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDFF0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Dtt7yPe+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cKuKVYE5zk7iN+ezzF5aszIitrpXw5x96dVlg+g2epeUzg2Ct9N9JUjwhsTFHsojRnmtoX3u/EEv1FmF+po3gE4OgbDjsuscqQV0LhKWVotpHZnh7kVExNAtJUqZ86ABAaLU2yYpL5YVkKwrrdls+zEBxhac7km/pH29IozHHiTcLWEYoelGuEJ0+lz0M//A6BT63YJNCYYmdhoTDRQ4t+ke/PCeMdvOIGUZwc7I0PFoCjXZY3UJP1NAOXMhAohzbuCon0/O7gR5F3SNXY/+nR/LEN1A6XXhuqcrsVO4VFL+2ol8YyLKCZD2dgfWOi3JgZh8PuT5ysuQ0+ZtiKpa4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bXwaZba2Et66pGj6lZk29Jo4rN/D2lSlAQHhC/txj64=;
 b=CW8rMAfPCeYdSPiT5TiCo7yzcojTUP3X/HP5qK0Gt4NmDd0VZNa/csSsSDtqvATi85RQYBcEuGwgVEkzeKzu9MsW8LcVdrkbfZIlIFOJcukr+flwaRmzpp50xMuM1AeZuNpx5zHAvY1Akj+2rFBDxu9Es5cHhOUCnwfB7zMGlN8GACGRUx7aOVo15NR/1qeikx9WYP5Oe0Zx4P1QoLulU+xvZPp5A7roxCA+fvvNj328ZqxQb40QhwM9jEli5RFs4jiNakrd2PfiZtXRzCLHCU1oWMBqQrBoj2ZQ5Epg/aS3jftumWXzve7VCJ1Fh78E0yNg8TT2XQ8gdDlq4OI6dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bXwaZba2Et66pGj6lZk29Jo4rN/D2lSlAQHhC/txj64=;
 b=Dtt7yPe+aoQAoOD5q32mLO+Qg9J5ysEXp9Ovou4SeAmMLlk+DEvtp9OCAdM9ZvZ6GBDNMIlLowQigEk69a5AoFD+djU1vequ3N1lODQurQM8jMJPIBZHJVrTGfTrBBxvlO8P3N1Wv0Rbmv1hK9JNlWRUnAoPXM4EEQ8WFg2+X+c=
Received: from CH2PR03CA0016.namprd03.prod.outlook.com (2603:10b6:610:59::26)
 by CY5PR12MB6132.namprd12.prod.outlook.com (2603:10b6:930:24::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 01:33:36 +0000
Received: from CH2PEPF000166C1.namprd04.prod.outlook.com
 (2603:10b6:610:59:cafe::70) by CH2PR03CA0016.outlook.office365.com
 (2603:10b6:610:59::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 01:33:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166C1.mail.protection.outlook.com (10.167.252.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 01:33:36 +0000
Received: from aiemdee (10.180.168.240) by satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 19:33:18 -0600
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
Subject: [PATCH kernel v2 3/5] crypto/ccp/tio: Keep the SEV-TIO host state in the TSM device driver data
Date: Wed, 30 Dec 2026 12:30:35 +1100
Message-ID: <20261230013037.2314048-4-aik@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C1:EE_|CY5PR12MB6132:EE_
X-MS-Office365-Filtering-Correlation-Id: e32f20ff-e927-49d0-2ecb-08df6614ec72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261021130227099003|261021123027099003|261021121427099003|261021133027099003|261021135927099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|261102130727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	HaQBzpLMYeQcXaBtkba08ppZ8qU9fD27yGFa+/PDXcBk8gYrgMPFlRFjDf1Sk/MCSUrOuNilU04tcQTMbXGxZbgnVs0nI+dJA1DNvR473mIU+WexxSVygXI1gUFJrmZjAh5OtC/zM+JwjcHKGWZmHwUZlZctJ5qGQUp5Retl7gUU9/O+ZLJWm975VOBd2AWSniigBKGdULs4p066qvSZqx5BFE0Hx03/O+NRKflvRss4GbS1JAOpF27VH8wLq/H6J/f+hik0imJLMHJNPxEPypfDTS4+oxXul0obtboJXPPQvhW8pI3lq5m4DvaE2ELBQfjSzAO6fcJXkOnagdfwdGfRCIruN9BzU9BbIQr7sBjaFGLG7zgx9OXFrAswYA/2iVeNQjLfRezkwMERzEP0go7/GyCysd7320v3Bvvb8lDXYpUpIzMYQxdFCJEgzG2NHq3tgjF8gm/kvrQlERoytr5DAokUBtzlQjCDrdSsAfaPfBDJK93aiyomWq30y5+elKmo+o/GmgNoeYwX8+aMAbNRNTl2CA4HhHOE2QmjNOZoPDAl39TMyHSjj8m5LgG0cR2oHTLut3bMZt62g/XdBGTtmeYMjP9gXOI1MSanYPudvErcr+lskKMk2Dn1wq9GBjR8KA3UwFUDUr2w+CGdBbt15NEvEbjtrSW753X4J4uCGm5fyZlgxq3sltfu1oJx/3vvTKsc6qtEh/y2WBc7xg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021130227099003)(261021123027099003)(261021121427099003)(261021133027099003)(261021135927099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(261102130727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cvmXgz9Gst5w1ZL6EY3/fEuEf6HD4zIFXBOV+kIKPz8oqHuMFqrCCSPEICVFPnM4dcVu7/v1oDwydjNOKuRJZWiKCgyJJaI6foBvmS9iuKgpqw+PS73VFrTjQoqk5jTpMwARk2McjlxOyCL41RgUmpVhiuqBNmtWH9YVPGO9Gjva50l5yH8p4b5zbt9L4y1GPzuoMkrhO26BroW5P/oWUFflrW4+AY37OEookogKkP6tGKrbOdYe6vNXnve8hXSbw/L5hz0c5kh37uRgaFcsiEu6DxdrQkiAeenS7XAQtrGEkabUTU464EQDtpqx5pUSatAiJOAhpTbOSiv25FIQdlZ7oxoJayIridThuNSt7QiRPsokoWYcEdvso6LL9OGU/J3hG4lNhnvrtTkqamgUeC3Rz0pinqtrGMCU0Iqcj1OrE1VnzDxOY/ySVuMFJMTP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 01:33:36.1652
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e32f20ff-e927-49d0-2ecb-08df6614ec72
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6132

The CCP device is exposed as a PCI device and is an interface to
the AMD PSP firmware. There is a TSM device responsible for trusted IO is
a child device of the CCP device. However the TSM data still lives in
the PSP device data structure.

Move the TIO-related data to the child device driver data for a proper
separation from the CCP. This is going to help later to move TIO into
a separate module.

Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
---
 drivers/crypto/ccp/sev-dev-tio.h | 10 ++-
 drivers/crypto/ccp/sev-dev.h     | 10 ++-
 drivers/crypto/ccp/sev-dev-tio.c | 45 +++++++++----
 drivers/crypto/ccp/sev-dev-tsm.c | 69 +++++++++++++-------
 drivers/crypto/ccp/sev-dev.c     | 32 ++-------
 5 files changed, 93 insertions(+), 73 deletions(-)

diff --git a/drivers/crypto/ccp/sev-dev-tio.h b/drivers/crypto/ccp/sev-dev-tio.h
index 8916a04e87b7c..ac10835612aaa 100644
--- a/drivers/crypto/ccp/sev-dev-tio.h
+++ b/drivers/crypto/ccp/sev-dev-tio.h
@@ -57,7 +57,6 @@ struct tio_dsm_data {
 struct tio_dsm {
 	struct pci_tsm_pf0 tsm;
 	struct tio_dsm_data data;
-	struct sev_device *sev;
 };
 
 /* Data object IDs */
@@ -111,7 +110,14 @@ struct sev_tio_status {
 	u8 reserved2[12];
 } __packed;
 
-int sev_tio_init_locked(void *tio_status_page);
+/* Describes a SEV-TIO host TSM, it is the driver data of the TSM device */
+struct tio_host {
+	struct sev_tio_status status;
+};
+
+#define tsm_dev_to_tio_host(tsmdev)	((struct tio_host *)dev_get_drvdata(&(tsmdev)->dev))
+
+int sev_tio_init_locked(struct sev_tio_status *t);
 int sev_tio_continue(struct tio_dsm_data *dev_data);
 
 int sev_tio_dev_create(struct tio_dsm_data *dev_data, u16 device_id, u16 root_port_id,
diff --git a/drivers/crypto/ccp/sev-dev.h b/drivers/crypto/ccp/sev-dev.h
index 6dc07f4b9b1a1..137424f3c5cac 100644
--- a/drivers/crypto/ccp/sev-dev.h
+++ b/drivers/crypto/ccp/sev-dev.h
@@ -34,8 +34,6 @@ struct sev_misc_dev {
 	struct miscdevice misc;
 };
 
-struct sev_tio_status;
-
 struct sev_device {
 	struct device *dev;
 	struct psp_device *psp;
@@ -66,9 +64,6 @@ struct sev_device {
 
 	struct sev_user_data_snp_status snp_plat_status;
 	struct snp_feature_info snp_feat_info_0;
-
-	struct tsm_dev *tsmdev;
-	struct sev_tio_status *tio_status;
 };
 
 int sev_dev_init(struct psp_device *psp);
@@ -82,7 +77,10 @@ void sev_pci_exit(void);
 struct page *snp_alloc_hv_fixed_pages(unsigned int num_2mb_pages);
 void snp_free_hv_fixed_pages(struct page *page);
 
-void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page);
+void sev_tsm_init_locked(struct sev_device *sev);
 void sev_tsm_uninit(struct sev_device *sev);
 
+struct page *__snp_alloc_firmware_pages(gfp_t gfp_mask, int order, bool locked);
+void __snp_free_firmware_pages(struct page *page, int order, bool locked);
+
 #endif /* __SEV_DEV_H */
diff --git a/drivers/crypto/ccp/sev-dev-tio.c b/drivers/crypto/ccp/sev-dev-tio.c
index 83856cd98551c..63acddc02be70 100644
--- a/drivers/crypto/ccp/sev-dev-tio.c
+++ b/drivers/crypto/ccp/sev-dev-tio.c
@@ -15,7 +15,8 @@
 #include "sev-dev-tio.h"
 
 #define to_tio_status(dev_data)	\
-		(container_of((dev_data), struct tio_dsm, data)->sev->tio_status)
+		(&tsm_dev_to_tio_host(container_of((dev_data), \
+		struct tio_dsm, data)->tsm.base_tsm.tsm_dev)->status)
 
 #define SLA_PAGE_TYPE_DATA	0
 #define SLA_PAGE_TYPE_SCATTER	1
@@ -700,40 +701,56 @@ static int spdm_ctrl_alloc(struct tio_dsm_data *dev_data)
 	return ret;
 }
 
-int sev_tio_init_locked(void *tio_status_page)
+int sev_tio_init_locked(struct sev_tio_status *t)
 {
-	struct sev_tio_status *tio_status = tio_status_page;
+	struct sev_tio_status *tio_status;
 	struct sev_data_tio_status data_status = {
 		.length = sizeof(data_status),
 	};
 	int ret, psp_ret;
 
-	data_status.status_paddr = __psp_pa(tio_status_page);
+	struct page *page = __snp_alloc_firmware_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
+						       0, true);
+	tio_status = page ? page_address(page) : NULL;
+	if (!tio_status)
+		return -ENOMEM;
+
+	data_status.status_paddr = __psp_pa(tio_status);
 	ret = __sev_do_cmd_locked(SEV_CMD_TIO_STATUS, &data_status, &psp_ret);
 	if (ret)
-		return ret;
+		goto free_exit;
 
 	if (tio_status->length < offsetofend(struct sev_tio_status, tdictx_size) ||
-	    tio_status->reserved)
-		return -EFAULT;
+	    tio_status->reserved) {
+		ret = -EFAULT;
+		goto free_exit;
+	}
 
-	if (!tio_status->tio_en && !tio_status->tio_init_done)
-		return -ENOENT;
+	if (!tio_status->tio_en && !tio_status->tio_init_done) {
+		ret = -ENOENT;
+		goto free_exit;
+	}
 
-	if (tio_status->tio_init_done)
-		return -EBUSY;
+	if (tio_status->tio_init_done) {
+		ret = -EBUSY;
+		goto free_exit;
+	}
 
 	struct sev_data_tio_init ti = { .length = sizeof(ti) };
 
 	ret = __sev_do_cmd_locked(SEV_CMD_TIO_INIT, &ti, &psp_ret);
 	if (ret)
-		return ret;
+		goto free_exit;
 
 	ret = __sev_do_cmd_locked(SEV_CMD_TIO_STATUS, &data_status, &psp_ret);
 	if (ret)
-		return ret;
+		goto free_exit;
 
-	return 0;
+	memcpy(t, tio_status, sizeof(*t));
+
+free_exit:
+	__snp_free_firmware_pages(page, 0, true);
+	return ret;
 }
 
 int sev_tio_dev_create(struct tio_dsm_data *dev_data, u16 device_id,
diff --git a/drivers/crypto/ccp/sev-dev-tsm.c b/drivers/crypto/ccp/sev-dev-tsm.c
index cc6071c98b9e8..a178d86a4daca 100644
--- a/drivers/crypto/ccp/sev-dev-tsm.c
+++ b/drivers/crypto/ccp/sev-dev-tsm.c
@@ -12,17 +12,11 @@
 #include <asm/sev-common.h>
 #include <asm/sev.h>
 
-#include "psp-dev.h"
 #include "sev-dev.h"
 #include "sev-dev-tio.h"
 
 MODULE_IMPORT_NS("PCI_IDE");
 
-#define dev_to_sp(dev)		((struct sp_device *)dev_get_drvdata(dev))
-#define dev_to_psp(dev)		((struct psp_device *)(dev_to_sp(dev)->psp_data))
-#define dev_to_sev(dev)		((struct sev_device *)(dev_to_psp(dev)->sev_data))
-#define tsm_dev_to_sev(tsmdev)	dev_to_sev((tsmdev)->dev.parent)
-
 #define pdev_to_tio_dsm(pdev)	(container_of((pdev)->tsm, struct tio_dsm, tsm.base_tsm))
 
 static int sev_tio_spdm_cmd(struct tio_dsm *dsm, int ret)
@@ -205,7 +199,7 @@ static int stream_alloc(struct pci_dev *pdev, struct pci_ide **ide,
 	return 0;
 }
 
-static struct pci_tsm *tio_pf0_probe(struct pci_dev *pdev, struct sev_device *sev)
+static struct pci_tsm *tio_pf0_probe(struct pci_dev *pdev, struct tsm_dev *tsmdev)
 {
 	struct tio_dsm *dsm __free(kfree) = kzalloc_obj(*dsm);
 	int rc;
@@ -213,21 +207,22 @@ static struct pci_tsm *tio_pf0_probe(struct pci_dev *pdev, struct sev_device *se
 	if (!dsm)
 		return NULL;
 
-	rc = pci_tsm_pf0_constructor(pdev, &dsm->tsm, sev->tsmdev);
+	rc = pci_tsm_pf0_constructor(pdev, &dsm->tsm, tsmdev);
 	if (rc)
 		return NULL;
 
 	pci_dbg(pdev, "TSM enabled\n");
-	dsm->sev = sev;
 	return &no_free_ptr(dsm)->tsm.base_tsm;
 }
 
 static struct pci_tsm *dsm_probe(struct tsm_dev *tsmdev, struct pci_dev *pdev)
 {
-	struct sev_device *sev = tsm_dev_to_sev(tsmdev);
+	/* tsm_register() makes the TSM device visible before dev_set_drvdata() */
+	if (!tsm_dev_to_tio_host(tsmdev))
+		return NULL;
 
 	if (is_pci_tsm_pf0(pdev))
-		return tio_pf0_probe(pdev, sev);
+		return tio_pf0_probe(pdev, tsmdev);
 	return NULL;
 }
 
@@ -346,18 +341,40 @@ static const struct pci_tsm_ops sev_tsm_ops = {
 	.disconnect = dsm_disconnect,
 };
 
-void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
+static int match_sev_tio_tsm(struct device *dev, const void *data)
 {
-	struct sev_tio_status *t = kzalloc_obj(*t);
+	struct tsm_dev *tsmdev = container_of(dev, struct tsm_dev, dev);
+
+	return dev->class && !strcmp(dev->class->name, "tsm") &&
+	       tsmdev->pci_ops == &sev_tsm_ops;
+}
+
+static struct tsm_dev *sev_tio_find_tsm(struct device *psp)
+{
+	struct device *dev = device_find_child(psp, NULL, match_sev_tio_tsm);
+
+	return dev ? container_of(dev, struct tsm_dev, dev) : NULL;
+}
+
+void sev_tsm_init_locked(struct sev_device *sev)
+{
+	struct tio_host *host __free(kfree) = kzalloc_obj(*host);
+	struct sev_tio_status *t;
 	struct tsm_dev *tsmdev;
 	int ret;
 
-	WARN_ON(sev->tio_status);
+	if (!host)
+		return;
 
-	if (!t)
+	t = &host->status;
+	tsmdev = sev_tio_find_tsm(sev->dev);
+	if (WARN_ON(tsmdev)) {
+		put_device(&tsmdev->dev);
 		return;
+	}
 
-	ret = sev_tio_init_locked(tio_status_page);
+	t = &host->status;
+	ret = sev_tio_init_locked(t);
 	if (ret) {
 		pr_warn("SEV-TIO STATUS failed with %d\n", ret);
 		goto error_exit;
@@ -367,7 +384,7 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
 	if (IS_ERR(tsmdev))
 		goto error_exit;
 
-	memcpy(t, tio_status_page, sizeof(*t));
+	dev_set_drvdata(&tsmdev->dev, no_free_ptr(host));
 
 	pr_notice("SEV-TIO status: EN=%d INIT_DONE=%d rq=%d..%d rs=%d..%d "
 		  "scr=%d..%d out=%d..%d dev=%d tdi=%d algos=%x\n",
@@ -379,21 +396,25 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
 		  t->devctx_size, t->tdictx_size,
 		  t->tio_crypto_alg);
 
-	sev->tsmdev = tsmdev;
-	sev->tio_status = t;
-
 	return;
 
 error_exit:
 	pr_err("Failed to enable SEV-TIO: ret=%d en=%d initdone=%d SEV=%d\n",
 	       ret, t->tio_en, t->tio_init_done, boot_cpu_has(X86_FEATURE_SEV));
-	kfree(t);
 }
 
 void sev_tsm_uninit(struct sev_device *sev)
 {
-	if (sev->tsmdev)
-		tsm_unregister(sev->tsmdev);
+	struct tsm_dev *tsmdev;
+	struct tio_host *host;
+
+	tsmdev = sev_tio_find_tsm(sev->dev);
+	if (!tsmdev)
+		return;
+
+	host = tsm_dev_to_tio_host(tsmdev);
 
-	sev->tsmdev = NULL;
+	tsm_unregister(tsmdev);
+	put_device(&tsmdev->dev);
+	kfree(host);
 }
diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index 6f37529a9cf0a..2916d6ce78605 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -450,7 +450,7 @@ static int rmp_mark_pages_firmware(unsigned long paddr, unsigned int npages, boo
 	return rc;
 }
 
-static struct page *__snp_alloc_firmware_pages(gfp_t gfp_mask, int order, bool locked)
+struct page *__snp_alloc_firmware_pages(gfp_t gfp_mask, int order, bool locked)
 {
 	unsigned long npages = 1ul << order, paddr;
 	struct sev_device *sev;
@@ -485,7 +485,7 @@ void *snp_alloc_firmware_page(gfp_t gfp_mask)
 }
 EXPORT_SYMBOL_GPL(snp_alloc_firmware_page);
 
-static void __snp_free_firmware_pages(struct page *page, int order, bool locked)
+void __snp_free_firmware_pages(struct page *page, int order, bool locked)
 {
 	struct sev_device *sev = psp_master->sev_data;
 	unsigned long paddr, npages = 1ul << order;
@@ -1652,26 +1652,8 @@ static int __sev_snp_init_locked(int *error, unsigned int max_snp_asid)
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
+	if (data.tio_en)
+		sev_tsm_init_locked(sev);
 
 	sev_es_tmr_size = SNP_TMR_SIZE;
 
@@ -2955,8 +2937,7 @@ static void sev_firmware_shutdown(struct sev_device *sev)
 	 * Calling without sev_cmd_mutex held as TSM will likely try disconnecting
 	 * IDE and this ends up calling sev_do_cmd() which locks sev_cmd_mutex.
 	 */
-	if (sev->tio_status)
-		sev_tsm_uninit(sev);
+	sev_tsm_uninit(sev);
 
 	/*
 	 * Remove the sysfs interface before taking the sev_cmd_mutex.
@@ -2971,9 +2952,6 @@ static void sev_firmware_shutdown(struct sev_device *sev)
 
 	__sev_firmware_shutdown(sev, false);
 
-	kfree(sev->tio_status);
-	sev->tio_status = NULL;
-
 	mutex_unlock(&sev_cmd_mutex);
 }
 
-- 
2.55.0

