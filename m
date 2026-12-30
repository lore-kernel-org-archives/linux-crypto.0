Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798594514;
	b=DL+FeoiCtezxJw/6Pa4zY98ohtimbTDGcbHWJWF4iT+ZGYzwx0ACgfxN9IVazZH79FIB
	 nvXVL1acxanm4ng3rSy2Rq56PUMeXgq+W/Tui6SAiCMr5jXudTWZK+XvL2uW0psJ13Kzr
	 sUW6QM2oh59IWqd0oaP2SuhBmFhCzGLkkEJK/AdPLdnG5eqJvPToF5MEb8tP22rQIwNY0
	 MjzLWL4dsm6c6ggKMIVT9vjJ5cXn9a54szhqaFi1p8t/HIwKMRQB7w5Zn8jdzzF6kY808
	 K9AsRGGtvu6pJSHM0+o/h8cm2A7SQS8mltVJJ7sgenSCx35yP/x1ynKZ7jkXXjwM5Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594514;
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
	bh=wXPAu/FmWL4HaVb2F4+44XwVJ8Ag1oTMWoP59e0Gagg=;
	b=4E4Nh7FBZnR3hDGBP748ZuzKjrY30tNAQtFV0pbS83wfYn5HUAS3tZfoMNBknQeL2vY2
	 MaLM37B6nAAjDDL94AR+GnRfVnteJGvGsCMi1+CeHHyByon+bffbnalvLhUelmxADfFzf
	 YXRNjaYiYB5JilaxWZ+T/vGWf26GsKas6uc30lW4W8qd9BV0cqOEeiErdjYgSmxJCUhea
	 s5SPkQB/UyViRQlGTOmXAKHLm9jFA4wlTCbT3EN0PTgtmjN1jIggsaHp0aj7kE2SpgIdy
	 KAyssAIdVZiwSw9UrlR4e3iwDCWhVHqWY9AmXhavwg+i9/OekVunzZl31/FD9rUkesw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mIEXS18p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.57
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012057.outbound.protection.outlook.com [40.107.209.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CC9606A685;
	Wed, 30 Dec 2026 01:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CC9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mIEXS18p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IkfprcJO2zWTCcsvDG5Z2wCzOGS4A5Fu6RlcCjy1oFtgllf5SqfCGye83DUqU1IChlZvKnB9po1FVgc5KPYGr6sY5EoukjPY9JR2bYaMoA01EwtNCIypFVdFhKJvZ1EX5m57iJN1blahqhP61gm15BfA+WryZZqvVQUGxVJ1oNvvi8yzcXIlZ6eW47MyX0D32HZYfAqkkJTKLk3xIcW3hjoS63kK+2fmHSmUoL11ORY1tvg5uYwAqE3qFBftt4b+VkDctBh7PNBHwMIHY6qISE3AA6Wnn9b9LMcF84DRrNFl+sHIQBsXLE7ZWQdtz8ejNb8hJNAFcq+i6lbM4+oWiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wXPAu/FmWL4HaVb2F4+44XwVJ8Ag1oTMWoP59e0Gagg=;
 b=K71NoNWUg6e5OolCPIgEu3KmUQ7Of9D/iSx2VCPEFRXiO+H54A/eiGbvM/wYD2axyDUrfUPUWgf/h/U9AU7V5DxIGlQRCRCWo3n7UkrUdYCWKTy3cxVdn/lxykyBs6pN+jmViJvKFm8MsDRHl9/PWqkFHEAK+eRf7Gjlt/5TXfjYJK/IeJcCfwD7jqvcsvqjwtjb+V7SbolZqnn8p7ITQJs9nZ1EADmATa1IqzazWF4aQOnLwGPxBdnKT86pkj18IYjKF+jyvJ7bQVXq17V4aHVFeGMseuUbDur20ZWMoTrTnwrtXrmfnHoYI1J/4Lr9kggKGolYPVJPNj5XaX/Pzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wXPAu/FmWL4HaVb2F4+44XwVJ8Ag1oTMWoP59e0Gagg=;
 b=mIEXS18pRk5p03Ci8n26I5toxO0uw2rJnvUB3NjyeFwbCLbO32IYUrzgR21QdL4ehAueXMFyc3Ry11Z5IDXjWI0mgyo3tGMT8YHhz5Gz0ERUkd3qh4TzSxKV+Nn8ECsRU+F2BfxAIIMIg8Q55jgBSOhd/RIMI8UDfDznMH+EZZs=
Received: from CH5P222CA0018.NAMP222.PROD.OUTLOOK.COM (2603:10b6:610:1ee::29)
 by SJ0PR12MB8165.namprd12.prod.outlook.com (2603:10b6:a03:4e4::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 01:35:05 +0000
Received: from DSM2EPF0000000E.namprd02.prod.outlook.com
 (2603:10b6:610:1ee:cafe::1f) by CH5P222CA0018.outlook.office365.com
 (2603:10b6:610:1ee::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 01:35:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DSM2EPF0000000E.mail.protection.outlook.com (10.167.23.8) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 01:35:05 +0000
Received: from aiemdee (10.180.168.240) by satlexmb10.amd.com (10.181.42.219)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 19:34:47 -0600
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
Subject: [PATCH kernel v2 5/5] crypto/ccp/tio: Move the SEV-TIO host TSM to drivers/tsm/amd as a module
Date: Wed, 30 Dec 2026 12:30:37 +1100
Message-ID: <20261230013037.2314048-6-aik@amd.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000E:EE_|SJ0PR12MB8165:EE_
X-MS-Office365-Filtering-Correlation-Id: 30d09a29-bbb8-4ac4-9c49-08df6615217a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|23010399003|1800799024|7416014|376014|82310400026|18002099003|22082099003|10067099003|261009223027099003|261009221227099003|261021123027099003|261102130727099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	6eWtyLcV+QfoeWtWncPv5RJYgIXYmmFbcw+atZhJRhbHNLhIRsQunDAM5lHF5kxQLINDZGdLzXYbhwNVSF7d/tw0zAOeieYJ9looJUjHkKTGqSEhyNyJlT4t5M5bDzmfejw1aBB45z+dtwn1FaBhZ3ge46BtBc21HSoFE9f9Fq6+TKUAPuT2+KFYMn/ND1PS7Ed41TOClBI8ZH3/rwMxlgsYwaQDu/0UnzYogOhhZ8UweuI8jTNsH2EANIGx0dkdTKdWNRuYN25zUw6EfQ632pouETZlOmk3vQ7VRc4qN4P5copDCVORfes95pjck6NFAXnaIYrxjVJ9DkH6oQAuljFuF1aZcjldXxeT/LN+Jz+u/OfVRNou+VhRoeMENXFEiNov4S9YigX9Jph/HpvH9Gjix6HHYDOqcQQ/r4tAO2t2t95AYjbe5VTMRW7iM0kdENzQauBksBc0wzitt+/Ge05YCGWH87CShGHHTShBQVrsz/2HJr1M5Wk9kd/7sx8NMRiAS3y7DkjC6KFFkxWtvK2shgrimbYP+jwYch1z9TpXEE29nU8oKhOcPAob6x9eaLtJF4mbMDs7eIF72jiMXuTgt19O4eYwkS7UD7e19g5c+qMp/5vl4s0HKo9allWqNk+3VemCe5+h3LkA4vzffnXyJkOt28joXpxHS3dRDkRaPviTLJsG6uHfonjiLzq6Px7DjtJTiWFiB3px2fcMhg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(1800799024)(7416014)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261009221227099003)(261021123027099003)(261102130727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	A7SfeJYyc9GT1asTT7F8vUNBCw5t6r2WJCzPUVAjxEnBk2LzJr0xZjgu0IVPRtFocT06aKJHIwyODcSZsRK271TUlTszXlakYs1Hx+5U2khxxqep1TXeS9GKSFSP6N8DgumxSUG5JnmlgDMWv2cQC32I9j6684TxCMrGmZ91j/tPw5uUZ0B2unlXwVWE+WuqB/2mOJdGTMhwWfJ222QrHCa1TfFFv1FDYR49UP3+zs9FsXbBBV00qZ871MeoDAfe182fUQWbGpjImgOBTJ3XSvymTOSCY6aSJl8Gp8ZaEfUkRvNcTSHLVOIB7k+nR2kbdLvW7or1ReZX8hZo8Up1CtyLc+GKBVBrjOSsRsQN+WicK8Wgzty2G6GxWhW4fRSf1KnxkrTGuRqxXGBtEyRbNhLHZlSLbaAasPUX08Phb7RCDW3YvVH4rjPmRb/uzTZV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 01:35:05.1168
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 30d09a29-bbb8-4ac4-9c49-08df6615217a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF0000000E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8165

Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
headers) out of crypto/ccp to drivers/tsm/amd/ and build them
as a separate module, sev-tio-host, instead of linking the objects into
CCP. The CCP module does not know about the TSM anymore.

The new module calls the CCP exports.

sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
KVM calls them as before. The module also tries to create the TSM device
when it is loaded, and destroys it when it is unloaded. The state of the
host TSM is the driver data of the TSM device, the module finds it there,
it does not keep it in a global.

Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
---
 drivers/Kconfig                                              |  2 ++
 drivers/tsm/Kconfig                                          |  6 +++++
 drivers/tsm/amd/Kconfig                                      | 12 +++++++++
 drivers/Makefile                                             |  1 +
 drivers/crypto/ccp/Makefile                                  |  4 ---
 drivers/tsm/Makefile                                         |  2 ++
 drivers/tsm/amd/Makefile                                     |  3 +++
 arch/x86/include/asm/sev.h                                   | 12 +++++++--
 drivers/{crypto/ccp/sev-dev-tio.h => tsm/amd/sev-host.h}     |  2 +-
 drivers/crypto/ccp/sev-dev.c                                 |  3 ++-
 drivers/{crypto/ccp/sev-dev-tio.c => tsm/amd/sev-host-psp.c} |  5 ++--
 drivers/{crypto/ccp/sev-dev-tsm.c => tsm/amd/sev-host.c}     | 27 +++++++++++++++++---
 MAINTAINERS                                                  |  3 +--
 13 files changed, 66 insertions(+), 16 deletions(-)

diff --git a/drivers/Kconfig b/drivers/Kconfig
index 53b21efd02f64..fa06920ac22b1 100644
--- a/drivers/Kconfig
+++ b/drivers/Kconfig
@@ -145,6 +145,8 @@ source "drivers/vfio/Kconfig"
 
 source "drivers/attestation/Kconfig"
 
+source "drivers/tsm/Kconfig"
+
 source "drivers/virt/Kconfig"
 
 source "drivers/virtio/Kconfig"
diff --git a/drivers/tsm/Kconfig b/drivers/tsm/Kconfig
new file mode 100644
index 0000000000000..da7e88488c14d
--- /dev/null
+++ b/drivers/tsm/Kconfig
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-only
+menu "Trusted Security Module (TSM) drivers"
+
+source "drivers/tsm/amd/Kconfig"
+
+endmenu
diff --git a/drivers/tsm/amd/Kconfig b/drivers/tsm/amd/Kconfig
new file mode 100644
index 0000000000000..76040144512c4
--- /dev/null
+++ b/drivers/tsm/amd/Kconfig
@@ -0,0 +1,12 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config AMD_SEV_TIO_HOST
+	tristate "AMD SEV-TIO host TSM driver"
+	depends on CRYPTO_DEV_CCP_DD && CRYPTO_DEV_SP_PSP
+	depends on PCI_TSM
+	default CRYPTO_DEV_CCP_DD
+	help
+	  Host side PCI TSM backend for AMD SEV-TIO. It sets up IDE streams
+	  and connects, locks and unlocks TDISP capable devices using the
+	  SEV-TIO commands of the PSP, via the ccp driver.
+
+	  If you choose 'M' here, this module will be called sev-tio-host.
diff --git a/drivers/Makefile b/drivers/Makefile
index 4b47155977311..98bed586494f1 100644
--- a/drivers/Makefile
+++ b/drivers/Makefile
@@ -160,6 +160,7 @@ obj-$(CONFIG_RPMSG)		+= rpmsg/
 obj-$(CONFIG_SOUNDWIRE)		+= soundwire/
 
 obj-$(CONFIG_ATTESTATION)	+= attestation/
+obj-$(CONFIG_TSM)		+= tsm/
 
 # Virtualization drivers
 obj-y				+= virt/
diff --git a/drivers/crypto/ccp/Makefile b/drivers/crypto/ccp/Makefile
index 0424e08561ef1..a9626b30044ae 100644
--- a/drivers/crypto/ccp/Makefile
+++ b/drivers/crypto/ccp/Makefile
@@ -16,10 +16,6 @@ ccp-$(CONFIG_CRYPTO_DEV_SP_PSP) += psp-dev.o \
                                    hsti.o \
                                    sfs.o
 
-ifeq ($(CONFIG_PCI_TSM),y)
-ccp-$(CONFIG_CRYPTO_DEV_SP_PSP) += sev-dev-tsm.o sev-dev-tio.o
-endif
-
 obj-$(CONFIG_CRYPTO_DEV_CCP_CRYPTO) += ccp-crypto.o
 ccp-crypto-objs := ccp-crypto-main.o \
 		   ccp-crypto-aes.o \
diff --git a/drivers/tsm/Makefile b/drivers/tsm/Makefile
new file mode 100644
index 0000000000000..dd1a8958874a3
--- /dev/null
+++ b/drivers/tsm/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-y += amd/
diff --git a/drivers/tsm/amd/Makefile b/drivers/tsm/amd/Makefile
new file mode 100644
index 0000000000000..359284a9c8399
--- /dev/null
+++ b/drivers/tsm/amd/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_AMD_SEV_TIO_HOST) += sev-tio-host.o
+sev-tio-host-y := sev-host.o sev-host-psp.o
diff --git a/arch/x86/include/asm/sev.h b/arch/x86/include/asm/sev.h
index e86a4fba7cff1..d5805b88de3a0 100644
--- a/arch/x86/include/asm/sev.h
+++ b/arch/x86/include/asm/sev.h
@@ -687,8 +687,16 @@ static inline void snp_enable_rmpopt(void) {}
 static inline void snp_shutdown(void) {}
 #endif
 
-#if IS_ENABLED(CONFIG_PCI_TSM) && IS_ENABLED(CONFIG_CRYPTO_DEV_SP_PSP)
-/* Exported by ccp, called by KVM when SEV-SNP is initialized and before the PSP is shut down */
+struct device;
+
+/* Exported by ccp: the PSP device */
+struct device *sev_get_device(void);
+
+/*
+ * Exported by the SEV-TIO host module (sev-tio-host), called by KVM when SEV-SNP
+ * is initialized for a guest and before the PSP is shut down.
+ */
+#if IS_REACHABLE(CONFIG_AMD_SEV_TIO_HOST)
 void sev_tio_host_init(void);
 void sev_tio_host_uninit(void);
 #else
diff --git a/drivers/crypto/ccp/sev-dev-tio.h b/drivers/tsm/amd/sev-host.h
similarity index 99%
rename from drivers/crypto/ccp/sev-dev-tio.h
rename to drivers/tsm/amd/sev-host.h
index 5105dee02390e..ea0a53165769d 100644
--- a/drivers/crypto/ccp/sev-dev-tio.h
+++ b/drivers/tsm/amd/sev-host.h
@@ -5,7 +5,7 @@
 #include <linux/pci-tsm.h>
 #include <linux/pci-ide.h>
 #include <linux/tsm.h>
-#include <uapi/linux/psp-sev.h>
+#include <linux/psp-sev.h>
 
 struct sla_addr_t {
 	union {
diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index 327d312a8017b..1a611c40d908d 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -1041,7 +1041,7 @@ int sev_do_cmd(int cmd, void *data, int *psp_ret)
 }
 EXPORT_SYMBOL_GPL(sev_do_cmd);
 
-/* Returns the PSP device, to be the parent of the SEV-TIO host TSM device */
+/* Returns the PSP device, for the SEV-TIO host module to be the parent of the TSM device */
 struct device *sev_get_device(void)
 {
 	struct psp_device *psp = psp_master;
@@ -1051,6 +1051,7 @@ struct device *sev_get_device(void)
 
 	return ((struct sev_device *)psp->sev_data)->dev;
 }
+EXPORT_SYMBOL_GPL(sev_get_device);
 
 static int __sev_init_locked(int *error)
 {
diff --git a/drivers/crypto/ccp/sev-dev-tio.c b/drivers/tsm/amd/sev-host-psp.c
similarity index 99%
rename from drivers/crypto/ccp/sev-dev-tio.c
rename to drivers/tsm/amd/sev-host-psp.c
index 2bd90a2e7d3bc..0db33f5d802e0 100644
--- a/drivers/crypto/ccp/sev-dev-tio.c
+++ b/drivers/tsm/amd/sev-host-psp.c
@@ -11,8 +11,7 @@
 #include <asm/sev-common.h>
 #include <asm/sev.h>
 #include <asm/page.h>
-#include "sev-dev.h"
-#include "sev-dev-tio.h"
+#include "sev-host.h"
 
 #define to_tio_status(dev_data)	\
 		(&tsm_dev_to_tio_host(container_of((dev_data), \
@@ -98,7 +97,7 @@ struct spdm_dobj_hdr_resp {
 	u8 reserved2[5];
 } __packed;
 
-/* Defined in sev-dev-tio.h so sev-dev-tsm.c can read types of blobs */
+/* Defined in sev-host.h so sev-host.c can read types of blobs */
 struct spdm_dobj_hdr_cert;
 struct spdm_dobj_hdr_meas;
 struct spdm_dobj_hdr_report;
diff --git a/drivers/crypto/ccp/sev-dev-tsm.c b/drivers/tsm/amd/sev-host.c
similarity index 94%
rename from drivers/crypto/ccp/sev-dev-tsm.c
rename to drivers/tsm/amd/sev-host.c
index 263682e3ee8a5..9aa9f45838e2e 100644
--- a/drivers/crypto/ccp/sev-dev-tsm.c
+++ b/drivers/tsm/amd/sev-host.c
@@ -9,11 +9,13 @@
 #include <linux/bitfield.h>
 #include <linux/module.h>
 
+#include <linux/psp.h>
+#include <linux/psp-sev.h>
+
 #include <asm/sev-common.h>
 #include <asm/sev.h>
 
-#include "sev-dev.h"
-#include "sev-dev-tio.h"
+#include "sev-host.h"
 
 MODULE_IMPORT_NS("PCI_IDE");
 
@@ -420,7 +422,7 @@ void sev_tio_host_init(void)
 }
 EXPORT_SYMBOL_GPL(sev_tio_host_init);
 
-/* Called by KVM before the PSP is shut down */
+/* Called by KVM before the PSP is shut down and when the module is unloaded */
 void sev_tio_host_uninit(void)
 {
 	struct device *dev = sev_get_device();
@@ -443,3 +445,22 @@ void sev_tio_host_uninit(void)
 	kfree(host);
 }
 EXPORT_SYMBOL_GPL(sev_tio_host_uninit);
+
+static int __init sev_tio_host_mod_init(void)
+{
+	/* SEV-SNP might have been initialized already, KVM will do if not */
+	sev_tio_host_init();
+
+	return 0;
+}
+
+static void __exit sev_tio_host_mod_exit(void)
+{
+	sev_tio_host_uninit();
+}
+
+module_init(sev_tio_host_mod_init);
+module_exit(sev_tio_host_mod_exit);
+
+MODULE_DESCRIPTION("AMD SEV-TIO host TSM driver");
+MODULE_LICENSE("GPL");
diff --git a/MAINTAINERS b/MAINTAINERS
index e1bffcecea65c..4c1c2cf0bbdfc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28545,9 +28545,8 @@ F:	Documentation/ABI/testing/configfs-tsm-report
 F:	Documentation/driver-api/attestation.rst
 F:	Documentation/driver-api/pci/tsm.rst
 F:	drivers/attestation/
-F:	drivers/crypto/ccp/sev-dev-tio.*
-F:	drivers/crypto/ccp/sev-dev-tsm.c
 F:	drivers/pci/tsm.c
+F:	drivers/tsm/
 F:	drivers/virt/coco/tsm-core.c
 F:	include/linux/*tsm*.h
 F:	samples/tsm-mr/
-- 
2.55.0

