Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797884691;
	b=jNbZV5/nFMIZINF330yitkMDP6p/QxJC/fvI6nMnw+CkAY+CUmFN2TDvj+LTcZ10uw+T
	 ONkD6XGGoID64Q8TqAOaINH9ZwKM65AVTh0VKq+/NnQtTApHid9Y8FxPTPwl7BuWr3q2C
	 xc7/NEQQ4E87MpiQT+uM9fbq3vCRhbReqo6l6jZcf0bQC9Ij2HNeDy5f9cNRCjaru3BLL
	 7/LKTO0kJWzL8C6J3aDOoLjQjlcCt54DTq7u2H5WTHBxxixKJATZFcVPpXfTtPfK7qkFe
	 R3znHudnZGNcmI2P6MfiJ5L8VYWXuIe8hkf6Ui8/lvdRCDK7TqEsAeVky7zDj6vSjyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884691;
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
	bh=kt5nFWngHkmhzkQcx3OFJ0JXSZ4dcy2YDSvyjymiKQk=;
	b=h+QliOdujanLs9bJA/zl4HubOLgvoeums1iK/lFYCE5GYE0vVZ/9m5rKEvjf7UhhCVZX
	 B3ghlWHvoyxzg8U9rl1ONHVaDLqOer38vgfn9Y5quX8foAUrGt7p59VAIG44l9vAtOYnz
	 ybqd6t2TScw13fECNiB2yi2QN67tOjyGxfSrN/WEtEaBw3fmXXhMqox7VwSdH5CxTgcnL
	 fhPbixsSHpn0OuOWLjsMq1vXoQhK8t39u7kbTYSaWvDM8az2rLv57SHQ6TQ9FpxLu2gu0
	 /HLByGzPzdzKV6Y81VwCgR70pKGfFQnEMxwgeo/DyNi9Xo//NQ6AmDKIOYXCkZxfLOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4brAb9N+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.17
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011017.outbound.protection.outlook.com [52.101.62.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CD5606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 20:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4brAb9N+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OIO8nuRgrCZIBqRiaiXD3jI8dnya+XJW5pbr78Iiz5dYZJmpU+lZY3d5ynx6+XjLhEEoEVTngHfr+IIsdlV9fnwQykdsHN+akfr9duHE1Tx/8c0d8LHXiASKDs/zHvigDq6R/33olV675AvyFot9wMAcPBfGnFkTzWTyl/5ptJxK4tf8FfqYxlA+sEEwcJEqMV6hxb2TCkghbzTBZCQhGlv7fPpT2jD2hJJe0lhKcVV380H9JcnvqY/3oAhkdVzDRAKYzzrC0s8ofA2HhU2TLeuWluK3LEFmfqRoHpZnzli9oNMmAfn8jP1ZfREZllXpGZkhsMnulxWOT0wirBHjHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kt5nFWngHkmhzkQcx3OFJ0JXSZ4dcy2YDSvyjymiKQk=;
 b=Wz8h7L+rBsejd0WpopvNltVGiBjlt5O3UNelOFC4Vn4IQcHlFkg28Q05fwb9Mp4nxVnxuSbPfbUoNa1chCTCtNyb1n8hjH2tk1JD5Xcs1zgcUsKCIKGsZouBh0jZEWaAy1JQWHDbIZIs+mlhvA+rxGM8FAGt3T8Un+nYUbwoMrrdBoi4cP/8QicctEmY4Tip7eJRSo4+92ewVTL9LedK+UpolSEVCAHOLNpb20yuzaNpfX2Gkkm6NVR1ra4IaRApEmZq9ZoBhaTND0yj+HUYEHeSpGK47H+5nk+DXc373fLT7RN2skxeQcmdXbNAAH+YdbzzyBJw5qNtA+WjzIx3fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kt5nFWngHkmhzkQcx3OFJ0JXSZ4dcy2YDSvyjymiKQk=;
 b=4brAb9N+G3d7zI/3vpVuSoNcO0E93P5z65WwbyeSVM7Kvw5Sl5Yase1wYiWEVD8f6C8u1uD1nMxzgwtRStVR3teQvQVEbqns+tgzvAetJGSGrCio1dzE6WsT9nEN/n/+1y5Y/kfnVoRFxgJkcIIbFRfJlNhuOqc94+E7hkfTPuw=
Received: from CH0PR03CA0281.namprd03.prod.outlook.com (2603:10b6:610:e6::16)
 by MW6PR12MB7071.namprd12.prod.outlook.com (2603:10b6:303:238::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 20:24:43 +0000
Received: from BL2PEPF000352CA.namprd02.prod.outlook.com
 (2603:10b6:610:e6:cafe::29) by CH0PR03CA0281.outlook.office365.com
 (2603:10b6:610:e6::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 20:24:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL2PEPF000352CA.mail.protection.outlook.com (10.167.249.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 20:24:43 +0000
Received: from vivian-PowerEdge-R740.amd.com (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 21 Dec 2026 14:24:42 -0600
From: Ying Li <yingli12@amd.com>
To: <linux-crypto@vger.kernel.org>, Rijo Thomas <Rijo-john.Thomas@amd.com>,
	Mario Limoncillo <Mario.Limonciello@amd.com>, Alex Deucher
	<Alexander.Deucher@amd.com>
CC: Tong Qiu <Tong.Qiu@amd.com>, Richard Liang <Richardqi.Liang@amd.com>,
	"YING LI" <yingli12@amd.com>
Subject: [PATCH 1/1] Add drivers/crypto/sae support
Date: Mon, 21 Dec 2026 15:24:26 -0500
Message-ID: <20261221202426.3881130-2-yingli12@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221202426.3881130-1-yingli12@amd.com>
References: <20261221202426.3881130-1-yingli12@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CA:EE_|MW6PR12MB7071:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e1fa05e-43ff-4d0b-7097-08df5fa0728b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|20052099010|10067099003|261009223027099003|261026135527099003|261022115727099003|261022113327099003|261009221227099003|261021123027099003|261021121427099003|261022105027099003|261021133027099003|261009220027099003|261009223327099003|261026140227099003|261102130727099003|261102123227099003|261021135927099003|261021130227099003|261026130827099003|261026121527099003|261009221727099003|261028144727099003|261022075727099003|6133799003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	Y85U+NjwlKxVFPneay0j0a+7R+4x3NDQIQP9/xVEvydRvkP+VCva2Zoea++yvI4w9ss6hVgNMx+bmQCsF5vPTN51+hgzZcFCdwVhOTgeRTylImc2xQAWpAUoHMF7NAhaR/LXosl4Spl5eVkb3zbiZ4kx0qLELSy2LzMy5Eh1o39lnnmDFXeMf71uj1gjPrOxIMkSZsl8m9m/RzF/cxGvGVyc/0cEK/PlpceTx1TTxZwcCpj5DydcW+Ypa+RyJEx++bxvm0sEFqvYZN1PMMji8SnamFTPMj6oigL2vKsW8JpNDWxlFXPKSxCX85ENE41f0ftJp4PFA8LjX1+SGt/sYiy1fGKMV7PVxh28zm5ae7+pbU1juxZl5eM4lU+UL0oQGfDFWghdFgELQ71BzjDrj6ThPacHoN1psdSpIArGUON0oUqEmjaTtYecFxJw5QpOk8o5RBO8/C1PUzw1+HqGSCLREx/2Z0vswSS1+3bVPL2YDaWS0wX8zE852OO6OER0EtlP90U1ijqp45bdsFvzHbZdjA08QmuoCLfFLn30kd4FgdmKtsUjAquxro0Rjm4CVjtU8I1MT/VBQ3sUgq/FizMJqkc/6BKXCfPR+BcLgvNc3ElQ7a3oZqVqYIuyL18sf1lBXUhLYiYltjQfsjdCTY86KXRpaP5xWykMcUqry2Ty207Z2WQ+XHJFp85YysHPoiw/NsJOugRbMM/oNwDe1w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(20052099010)(10067099003)(261009223027099003)(261026135527099003)(261022115727099003)(261022113327099003)(261009221227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261021133027099003)(261009220027099003)(261009223327099003)(261026140227099003)(261102130727099003)(261102123227099003)(261021135927099003)(261021130227099003)(261026130827099003)(261026121527099003)(261009221727099003)(261028144727099003)(261022075727099003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uX/eA6NyHzn1BoifBx2fU3KeEujRwY2FLperDND5wJsEq1qMbQZFxA8o2qdxTPoH/VcNCnVfDIQAU5rDy/+azJJlxnbDEoN0Uloo1srUR0UV0k9w0vbaPjp440jzGTRCdL1PjCZdapU1T7MWLXblmeOk8Vz/5oTvwa56KzuCjSFaFY4NhMiWUMmI4uqwlFCPL1NUFegaeJhtyFvq/l0DvUf+PxeeAhaHVbizt6UwSgPNIKALPm+deeV9rchH9/cdCgqv90ologd/hvGfljZjBGsURM5F5lKZ+HikH+U0pdueH2PYGciEnB9haMuiemXtzy0S0kAi6dVBK32jSya8pdfD7ngWVDFM687RC1rY+VICzEDDmNfhQQLCr3Jg73l32E0lLwXchL/Ag2phwkp/TLuQhyjtay5jT+4BMP16W8cqdMHHcROCvHtgPJnDuVgj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 20:24:43.0597
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e1fa05e-43ff-4d0b-7097-08df5fa0728b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7071

---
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

diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
index 0189dfdcbbe1..599cd8e57a81 100644
--- a/drivers/crypto/Kconfig
+++ b/drivers/crypto/Kconfig
@@ -830,5 +830,6 @@ source "drivers/crypto/aspeed/Kconfig"
 source "drivers/crypto/starfive/Kconfig"
 source "drivers/crypto/inside-secure/eip93/Kconfig"
 source "drivers/crypto/ti/Kconfig"
+source "drivers/crypto/sae/Kconfig"
 
 endif # CRYPTO_HW
diff --git a/drivers/crypto/sae/Kconfig b/drivers/crypto/sae/Kconfig
new file mode 100644
index 000000000000..162ed70cb6c7
--- /dev/null
+++ b/drivers/crypto/sae/Kconfig
@@ -0,0 +1,11 @@
+config CRYPTO_DEV_SAE
+	tristate "Support for SAE storage acceleration engine"
+	depends on CRYPTO && PCI
+	help
+	  Enable support for the SAE PCI-based storage acceleration 
+	  engine. This driver registers the hardware with the
+	  Linux Crypto API and allows supported zstd decompression
+	  operations to be offloaded from the CPU to the accelerator.
+	  If built as a module, the driver will be compiled as
+	  amdsae.ko and can be loaded dynamically when the hardware
+	  is present in the system.
diff --git a/drivers/crypto/sae/Makefile b/drivers/crypto/sae/Makefile
new file mode 100644
index 000000000000..47b337d93ecf
--- /dev/null
+++ b/drivers/crypto/sae/Makefile
@@ -0,0 +1,32 @@
+#
+# Makefile for the SAE driver
+#
+
+KDIR ?= $(shell uname -r)
+
+ccflags-y += -I$(src)/inc
+
+obj-m += amdsae.o
+amdsae-y := src/amdsae_drv.o src/amdsae_fops.o src/amdsae_ioctl.o src/amdsae_mmap.o src/amdsae_fw.o \
+		src/amdsae_pmfw_if.o src/amdsae_sysfs.o
+
+KBUILD ?= /lib/modules/$(KDIR)/build
+
+PWD := $(shell pwd)
+
+# Build both the kernel module and userspace applications by default
+all: kmd
+
+# Build the kernel module
+kmd:
+	$(MAKE) -C $(KBUILD) M=$(PWD) modules
+
+# Keep the previous target name available for compatibility
+kernel_module: kmd
+
+
+# Clean both kernel module and user-space artifacts
+clean:
+	$(MAKE) -C $(KBUILD) M=$(PWD) clean
+
+.PHONY: all kmd kernel_module app clean
diff --git a/drivers/crypto/sae/README.md b/drivers/crypto/sae/README.md
new file mode 100644
index 000000000000..9491cfdcaefb
--- /dev/null
+++ b/drivers/crypto/sae/README.md
@@ -0,0 +1,184 @@
+# Amdsae
+
+## Configure
+From the Linux kernel source root, run:
+
+```sh
+make menuconfig
+```
+
+Under `Device Drivers` > `Hardware crypto devices`, select `Support for SAEv2 storage acceleration engine`.
+Choose `M` to build `amdsae.ko` as a module or `Y` to build it in.
+The option requires `CRYPTO` and `PCI` support.
+
+## Build
+In the root of kernel source tree (linux), then run:
+
+```sh
+make all
+```
+
+`make` is equivalent to `make all`. Build only the kernel module with:
+
+```sh
+make kmd
+```
+
+For another kernel, set `KDIR` to its build directory:
+
+```sh
+make KDIR=<kernel-release>
+```
+
+Build the userspace applications listed in `APP_TARGETS` (currently
+`test_dae`) with:
+
+```sh
+make app
+```
+
+You can also build `test_dae` directly. Run it with a Zstandard input file
+after loading the driver:
+
+```sh
+./test_dae <input.zst>
+```
+
+### Parameter List
+|Parameter|Usage|
+|---------|-----|
+|`fw_load_type`|Firmware load method (-1, 0, 1, default: -1)|
+|`max_dpm_level`|Maximum DPM level (0..7, default: 0)
+
+#### Usage Example
+- Set when loading the driver
+`insmod amdse.ko max_dpm_level=7`
+- Changing in Runtime
+`echo 7 | sudo tee /sys/module/amdsae/parameters/max_dpm_level`
+
+### Debugfs Entries
+|Entry|Usage|
+|----|------|
+|`daeclk`|DAE clock frequency|
+|`hclk`|HCLK frequency|
+|`lclk`|LCLK frequency|
+
+#### Usage Example
+`sudo cat /sys/kernel/debug/amdsae/hclk`
+
+### GRUB
+Add parameters to `GRUB_CMDLINE_LINUX_DEFAULT` in `/etc/default/grub`, using
+the module name prefix. Example:
+
+```text
+GRUB_CMDLINE_LINUX_DEFAULT="... amdsae.max_dpm_level=7"
+```
+
+Regenerate the GRUB configuration (for example, `sudo update-grub` on Ubuntu
+or Debian) and reboot. The settings apply when the module loads during boot.
+
+### Loading the Module
+Pass parameters when loading the module. Boolean values may be `true`/`false`
+or `1`/`0`:
+
+```sh
+sudo modprobe amdsae max_dpm_level=7
+```
+or
+```sh
+sudo insmod ./amdsae.ko max_dpm_level=7
+```
+
+### Persistent Settings with modprobe.d
+To apply parameters every time the module is loaded, add an `options` line to
+`/etc/modprobe.d/amdsae.conf`. The format is
+`options <module> <param>=<value> [<param>=<value> ...]`. Example:
+
+```text
+# /etc/modprobe.d/amdsae.conf
+options amdsae max_dpm_level=7 fw_load_type=-1
+```
+
+Create the file with:
+
+```sh
+echo "options amdsae max_dpm_level=7 fw_load_type=-1" | sudo tee /etc/modprobe.d/amdsae.conf
+```
+
+The options are used by `modprobe` and by automatic loading at boot; `insmod`
+ignores this file. Parameters given on the `modprobe` command line override
+the values in the file. If the module is loaded from the initramfs, regenerate
+it (for example, `sudo update-initramfs -u` on Ubuntu or Debian).
+
+Reload the module and verify the values:
+
+```sh
+sudo modprobe -r amdsae
+sudo modprobe amdsae
+cat /sys/module/amdsae/parameters/max_dpm_level
+cat /sys/module/amdsae/parameters/fw_load_type
+```
+
+# How to use DAE buffer from user space
+
+This document describes how user space and the `amdsae` driver share memory for
+Zstandard decompression (`AMDSAE_DAE_JOB`).
+
+## Usage
+
+User space does **not** manage separate source and destination buffers.
+
+1. User space allocates **one large buffer** (the "DAE buffer").
+2. User space copies the compressed frame into it and fills only the **source**
+   range: `SrcOffset` and `SrcSize`.
+3. The kernel **calculates the destination offset** from the source range, runs
+   the job, and writes back `DstOffset` and `DstSize`.
+4. User space reads the decompressed data at `DaeBufPtr + DstOffset`, length
+   `DstSize`.
+5. DstOffset and DstSize are only valid when return Status is 0
+
+```
+ DaeBufPtr                                                  DaeBufPtr + DaeBufSize
+ |                                                                            |
+ +--------------------+-----+-------------------------------------------------+
+ | compressed frame   | pad |  destination (decompressed output)              |
+ | SrcOffset..+SrcSize|     |  DstOffset .. DaeBufSize                        |
+ +--------------------+-----+-------------------------------------------------+
+ ^                          ^
+ SrcOffset (user)           DstOffset = ALIGN(SrcOffset + SrcSize, N)  (kernel)
+```
+
+The destination capacity is everything from `DstOffset` to the end of the
+buffer. The actual decompressed length is returned in `DstSize`.
+
+## `SAE_DAE_JOB` (see [inc/amdsae.h](inc/amdsae.h))
+
+| Field        | Direction | Meaning                                                     |
+|--------------|-----------|-------------------------------------------------------------|
+| `DaeBufPtr`  | in        | Start of the big buffer in the process address space        |
+| `DaeBufSize` | in        | Size of the big buffer                                      |
+| `SrcOffset`  | in        | Offset of the compressed data inside the buffer             |
+| `SrcSize`    | in        | Size of the compressed data                                 |
+| `DstOffset`  | **out**   | Set by the kernel: `ALIGN(SrcOffset + SrcSize, N)`          |
+| `DstSize`    | **out**   | Set by the kernel: actual decompressed size                 |
+| `Status`     | out       | SAE command status                                          |
+
+Input values of `DstOffset` / `DstSize` are ignored (the client zeroes them).
+
+## Destination offset calculation (kernel)
+
+```c
+DstOffset   = ALIGN(SrcOffset + SrcSize, N);   /* N = 512 (CMA) or 4096 (DMA) */
+if (DstOffset >= DaeBufSize)
+        return -EINVAL;                        /* no room for output */
+dst_capacity = DaeBufSize - DstOffset;         /* must be 512-byte aligned */
+```
+
+Both paths validate that:
+
+- the source range lies inside `[0, DaeBufSize)`,
+- the destination range lies inside `[0, DaeBufSize)`,
+- source and destination do not overlap (guaranteed by the alignment formula).
+
+After the job completes the kernel checks `uncompressed_size <= dst_capacity`
+(otherwise `-EOVERFLOW`), then returns `DstSize = uncompressed_size`.
diff --git a/drivers/crypto/sae/inc/amdsae.h b/drivers/crypto/sae/inc/amdsae.h
new file mode 100644
index 000000000000..a65466b244e7
--- /dev/null
+++ b/drivers/crypto/sae/inc/amdsae.h
@@ -0,0 +1,193 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+#ifndef AMDSAE_DRV_H
+#define AMDSAE_DRV_H
+
+#ifdef __KERNEL__
+#include <linux/module.h>
+#include <linux/pci.h>
+#include <linux/fs.h>
+#include <linux/mutex.h>
+#include <linux/ioctl.h>
+#include <linux/version.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/cdev.h>
+#include <linux/uaccess.h>
+#include <linux/proc_fs.h>
+#include <linux/seq_file.h>
+#include <linux/debugfs.h>
+#include <linux/types.h>
+#include <linux/firmware.h>
+#include <linux/slab.h>
+#include <linux/align.h>
+#include <linux/dma-mapping.h>
+#include <linux/iopoll.h>
+#include <linux/sizes.h>
+#include <linux/bitops.h>
+#include <linux/poll.h>
+#include <linux/mm.h>
+#include <linux/vmalloc.h>
+#include <linux/device.h>
+#include <amdsae_service.h>
+
+#include "amdsae_aspmbox.h"
+
+#if __has_include(<asm/amd_smn.h>)
+#include <asm/amd_smn.h> // kernels where SMN helpers are declared here
+#elif __has_include(<asm/amd/node.h>)
+#include <asm/amd/node.h> // kernels after the amd_node refactor
+#elif __has_include(<asm/amd_nb.h>)
+#include <asm/amd_nb.h> // older kernels
+#elif __has_include(<asm/amd.h>)
+#include <asm/amd.h>
+#else
+#warning "No AMD SMN header found; build may fail on this kernel."
+#endif
+
+// from: chip_offset_byte.h
+#define mmgmc_sae__addressblock_0x10000000_lscreg_saesys_sae_control 0x5804068
+#define mmgmc_sae__addressblock_0x10000000_lscreg_saesys_sae_status 0x580406C
+// from: mm__address.h
+#define mm__gmc_sae__lscreg_mailbox1_in_message_low__address         0x5701000
+#define mm__gmc_sae__lscreg_mailbox1_in_message_high__address        0x5701004
+#define mm__gmc_sae__lscreg_mailbox1_in_message_valid__address       0x5701008
+#define mm__gmc_sae__lscreg_mailbox1_out_message_valid__address      0x5701018
+#define mm__gmc_sae__lscreg_mailbox1_out_message_low__address        0x5701010
+#define mm__gmc_sae__lscreg_mailbox1_out_message_high__address       0x5701014
+
+struct amdsae_dev {
+	int irq;
+	struct mutex file_lock;
+
+	dev_t devno;
+	struct cdev cdev;
+	struct class *class;
+	struct device *device;
+	bool irq_allocated;
+	bool sae_initialized;
+	void *kernel_buffer;
+	unsigned long buffer_size;
+
+	void *dae_buf_vaddr;
+	dma_addr_t dae_buf_paddr;
+	size_t dae_buf_size;
+	unsigned long dae_slot_map;	/* bit per AMDSAE_DAE_SLOTS slot in use */
+	void *cmd_buf_vaddr;
+	dma_addr_t cmd_buf_paddr;
+	size_t cmd_buf_size;
+	struct dentry *dbg_dir;
+	u64 uncompress_nsec;
+	u64 uncompress_bytes;
+	u64 uncompress_count;
+	u64 compressed_bytes;
+
+	void __iomem *mmio_base;
+	void __iomem *regbar_base;	/* BAR2/REGBAR; front-door mailbox lives here */
+	resource_size_t bar0_start;
+	resource_size_t bar0_len;
+	resource_size_t bar2_start;
+	resource_size_t bar2_len;
+
+	void *fw_buf_raw;
+	void *fw_buf_aligned;
+	size_t firmware_size; // Track size of loaded firmware
+	int fw_load_type;
+	struct pci_saved_state *pci_state;	/* config space saved at power down */
+	struct pci_dev *pdev;
+	struct pci_driver *driver;
+	int device_id;
+	char name[32];
+};
+
+/*
+ * Per-open-file state. Each opener owns one AMDSAE_DAE_SLOT_SIZE slot of the
+ * DAE buffer for its lifetime; @slot/@slot_off are fixed at open. The command
+ * DMA workspace is device-owned.
+ * The mapping fields are protected by @lock; never held across user access.
+ */
+struct amdsae_file {
+	struct amdsae_dev *priv;
+	unsigned int slot;
+	size_t slot_off;	/* byte offset of this file's slot in the DAE buffer */
+	spinlock_t lock;
+	void *uaddr;	/* user VA of this file's mapping, NULL if unmapped */
+	size_t size;	/* size of that mapping */
+};
+
+int amdsae_frontdoor_load_fw(struct pci_dev *pdev, struct amdsae_dev *priv);
+int init_amdsae_sysfs(struct amdsae_dev *priv);
+void exit_amdsae_sysfs(struct amdsae_dev *priv);
+int amdsae_send_command(struct amdsae_dev *priv, PSAE_COMMAND_DESCRIPTOR pCmd,
+			u64 *delta_ns);
+int send_dae_job(struct file *file, unsigned long arg);
+int amdsae_mmap(struct file *file, struct vm_area_struct *vma);
+
+extern struct amdsae_dev *g_amdsae_dev;
+extern const struct file_operations amdsae_fops;
+
+// Define vendor and device IDs for the AMDSAE device
+#define VENDOR_ID 0x1022
+#define DEVICE_ID_SAE 0x1B28
+
+extern bool enable_power_on(void);
+extern bool enable_power_gating(void);
+extern int init_device(struct amdsae_dev *priv);
+
+/*
+ * Front-door FW-load mailbox layout (command IDs, status codes, register
+ * offsets and the COMMAND/STATUS bitfield union) lives in amdsae_aspmbox.h,
+ * included above. It follows spec section 6 (two-register interface).
+ */
+
+#define PCI_SMN_INDEX 0x60
+#define PCI_SMN_DATA 0x64
+
+#else /* __KERNEL__ */
+#include <stdint.h>
+#endif /* __KERNEL__ */
+
+/* IOCTL commands */
+#define AMDSAE_IOC_MAGIC 'p'
+#define AMDSAE_DAE_JOB _IOWR(AMDSAE_IOC_MAGIC, 17, SAE_DAE_JOB)
+#define AMDSAE_JOB_OFFSET 16
+
+#define DRIVER_NAME "amdsae"
+#define AMDSAE_DAE_BUF_SIZE (256ULL*1024*1024)
+/* Max concurrent openers; each maps and uses only its own slot. */
+#define AMDSAE_DAE_SLOTS 2
+#define AMDSAE_DAE_SLOT_SIZE (AMDSAE_DAE_BUF_SIZE / AMDSAE_DAE_SLOTS)
+/* User-to-driver request for one DAE transfer within the mapped buffer. */
+typedef struct _SAE_DAE_JOB
+{
+    void *DaeBufPtr;
+    __u64 DaeBufSize;
+    __u64 SrcOffset;
+    __u64 SrcSize;
+    __u64 DstOffset;
+    __u64 DstSize;           /* capacity on input; actual size on return */
+    __u32 Status;            /* SAE command status returned by the driver */
+} SAE_DAE_JOB, *PSAE_DAE_JOB;
+
+#endif /* AMDSAE_DRV_H */
diff --git a/drivers/crypto/sae/inc/amdsae_aspmbox.h b/drivers/crypto/sae/inc/amdsae_aspmbox.h
new file mode 100644
index 000000000000..b60b0213d2e5
--- /dev/null
+++ b/drivers/crypto/sae/inc/amdsae_aspmbox.h
@@ -0,0 +1,98 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+#ifndef AMDSAE_ASPMBOX_H
+#define AMDSAE_ASPMBOX_H
+
+#include <linux/types.h>
+#include <linux/sizes.h>
+
+/* Mailbox register pair sits at (extended REGBAR + 1 KiB). */
+#define SAE_MBOX_OFFSET	SZ_1K		/* from start of ext. REGBAR */
+#define SAE_MBOX_CMD		0x00		/* COMMAND (w) / STATUS (r) */
+#define SAE_MBOX_ADDR_HI	0x04		/* ADDR_HI (w) */
+#define SAE_MBOX_SIZE		0x08		/* total bytes mapped */
+
+/* Extended REGBAR offset for SAE (Table 10).
+ * REGBAR is BAR2/3; mailbox = REGBAR + SAE_EXT_REGBAR + SAE_MBOX_OFFSET.
+ */
+#define SAE_EXT_REGBAR	SZ_2M
+
+/* FW transfer-buffer constraints */
+#define SAE_FW_BUF_ALIGN	SZ_64K		/* GPA must be 64K-aligned */
+#define SAE_FW_SIZE_UNIT	SZ_4K		/* CMD.SIZE counts in 4K */
+/* SIZE is a 12-bit field counting 4K units, so the largest encodable
+ * transfer is 0xFFF * 4K (= 16M - 4K). A full SZ_16M would set SIZE to
+ * 0x1000 and overflow the field, so cap at the largest encodable value.
+ */
+#define SAE_FW_MAX_XFER	(0xFFFu * SZ_4K)
+
+/* Command IDs (CMD.COMMAND is 3 bits, max 8 IDs). */
+enum sae_cmd_id {
+	SAE_CMD_FW_LOAD = 0x1,
+};
+
+/* STATUS[7:0] = error code; STATUS[15:8] = sub-image idx (bundles). */
+enum sae_fw_status {
+	SAE_OK		= 0x00,
+	SAE_ERR_INV_CMD	= 0x01,
+	SAE_ERR_INV_BUF	= 0x02,
+	SAE_ERR_DEVICE	= 0x03,
+	SAE_ERR_FW_IMG	= 0x04,
+};
+
+/* READY semantics:
+ *   READY=1  -> ASP idle/ready for new command, or command is complete.
+ *   READY=0  -> ASP is processing.
+ * Host writes READY=0 to kick off, then polls for READY=1.
+ */
+#define SAE_READY_IDLE	1
+#define SAE_READY_BUSY	0
+
+/* COMMAND/STATUS register: write view = command, read view = status. */
+union sae_cmd {
+	struct {
+		u32 size	: 12;	/* [11:0]  bytes >> 12       */
+		u32 addr_lo_16h	: 16;	/* [27:12] GPA bits[31:16]   */
+		u32 command	: 3;	/* [30:28] enum sae_cmd_id */
+		u32 ready	: 1;	/* [31]    write 0 to kick   */
+	} w;
+	struct {
+		u32 status	: 16;	/* [15:0]  enum sae_fw_status (+ sub-image) */
+		u32 rsvd	: 15;	/* [30:16] */
+		u32 ready	: 1;	/* [31]    1 = done */
+	} r;
+	u32 u32;
+};
+
+static inline u32 sae_size_field(size_t bytes)
+{
+	return (u32)(bytes / SAE_FW_SIZE_UNIT);
+}
+
+static inline u32 sae_addr_lo_16h(dma_addr_t gpa)
+{
+	return (u32)((lower_32_bits(gpa) >> 16) & 0xFFFF);
+}
+
+#endif /* AMDSAE_ASPMBOX_H */
diff --git a/drivers/crypto/sae/inc/amdsae_pmfw_if.h b/drivers/crypto/sae/inc/amdsae_pmfw_if.h
new file mode 100644
index 000000000000..151d8483f572
--- /dev/null
+++ b/drivers/crypto/sae/inc/amdsae_pmfw_if.h
@@ -0,0 +1,148 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+#pragma once
+#include "amdsae.h"
+#include <linux/mutex.h>
+#include <linux/types.h>
+
+/* definition from msg_if.h */
+// SAE Driver
+#define mmSAE_MSG_REG       mmMP1_C2PMSG_140
+#define mmSAE_RESP_REG      mmMP1_C2PMSG_141
+#define mmSAE_ARG_REG       mmMP1_C2PMSG_142
+#ifndef mmMP1_PUB_SCRATCH0_alt_1
+#define mmMP1_PUB_SCRATCH0_alt_1	0x03B10050
+#endif
+
+#define SAESMC_Result_OK                    0x01 ///< Message Response OK
+#define SAESMC_Result_Failed                0xFF ///< Message Response Failed
+#define SAESMC_Result_UnknownCmd            0xFE ///< Message Response Unknown Command
+#define SAESMC_Result_CmdRejectedPrereq     0xFD ///< Message Response Failed Prerequisite
+#define SAESMC_Result_CmdRejectedBusy       0xFC ///< Message Response Rejected due to PMFW is busy. Sender should retry sending this message
+#define SAESMC_Result_InvalidArgument       0xFB ///< Message Response Fail due to invalid argument
+
+#define SAESMC_MSG_TestMessage              0x1 ///< To check if PMFW is alive and responding. Requirement specified by PMFW team
+#define SAESMC_MSG_GetPmfwVersion           0x2 ///< Get PMFW version
+#define SAESMC_MSG_SetSoftMinSae            0x3 ///< Set soft min by target frequency (see @ref SAESMC_MSG_SetSoftMinSae_In_t); no return argument
+#define SAESMC_MSG_QuerySaeclkDpmFreq       0x7 ///< Query table frequency for slice + DPM level (see @ref SAESMC_MSG_QuerySaeclkDpmFreq_In_t)
+#define SAESMC_Message_Count                0x8 ///< Total number of SAE messages
+
+#define SAESMC_MSG_GetCurrentSaeFreq        0x4 ///< Get current SAECLK frequency; see @ref SAESMC_MSG_GetCurrentSaeFreq_In_u
+#define SAESMC_MSG_TurnOnSae                0x5 ///< Turn on all SAE clocks (DAECLK/HCLK/LCLK) at DPM0; argument dword MBZ
+#define SAESMC_MSG_TurnOffSae               0x6 ///< Turn off SAE slice(s); argument = slice bitmask (bits 0..2 = DAECLK/HCLK/LCLK)
+typedef enum {
+  SAESMC_DAECLK = 0, ///< DAECLK slice (PMFW @c SAECLK1)
+  SAESMC_HCLK   = 1, ///< HCLK slice   (PMFW @c SAECLK2)
+  SAESMC_LCLK   = 2, ///< LCLK slice   (PMFW @c SAECLK3)
+} SAESMC_SaeClkSlice_e;
+
+typedef struct {
+  u32 targetFreqMhz : 16; ///< Requested frequency (MHz) for @a clkSliceId
+  u32 clkSliceId    : 8;  ///< @ref SAESMC_SaeClkSlice_e (bits [23:16])
+  u32 reserved      : 8;  ///< Must be zero (MBZ)
+} SAESMC_MSG_SetSoftMinSae_In_t;
+
+typedef struct {
+  u32 mbz         : 16; ///< Ignored by PMFW (set to 0)
+  u32 clkSliceId  : 8;  ///< @ref SAESMC_SaeClkSlice_e (bits [23:16])
+  u32 reserved    : 8;  ///< Must be zero (MBZ)
+} SAESMC_MSG_GetCurrentSaeFreq_In_t;
+
+
+typedef struct {
+  u32 currentFreqMhz : 16; ///< Rounded running frequency (MHz)
+  u32 mbz            : 16; ///< Zero
+} SAESMC_MSG_GetCurrentSaeFreq_Out_t;
+
+typedef union {
+  u32 val;
+  SAESMC_MSG_GetCurrentSaeFreq_Out_t f;
+} SAESMC_MSG_GetCurrentSaeFreq_Out_u;
+
+typedef struct {
+  u32 mbzLow16    : 16; ///< Must be zero (MBZ)
+  u32 clkSliceId  : 8;  ///< @ref SAESMC_SaeClkSlice_e (bits [23:16])
+  u32 dpmLevel    : 4;  ///< DPM row index (bits [27:24]; PMFW clamps to @c MaxLevel[slice])
+  u32 reservedHi  : 4;  ///< Must be zero (MBZ)
+} SAESMC_MSG_QuerySaeclkDpmFreq_In_t;
+
+
+typedef struct {
+  u32 tableFreqMhz : 16; ///< @c SliceState[clkSliceId][dpmLevel].Freq (MHz), masked to 16 bits
+  u32 clkSliceId   : 8;  ///< Echo of @ref SAESMC_SaeClkSlice_e (bits [23:16])
+  u32 dpmLevel     : 4;  ///< Clamped DPM level (bits [27:24])
+  u32 reservedHi   : 4;  ///< Zero
+} SAESMC_MSG_QuerySaeclkDpmFreq_Out_t;
+
+typedef union {
+  u32 val;
+  SAESMC_MSG_QuerySaeclkDpmFreq_Out_t f;
+} SAESMC_MSG_QuerySaeclkDpmFreq_Out_u;
+
+#define EXT_REGBAR (2 * 1024 * 1024) /* 2M */
+#define MP1_MBOX_ADDR_MESSAGE	0x03B10B30
+#define MP1_MBOX_ADDR_RESPONSE	0x03B10B34
+#define MP1_MBOX_ADDR_ARGUMENT	0x03B10B38
+#define MP1_MBOX_OFFSET_MESSAGE	(MP1_MBOX_ADDR_MESSAGE - MP1_MBOX_ADDR_MESSAGE)
+#define MP1_MBOX_OFFSET_RESPONSE	(MP1_MBOX_ADDR_RESPONSE - MP1_MBOX_ADDR_MESSAGE)
+#define MP1_MBOX_OFFSET_ARGUMENT	(MP1_MBOX_ADDR_ARGUMENT - MP1_MBOX_ADDR_MESSAGE)
+
+struct mp1_mbox {
+	void __iomem *mp1_mailbox_virt_addr;
+};
+
+struct pmfw {
+	int (*init)(struct pmfw *this, void *arg);
+	void (*exit)(struct pmfw *this);
+	int (*message_call)(struct pmfw *this, u32 message, u32 *argument);
+	int (*test_msg)(struct pmfw *this);
+	int (*get_version)(struct pmfw *this, u32 *version);
+	int (*turnon_sae)(struct pmfw *this, u32 mbz);
+	int (*turnoff_sae)(struct pmfw *this, u32 mask);
+	int (*set_soft_min_sae)(struct pmfw *this, const u32 input,
+				u32 *output);
+	int (*get_current_sae_freq)(struct pmfw *this, u32 input, u32 *output);
+	int (*get_dpm_freq)(struct pmfw *this, u32 input, u32 *dpm_freq);
+	int (*get_dpm_table)(struct pmfw *this);
+	int (*setup_mailbox)(struct pmfw *this, struct amdsae_dev *priv,
+			     struct pci_dev *pdev);
+
+	SAESMC_MSG_QuerySaeclkDpmFreq_Out_u
+		dpm_table[3][16]; /* DPM table for SAECLK1/2/3 from PMFW (MHz) */
+	u32 version;
+	struct mutex lock;
+	struct mp1_mbox mp1_mbox;
+	u32 default_sae_freq_mhz[3]; /* the DPM0 freq if DPM not enabled */
+	bool dpm_enabled;
+};
+
+extern int pmfw_init(struct pmfw *this, void *arg);
+extern void pmfw_exit(struct pmfw *this);
+
+extern struct pmfw pmfw_ops;
+extern int sae_set_slice_freq(u32 slice, u32 target_freq_mhz,
+			      u32 *resolved_freq_mhz);
+extern int sae_set_dpm_level(u32 dpm_level);
+
+extern struct mp1_mbox my_mp1_mbox;
diff --git a/drivers/crypto/sae/inc/amdsae_service.h b/drivers/crypto/sae/inc/amdsae_service.h
new file mode 100644
index 000000000000..4fda0116e51f
--- /dev/null
+++ b/drivers/crypto/sae/inc/amdsae_service.h
@@ -0,0 +1,286 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+#ifndef _SAESVC_H_
+#define _SAESVC_H_
+#include "amdsae.h"
+#ifndef __KERNEL__
+#define BIT(x) (1 << (x))
+typedef uint8_t u8;
+typedef uint16_t u16;
+typedef uint32_t u32;
+typedef uint64_t u64;
+#endif
+
+struct integer_64bits {
+	union {
+		struct {
+			u32 lo32;
+			u32 hi32;
+		};
+
+		u8  as_uint8[8];
+		u32 as_uint32[2];
+		u64 as_uint64;
+	};
+};
+
+#define C_ASSERT(e) typedef char __C_ASSERT__[(e) ? 1 : -1]
+
+typedef union _SAE_JOB_DESCRIPTOR SAE_JOB_DESCRIPTOR, *PSAE_JOB_DESCRIPTOR;
+//
+// 0x0...0x1F are reserved for future boot initialization stages (if any)
+//
+typedef enum _SAE_BOOT_STATUS
+{
+    SaeBoot_Ready   = 0x20
+} SAE_BOOT_STATUS;
+
+typedef enum _SAE_COMMAND_TYPE
+{
+    SaeCmd_InitJob      = 0,
+    SaeCmd_ExecuteJob,
+} SAE_COMMAND_TYPE;
+
+typedef enum _SAE_STATUS
+{
+    SaeStatus_Completed          = 0,
+    SaeStatus_InvalidCommand,
+    SaeStatus_InvalidParameter,
+    SaeStatus_NotInitialized,
+    SaeStatus_JobError,
+    SaeStatus_QueueCapacityExceeded
+} SAE_STATUS;
+
+#define SAE_SUCCESS(x) ((x) == SaeStatus_Completed)
+
+typedef enum _SAE_REGION_SIZE
+{
+    SaeRegion_1KB       = 0,
+    SaeRegion_2KB,
+    SaeRegion_4KB,
+    SaeRegion_8KB,
+    SaeRegion_16KB,
+    SaeRegion_32KB,
+    SaeRegion_64KB,
+    SaeRegion_128KB,
+    SaeRegion_256KB,
+    SaeRegion_512KB,
+    SaeRegion_1MB,
+    SaeRegion_2MB,
+    SaeRegion_4MB,
+    SaeRegion_8MB,
+    SaeRegion_16MB,
+    SaeRegion_32MB,
+    SaeRegion_64MB,
+    SaeRegion_128MB,
+    SaeRegion_256MB
+} SAE_REGION_SIZE;
+
+#define REGION_SIZE_TO_BYTE(x)  ((1 << x) * 1024)
+
+#pragma pack(push, 4)
+
+//
+// SAE mailbox command descriptor
+//
+// There are 12 inbound and outbound mailbox pairs. Each mailbox has a 64-bit message body (formed by two 32-bit registers)
+// message body (formed by two 32-bit registers)
+//
+typedef union _SAE_COMMAND_DESCRIPTOR {
+    struct {
+        u64 Address    : 44; // SAE can only access 48 bits of SoC address (16 bytes aligned).
+                                // If ExtMessage is set, the encoded 64-bit address containing
+                                // metadata is located in the mailbox indicated by ExtMailbox.
+        u64 Size       : 8;  // Size parameter associated with the command
+        u64 Command    : 4;  // SAE_COMMAND_TYPE
+        u64 Async      : 1;  // SaeCmd_ExecuteJob flag to indicate asynchronous operation.
+                                // Expects a circular job queue with JobTail updated by Driver.
+                                // JobCount is unused in this case and v1 workaround to update
+                                // JobTail in firmware has been removed.
+        u64 Interrupt  : 1;  // Use interrupt to signal back
+        u64 ExtMessage : 1;  // Flag indicating an extended message (encoded 64-bit address)
+                                // is present in a second mailbox; see ExtMailbox for the index
+        u64 ExtMailbox : 4;  // Index of the mailbox containing the extended message content
+        u64 Reserved   : 1;
+    } inbound;
+    struct {
+        u32 Status;          // Command status
+        u32 Done     : 1;    // Indicate the final command status when set
+        u32 Reserved : 31;
+    } outbound;
+    u32 as_uint32[2];
+    u64 as_uint64;
+} SAE_COMMAND_DESCRIPTOR, *PSAE_COMMAND_DESCRIPTOR;
+
+
+
+typedef enum _SAE_JOB_ERROR_CODE
+{
+    SaeJobError_Success         = 0,
+    SaeJobError_InvalidJob,
+    SaeJobError_DaeError = 6,
+} SAE_JOB_ERROR_CODE;
+
+typedef enum _SAE_ENGINE_ERROR_CODE
+{
+    SaeEngineError_Busy         = 0x1,
+    SaeEngineError_Completed    = 0x2,
+    SaeEngineError_CmdError     = 0x4,
+    SaeEngineError_BusError     = 0x8,
+    SaeEngineError_FaultError   = 0x10,
+    SaeEngineError_NotOwner     = 0x20,
+    SaeEngineError_Aborted      = 0x40,
+    SaeEngineError_Timeout      = 0x80,
+} SAE_ENGINE_ERROR_CODE;
+
+typedef enum _SAE_JOB_TYPE {
+    SaeJob_Decompress = 4,
+} SAE_JOB_TYPE;
+
+typedef enum _SAE_DECOMPRESS_MODE {
+    SaeDecompress_DecompressDAE = 5,
+} SAE_DECOMPRESS_MODE;
+
+//
+//  SAE_JOB_DESCRIPTOR ErrorCode is 32-bit value laid out as follows:
+//
+//   DAE
+//   3 3 2 2 2 2 2 2 2 2 2 2 1 1 1 1 1 1 1 1 1 1
+//   1 0 9 8 7 6 5 4 3 2 1 0 9 8 7 6 5 4 3 2 1 0 9 8 7 6 5 4 3 2 1 0
+//  +---------------+---------------+---------------+---------------+
+//  |   Major Code  |   Minor Code  |    Engine     |      Job      |
+//  +---------------+---------------+---------------+---------------+
+//  where
+//
+//      Job         - SAE_JOB_ERROR_CODE
+//
+//      Engine      - SAE_ENGINE_ERROR_CODE
+//
+//
+//      Minor Code  - SAE_DAE_MINOR_CODE. Only valid when Major Code != 0
+//
+//      Major Code  - SAE_DAE_MAJOR_CODE
+
+
+#define SAE_JOB_SUCCESS(x)                  ((x) == SaeJobError_Success)
+#define GET_SAE_JOB_ERROR(x)                (x & 0xFF)
+#define GET_SAE_ENGINE_ERROR(x)             ((x >> 8) & 0xFF)
+#define GET_SAE_EXTENDED_ERROR(x)           ((x >> 16) & 0xFF)
+
+//
+// SAE job descriptor
+//
+typedef union _SAE_JOB_DESCRIPTOR
+{
+    struct 
+    {
+        struct integer_64bits DataAddr;        // 0x0000
+        u64 DataSize;                // 0x0008
+        u32 JobType : 4;             // 0x0010
+        u32 JobMode : 4;             // 0x0010
+        u32 AddrMode : 1;            // 0x0010 - 0:Normal; 1:Scatter-gather
+        u32 ErrorCode;               // 0x0014
+        u32 Reserved[2];             // 0x0018
+        union                           // 0x0020
+        {
+            u8 Param[0x20];
+        };
+    };
+    // DAE Params
+    struct {
+        struct integer_64bits SrcAddr; // Base address or src buf (non gather) or gather list (gather)
+        struct integer_64bits SrcSize; // represent total byte count when gather/scatter is used
+
+        u16 DaeJobType  : 4;
+        u16 DaeJobMode  : 4;
+        u16 DaeAddrMode : 1;        // 0:Normal; 1:Scatter-gather
+        u16 Reserved2   : 7;
+        u8 Format;
+        u8 Flags;  // [7:4] bits 7:4 are reserved
+                      // [3]   DMA gather enabled
+                      // [2]   DMA scatter enabled
+                      // [1:0] reserved
+        struct integer_64bits CompletionAddr; // Where to write completion record (or 0 if none needed)
+        u32 DaeErrorCode;           // 0x001C Job error code
+        u32 Reserved3;
+        struct integer_64bits DstAddr; // Base address or dst buf (non scatter) or scatter list (scatter)
+        struct integer_64bits DstSize; // represent total byte count when gather/scatter is used
+        struct integer_64bits DictionaryAddr; // Where to read dictionary from
+        u32 DictionarySize; // Dictionary size (0 if not present)
+    }; // 64 bytes total per job
+    u8 as_uint8[0x40];
+    u32 as_uint32[0x10];
+} SAE_JOB_DESCRIPTOR, *PSAE_JOB_DESCRIPTOR;
+C_ASSERT(sizeof(SAE_JOB_DESCRIPTOR) == 0x40);
+
+enum DAE_Format {
+    FMT_ZSTD = 7
+};
+
+typedef struct _SAE_COMPLETION_RECORD
+{
+    u32 error_code;        // 0 for success
+    u32 job_count;         // how many input jobs were completed from this job list before a completion notification
+    u64 block_count;       // how many input blocks were successfully processed before a a completion notification
+    u64 byte_count;        // how many input bytes were consumed before completion
+    u64 checksum_or_crc;   // spec-defined checksum/crc
+    u64 uncompressed_size; // actual size uncompressed
+} SAE_COMPLETION_RECORD, *PSAE_COMPLETION_RECORD;
+
+typedef union _SAE_JOB_QUEUE_HEADER
+{
+    struct
+    {
+        //
+        // Total jobs in the queue; updated by the driver.
+        // This includes jobs that are completed by SAE but status hasn't been read.
+        //
+        u32 JobCount;
+
+        union
+        {
+            u32 JobExecuted;
+
+            struct
+            {
+                //
+                // First new job entry in the queue; updated by the firmware.
+                //
+                u32 JobHead;
+
+                //
+                // Next empty entry in the queue; updated by the driver.
+                //
+                u32 JobTail;
+            };
+        };
+    };
+    u8 as_uint8[0x40];
+    u32 as_uint32[0x10];
+} SAE_JOB_QUEUE_HEADER, *PSAE_JOB_QUEUE_HEADER;
+C_ASSERT(sizeof(SAE_JOB_QUEUE_HEADER) == sizeof(SAE_JOB_DESCRIPTOR));
+
+#pragma pack(pop)
+
+#endif
diff --git a/drivers/crypto/sae/src/amdsae_drv.c b/drivers/crypto/sae/src/amdsae_drv.c
new file mode 100644
index 000000000000..07bf1ab800de
--- /dev/null
+++ b/drivers/crypto/sae/src/amdsae_drv.c
@@ -0,0 +1,822 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+#include <linux/delay.h>
+#include <linux/unaligned.h>
+#include "amdsae.h"
+#include "amdsae_pmfw_if.h"
+
+#define SMN_BASE_ADDR 0x04B00000
+#define NCPUHALT 0x05804068
+
+#define MP1_C2PMSG_141 0x03B10B34
+#define MP1_C2PMSG_140 0x03B10B30
+#define SAE_DLDOREG_CNTRL0 0x1F801C00
+#define SAE_STATUS_ADDR 0x0580406C
+#define SAE_STATUS_MASK 0x3
+#define SAE_READY 0x2 // 2'b10
+#define SMN_FW_NAME "sae.bin"
+
+
+#define FW_LOAD_AUTO -1
+#define FW_LOAD_FRONT_DOOR 0
+#define FW_LOAD_BACK_DOOR 1
+
+static int fw_load_type = FW_LOAD_AUTO;
+
+/* Reject invalid values when the module is loaded */
+static int fw_load_type_set(const char *val, const struct kernel_param *kp)
+{
+	int type, ret;
+
+	ret = kstrtoint(val, 0, &type);
+	if (ret)
+		return ret;
+	if (type < FW_LOAD_AUTO || type > FW_LOAD_BACK_DOOR) {
+		pr_err("amdsae: invalid fw_load_type %d (must be -1, 0 or 1)\n", type);
+		return -EINVAL;
+	}
+	return param_set_int(val, kp);
+}
+
+static const struct kernel_param_ops fw_load_type_ops = {
+	.set = fw_load_type_set,
+	.get = param_get_int,
+};
+module_param_cb(fw_load_type, &fw_load_type_ops, &fw_load_type, 0444);
+MODULE_PARM_DESC(fw_load_type,
+		 "Firmware load method: -1 = auto (default), 0 = front door only, 1 = back door only");
+
+static int amdsae_enable_pci_resources(struct pci_dev *pdev)
+{
+	u16 cmd;
+	int ret;
+
+	/* Read command register */
+	ret = pci_read_config_word(pdev, PCI_COMMAND, &cmd);
+	if (ret) {
+		dev_err(&pdev->dev, "Failed to read PCI_COMMAND\n");
+		return ret;
+	}
+
+	dev_info(&pdev->dev, "PCI_COMMAND before: 0x%04x\n", cmd);
+
+	/* Ensure MEM + MASTER are enabled */
+	if (!(cmd & PCI_COMMAND_MEMORY) || !(cmd & PCI_COMMAND_MASTER)) {
+		dev_warn(&pdev->dev,
+			 "PCI MEM or BUSMASTER not enabled, fixing...\n");
+
+		cmd |= PCI_COMMAND_MEMORY;
+		cmd |= PCI_COMMAND_MASTER;
+
+		ret = pci_write_config_word(pdev, PCI_COMMAND, cmd);
+		if (ret) {
+			dev_err(&pdev->dev, "Failed to write PCI_COMMAND\n");
+			return ret;
+		}
+
+		/* Re-read to confirm */
+		ret = pci_read_config_word(pdev, PCI_COMMAND, &cmd);
+		if (ret)
+			return ret;
+
+		dev_info(&pdev->dev, "PCI_COMMAND after: 0x%04x\n", cmd);
+	}
+
+	return 0;
+}
+
+static int smn_load_bin(const u8 *buf, size_t len)
+{
+	u32 addr = SMN_BASE_ADDR;
+	u32 val;
+	int ret;
+	size_t count;
+	const u32 *pdata;
+	size_t i;
+
+	if (len & 0x3) {
+		pr_err("SMN loader: firmware size %zu not DWORD aligned\n",
+		       len);
+		return -EINVAL;
+	}
+
+	/* -------------------------------- */
+	/* Halt CPU                         */
+	/* -------------------------------- */
+	ret = amd_smn_read(0, NCPUHALT, &val);
+	if (ret) {
+		pr_err("SMN loader: read NCPUHALT failed %d\n", ret);
+		return ret;
+	}
+
+	val &= ~0x1u;
+	ret = amd_smn_write(0, NCPUHALT, val);
+	if (ret) {
+		pr_err("SMN loader: write NCPUHALT failed %d\n", ret);
+		return ret;
+	}
+
+	pr_info("SMN loader: CPU halted, start writing at 0x%08x\n",
+		SMN_BASE_ADDR);
+
+	/* -------------------------------- */
+	/* Load firmware                    */
+	/* -------------------------------- */
+	pdata = (const u32 *)buf;
+	count = len >> 2;
+
+	for (i = 0; i < count; i++) {
+		ret = amd_smn_write(0, addr, pdata[i]);
+		if (ret) {
+			pr_err("SMN loader: write 0x%08x failed %d\n", addr,
+			       ret);
+			return ret;
+		}
+
+		addr += 4;
+	}
+
+	/* -------------------------------- */
+	/* Wait for SAE ready               */
+	/* -------------------------------- */
+	{
+		int timeout = 5000;
+
+		while (timeout > 0) {
+			ret = amd_smn_read(0, SAE_STATUS_ADDR, &val);
+			if (ret) {
+				pr_err("SMN: read SAE_STATUS failed %d\n", ret);
+				return ret;
+			}
+
+			if ((val & SAE_STATUS_MASK) == SAE_READY) {
+				pr_info("SAE ready (0x%x)\n", val);
+				break;
+			}
+
+			msleep(10);
+			timeout -= 10;
+		}
+
+		if (timeout <= 0) {
+			pr_err("Timeout waiting SAE ready (0x%x)\n", val);
+			return -ETIMEDOUT;
+		}
+	}
+
+	/* -------------------------------- */
+	/* Verify firmware loaded           */
+	/* -------------------------------- */
+	ret = amd_smn_read(0, 0x04B00480, &val);
+	if (ret) {
+		pr_err("SMN: read 0x04B00480 failed %d\n", ret);
+		return ret;
+	}
+	pr_info("Read back 0x04B00480: 0x%08x\n", val);
+
+	ret = amd_smn_read(0, 0x04B00484, &val);
+	if (ret) {
+		pr_err("SMN: read 0x04B00484 failed %d\n", ret);
+		return ret;
+	}
+	pr_info("Read back 0x04B00484: 0x%08x\n", val);
+
+	/* -------------------------------- */
+	/* Start CPU                        */
+	/* -------------------------------- */
+	ret = amd_smn_read(0, NCPUHALT, &val);
+	if (ret) {
+		pr_err("SMN loader: read NCPUHALT failed %d\n", ret);
+		return ret;
+	}
+
+	val |= 0x1;
+	ret = amd_smn_write(0, NCPUHALT, val);
+	if (ret) {
+		pr_err("SMN loader: write NCPUHALT failed %d\n", ret);
+		return ret;
+	}
+
+	pr_info("SMN loader: CPU started, end addr 0x%08x\n", addr);
+
+	return 0;
+}
+
+struct amdsae_dev *g_amdsae_dev;
+static int max_dpm_level = 0;
+
+static int max_dpml_set(const char *val, const struct kernel_param *kp)
+{
+	int level, ret;
+
+	ret = kstrtoint(val, 0, &level);
+	if (ret)
+		return ret;
+	if (level < 0 || level > 7) {
+		pr_err("%s: invalid max_dpm_level %d (must be 0..7)\n", DRIVER_NAME, level);
+		return -EINVAL;
+	}
+	if (pmfw_ops.dpm_enabled) {
+		ret = sae_set_dpm_level(level);
+		if (ret)
+			return ret;
+	}
+	return param_set_int(val, kp);
+}
+
+static const struct kernel_param_ops max_dpml_ops = {
+	.set = max_dpml_set,
+	.get = param_get_int,
+};
+module_param_cb(max_dpm_level, &max_dpml_ops, &max_dpm_level, 0644);
+MODULE_PARM_DESC(max_dpm_level, "Maximum DPM level for SAE (0..7, default: 0)");
+
+bool enable_power_on(void)
+{
+	bool enable;
+	enable = g_amdsae_dev && g_amdsae_dev->pdev &&
+		 (g_amdsae_dev->pdev->device == DEVICE_ID_SAE);
+	return enable;
+}
+
+bool enable_power_gating(void)
+{
+	bool enable;
+	enable = enable_power_on();
+	return enable;
+}
+
+/* Interrupt handler */
+static irqreturn_t sae_irq_handler(int irq, void *dev_id)
+{
+	return IRQ_HANDLED;
+}
+
+static int set_ncpuhalt(bool go)
+{
+	int ret = 0;
+	int timeout = 100;
+	u32 val;
+
+	ret = amd_smn_read(
+		0,
+		mmgmc_sae__addressblock_0x10000000_lscreg_saesys_sae_control,
+		&val);
+	if (ret == 0) {
+		if (go)
+			val |= 1u;
+		else
+			val &= ~1u;
+		ret = amd_smn_write(
+			0,
+			mmgmc_sae__addressblock_0x10000000_lscreg_saesys_sae_control,
+			val);
+		if (ret == 0) {
+			do {
+				/* read the status */
+				ret = amd_smn_read(
+					0,
+					mmgmc_sae__addressblock_0x10000000_lscreg_saesys_sae_status,
+					&val);
+				if (ret)
+					return ret;
+				val &= 0x3;
+				if (go && val == 0x3) {
+					pr_info("SAE is running\n");
+					break;
+				} else if (!go && val != 0x3) {
+					pr_info("SAE is halted\n");
+					break;
+				}
+				if (in_atomic() || irqs_disabled())
+					mdelay(1);
+				else
+					usleep_range(100, 200);
+			} while (--timeout > 0);
+			if (timeout <= 0) {
+				pr_err("Timeout waiting for SAE status\n");
+				return -ETIMEDOUT;
+			}
+			pr_info("set_ncpuhalt(%d) success\n", go);
+			return 0;
+		} else {
+			pr_err("Failed to write sae_control reg, ret = %d\n", ret);
+			return ret;
+		}
+	} else {
+		pr_err("Failed to read sae_control reg, ret = %d\n", ret);
+		return ret;
+	}
+}
+
+static int sae_start(void)
+{
+	/* Start the SAE by writing to a control register, for example: */
+	return set_ncpuhalt(true);
+}
+
+static int sae_stop(void)
+{
+	/* Stop the SAE by writing to a control register, for example: */
+	return set_ncpuhalt(false);
+}
+
+static bool sae_fw_is_signed(const struct firmware *fw)
+{
+    const u8 *data;
+ 
+    if (!fw || fw->size < 0x100)
+        return false;
+ 
+    data = fw->data;
+ 
+    /* Check PSP signing header cookie */
+    if (memcmp(data + 0x10, "$PS1", 4))
+        return false;
+ 
+    /* SigOption: 1 means signed */
+    return get_unaligned_le32(data + 0x30) == 1;
+}
+
+static int amdsae_backdoor_load_fw(struct device *dev)
+{
+	const struct firmware *fw = NULL;
+	int err;
+
+	err = request_firmware(&fw, SMN_FW_NAME, dev);
+	if (err) {
+		dev_err(dev, "request_firmware(%s) failed: %d\n", SMN_FW_NAME, err);
+		return err;
+	}
+
+	if (sae_fw_is_signed(fw))
+		err = smn_load_bin(fw->data + 0x100, fw->size - 0x100);
+	else
+		err = smn_load_bin(fw->data, fw->size);
+
+	release_firmware(fw);
+	if (err)
+		dev_err(dev, "Back-door firmware load failed: %d\n", err);
+	return err;
+}
+
+/** Load firmware according to the fw_load_type module parameter */
+static int amdsae_load_fw(struct pci_dev *pdev, struct amdsae_dev *priv)
+{
+	int err;
+
+	priv->fw_load_type = -1;
+	switch (fw_load_type) {
+	case FW_LOAD_FRONT_DOOR:
+		err = amdsae_frontdoor_load_fw(pdev, priv);
+		if (err)
+			dev_err(&pdev->dev, "Front-door firmware load failed: %d\n", err);
+		else
+			priv->fw_load_type = FW_LOAD_FRONT_DOOR;
+		return err;
+	case FW_LOAD_BACK_DOOR:
+		err = amdsae_backdoor_load_fw(&pdev->dev);
+		if (err == 0)
+			priv->fw_load_type = FW_LOAD_BACK_DOOR;
+		return err;
+	case FW_LOAD_AUTO:
+		err = amdsae_frontdoor_load_fw(pdev, priv);
+		if (!err) {
+			priv->fw_load_type = FW_LOAD_FRONT_DOOR;
+			return 0;
+		}
+		dev_err(&pdev->dev,
+			"Front-door firmware load failed: %d, trying back-door\n", err);
+		err = amdsae_backdoor_load_fw(&pdev->dev);
+		if (err == 0)
+			priv->fw_load_type = FW_LOAD_BACK_DOOR;
+		return err;
+	default:
+		dev_err(&pdev->dev, "Invalid fw_load_type %d\n", fw_load_type);
+		return -EINVAL;
+	}
+}
+
+static int amdsae_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
+{
+	struct amdsae_dev *priv;
+	int err, irq = -1, nvec;
+	bool irq_allocated = false;
+
+	/* --- 1. Enable PCI device --- */
+	err = pcim_enable_device(pdev);
+	if (err) {
+		dev_err(&pdev->dev, "Failed to enable device\n");
+		return err;
+	}
+
+	/* Ensure BAR + bus master enabled */
+	err = amdsae_enable_pci_resources(pdev);
+	if (err)
+		return err;
+
+	pci_set_master(pdev);
+
+	/* --- 4. Map BAR0 (SAE mailbox) --- */
+	err = pcim_iomap_regions(pdev, BIT(0), DRIVER_NAME);
+	if (err) {
+		dev_err(&pdev->dev, "Failed to map BAR0\n");
+		return err;
+	}
+
+	priv = devm_kzalloc(&pdev->dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+	mutex_init(&priv->file_lock);
+	priv->irq = -1;
+	priv->irq_allocated = false;
+	priv->pdev = pdev;
+	priv->driver = to_pci_driver(pdev->dev.driver);
+
+	priv->bar0_start = pci_resource_start(pdev, 0);
+	priv->bar0_len = pci_resource_len(pdev, 0);
+	priv->mmio_base = pcim_iomap_table(pdev)[0];
+
+	dev_info(&pdev->dev, "BAR0 mapped @ %p\n", priv->mmio_base);
+
+	err = pmfw_init(&pmfw_ops, NULL);
+	if (err) {
+		dev_err(&pdev->dev, "Failed to setup PMFW mailbox: %d\n", err);
+		return err;
+	}
+	err = pmfw_ops.setup_mailbox(&pmfw_ops, priv, pdev);
+	if (err) {
+		dev_err(&pdev->dev, "Failed to setup PMFW mailbox: %d\n", err);
+		goto err_pmfw_exit;
+	}
+	err = pmfw_ops.get_dpm_table(&pmfw_ops);
+	if (err) {
+		dev_warn(&pdev->dev, "Failed to get DPM table from PMFW: %d\n", err);
+		pmfw_ops.dpm_enabled = false;
+	}
+	err = pmfw_ops.turnon_sae(&pmfw_ops, 0);
+	if (err) {
+		dev_err(&pdev->dev, "Failed to turn on SAE via PMFW: %d\n", err);
+		goto err_pmfw_exit;
+	}
+
+	err = amdsae_load_fw(pdev, priv);
+	if (err)
+		goto err_pmfw_exit;
+
+	if (priv->fw_load_type == FW_LOAD_BACK_DOOR) {
+		err = sae_start();
+		if (err)
+			goto err_pmfw_exit;
+	}
+
+	/*
+     * --- 5. OPTIONAL: Verify device alive (highly recommended) currently firmware is not fixed for this part---
+     * Example:
+     * u32 val = readl(priv->mmio_base + 0x10);
+     * dev_info(&pdev->dev, "SAE status = 0x%x\n", val);
+     */
+
+	nvec = pci_alloc_irq_vectors(pdev, 1, 1, PCI_IRQ_MSI | PCI_IRQ_MSIX);
+
+	if (nvec < 1) {
+		dev_warn(&pdev->dev,
+			 "MSI unavailable, falling back to polling mode\n");
+		irq = -1;
+	} else {
+		irq_allocated = true;
+
+		irq = pci_irq_vector(pdev, 0);
+		if (irq < 0) {
+			err = irq;
+			goto err_free_vectors;
+		}
+
+		err = devm_request_irq(&pdev->dev, irq, sae_irq_handler, 0,
+				       DRIVER_NAME, priv);
+		if (err) {
+			dev_err(&pdev->dev, "Failed to request IRQ %d\n", irq);
+			goto err_free_vectors;
+		}
+
+		dev_info(&pdev->dev, "Using MSI IRQ %d\n", irq);
+	}
+
+	priv->irq = irq;
+	priv->irq_allocated = irq_allocated;
+
+	/* --- 7. DMA setup --- */
+	if (dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64))) {
+		if (dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32))) {
+			err = -ENODEV;
+			goto err_free_vectors;
+		}
+	}
+
+	priv->cmd_buf_size = AMDSAE_JOB_OFFSET + SZ_4K;
+	priv->cmd_buf_vaddr =
+		dmam_alloc_coherent(&pdev->dev, priv->cmd_buf_size,
+				    &priv->cmd_buf_paddr, GFP_KERNEL);
+
+	if (!priv->cmd_buf_vaddr) {
+		dev_err(&pdev->dev, "Failed to allocate job workspace\n");
+		err = -ENOMEM;
+		goto err_free_vectors;
+	}
+
+	priv->dae_buf_size = AMDSAE_DAE_BUF_SIZE;
+	priv->dae_buf_vaddr =
+		dmam_alloc_coherent(&pdev->dev, priv->dae_buf_size,
+				    &priv->dae_buf_paddr, GFP_KERNEL);
+
+	if (!priv->dae_buf_vaddr) {
+		dev_err(&pdev->dev, "Failed to allocate DAE buffer\n");
+		err = -ENOMEM;
+		goto err_free_vectors;
+	}
+	dev_info(&pdev->dev, "Allocated DAE buffer: vaddr=%p, paddr=%pa, size=%zu\n",
+		 priv->dae_buf_vaddr, &priv->dae_buf_paddr, priv->dae_buf_size);
+
+	/* --- 8. Register char device --- */
+	err = alloc_chrdev_region(&priv->devno, 0, 1, DRIVER_NAME);
+	if (err)
+		goto err_free_vectors;
+
+	cdev_init(&priv->cdev, &amdsae_fops);
+	priv->cdev.owner = THIS_MODULE;
+
+	err = cdev_add(&priv->cdev, priv->devno, 1);
+	if (err)
+		goto err_chrdev;
+
+#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 16, 0)
+	priv->class = class_create(THIS_MODULE, DRIVER_NAME);
+#else
+	priv->class = class_create(DRIVER_NAME);
+#endif
+
+	if (IS_ERR(priv->class)) {
+		err = PTR_ERR(priv->class);
+		goto err_cdev;
+	}
+
+	priv->device = device_create(priv->class, NULL, priv->devno, priv,
+				     DRIVER_NAME);
+
+	if (IS_ERR(priv->device)) {
+		err = PTR_ERR(priv->device);
+		goto err_class;
+	}
+
+	err = init_amdsae_sysfs(priv);
+	if (err)
+		pr_warn("NO AMD SAE debugfs!\n");
+
+	/* --- 10. Final init --- */
+	pci_set_drvdata(pdev, priv);
+	g_amdsae_dev = priv;
+
+	if (enable_power_gating())
+		sae_set_dpm_level(max_dpm_level);
+	dev_info(&pdev->dev, "AMD SAE driver initialized successfully\n");
+
+	return 0;
+
+	/* ---------- error handling ---------- */
+
+err_class:
+	class_destroy(priv->class);
+err_cdev:
+	cdev_del(&priv->cdev);
+err_chrdev:
+	unregister_chrdev_region(priv->devno, 1);
+err_free_vectors:
+	if (priv->irq > 0)
+		devm_free_irq(&pdev->dev, priv->irq, priv);
+	if (irq_allocated)
+		pci_free_irq_vectors(pdev);
+err_pmfw_exit:
+	pmfw_ops.turnoff_sae(&pmfw_ops, 7);
+	pmfw_exit(&pmfw_ops);
+	return err;
+}
+
+static void amdsae_remove(struct pci_dev *pdev)
+{
+	struct amdsae_dev *priv = pci_get_drvdata(pdev);
+
+	if (!priv)
+		return;
+
+	exit_amdsae_sysfs(priv);
+	if (priv->fw_load_type == FW_LOAD_BACK_DOOR)
+		sae_stop();
+	if (priv->pdev->device == DEVICE_ID_SAE && enable_power_on()) {
+		if (enable_power_gating())
+			sae_set_dpm_level(0);
+		pmfw_ops.turnoff_sae(&pmfw_ops, 7);
+		pmfw_exit(&pmfw_ops);
+	}
+	/* --- destroy user interfaces --- */
+	if (priv->device)
+		device_destroy(priv->class, priv->devno);
+
+	if (priv->class)
+		class_destroy(priv->class);
+
+	cdev_del(&priv->cdev);
+	unregister_chrdev_region(priv->devno, 1);
+
+	/* --- IRQ cleanup (conditional!) --- */
+	if (priv->irq_allocated) {
+		devm_free_irq(&pdev->dev, priv->irq, priv);
+		pci_free_irq_vectors(pdev);
+	}
+
+	/* --- PCI references --- */
+	g_amdsae_dev = NULL;
+	pci_set_drvdata(pdev, NULL);
+	kfree(priv->pci_state);
+	priv->pci_state = NULL;
+}
+
+/* restore the power state */
+static int amdsae_ready(struct device *dev, struct amdsae_dev *priv)
+{
+	int ret;
+	struct pci_dev *pdev = to_pci_dev(dev);
+
+	ret = pmfw_ops.turnon_sae(&pmfw_ops, 0);
+	if (ret) {
+		dev_err(dev, "%s: turnon_sae failed: %d\n", __func__, ret);
+		return -EIO;
+	}
+	/* Config space (command, BARs, MSI) must be back before firmware load */
+	if (priv->pci_state) {
+		pci_load_saved_state(pdev, priv->pci_state);
+		pci_restore_state(pdev);
+	}
+	ret = amdsae_load_fw(pdev, priv);
+	if (ret) {
+		dev_err(dev, "Firmware load failed: %d\n", ret);
+		return -EIO;
+	}
+	if (priv->fw_load_type == FW_LOAD_BACK_DOOR) {
+		ret = sae_start();
+		if (ret)
+			return -EIO;
+	}
+	if (enable_power_gating()) {
+		ret = sae_set_dpm_level(max_dpm_level);
+		if (ret)
+			dev_warn(dev, "Failed to set DPM level: %d\n", ret);
+	}
+	return 0;
+}
+
+/* Power management suspend routine */
+static int amdsae_runtime_suspend(struct device *dev)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	struct amdsae_dev *priv = pci_get_drvdata(pdev);
+	struct pci_saved_state *pci_state;
+	int err = -EIO, ret = 0;
+	bool recovery_needed = false;
+
+	/* Serialize against in-flight jobs; SAE must be re-inited after power-off. */
+	mutex_lock(&priv->file_lock);
+	priv->sae_initialized = false;
+
+	if (priv->irq_allocated)
+		disable_irq(priv->irq);
+
+	if (priv->fw_load_type == FW_LOAD_BACK_DOOR)
+		ret = sae_stop();
+	if (ret) {
+		dev_err(dev, "Failed to stop SAE: %d\n", ret);
+		err = -EBUSY;
+		goto suspend_abort;
+	}
+	recovery_needed = true;
+	ret = pmfw_ops.turnoff_sae(&pmfw_ops, 7);
+	if (ret) {
+		dev_err(dev, "Failed to turn off SAE via PMFW: %d\n", ret);
+		err = -EIO;
+		goto suspend_abort;
+	}
+	/* Put the device into a low-power state */
+	pci_save_state(pdev);
+	pci_state = pci_store_saved_state(pdev);
+	if (!pci_state) {
+		err = -ENOMEM;
+		goto suspend_abort;
+	}
+
+	if (priv->pci_state)
+		kfree(priv->pci_state);
+	priv->pci_state = pci_state;
+	err = pci_set_power_state(pdev, PCI_D3hot);
+	if (err) {
+		dev_err(dev, "Failed to set PCI power state to D3hot: %d\n",
+			err);
+		goto suspend_abort;
+	}
+	mutex_unlock(&priv->file_lock);
+
+	return err;
+
+suspend_abort:
+	if (recovery_needed) {
+		ret = amdsae_ready(dev, priv);
+		if (ret)
+			dev_warn(dev, "Failed to restore SAE state: %d\n", ret);
+	}
+
+	if (priv->irq_allocated)
+		enable_irq(priv->irq);
+	mutex_unlock(&priv->file_lock);
+	return err;
+}
+
+static int amdsae_runtime_resume(struct device *dev)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	struct amdsae_dev *priv = pci_get_drvdata(pdev);
+	int ret = 0;
+
+	mutex_lock(&priv->file_lock);
+	priv->sae_initialized = false;
+
+	/* Restore device state */
+	ret = pci_set_power_state(pdev, PCI_D0);
+	if (ret) {
+		mutex_unlock(&priv->file_lock);
+		return ret;
+	}
+	pci_restore_state(pdev);
+
+	if (enable_power_on()) {
+		ret = amdsae_ready(dev, priv);
+		if (ret)
+			dev_err(dev, "SAE failed to be ready %d\n", ret);
+	}
+
+	if (priv->irq_allocated)
+		enable_irq(priv->irq);
+
+	mutex_unlock(&priv->file_lock);
+	return ret;
+}
+
+/* Power management operations */
+static const struct dev_pm_ops amdsae_pm_ops = {
+	.suspend = amdsae_runtime_suspend,
+	.resume = amdsae_runtime_resume,
+	.runtime_suspend = amdsae_runtime_suspend,
+	.runtime_resume = amdsae_runtime_resume,
+};
+/* Supported devices */
+static const struct pci_device_id pcie_ids[] = {
+	{ PCI_DEVICE(VENDOR_ID, DEVICE_ID_SAE) },
+	{
+		0,
+	}
+};
+MODULE_DEVICE_TABLE(pci, pcie_ids);
+
+/* PCI driver structure */
+static struct pci_driver amdsae_driver = {
+	.name = DRIVER_NAME,
+	.id_table = pcie_ids,
+	.probe = amdsae_probe,
+	.remove = amdsae_remove,
+	.driver.pm = &amdsae_pm_ops, // Add power management operations
+};
+
+module_pci_driver(amdsae_driver);
+EXPORT_SYMBOL(g_amdsae_dev);
+
+MODULE_LICENSE("GPL and additional rights");
+MODULE_AUTHOR("S3 Multimedia team");
+MODULE_DESCRIPTION("AMDSAE Driver");
diff --git a/drivers/crypto/sae/src/amdsae_fops.c b/drivers/crypto/sae/src/amdsae_fops.c
new file mode 100644
index 000000000000..4833e2e19620
--- /dev/null
+++ b/drivers/crypto/sae/src/amdsae_fops.c
@@ -0,0 +1,99 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+#include "amdsae.h"
+#include <linux/capability.h>
+/* File operations */
+static int amdsae_open(struct inode *inode, struct file *file)
+{
+	struct amdsae_file *ctx;
+	struct amdsae_dev *priv;
+	unsigned int slot;
+
+	ctx = kzalloc(sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+
+	priv = container_of(inode->i_cdev, struct amdsae_dev, cdev);
+	ctx->priv = priv;
+	spin_lock_init(&ctx->lock);
+	if (!priv->pdev) {
+		pr_err("Device not initialized %s:%d\n", __FILE__, __LINE__);
+		kfree(ctx);
+		return -ENODEV;
+	}
+
+	do {
+		slot = find_first_zero_bit(&priv->dae_slot_map, AMDSAE_DAE_SLOTS);
+		if (slot >= AMDSAE_DAE_SLOTS) {
+			kfree(ctx);
+			pr_err("No available DAE slots %s:%d\n", __FILE__, __LINE__);
+			return -EBUSY;
+		}
+	} while (test_and_set_bit(slot, &priv->dae_slot_map));
+	ctx->slot = slot;
+	ctx->slot_off = (size_t)slot * AMDSAE_DAE_SLOT_SIZE;
+	file->private_data = ctx;
+
+	return 0;
+}
+
+static int amdsae_release(struct inode *inode, struct file *file)
+{
+	struct amdsae_file *ctx = file->private_data;
+
+	/* Any VMA holds a file reference, so it is already gone by now. */
+	clear_bit(ctx->slot, &ctx->priv->dae_slot_map);
+	kfree(ctx);
+	file->private_data = NULL;
+
+	return 0;
+}
+
+static long amdsae_ioctl(struct file *file, unsigned int ioctl_cmd, unsigned long arg)
+{
+	u32 rc = 0;
+
+	switch (ioctl_cmd)
+	{
+	case AMDSAE_DAE_JOB:
+		if (!capable(CAP_SYS_ADMIN))
+			return -EPERM;
+		return send_dae_job(file, arg);
+
+	default:
+		pr_info("Unknown ioctl cmd=0x%x\n", ioctl_cmd);
+		return -ENOTTY;
+	}
+
+	return rc;
+}
+
+const struct file_operations amdsae_fops =
+{
+	.owner = THIS_MODULE,
+	.open = amdsae_open,
+	.release = amdsae_release,
+	.unlocked_ioctl = amdsae_ioctl,
+	.mmap = amdsae_mmap
+};
diff --git a/drivers/crypto/sae/src/amdsae_fw.c b/drivers/crypto/sae/src/amdsae_fw.c
new file mode 100644
index 000000000000..f0af4689066d
--- /dev/null
+++ b/drivers/crypto/sae/src/amdsae_fw.c
@@ -0,0 +1,140 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ * sae.bin should be stay in /lib/firmware/sae.bin
+ */
+ #include "amdsae.h"
+
+#define FW_NAME "sae.bin"
+#define FW_ALIGN 64
+
+#define WAIT_COUNT			100
+#define WAIT_INTERVAL_US	5000	/* 5 ms */
+#define TOTAL_TIMEOUT_US	(WAIT_COUNT * WAIT_INTERVAL_US)
+
+/*
+ * Front-door FW load: DMA the signed AMD-format image into a 64K-aligned
+ * buffer and hand it to the ASP over the two-register mailbox (spec section 6).
+ * The ASP authenticates the image in a fenced SRAM region before release;
+ * unsigned images are rejected, so the supplied binary must be signed.
+ *
+ * The KMD stays signing-agnostic: it copies the whole image header-first.
+ */
+#define SAE_READY_DONE_MASK	0x80000000u	/* STATUS[31] */
+
+int amdsae_frontdoor_load_fw(struct pci_dev *pdev, struct amdsae_dev *priv)
+{
+	const struct firmware *fw;
+	void __iomem *mbox;
+	void *buf, *aligned;
+	dma_addr_t dma, dma_aligned;
+	size_t alloc_sz, xfer_sz, off;
+	union sae_cmd cmd;
+	u32 sts;
+	int ret;
+
+	if (!priv || !priv->mmio_base)
+		return -ENODEV;
+
+	/* SAE mailbox = BAR0/REGBAR + extended REGBAR (2 MB) + 1 KB (spec sec 6: SAE uses pci_resource_start(dev,0)). */
+	mbox = priv->mmio_base + SAE_EXT_REGBAR + SAE_MBOX_OFFSET;
+
+	ret = request_firmware(&fw, FW_NAME, &pdev->dev);
+	if (ret) {
+		pr_err("front-door: request_firmware(%s) failed: %d\n",
+		       FW_NAME, ret);
+		return ret;
+	}
+
+	/* CMD.SIZE counts 4K units; the ASP consumes the whole image. */
+	xfer_sz = ALIGN(fw->size, SAE_FW_SIZE_UNIT);
+	if (xfer_sz == 0 || xfer_sz > SAE_FW_MAX_XFER) {
+		pr_err("front-door: bad fw size %zu\n", (size_t)fw->size);
+		ret = -EINVAL;
+		goto out_fw;
+	}
+
+	/* GPA must be 64K-aligned (CMD carries only addr bits [31:16]). */
+	alloc_sz = xfer_sz + SAE_FW_BUF_ALIGN - 1;
+	buf = dma_alloc_coherent(&pdev->dev, alloc_sz, &dma, GFP_KERNEL);
+	if (!buf) {
+		ret = -ENOMEM;
+		goto out_fw;
+	}
+
+	off = ALIGN(dma, SAE_FW_BUF_ALIGN) - dma;
+	dma_aligned = dma + off;
+	aligned = (u8 *)buf + off;
+
+	memcpy(aligned, fw->data, fw->size);
+	if (xfer_sz > fw->size)
+		memset((u8 *)aligned + fw->size, 0, xfer_sz - fw->size);
+
+	/* Wait for the ASP to be ready for a new command (READY=1) before submit. */
+	ret = readl_poll_timeout(mbox + SAE_MBOX_CMD, sts,
+				 (sts & SAE_READY_DONE_MASK),
+				 WAIT_INTERVAL_US, TOTAL_TIMEOUT_US);
+	if (ret) {
+		pr_err("front-door: ASP not ready, last status 0x%08x\n", sts);
+		ret = -ETIMEDOUT;
+		goto out_dma;
+	}
+
+	/* Program ADDR_HI first, then COMMAND with READY=0 to kick the ASP. */
+	iowrite32(upper_32_bits(dma_aligned), mbox + SAE_MBOX_ADDR_HI);
+
+	cmd.u32 = 0;
+	cmd.w.size		= sae_size_field(xfer_sz);
+	cmd.w.addr_lo_16h	= sae_addr_lo_16h(dma_aligned);
+	cmd.w.command		= SAE_CMD_FW_LOAD;
+	cmd.w.ready		= SAE_READY_BUSY;
+	pr_info("front-door: GPA=%#llx ADDR_HI=%#x CMD=%#x xfer=%zu\n",
+		(u64)dma_aligned, upper_32_bits(dma_aligned), cmd.u32, xfer_sz);
+	iowrite32(cmd.u32, mbox + SAE_MBOX_CMD);
+
+	/* Poll for completion; do not touch the buffer/regs until READY=1. */
+	ret = readl_poll_timeout(mbox + SAE_MBOX_CMD, sts,
+				 (sts & SAE_READY_DONE_MASK),
+				 WAIT_INTERVAL_US, TOTAL_TIMEOUT_US);
+	if (ret) {
+		pr_err("front-door: ASP timeout, last status 0x%08x\n", sts);
+		ret = -ETIMEDOUT;
+		goto out_dma;
+	}
+
+	cmd.u32 = sts;
+	if (cmd.r.status != SAE_OK) {
+		pr_err("front-door: ASP rejected fw, status 0x%04x\n",
+		       cmd.r.status);
+		ret = -EIO;
+		goto out_dma;
+	}
+
+	pr_info("front-door: fw loaded, %zu bytes\n", xfer_sz);
+	ret = 0;
+
+out_dma:
+	dma_free_coherent(&pdev->dev, alloc_sz, buf, dma);
+out_fw:
+	release_firmware(fw);
+	return ret;
+}
diff --git a/drivers/crypto/sae/src/amdsae_ioctl.c b/drivers/crypto/sae/src/amdsae_ioctl.c
new file mode 100644
index 000000000000..4722c01be224
--- /dev/null
+++ b/drivers/crypto/sae/src/amdsae_ioctl.c
@@ -0,0 +1,269 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include "amdsae.h"
+#include <asm/cacheflush.h>
+#include <linux/ktime.h>
+
+#ifndef SAE_DEBUG_LOG
+#undef pr_info
+#define pr_info(fmt, ...) \
+	do {              \
+	} while (0)
+#endif
+
+#define AMDSAE_COMPLETION_OFFSET 128
+#define AMDSAE_DAE_DST_SIZE_ALIGN 512
+#define AMDSAE_MAILBOX_TIMEOUT 50000
+
+static bool range_in_window(u64 base, u64 win, u64 addr, u64 len)
+{
+	u64 off;
+
+	if (addr < base)
+		return false;
+	off = addr - base;
+	return off <= win && len <= win - off;
+}
+
+static bool ranges_overlap(u64 a, u64 alen, u64 b, u64 blen)
+{
+	return a < b + blen && b < a + alen;
+}
+
+static int wait_sae_done(u32 timeout)
+{
+	u32 i, d0, d1;
+	int rc;
+
+	for (i = 0; i < timeout; i++) {
+		rc = amd_smn_read(0, mm__gmc_sae__lscreg_mailbox1_in_message_valid__address, &d0);
+		rc |= amd_smn_read(0, mm__gmc_sae__lscreg_mailbox1_out_message_valid__address, &d1);
+		if (rc)
+			return -EIO;
+
+		if (d1 == 1)
+			return 0;
+		if (i && i % 5000 == 0)
+			pr_info("SEND COMMAND- wait = %u, %u: %u\n", i, d0, d1);
+		ndelay(10);
+	}
+
+	pr_err("mailbox timeout\n");
+	return -ETIMEDOUT;
+}
+
+int amdsae_send_command(struct amdsae_dev *priv, PSAE_COMMAND_DESCRIPTOR pCmd,
+			u64 *delta_ns)
+{
+	u64 start = 0;
+	int rc = 0;
+
+	lockdep_assert_held(&priv->file_lock);
+	if (pCmd->inbound.Command == SaeCmd_InitJob) {
+		pr_info("SEND COMMAND - InitJob\n");
+	}
+	rc = amd_smn_write(0, mm__gmc_sae__lscreg_mailbox1_in_message_low__address, pCmd->as_uint32[0]);
+	rc |= amd_smn_write(0, mm__gmc_sae__lscreg_mailbox1_in_message_high__address, pCmd->as_uint32[1]);
+	rc |= amd_smn_write(0, mm__gmc_sae__lscreg_mailbox1_out_message_valid__address, 0);
+	rc |= amd_smn_write(0, mm__gmc_sae__lscreg_mailbox1_in_message_valid__address, 1);
+	if (rc)
+		return -EIO;
+
+	if (delta_ns)
+		start = ktime_get_ns();
+	rc = wait_sae_done(AMDSAE_MAILBOX_TIMEOUT);
+	if (delta_ns)
+		*delta_ns = ktime_get_ns() - start;
+	if (rc)
+		return rc;
+
+	rc = amd_smn_read(0, mm__gmc_sae__lscreg_mailbox1_out_message_low__address, &pCmd->as_uint32[0]);
+	rc |= amd_smn_read(0, mm__gmc_sae__lscreg_mailbox1_out_message_high__address, &pCmd->as_uint32[1]);
+	rc |= amd_smn_write(0, mm__gmc_sae__lscreg_mailbox1_out_message_valid__address, 0);
+	if (rc)
+		return -EIO;
+
+	switch (pCmd->outbound.Status) {
+	case SaeStatus_Completed:
+		return 0;
+	case SaeStatus_InvalidCommand:
+		return -EOPNOTSUPP;
+	case SaeStatus_InvalidParameter:
+		return -EINVAL;
+	case SaeStatus_NotInitialized:
+		return -ENODEV;
+	case SaeStatus_QueueCapacityExceeded:
+		return -EBUSY;
+	case SaeStatus_JobError:
+	default:
+		return -EIO;
+	}
+}
+
+int init_device(struct amdsae_dev *priv)
+{
+	PSAE_COMMAND_DESCRIPTOR pCmd;
+
+	int rc;
+
+	if (!priv->cmd_buf_vaddr ||
+	    priv->cmd_buf_size < AMDSAE_JOB_OFFSET + SZ_4K)
+		return -ENODEV;
+
+	pCmd = (PSAE_COMMAND_DESCRIPTOR)priv->cmd_buf_vaddr;
+	pCmd->inbound.Command = SaeCmd_InitJob;
+	pCmd->inbound.Address = (priv->cmd_buf_paddr + AMDSAE_JOB_OFFSET) >> 4;
+	pCmd->inbound.Size = SaeRegion_4KB;
+	pCmd->inbound.ExtMessage = 0;
+	pCmd->inbound.ExtMailbox = 0;
+	rc = amdsae_send_command(priv, pCmd, NULL);
+
+	if (rc)
+		return rc;
+	if (pCmd->outbound.Status != SaeStatus_Completed)
+		return -EIO;
+
+	return 0;
+}
+
+int send_dae_job(struct file *file, unsigned long arg)
+{
+	struct amdsae_file *ctx = file->private_data;
+	struct amdsae_dev *priv;
+	SAE_DAE_JOB request;
+	PSAE_COMMAND_DESCRIPTOR pCmd;
+	PSAE_JOB_DESCRIPTOR pjob;
+	PSAE_COMPLETION_RECORD completion;
+	void *uaddr;
+	size_t map_size;
+	u64 dst_capacity;
+	u64 delta_ns;
+	int rc;
+
+	if (!ctx || !ctx->priv)
+		return -ENODEV;
+	priv = ctx->priv;
+
+	if (copy_from_user(&request, (void __user *)arg, sizeof(request)))
+		return -EFAULT;
+
+	spin_lock(&ctx->lock);
+	uaddr = ctx->uaddr;
+	map_size = ctx->size;
+	spin_unlock(&ctx->lock);
+
+	if (!uaddr)
+		return -ENXIO;
+	if (request.DaeBufPtr != uaddr || !request.DaeBufSize ||
+	    request.DaeBufSize > map_size ||
+	    request.DaeBufSize > AMDSAE_DAE_SLOT_SIZE ||
+	    !request.SrcSize ||
+	    !range_in_window(0, request.DaeBufSize, request.SrcOffset,
+			     request.SrcSize))
+		return -EINVAL;
+
+	/* The validated source end is slot-bounded, so ALIGN cannot overflow. */
+	request.DstOffset = ALIGN(request.SrcOffset + request.SrcSize,
+				 AMDSAE_DAE_DST_SIZE_ALIGN);
+	if (request.DstOffset >= request.DaeBufSize)
+		return -EINVAL;
+	dst_capacity = request.DaeBufSize - request.DstOffset;
+	request.DstSize = dst_capacity;
+	if (!IS_ALIGNED(dst_capacity, AMDSAE_DAE_DST_SIZE_ALIGN) ||
+	    !range_in_window(0, request.DaeBufSize, request.DstOffset,
+			     dst_capacity) ||
+	    ranges_overlap(request.SrcOffset, request.SrcSize,
+			   request.DstOffset, dst_capacity))
+		return -EINVAL;
+
+	if (!priv->cmd_buf_vaddr ||
+	    priv->cmd_buf_size < AMDSAE_COMPLETION_OFFSET + sizeof(*completion))
+	return -ENODEV;
+
+	mutex_lock(&priv->file_lock);
+	if (!priv->sae_initialized) {
+		pr_info("SAE device initialized\n");
+		rc = init_device(priv);
+		if (rc) {
+			mutex_unlock(&priv->file_lock);
+			return rc;
+		}
+		priv->sae_initialized = true;
+	}
+
+	pCmd = (PSAE_COMMAND_DESCRIPTOR)priv->cmd_buf_vaddr;
+	pjob = (PSAE_JOB_DESCRIPTOR)((char *)priv->cmd_buf_vaddr +
+				     AMDSAE_JOB_OFFSET);
+	completion = (PSAE_COMPLETION_RECORD)((char *)priv->cmd_buf_vaddr +
+					       AMDSAE_COMPLETION_OFFSET);
+	memset(pCmd, 0, sizeof(*pCmd));
+	memset(pjob, 0, sizeof(*pjob));
+	memset(completion, 0, sizeof(*completion));
+	pjob->SrcAddr.as_uint64 = priv->dae_buf_paddr + ctx->slot_off +
+				  request.SrcOffset;
+	pjob->SrcSize.as_uint64 = request.SrcSize;
+	pjob->DaeJobType = SaeJob_Decompress;
+	pjob->DaeJobMode = SaeDecompress_DecompressDAE;
+	pjob->Format = FMT_ZSTD;
+	pjob->CompletionAddr.as_uint64 = priv->cmd_buf_paddr +
+					 AMDSAE_COMPLETION_OFFSET;
+	pjob->DstAddr.as_uint64 = priv->dae_buf_paddr + ctx->slot_off +
+				  request.DstOffset;
+	pjob->DstSize.as_uint64 = dst_capacity;
+
+	pCmd->inbound.Address = (priv->cmd_buf_paddr + AMDSAE_JOB_OFFSET) >> 4;
+	pCmd->inbound.Size = 1;
+	pCmd->inbound.Command = SaeCmd_ExecuteJob;
+
+	rc = amdsae_send_command(priv, pCmd, &delta_ns);
+	if (rc || pjob->DaeErrorCode || completion->error_code) {
+		priv->sae_initialized = false;
+		pr_err("rc %d Job error: 0x%x, completion error: 0x%x\n", rc, pjob->DaeErrorCode, completion->error_code);
+	}
+	request.Status = pCmd->outbound.Status;
+	if (!rc && (pCmd->outbound.Status != SaeStatus_Completed ||
+		    pjob->DaeErrorCode != SaeJobError_Success)) {
+		pr_err("SAE command returned status %x, DAE error code %u\n",
+		       pCmd->outbound.Status, pjob->DaeErrorCode);
+		rc = -EIO;
+	}
+	if (!rc) {
+		if (completion->uncompressed_size > dst_capacity)
+			rc = -EOVERFLOW;
+		else {
+			request.DstSize = completion->uncompressed_size;
+			priv->uncompress_nsec += delta_ns;
+			priv->uncompress_bytes += completion->uncompressed_size;
+			priv->uncompress_count++;
+			priv->compressed_bytes += completion->byte_count;
+		}
+	}
+	mutex_unlock(&priv->file_lock);
+
+	if (copy_to_user((void __user *)arg, &request, sizeof(request)))
+		return -EFAULT;
+
+	return rc;
+}
diff --git a/drivers/crypto/sae/src/amdsae_mmap.c b/drivers/crypto/sae/src/amdsae_mmap.c
new file mode 100644
index 000000000000..f7dc959c0f75
--- /dev/null
+++ b/drivers/crypto/sae/src/amdsae_mmap.c
@@ -0,0 +1,173 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
+ * COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
+ * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
+ * FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
+ * DEALINGS IN THE SOFTWARE.
+ */
+#include <linux/fs.h>
+#include <linux/pci.h>
+#include <linux/scatterlist.h>
+#include <linux/version.h>
+#include "amdsae.h"
+
+/* Silence dev_info() in this file while retaining format checking. */
+#undef dev_info
+#define dev_info(dev, fmt, ...) \
+	dev_no_printk(KERN_INFO, dev, dev_fmt(fmt), ##__VA_ARGS__)
+
+/*
+ * Return 0 only when the entire DAE buffer is physically contiguous.
+ * DMA addresses may be IOVAs, so do not use dae_buf_paddr as a CPU physical
+ * address. Ask the DMA backend for the allocation's backing pages instead.
+ */
+static int Check_connectivity(struct amdsae_dev *priv)
+{
+	struct sg_table sgt = { 0 };
+	struct scatterlist *sg;
+	phys_addr_t next = 0;
+	size_t remaining = priv->dae_buf_size;
+	unsigned int i;
+	int ret;
+
+	ret = dma_get_sgtable(&priv->pdev->dev, &sgt, priv->dae_buf_vaddr,
+			     priv->dae_buf_paddr, priv->dae_buf_size);
+	if (ret) {
+		dev_err(&priv->pdev->dev,
+			"Cannot verify DAE physical contiguity: %d\n", ret);
+		return ret;
+	}
+
+	ret = -EINVAL;
+	for_each_sg(sgt.sgl, sg, sgt.orig_nents, i) {
+		phys_addr_t phys = sg_phys(sg);
+		size_t len = min_t(size_t, sg->length, remaining);
+
+		if (i && phys != next)
+			break;
+		next = phys + len;
+		remaining -= len;
+		if (!remaining) {
+			ret = 0;
+			break;
+		}
+	}
+
+	sg_free_table(&sgt);
+	if (ret)
+		dev_err(&priv->pdev->dev,
+			"DAE buffer is not physically contiguous or has incomplete backing\n");
+	else
+		dev_info(&priv->pdev->dev,
+			 "DAE buffer is physically contiguous (%zu bytes)\n",
+			 priv->dae_buf_size);
+
+	return ret;
+}
+
+static void amdsae_vma_close_ctx(struct amdsae_file *ctx)
+{
+	spin_lock(&ctx->lock);
+	ctx->uaddr = NULL;
+	ctx->size = 0;
+	spin_unlock(&ctx->lock);
+}
+
+static void amdsae_vma_close(struct vm_area_struct *vma)
+{
+	amdsae_vma_close_ctx(vma->vm_private_data);
+}
+
+/* The mapping base is baked into in-flight address translation: no moving. */
+static int amdsae_vma_mremap(struct vm_area_struct *vma)
+{
+	return -EINVAL;
+}
+
+#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 11, 0)
+/* Likewise no partial unmap: the mapping stays whole until fully closed. */
+static int amdsae_vma_may_split(struct vm_area_struct *vma, unsigned long addr)
+{
+	return -EINVAL;
+}
+#endif
+
+static const struct vm_operations_struct amdsae_vm_ops = {
+	.close = amdsae_vma_close,
+	.mremap = amdsae_vma_mremap,
+#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 11, 0)
+	.may_split = amdsae_vma_may_split,
+#endif
+};
+
+/* Map the driver's coherent DMA buffer, which may be CMA-backed. */
+int amdsae_mmap(struct file *file, struct vm_area_struct *vma)
+{
+	struct amdsae_file *ctx = file->private_data;
+	struct amdsae_dev *priv = ctx ? ctx->priv : NULL;
+	unsigned long map_size = vma->vm_end - vma->vm_start;
+	bool already;
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (!priv || !priv->pdev || !priv->dae_buf_vaddr)
+		return -ENODEV;
+
+	if (vma->vm_pgoff != 0 || map_size == 0 ||
+	    map_size > AMDSAE_DAE_SLOT_SIZE ||
+	    ctx->slot_off + AMDSAE_DAE_SLOT_SIZE > priv->dae_buf_size)
+		return -EINVAL;
+
+	/* One mapping per open file; the translation base is per file. */
+	ret = Check_connectivity(priv);
+	if (ret)
+		return ret;
+
+	/* Reserve the slot up front so concurrent mmaps on this file lose. */
+	spin_lock(&ctx->lock);
+	already = ctx->uaddr != NULL;
+	if (!already) {
+		ctx->uaddr = (void *)vma->vm_start;
+		ctx->size = map_size;
+	}
+	spin_unlock(&ctx->lock);
+	if (already)
+		return -EBUSY;
+
+#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 3, 0)
+	vm_flags_set(vma, VM_DONTDUMP | VM_DONTEXPAND | VM_DONTCOPY);
+#else
+	vma->vm_flags |= VM_DONTDUMP | VM_DONTEXPAND | VM_DONTCOPY;
+#endif
+
+	/* dma_mmap_coherent() takes the in-buffer offset via vm_pgoff. */
+	vma->vm_pgoff = ctx->slot_off >> PAGE_SHIFT;
+	ret = dma_mmap_coherent(&priv->pdev->dev, vma, priv->dae_buf_vaddr,
+				priv->dae_buf_paddr, priv->dae_buf_size);
+	if (ret) {
+		amdsae_vma_close_ctx(ctx);
+		return ret;
+	}
+
+	vma->vm_private_data = ctx;
+	vma->vm_ops = &amdsae_vm_ops;
+
+	return 0;
+}
diff --git a/drivers/crypto/sae/src/amdsae_pmfw_if.c b/drivers/crypto/sae/src/amdsae_pmfw_if.c
new file mode 100644
index 000000000000..d25ffef4f11a
--- /dev/null
+++ b/drivers/crypto/sae/src/amdsae_pmfw_if.c
@@ -0,0 +1,522 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+#include "amdsae_pmfw_if.h"
+#include <linux/delay.h>
+#include <linux/cleanup.h>
+
+struct pmfw pmfw_ops = {
+	.dpm_enabled = false,
+};
+static int pmfw_message_call(struct pmfw *this, u32 message, u32 *argument);
+static int pmfw_test_msg(struct pmfw *this);
+static int pmfw_get_version(struct pmfw *this, u32 *version);
+static int pmfw_turnon_sae(struct pmfw *this, u32 mbz);
+static int pmfw_turnoff_sae(struct pmfw *this, u32 mask);
+static int pmfw_set_soft_min_sae(struct pmfw *this, const u32 input,
+				 u32 *output);
+static int pmfw_get_current_sae_freq(struct pmfw *this, u32 input, u32 *output);
+static int pmfw_get_dpm_freq(struct pmfw *this, u32 input, u32 *dpm_freq);
+static int pmfm_get_dpm_table(struct pmfw *this);
+static int pmfw_setup_mailbox(struct pmfw *this, struct amdsae_dev *priv,
+			      struct pci_dev *pdev);
+
+static void pmfw_init_methods(struct pmfw *this)
+{
+	this->init = pmfw_init;
+	this->exit = pmfw_exit;
+	this->message_call = pmfw_message_call;
+	this->test_msg = pmfw_test_msg;
+	this->get_version = pmfw_get_version;
+	this->turnon_sae = pmfw_turnon_sae;
+	this->turnoff_sae = pmfw_turnoff_sae;
+	this->set_soft_min_sae = pmfw_set_soft_min_sae;
+	this->get_current_sae_freq = pmfw_get_current_sae_freq;
+	this->get_dpm_freq = pmfw_get_dpm_freq;
+	this->get_dpm_table = pmfm_get_dpm_table;
+	this->setup_mailbox = pmfw_setup_mailbox;
+}
+
+int pmfw_init(struct pmfw *this, void *arg)
+{
+	if (!this)
+		return -1;
+
+	(void)arg;
+	memset(&this->version, 0, sizeof(this->version));
+	memset(&this->mp1_mbox, 0, sizeof(this->mp1_mbox));
+	mutex_init(&this->lock);
+	pmfw_init_methods(this);
+
+	return 0;
+}
+
+void pmfw_exit(struct pmfw *this)
+{
+	if (!this)
+		return;
+
+	memset(&this->version, 0, sizeof(this->version));
+	memset(&this->mp1_mbox, 0, sizeof(this->mp1_mbox));
+	this->dpm_enabled = false;
+}
+
+static int mp1_mbox_init(struct mp1_mbox *this, struct amdsae_dev *adev)
+{
+	if (!this || !adev)
+		return -1;
+
+	memset(this, 0, sizeof *this);
+	if (!adev->mmio_base)
+		return -ENODEV;
+	if (adev->bar0_len != 2 * EXT_REGBAR)
+		return -ENODEV;
+
+	this->mp1_mailbox_virt_addr =
+		adev->mmio_base + EXT_REGBAR + 5 * 1024;
+	return 0;
+}
+
+static bool argument_in(u32 message)
+{
+	switch (message) {
+	case SAESMC_MSG_SetSoftMinSae:
+	case SAESMC_MSG_GetCurrentSaeFreq:
+	case SAESMC_MSG_TurnOnSae:
+	case SAESMC_MSG_TurnOffSae:
+	case SAESMC_MSG_QuerySaeclkDpmFreq:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static bool argument_out(u32 message)
+{
+	switch (message) {
+	case SAESMC_MSG_GetPmfwVersion:
+	case SAESMC_MSG_GetCurrentSaeFreq:
+	case SAESMC_MSG_QuerySaeclkDpmFreq:
+		return true;
+	default:
+		return false;
+	}
+}
+
+/*
+ * @brief  Send message to MP1 through mailbox and wait for response, with optional argument depending on message type
+ * @param this: the MP1 mailbox instance
+ * @param message: the message ID to be sent, defined in pmfw.h
+ * @param argument: pointer to the argument to be sent if applicable, and to store the returned argument if applicable. The actual argument value is message dependent, and should be constructed by the caller based on the message type.
+ * @return 0 if success, otherwise error code. If the message is sent and response is received successfully but the response indicates failure, return -1.
+ */
+static int mp1_message_call(struct mp1_mbox *this, u32 message, u32 *argument)
+{
+	int timeout;
+	u32 response = 0;
+
+	if (!this || !this->mp1_mailbox_virt_addr)
+		return -EINVAL;
+	if (message >= SAESMC_Message_Count)
+		return -EINVAL;
+
+	/* 1 wait until response is non-zero */
+	timeout = 100;
+	do {
+		response = ioread32(this->mp1_mailbox_virt_addr +
+				    MP1_MBOX_OFFSET_RESPONSE);
+		if (response != 0) {
+			break;
+		}
+		if (in_atomic() || irqs_disabled())
+			mdelay(2);
+		else
+			usleep_range(2000, 2500);
+		timeout--;
+		if (timeout <= 0) {
+			pr_err("Timeout waiting for response before sending message to MP1 mailbox\n");
+			return -ETIMEDOUT;
+		}
+	} while (response == 0);
+
+	/* 2 write 0 to response */
+	response = 0;
+	iowrite32(response, this->mp1_mailbox_virt_addr +
+		  MP1_MBOX_OFFSET_RESPONSE);
+
+	/* 3 write argument if it's defined depending on message */
+	if (argument && argument_in(message)) {
+		iowrite32(*argument, this->mp1_mailbox_virt_addr +
+			  MP1_MBOX_OFFSET_ARGUMENT);
+	}
+
+	/* 4 write message ID to message */
+	iowrite32(message, this->mp1_mailbox_virt_addr +
+		  MP1_MBOX_OFFSET_MESSAGE);
+
+	/* 5 wait until response becomes non-zero */
+	timeout = 100;
+	do {
+		response = ioread32(this->mp1_mailbox_virt_addr +
+				    MP1_MBOX_OFFSET_RESPONSE);
+		if (response != 0) {
+			break;
+		}
+		if (in_atomic() || irqs_disabled())
+			mdelay(2);
+		else
+			usleep_range(2000, 2500);
+		timeout--;
+		if (timeout <= 0) {
+			pr_err("Timeout waiting for response after sending message to MP1 mailbox\n");
+			return -ETIMEDOUT;
+		}
+	} while (response == 0);
+	if (response != SAESMC_Result_OK) {
+		pr_err("MP1 mailbox returned error response: 0x%08x\n",
+		       response);
+		return -EIO;
+	}
+
+	/* 6 if response is ok and expected argument, read argument */
+	if (argument && argument_out(message)) {
+		u32 return_argument = 0;
+
+		return_argument = ioread32(this->mp1_mailbox_virt_addr +
+					   MP1_MBOX_OFFSET_ARGUMENT);
+		if (argument) {
+			*argument = return_argument;
+		}
+	}
+	return 0;
+}
+
+static int pmfw_message_call(struct pmfw *this, u32 message, u32 *argument)
+{
+	if (!this)
+		return -1;
+
+	guard(mutex)(&this->lock);
+	return mp1_message_call(&this->mp1_mbox, message, argument);
+}
+
+static int pmfw_test_msg(struct pmfw *this)
+{
+	u32 message;
+	int err;
+
+	if (!this)
+		return -1;
+
+	message = SAESMC_MSG_TestMessage;
+	err = this->message_call(this, message, NULL);
+	return err;
+}
+
+static int pmfw_get_version(struct pmfw *this, u32 *version)
+{
+	u32 message, argument = 0;
+	int err;
+
+	if (!this || !version)
+		return -1;
+
+	if (this->version) {
+		*version = this->version;
+		return 0;
+	}
+	message = SAESMC_MSG_GetPmfwVersion;
+	err = this->message_call(this, message, &argument);
+	if (err == 0)
+		*version = argument;
+	return err;
+}
+
+static int pmfw_turnon_sae(struct pmfw *this, u32 mbz)
+{
+	u32 message;
+	int err;
+
+	if (!this)
+		return -1;
+
+	message = SAESMC_MSG_TurnOnSae;
+	err = this->message_call(this, message, &mbz);
+	return err;
+}
+
+static int pmfw_turnoff_sae(struct pmfw *this, u32 mask)
+{
+	u32 message;
+	int err;
+
+	if (!this)
+		return -1;
+
+	message = SAESMC_MSG_TurnOffSae;
+	err = this->message_call(this, message, &mask);
+	return err;
+}
+
+/*
+ * @note This require to enable PMFW for SAE in BIOS
+ */
+static int pmfw_set_soft_min_sae(struct pmfw *this, const u32 input,
+				 u32 *output)
+{
+	u32 message, argument = 0;
+	int err;
+
+	if (!this)
+		return -1;
+	if (!this->dpm_enabled) {
+		pr_info("DPM is not enabled in PMFW, skip getting DPM table\n");
+		return 0;
+	}
+
+	message = SAESMC_MSG_SetSoftMinSae;
+	argument = input;
+	err = this->message_call(this, message, &argument);
+	if (err) {
+		this->dpm_enabled = false;
+		return err;
+	}
+	if (output)
+		*output = argument;
+	return err;
+}
+
+static int pmfw_get_current_sae_freq(struct pmfw *this, u32 input, u32 *output)
+{
+	u32 message, argument = 0;
+	int err;
+
+	if (!this || !output)
+		return -1;
+
+	message = SAESMC_MSG_GetCurrentSaeFreq;
+	argument = input;
+	err = this->message_call(this, message, &argument);
+	if (err == 0)
+		*output = argument;
+	return err;
+}
+
+/*
+ * @note This require to enable PMFW for SAE in BIOS
+ */
+static int pmfw_get_dpm_freq(struct pmfw *this, u32 input, u32 *dpm_freq)
+{
+	u32 message, argument = 0;
+	int err;
+
+	if (!this || !dpm_freq)
+		return -1;
+
+	message = SAESMC_MSG_QuerySaeclkDpmFreq;
+	argument = input;
+	err = this->message_call(this, message, &argument);
+	if (err == 0)
+		*dpm_freq = argument;
+	return err;
+}
+
+static int pmfm_get_dpm_table(struct pmfw *this)
+{
+	int err = 0;
+	SAESMC_SaeClkSlice_e clock_slice_selector;
+	u32 argument = 0;
+	u8 dpm_level;
+
+	if (!this)
+		return -1;
+	for (clock_slice_selector = SAESMC_DAECLK;
+	     clock_slice_selector <= SAESMC_LCLK; clock_slice_selector++) {
+		SAESMC_MSG_QuerySaeclkDpmFreq_In_t *input =
+			(SAESMC_MSG_QuerySaeclkDpmFreq_In_t *)&argument;
+		SAESMC_MSG_QuerySaeclkDpmFreq_Out_t *output =
+			(SAESMC_MSG_QuerySaeclkDpmFreq_Out_t *)&argument;
+
+		input->clkSliceId = clock_slice_selector;
+		for (dpm_level = 0; dpm_level < 16; dpm_level++) {
+			input->mbzLow16 = 0;
+			input->dpmLevel = dpm_level;
+			input->reservedHi = 0;
+			err = this->get_dpm_freq(this, argument, &argument);
+			if (err) {
+				pr_err("Failed to get DPM frequency for slice %u at DPM level %u: %u",
+				       clock_slice_selector, dpm_level,
+				       output->tableFreqMhz);
+				this->dpm_enabled = false;
+				return err;
+			}
+			this->dpm_table[clock_slice_selector][dpm_level].val =
+				argument;
+		}
+		this->dpm_enabled = true;
+	}
+	return err;
+}
+
+/*
+ * @brief  Set up the MP1 mailbox and test the communication with MP1 by sending
+ * a test message, then get PMFW version and current SAE frequency as examples
+ * of using the mailbox communication. This function is called during driver
+ * initialization.
+ * @param priv: the amdsae device instance, used for PCI BAR access method
+ * @param pdev: the PCI device instance, used for logging
+ * @return 0 if success, otherwise error code
+ */
+static int pmfw_setup_mailbox(struct pmfw *this, struct amdsae_dev *priv,
+			      struct pci_dev *pdev)
+{
+	int err = 0;
+	u32 pmfw_version;
+
+	if (!this || !priv || !pdev)
+		return -1;
+
+	err = mp1_mbox_init(&this->mp1_mbox, priv);
+	if (err) {
+		dev_err(&pdev->dev, "Failed to initialize MP1 mailbox: %d",
+			err);
+		return err;
+	}
+	dev_info(&pdev->dev, "Successfully initialized MP1 mailbox");
+
+	/*
+	 * System Integration Recommended Sequence
+	 */
+	err = this->test_msg(this);
+	if (err) {
+		dev_err(&pdev->dev, "Failed to send test message to MP1: %d",
+			err);
+		return err;
+	}
+	dev_info(&pdev->dev, "Successfully sent test message to MP1");
+
+	err = this->get_version(this, &pmfw_version);
+	if (err) {
+		dev_err(&pdev->dev, "Failed to get PMFW version: %d", err);
+		return err;
+	}
+	this->version = pmfw_version;
+
+	return err;
+}
+
+/*
+ * @brief set a slice of SAE minimal frequency
+ * @param slice: the slice ID of the SAE clock, defined in pmfw.h
+ * @param target_freq_mhz: the target frequency in MHz to be set as the minimal frequency for the specified slice. The actual frequency set by PMFW may be different from the target frequency due to hardware limitation, and the resolved frequency will be returned through resolved_freq_mhz parameter.
+ * @param resolved_freq_mhz: pointer to store the resolved frequency in MHz that is actually set by PMFW as the minimal frequency for the specified slice. The caller can compare the resolved frequency with the target frequency to see if the target frequency can be achieved, and also can use the resolved frequency for later use if nedaed.
+ * @return 0 if success, otherwise error code. If the message is sent and response is received successfully but the response indicates failure, return -1.
+ * @note after setting the minimal frequency, PMFW needs some time to adjust the actual frequency to meet the new minimal frequency requirement, so the caller can wait for some time and check the current frequency to see if it reaches the resolved frequency. The waiting time may depend on the specific use case and can be adjusted accordingly.
+ * @note This require to enable PMFW for SAE in BIOS
+ */
+int sae_set_slice_freq(u32 slice, u32 target_freq_mhz, u32 *resolved_freq_mhz)
+{
+	u32 argument = 0;
+	int err;
+	SAESMC_MSG_SetSoftMinSae_In_t *input =
+		(SAESMC_MSG_SetSoftMinSae_In_t *)&argument;
+
+	/* first find the freqency supported */
+	input->clkSliceId = slice & 0xffu;
+	input->targetFreqMhz = target_freq_mhz & 0xffffu;
+	err = pmfw_ops.set_soft_min_sae(&pmfw_ops, argument, &argument);
+	if (err)
+		pr_err("Failed to set soft min SAE frequency for slice %u to target frequency %u MHz: %d\n",
+		       slice, target_freq_mhz, err);
+	return err;
+}
+
+/*
+ * @brief: Set SAE freqeuency as DPM level
+ */
+int sae_set_dpm_level(u32 dpm_level)
+{
+	int err, slice;
+	int timeout;
+	u32 resolved_freq_mhz[3];
+	u32 argument = 0;
+	u32 current_freq;
+	SAESMC_MSG_GetCurrentSaeFreq_In_t *current_freq_input =
+		(SAESMC_MSG_GetCurrentSaeFreq_In_t *)&argument;
+
+	if (!pmfw_ops.dpm_enabled) {
+		pr_err("DPM is not enabled in PMFW, cannot set DPM level\n");
+		return -1;
+	}
+	/* loop ver the slices */
+	for (slice = SAESMC_DAECLK; slice <= SAESMC_LCLK; slice++) {
+		/* lookup the frequency table */
+		resolved_freq_mhz[slice] =
+			pmfw_ops.dpm_table[slice][dpm_level].f.tableFreqMhz;
+		err = sae_set_slice_freq(slice, resolved_freq_mhz[slice],
+					 &resolved_freq_mhz[slice]);
+		if (err) {
+			pr_err("Failed to set DPM level %u for slice %u: %d\n",
+			       dpm_level, slice, err);
+			return err;
+		}
+	}
+	/* wait 2ms; busy-wait if in atomic context (e.g. scomp/sha) */
+	if (in_atomic() || irqs_disabled())
+		mdelay(2);
+	else
+		usleep_range(2000, 2500);
+	/* and get the current frequency */
+	for (slice = SAESMC_DAECLK; slice <= SAESMC_LCLK; slice++) {
+		timeout = 100;
+		do {
+			argument = 0;
+			current_freq_input->clkSliceId = slice;
+			err = pmfw_ops.get_current_sae_freq(&pmfw_ops, argument,
+							   &argument);
+			if (err) {
+				pr_err("Failed to get current SAE frequency for slice %u: %d\n",
+				       slice, err);
+				return err;
+			}
+			{
+				SAESMC_MSG_GetCurrentSaeFreq_Out_t *freq =
+					(SAESMC_MSG_GetCurrentSaeFreq_Out_t *)&argument;
+
+				current_freq = freq->currentFreqMhz;
+			}
+			if (current_freq == resolved_freq_mhz[slice])
+				break;
+			if (in_atomic() || irqs_disabled())
+				mdelay(4);
+			else
+				usleep_range(4000, 4500);
+		} while (--timeout > 0); /* wait until timeout */
+		if (timeout <= 0) {
+			pr_err("Timeout waiting for SAE frequency for slice %u\n",
+			       slice);
+			return -ETIMEDOUT;
+		}
+	}
+	return err;
+}
diff --git a/drivers/crypto/sae/src/amdsae_sysfs.c b/drivers/crypto/sae/src/amdsae_sysfs.c
new file mode 100644
index 000000000000..56ffbd4e22a3
--- /dev/null
+++ b/drivers/crypto/sae/src/amdsae_sysfs.c
@@ -0,0 +1,256 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include "amdsae.h"
+
+#define CLK0_CLK0_CURRENT_CNT 0x0006F0AC
+#define CLK0_CLK1_CURRENT_CNT 0x0006F0B0
+#define CLK0_CLK2_CURRENT_CNT 0x0006F0B4
+
+enum amdsae_profile_counter {
+	AMDSAE_UNCOMPRESS_NSEC,
+	AMDSAE_UNCOMPRESS_BYTES,
+	AMDSAE_UNCOMPRESS_COUNT,
+	AMDSAE_COMPRESSED_BYTES,
+};
+
+static u32 tick2clock(u32 tick)
+{
+	return (tick * 100) / 96000;
+}
+
+static int read_clk(u32 clk_addr, u32 *value)
+{
+	int ret;
+
+	ret = amd_smn_read(0, clk_addr, value);
+	if (ret)
+		pr_err("Failed to read clock at address 0x%08x: %d\n",
+		       clk_addr, ret);
+	return ret;
+}
+
+static ssize_t clock_read(char __user *ubuf, size_t cnt, loff_t *ppos,
+			  u32 clk_addr)
+{
+	char buf[32];
+	u32 value;
+	int ret, n;
+
+	ret = read_clk(clk_addr, &value);
+	if (ret)
+		return ret;
+
+	n = scnprintf(buf, sizeof(buf), "%u\n", tick2clock(value));
+	return simple_read_from_buffer(ubuf, cnt, ppos, buf, n);
+}
+
+static ssize_t daeclk_read(struct file *f, char __user *ubuf,
+			   size_t cnt, loff_t *ppos)
+{
+	return clock_read(ubuf, cnt, ppos, CLK0_CLK0_CURRENT_CNT);
+}
+
+static ssize_t hclk_read(struct file *f, char __user *ubuf,
+			 size_t cnt, loff_t *ppos)
+{
+	return clock_read(ubuf, cnt, ppos, CLK0_CLK1_CURRENT_CNT);
+}
+
+static ssize_t lclk_read(struct file *f, char __user *ubuf,
+			 size_t cnt, loff_t *ppos)
+{
+	return clock_read(ubuf, cnt, ppos, CLK0_CLK2_CURRENT_CNT);
+}
+
+static const struct file_operations daeclk_fops = {
+	.owner = THIS_MODULE,
+	.read = daeclk_read,
+	.llseek = default_llseek,
+};
+
+static const struct file_operations hclk_fops = {
+	.owner = THIS_MODULE,
+	.read = hclk_read,
+	.llseek = default_llseek,
+};
+
+static const struct file_operations lclk_fops = {
+	.owner = THIS_MODULE,
+	.read = lclk_read,
+	.llseek = default_llseek,
+};
+
+static u64 profile_counter_value(struct amdsae_dev *priv,
+				 enum amdsae_profile_counter counter)
+{
+	u64 value;
+
+	mutex_lock(&priv->file_lock);
+	switch (counter) {
+	case AMDSAE_UNCOMPRESS_NSEC:
+		value = priv->uncompress_nsec;
+		break;
+	case AMDSAE_UNCOMPRESS_BYTES:
+		value = priv->uncompress_bytes;
+		break;
+	case AMDSAE_UNCOMPRESS_COUNT:
+		value = priv->uncompress_count;
+		break;
+	case AMDSAE_COMPRESSED_BYTES:
+		value = priv->compressed_bytes;
+		break;
+	default:
+		value = 0;
+		break;
+	}
+	mutex_unlock(&priv->file_lock);
+	return value;
+}
+
+static ssize_t profile_counter_read(struct file *file, char __user *buf,
+				    size_t count, loff_t *ppos,
+				    enum amdsae_profile_counter counter)
+{
+	struct amdsae_dev *priv = file->private_data;
+	char tmp[32];
+	int len;
+
+	len = scnprintf(tmp, sizeof(tmp), "%llu\n",
+			(unsigned long long)profile_counter_value(priv,
+								  counter));
+	return simple_read_from_buffer(buf, count, ppos, tmp, len);
+}
+
+static ssize_t uncompress_nsec_read(struct file *file, char __user *buf,
+				    size_t count, loff_t *ppos)
+{
+	return profile_counter_read(file, buf, count, ppos,
+				    AMDSAE_UNCOMPRESS_NSEC);
+}
+
+static ssize_t uncompress_bytes_read(struct file *file, char __user *buf,
+				     size_t count, loff_t *ppos)
+{
+	return profile_counter_read(file, buf, count, ppos,
+				    AMDSAE_UNCOMPRESS_BYTES);
+}
+
+static ssize_t uncompress_count_read(struct file *file, char __user *buf,
+				     size_t count, loff_t *ppos)
+{
+	return profile_counter_read(file, buf, count, ppos,
+				    AMDSAE_UNCOMPRESS_COUNT);
+}
+
+static ssize_t compressed_bytes_read(struct file *file, char __user *buf,
+				     size_t count, loff_t *ppos)
+{
+	return profile_counter_read(file, buf, count, ppos,
+				    AMDSAE_COMPRESSED_BYTES);
+}
+
+/* Any write clears all profiling counters. */
+static ssize_t profile_counter_write(struct file *file, const char __user *buf,
+				     size_t count, loff_t *ppos)
+{
+	struct amdsae_dev *priv = file->private_data;
+
+	mutex_lock(&priv->file_lock);
+	priv->uncompress_nsec = 0;
+	priv->uncompress_bytes = 0;
+	priv->uncompress_count = 0;
+	priv->compressed_bytes = 0;
+	mutex_unlock(&priv->file_lock);
+	return count;
+}
+
+static const struct file_operations uncompress_nsec_fops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.read = uncompress_nsec_read,
+	.write = profile_counter_write,
+	.llseek = default_llseek,
+};
+
+static const struct file_operations uncompress_bytes_fops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.read = uncompress_bytes_read,
+	.write = profile_counter_write,
+	.llseek = default_llseek,
+};
+
+static const struct file_operations uncompress_count_fops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.read = uncompress_count_read,
+	.write = profile_counter_write,
+	.llseek = default_llseek,
+};
+
+static const struct file_operations compressed_bytes_fops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.read = compressed_bytes_read,
+	.write = profile_counter_write,
+	.llseek = default_llseek,
+};
+
+int init_amdsae_sysfs(struct amdsae_dev *priv)
+{
+	struct dentry *dir;
+
+	dir = debugfs_create_dir(DRIVER_NAME, NULL);
+	if (IS_ERR_OR_NULL(dir))
+		return dir ? PTR_ERR(dir) : -ENOMEM;
+
+	priv->dbg_dir = dir;
+	if (IS_ERR_OR_NULL(debugfs_create_file("daeclk", 0400, dir, NULL,
+					       &daeclk_fops)) ||
+	    IS_ERR_OR_NULL(debugfs_create_file("hclk", 0400, dir, NULL,
+					       &hclk_fops)) ||
+	    IS_ERR_OR_NULL(debugfs_create_file("lclk", 0400, dir, NULL,
+					       &lclk_fops)) ||
+	    IS_ERR_OR_NULL(debugfs_create_file("uncompress_nsec", 0600, dir,
+					       priv, &uncompress_nsec_fops)) ||
+	    IS_ERR_OR_NULL(debugfs_create_file("uncompress_bytes", 0600, dir,
+					       priv, &uncompress_bytes_fops)) ||
+	    IS_ERR_OR_NULL(debugfs_create_file("uncompress_count", 0600, dir,
+					       priv, &uncompress_count_fops)) ||
+	    IS_ERR_OR_NULL(debugfs_create_file("compressed_bytes", 0600, dir,
+					       priv, &compressed_bytes_fops))) {
+		debugfs_remove_recursive(dir);
+		priv->dbg_dir = NULL;
+		return -ENOMEM;
+	}
+
+	return 0;
+}
+
+void exit_amdsae_sysfs(struct amdsae_dev *priv)
+{
+	debugfs_remove_recursive(priv->dbg_dir);
+	priv->dbg_dir = NULL;
+}
-- 
2.43.0

