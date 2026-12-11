Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985672;
	b=Vwba/Bt6xI/bVgJrZ0VE38zUtow0ZJTfEXO6zxu2LFSAeEKR8Wp8QluoPd20AbBoaQEf
	 T/PjqVDlG9QI7tTrRetA7tnRZlfBnzzWEM/c2zYcRHgP3lv3mU9rcDzyQ2WsQXgOMvgfO
	 sI+V50CcEIjhRPuNHRVOJeZwHmYAiAy4/H9JOhdmyRcWbqKhr2lV8Iu3WEon7XfpbmTLQ
	 BeLhzkW9weTRyA3Xo+YZp2bv1st7LN7WbmzsiLeuB7Ch13yWvfT20hjrEwV8+e3RHh66M
	 GJFeVP2Fn7EVWm/rm5Cum8sGG1w73Wwb05/CZlV01UbGmgtcJu40rKXIuKYobv5ukTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985672;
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
	bh=8szijVkJUHqVNkL0QPFoD6cICrwzTMiqjPk6cwyUjrw=;
	b=KvD0ENZDFiy/oM+MTzgGJhZdEtyI4m0ayvs81sNv6bhQScy+V8gfu43+nwW+vMTttPnk
	 T+4/eXjjVw5c8Y6frvOYSiei4Wq8kYuJSERDTiAUZYt16Z/T9T36hKKPaYx5pEJTFvx1+
	 50n1vXNDxBMWKaHBmFr7iPfLpcz0VTM7OvDFJLunr+e4Yn6Ua+5uFYtre7Dgwe+3qTDMp
	 3NTY25WZujbgyqZgx3dez5So2xwpriQphmL9Zs3lpM3f0TeJUhnab9ydg38DkVZNVMie1
	 Ow2ezZKhPMpsY8l6pbJ4lPmjeGrtx9jTWa4D49z/sF9F8f4TAZ69VXrmXrlBgOgjo1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yvw5IMv2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.55
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012055.outbound.protection.outlook.com [40.107.200.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B4B606A31A;
	Fri, 11 Dec 2026 10:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yvw5IMv2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sAGM9pz9xH+Qo4X1MKxAZysr/MVolkGKVuWBtl1fj/3AnRZVgWZ7p+ys9K+o6YckLAQez2VeynDFzw/HXlPsXLyxzKRqXe1h1cWWXdfhCqyOnEmGttAFmdehEopviDAvywz7ke1Q77K8aIJe/F2WX0QfUlfp6f/QqiKRFdrnjpLyQ3RQRF15MH/2fOxpF0U498c4c7neT4SEJVLpPsjJgoDsTWXKv+kuubOzDX/mPxmDQF9+9ubxn78JnzrBjlwxA1yYaMBU79zA1WfSap6DtFkBxuEHZX1iZD8IGajzQfQ+fM94Bt+Noh6jl1voRG+fwYhOtcELXXCZgjyIpscPAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8szijVkJUHqVNkL0QPFoD6cICrwzTMiqjPk6cwyUjrw=;
 b=mu2ewImKFAOwY3lTL8Quk3WHeSrSQ0iJ7N9ddSzrRlm5xjUqfUVOHIc5hmzZNoyKCAUH7iGYJNhi5l0oy4LLSedJ5hnDHXIC1gwYva0k660OiyufCmumGmhi4a0nvLuuCCrSHItftanHb7phFZn6QTMjfixW5o2MBJ3l3sDUyoJrEZMxw4HLjX1uSfSYcfso7ivm2N2XYAkAzG3G1Qf0pZLEkOu3B8GtCEVKvgnN5O4FyIfPOmXjw+N8coaCK3JVe4Ax6M9ONgGPWUYhfBugafJ7fWGrsge9OpDFlwOClJJMUnFR5WmuvK5k5Uw/qoX12DL0nsxG6MHPwQhLf1N6bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8szijVkJUHqVNkL0QPFoD6cICrwzTMiqjPk6cwyUjrw=;
 b=yvw5IMv2dRsFbZUB/z7j7PbRiYrnBqyLhcvdf+Wyp5t6XmdO+/UAed30ydkpSHIkDRbqi0PvnLHi8oBmV1/l5vyR9q+yd74/gzHa5OvwCOpoDDZsw9XkKDe1TjZyLCJ8+WmIpKkKnV88c3iLdjFm4d8yIhY+HCuy20OWLA2t7rk=
Received: from CY5P221CA0116.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:1f::28)
 by MW3PR12MB4409.namprd12.prod.outlook.com (2603:10b6:303:2d::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 10:40:49 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:930:1f:cafe::9e) by CY5P221CA0116.outlook.office365.com
 (2603:10b6:930:1f::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 10:40:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 10:40:48 +0000
Received: from aiemdee.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 04:40:34 -0600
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
Subject: [PATCH kernel 4/4] crypto/ccp/tio: Move the SEV-TIO host TSM to drivers/attestation/amd/host as a module
Date: Fri, 11 Dec 2026 21:38:13 +1100
Message-ID: <20261211103813.3880585-5-aik@amd.com>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|MW3PR12MB4409:EE_
X-MS-Office365-Filtering-Correlation-Id: fe79c151-e20f-49ca-af31-08df57733882
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|7416014|1800799024|5023799004|11063799006|261009221227099003|261009223027099003|3023799007|22082099003|18002099003|56012099006|261022075727099003|261022105027099003|261102123227099003|261102130727099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FhEqnQLlVisEgJ5uEmBfXYinfmImH3Wnb7fmpn4KaH6Nx7fQVM4lP0dlGIRYkwOP6BAV7Ox2qAa62xMjks3EyNkg5D5CPiEMzm3oTjAkU3mpd+vWp/ZKMBQRCOexz/EHIm2xzr9pM8nz/qG4DOg2GZOe+J3+ABSZqJVn+D9yB8U1bF1z8jgVYJKZXErJyS3FlBm1XMeq6Qk2w4gZzSaYaYSdqrtUvNJWrYmk+llkRL9rta2PLzD6eU6EHNE3LN/sVNel6eG7Y9dS61Z5RwoUqgPy8GOpj0iU5MkeEkT3EznUvc2y8ifqt1KD5klF6Xt19SZDIM4MkimE6LnqaU8mom3Exq698KGtlt6574P7HTgPuHcM7KcB17sSXodRmavnSmU1Y0wnXBAMO8bULWqTmQ0mIi3JNBBh7Ae+AGQrUpPuZ66HVfY2rc89pLlOBy2ZCvjbQoYADWkE7asVjxZoo0T2grUwo9xdxOquiIcvmuqHCFyT91aPQQxH3Bnh0w52sWYKjljR25kXB5LfYphOGN2d/WzLLJ4ujQDS2HImPj1hjyPmyqJ1hqXTmI9O9LQ/F3CcQ2kojVGLUEiXGbur7h6VZkrRZjc18HlSwXyONLI1NURfvVGqgF8iEnWIT3bGsXBl3JrxUzrtbA2GgqjdxnNp/I/tpfO++CBvjBhOmDKs/fQlLFQGqN3H9UvP6tNWRl5L0UVAw1Q4zG3iKWn/aQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(7416014)(1800799024)(5023799004)(11063799006)(261009221227099003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261022075727099003)(261022105027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GwBajopLDLkmI9YmHGJzHRuxX0PPoMAFN2cyBJw5glvzIPuJTUlYJGBCCvnhz6PPA34UlMMvfehEm0Km1nIKMMjYt144obA6LR8lCv/ipz6QGPrKWeGLXK8qEnYFVYruOQiIogUv/rW+zUA+8aIPsXyRAUw1eW6jbAc54sM/COtcbXfg6ROuOQomDLb/D98jVZk1oh0aauqankguw8KSeNYwNZTwkwfZQyiT9/ihLssVb/NWMF0KqsiX7EEjeQM2CBHTdJObWY6NTgUJyq3mqYdeg/QFV1Qg2Gcq/219vd/rMrlcNhx6QQcg3RTxnjaSg+DvmiQWSYcVzea3FIqN6WMS6mK2vEOx53PH05wYZJgJG/1G0tOWs7FMROmMbSJ7VD6pfEmIp5HHsvCBF8HteppSZ1++Lvv1soKDfJ9W/0xZTEtTOi80Lj9vm5MXzaI5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:40:48.9513
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe79c151-e20f-49ca-af31-08df57733882
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4409

Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
as a separate module, sev-tio-host, instead of linking the objects into
ccp. ccp does not know about the TSM anymore.

The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
snp_free_firmware_page() and sev_get_device() which is exported now.
SEV-TIO commands start with the length of the command buffer, ccp uses it
so it does not have to know the structure of every command.

sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
KVM calls them as before. The module also tries to create the TSM device
when it is loaded, and destroys it when it is unloaded. The state of the
host TSM is the driver data of the TSM device, the module finds it there,
it does not keep it in a global.

Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
---
 drivers/attestation/Kconfig                                |  1 +
 drivers/attestation/amd/host/Kconfig                       | 12 ++++++++++
 drivers/attestation/Makefile                               |  1 +
 drivers/attestation/amd/host/Makefile                      |  3 +++
 drivers/crypto/ccp/Makefile                                |  4 ----
 arch/x86/include/asm/sev.h                                 | 12 ++++++++--
 drivers/{crypto/ccp => attestation/amd/host}/sev-dev-tio.h |  2 +-
 drivers/crypto/ccp/sev-dev.h                               |  2 --
 drivers/{crypto/ccp => attestation/amd/host}/sev-dev-tio.c |  1 -
 drivers/{crypto/ccp => attestation/amd/host}/sev-dev-tsm.c | 25 ++++++++++++++++++--
 drivers/crypto/ccp/sev-dev.c                               |  3 ++-
 MAINTAINERS                                                |  2 --
 12 files changed, 53 insertions(+), 15 deletions(-)

diff --git a/drivers/attestation/Kconfig b/drivers/attestation/Kconfig
index 4312acc27fc47..a7b9698a6acd3 100644
--- a/drivers/attestation/Kconfig
+++ b/drivers/attestation/Kconfig
@@ -20,4 +20,5 @@ if ATTESTATION
 source "drivers/attestation/amd/Kconfig"
 source "drivers/attestation/arm/Kconfig"
 source "drivers/attestation/intel/Kconfig"
+source "drivers/attestation/amd/host/Kconfig"
 endif # ATTESTATION
diff --git a/drivers/attestation/amd/host/Kconfig b/drivers/attestation/amd/host/Kconfig
new file mode 100644
index 0000000000000..76040144512c4
--- /dev/null
+++ b/drivers/attestation/amd/host/Kconfig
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
diff --git a/drivers/attestation/Makefile b/drivers/attestation/Makefile
index 2c98a03013f98..c9ec9eb1857ba 100644
--- a/drivers/attestation/Makefile
+++ b/drivers/attestation/Makefile
@@ -7,3 +7,4 @@ obj-$(CONFIG_ATTESTATION) += attestation.o
 obj-$(CONFIG_ATTESTATION_AMD_SEV_GUEST) += amd/
 obj-$(CONFIG_ATTESTATION_ARM_CCA_GUEST) += arm/
 obj-$(CONFIG_ATTESTATION_INTEL_TDX_GUEST) += intel/
+obj-$(CONFIG_AMD_SEV_TIO_HOST) += amd/host/
diff --git a/drivers/attestation/amd/host/Makefile b/drivers/attestation/amd/host/Makefile
new file mode 100644
index 0000000000000..e4ca14e7db23b
--- /dev/null
+++ b/drivers/attestation/amd/host/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_AMD_SEV_TIO_HOST) += sev-tio-host.o
+sev-tio-host-y := sev-dev-tsm.o sev-dev-tio.o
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
diff --git a/arch/x86/include/asm/sev.h b/arch/x86/include/asm/sev.h
index adfdaee4450e2..9523fdc58d4a4 100644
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
 int sev_tio_host_init(void);
 void sev_tio_host_uninit(void);
 #else
diff --git a/drivers/crypto/ccp/sev-dev-tio.h b/drivers/attestation/amd/host/sev-dev-tio.h
similarity index 99%
rename from drivers/crypto/ccp/sev-dev-tio.h
rename to drivers/attestation/amd/host/sev-dev-tio.h
index c00864b211de4..1e4d166bb0d35 100644
--- a/drivers/crypto/ccp/sev-dev-tio.h
+++ b/drivers/attestation/amd/host/sev-dev-tio.h
@@ -5,7 +5,7 @@
 #include <linux/pci-tsm.h>
 #include <linux/pci-ide.h>
 #include <linux/tsm.h>
-#include <uapi/linux/psp-sev.h>
+#include <linux/psp-sev.h>
 
 struct sla_addr_t {
 	union {
diff --git a/drivers/crypto/ccp/sev-dev.h b/drivers/crypto/ccp/sev-dev.h
index affb7a7419156..0b44311c0f1f2 100644
--- a/drivers/crypto/ccp/sev-dev.h
+++ b/drivers/crypto/ccp/sev-dev.h
@@ -75,6 +75,4 @@ void sev_pci_exit(void);
 struct page *snp_alloc_hv_fixed_pages(unsigned int num_2mb_pages);
 void snp_free_hv_fixed_pages(struct page *page);
 
-struct device *sev_get_device(void);
-
 #endif /* __SEV_DEV_H */
diff --git a/drivers/crypto/ccp/sev-dev-tio.c b/drivers/attestation/amd/host/sev-dev-tio.c
similarity index 99%
rename from drivers/crypto/ccp/sev-dev-tio.c
rename to drivers/attestation/amd/host/sev-dev-tio.c
index 3d237a573c421..fe4a1fd26532b 100644
--- a/drivers/crypto/ccp/sev-dev-tio.c
+++ b/drivers/attestation/amd/host/sev-dev-tio.c
@@ -11,7 +11,6 @@
 #include <asm/sev-common.h>
 #include <asm/sev.h>
 #include <asm/page.h>
-#include "sev-dev.h"
 #include "sev-dev-tio.h"
 
 #define to_tio_status(dev_data)	\
diff --git a/drivers/crypto/ccp/sev-dev-tsm.c b/drivers/attestation/amd/host/sev-dev-tsm.c
similarity index 95%
rename from drivers/crypto/ccp/sev-dev-tsm.c
rename to drivers/attestation/amd/host/sev-dev-tsm.c
index 567d0b2a5d2df..5cc5a658533c8 100644
--- a/drivers/crypto/ccp/sev-dev-tsm.c
+++ b/drivers/attestation/amd/host/sev-dev-tsm.c
@@ -9,10 +9,12 @@
 #include <linux/bitfield.h>
 #include <linux/module.h>
 
+#include <linux/psp.h>
+#include <linux/psp-sev.h>
+
 #include <asm/sev-common.h>
 #include <asm/sev.h>
 
-#include "sev-dev.h"
 #include "sev-dev-tio.h"
 
 MODULE_IMPORT_NS("PCI_IDE");
@@ -446,7 +448,7 @@ int sev_tio_host_init(void)
 }
 EXPORT_SYMBOL_GPL(sev_tio_host_init);
 
-/* Called by KVM before the PSP is shut down */
+/* Called by KVM before the PSP is shut down and when the module is unloaded */
 void sev_tio_host_uninit(void)
 {
 	struct device *dev = sev_get_device();
@@ -469,3 +471,22 @@ void sev_tio_host_uninit(void)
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
diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
index 2511d4f3272e6..58b28db87fc6a 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -1036,7 +1036,7 @@ int sev_do_cmd(int cmd, void *data, int *psp_ret)
 }
 EXPORT_SYMBOL_GPL(sev_do_cmd);
 
-/* Returns the PSP device, to be the parent of the SEV-TIO host TSM device */
+/* Returns the PSP device, for the SEV-TIO host module to be the parent of the TSM device */
 struct device *sev_get_device(void)
 {
 	struct psp_device *psp = psp_master;
@@ -1046,6 +1046,7 @@ struct device *sev_get_device(void)
 
 	return ((struct sev_device *)psp->sev_data)->dev;
 }
+EXPORT_SYMBOL_GPL(sev_get_device);
 
 static int __sev_init_locked(int *error)
 {
diff --git a/MAINTAINERS b/MAINTAINERS
index 77e76b130b761..c369d430fb770 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28551,8 +28551,6 @@ F:	Documentation/ABI/testing/configfs-tsm-report
 F:	Documentation/driver-api/attestation.rst
 F:	Documentation/driver-api/pci/tsm.rst
 F:	drivers/attestation/
-F:	drivers/crypto/ccp/sev-dev-tio.*
-F:	drivers/crypto/ccp/sev-dev-tsm.c
 F:	drivers/pci/tsm.c
 F:	drivers/virt/coco/tsm-core.c
 F:	include/linux/*tsm*.h
-- 
2.55.0

