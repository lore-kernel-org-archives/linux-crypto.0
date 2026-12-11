Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985556;
	b=OeAMpAFlNcFnw4J1u+pGGboD7/Bu/xgzxaV2FfjaD1M2fjE1U/aZ3JcN1onXGreDdREv
	 KhEaqucy1+KliAQR78J48bY4DR7kdnN20c8MvUWxZ3IhKxPPCAsg24AG5ynbKrWSAxZ2y
	 tbJm/2QUdVVvLRJhjd/KmJ0Je9T4fG/yK09XnhLHMfxtk/l8Dk8WAp74lERNh/3xFw2bJ
	 2hapckuzyCTCrkkLcrWiI++jVv7h6e0rlNcyoxzkgrJXWQRzWfCmLbicQob7ddiUAUbUI
	 fw2jjYFW4v+WDAUGbgT89LfUCSCpwdjsiiXrlmAt1QjPn/gnM8XYr86owPmoxQfZYHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985556;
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
	bh=C9hpfUTrR42puqx+VnjAOmr/I1kabVjOBrusWV7x6hY=;
	b=sma2Ctr/Ql3vaIIDAMAK9hHef2hiBT1ZvtX76gyXHmm/f7vxXWFWERVz8Ole5FQJveyJ
	 RVAn5B0wHNauUBU1lkQwglKoWeUxXRai2XzU3ozggX/9UwtTfc9pDkxTLSRMjDTSkhOt7
	 Q/wkskOboeSpCyOXFMvO3vpO4g6fLJ5TGpSJjGNNe2RyYaIvpIFZxdCgFkAMifXOKKvHQ
	 mI3mQay9wCTrcoL1f14b+SaD9M2arQCkTA7pgTJk0b7HM0J6ElidAWcOca0/gPzU2nRx2
	 48Sm63LKxReD2BcYJu6UDximIg54FB6iSI4+dms1v7poiS8P8Sn82EoyreM4fBECarA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=H672oADS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.9
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010009.outbound.protection.outlook.com [40.93.198.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF9B606A325;
	Fri, 11 Dec 2026 10:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF9B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=H672oADS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XXaAJkcZZ+CnKQXHRQZDv24m0yh9OPGtaMc3TITaDq34cgf0+KCskySk+ZZI2wHuqgahdd3mwClfOL1ntFiu/BDPFJhYGHT+W3+IymdFENpMUpSLaAj6e1AR3WXpRZPPvffu1UdB92nRB+Gwr3vMT+Q762tTFh/LSp117gAIla/R4fBihe9evOzeGb9g7YdCwQ9XZfL2ssXUoi6ncnldHQkxwREmuTWZ1yAYD/+xnO+vi0t6zxDwyfryoJlpMPDE1RiadmJDfImBjFMQ+rw1jCFpOA1fQgwOxXLBm3QJAO/1PPcKnXm/VBkFtug6zX6gkcuIRIIZDzKKn4P/lx2gyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9hpfUTrR42puqx+VnjAOmr/I1kabVjOBrusWV7x6hY=;
 b=yXeIMPTPcvLrVHAWUPNb6O7KrHAAjnJ2GOoOSHtX1GJvVougw8JqBdcf69k9l+GJ1JcDzwxPluilxdjVXGZN5BlYaHG8gkg0FrFFPosTdEeupB9cw1TAKMbzAY6M06pDEmrW23qW5kkM1RMeGDAvhwtHvioE7CQUwwa9OfWnDyuOFZNuTKaZYv2kOVabPiHsFlMpv387eNST/+OhoAVw83bNpylKJBwZZl2wh/Stgt7gMFvPBr8X+JJOR+E5ohLshVEUwxxo5BdlDhZyACx48jBAdyrRBvcmUAnBr3EckyQFTMaGEAImyDO2nyMTyQ6V/Pab7bonMFfR6WjJPbZ4pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C9hpfUTrR42puqx+VnjAOmr/I1kabVjOBrusWV7x6hY=;
 b=H672oADS10UCNRBIcVjlQ6GQa+vFJ4uie6wXQ+rMOMdeut5f3dbnISWxvkUzDi126p+gt2/xlNkLAH6m/XceJkZK00IpwESQ8HYcGgU/tKl3WKz3GyZIqvTN8ngPy/aayR6Zx8uMRhGEbjY6FAj4JQCNl/ZWzrl4xV7MaPa7A2w=
Received: from CY8P222CA0001.NAMP222.PROD.OUTLOOK.COM (2603:10b6:930:6b::28)
 by DS7PR12MB6142.namprd12.prod.outlook.com (2603:10b6:8:9a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 10:39:10 +0000
Received: from EA8PEPF00000006.namprd05.prod.outlook.com
 (2603:10b6:930:6b:cafe::35) by CY8P222CA0001.outlook.office365.com
 (2603:10b6:930:6b::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 10:39:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 EA8PEPF00000006.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 10:39:09 +0000
Received: from aiemdee.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 04:38:55 -0600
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
Subject: [PATCH kernel 1/4] crypto/ccp/tio: Keep the SEV-TIO host state in the TSM device driver data
Date: Fri, 11 Dec 2026 21:38:10 +1100
Message-ID: <20261211103813.3880585-2-aik@amd.com>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF00000006:EE_|DS7PR12MB6142:EE_
X-MS-Office365-Filtering-Correlation-Id: e6e0dccf-cc46-4dc8-307c-08df5772fd70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|7416014|376014|36860700016|1800799024|11063799006|261009223027099003|6133799003|3023799007|22082099003|18002099003|56012099006|261021130227099003|261021121427099003|261021123027099003|261021133027099003|261021135927099003|261028144727099003|261102123227099003|261026135527099003|261022105027099003|261022075727099003|261022113327099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UqSoKfiQPHaC8QkxCYuIkGSCUPYmyEqktdbOh/DkBRJzC+1xv9g6B+/Vh+xLSyibG5ovK4nnwoOVAqFYfS72Q+fu1Ey0BTvXN0lNGU2A9zKkt+qVzW8LohFJ1DibP/dqznq/I1bZrKB1LjnG20d6uQksHI70b51lnn/p+X0xVXQZgNsQ71GpH2a4U+o3Jx2MP81pYoR72ymhcREtO+Hn97tkyw3QJmVmJmTH0M3639c6B+89Z0sOptsN/alB7kWf5vVh/4aCQ3nx65YSaN2yc9xrWrcSoXPWoFkrAjDs7EQqr0RXsaCir7bJsP4jwG09VD9UvHfcQccZEOwNEi8PrCpWujJk9n4HKROTWThzax6Kj+hxogxMcWG2bofQT2ol2shEFn+tmaKQWOfukotmNsUuMAKv2p8oyRmGgKG9HO31Ef/XVSYCKtrRWiEyaqgvkavvn/YyS+qz8j1LaUXr6xYMfJnfRNzmtcduBHXWmZNM98F2GgK6QU/t1itm+nNPvhwqo8/DrAsQinqgKFtvaOYwN3TO+2VcTR9OaJCsj4U/PpqmMOtbHz5YMEAaHXttJfN9XaWUr8h+G6a33wQEc1RNIt3BSoEfJAJfj22FLnWfp/dqS2H4pycPl8/cWdgUhWI4CzdKlmh2ZLtJWY6XmCJmYcOPWmibsER60O5T0hhcCIyoOC+SmkF0lSGyFhnlYKb5gfXca2wlmonBgzWGEQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(7416014)(376014)(36860700016)(1800799024)(11063799006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(56012099006)(261021130227099003)(261021121427099003)(261021123027099003)(261021133027099003)(261021135927099003)(261028144727099003)(261102123227099003)(261026135527099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yjQZI5W72aybO6l3owPFUCvpFB2EOGvwS0Tk6AeLM+lwpTOrHqlhBu176DcumaZVy0z8bUO9hzK76prwBWM1+fnLB2KXwxos1F35Gq7QadIcC0RpbOeXDVDlQdBf1XEWJYZSGFT4sLAIekDRNDXIODlVDdofzZ+SbSc2Ud8JoaE3HjS2K3YwTThWGouyNos4zVjYXp/DaXWyg2gfdRLAjTvfEw6BYF5kGm5AL2agXeQ2sznB+/r9uLp4u7gPlt8AbgwjkAnLwemGu5vXYGy30iApwjqSJ9Fl+zRW9TN98ZvEchlK3Y5MI69P3tRBS4ZIZku9Kp4c4x7QGW9WAV/N6cJmf1XwYRaPTvBcaURE/z6TM6sCAGYFbhw5hAK58XqGF6DG3o7VLfwd1zIWwQZO59RlVX643yvYjd5VPdPW8YtXauEy4fqPI3iLsTpL/Vkf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:39:09.8428
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e6e0dccf-cc46-4dc8-307c-08df5772fd70
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000006.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6142

struct sev_device carries two SEV-TIO host pointers, tsmdev and tio_status,
which makes ccp the owner of the TSM state although only the TSM code uses
it.

Make the TIO status the driver data of the TSM device, which is a child of
the PSP device (struct sev_tio_host), and drop both pointers from struct
sev_device. tsm_dev_to_sev() now returns the driver data instead of walking
up to the PSP device. The TSM device is found by looking for the child of
the PSP device when it needs to be destroyed, and struct tio_dsm does not
need a pointer to struct sev_device anymore.

tsm_register() exposes the TSM device before its driver data can be set so
dsm_probe() refuses devices until the data is there.

No functional change otherwise.

Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
---
 drivers/crypto/ccp/sev-dev-tio.h |  9 ++-
 drivers/crypto/ccp/sev-dev.h     |  5 --
 drivers/crypto/ccp/sev-dev-tio.c |  2 +-
 drivers/crypto/ccp/sev-dev-tsm.c | 79 ++++++++++++++------
 drivers/crypto/ccp/sev-dev.c     |  6 +-
 5 files changed, 67 insertions(+), 34 deletions(-)

diff --git a/drivers/crypto/ccp/sev-dev-tio.h b/drivers/crypto/ccp/sev-dev-tio.h
index 67512b3dbc538..f3e3fbc2192b4 100644
--- a/drivers/crypto/ccp/sev-dev-tio.h
+++ b/drivers/crypto/ccp/sev-dev-tio.h
@@ -57,7 +57,6 @@ struct tsm_dsm_tio {
 struct tio_dsm {
 	struct pci_tsm_pf0 tsm;
 	struct tsm_dsm_tio data;
-	struct sev_device *sev;
 };
 
 /* Data object IDs */
@@ -111,6 +110,14 @@ struct sev_tio_status {
 	u8 reserved2[12];
 } __packed;
 
+/* Describes a SEV-TIO host TSM, it is the driver data of the TSM device */
+struct tio_host {
+	struct sev_tio_status status;
+};
+
+/* Set by sev_tsm_init_locked(), see dsm_probe() for when it is not set yet */
+#define tsm_dev_to_tio_host(tsmdev)	((struct tio_host *)dev_get_drvdata(&(tsmdev)->dev))
+
 int sev_tio_init_locked(void *tio_status_page);
 int sev_tio_continue(struct tsm_dsm_tio *dev_data);
 
diff --git a/drivers/crypto/ccp/sev-dev.h b/drivers/crypto/ccp/sev-dev.h
index d5e596606defc..affeacb154537 100644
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
diff --git a/drivers/crypto/ccp/sev-dev-tio.c b/drivers/crypto/ccp/sev-dev-tio.c
index 37ace91a7d4d8..a424fc4a9e9e7 100644
--- a/drivers/crypto/ccp/sev-dev-tio.c
+++ b/drivers/crypto/ccp/sev-dev-tio.c
@@ -15,7 +15,7 @@
 #include "sev-dev-tio.h"
 
 #define to_tio_status(dev_data)	\
-		(container_of((dev_data), struct tio_dsm, data)->sev->tio_status)
+		(&tsm_dev_to_tio_host(container_of((dev_data), struct tio_dsm, data)->tsm.base_tsm.tsm_dev)->status)
 
 #define SLA_PAGE_TYPE_DATA	0
 #define SLA_PAGE_TYPE_SCATTER	1
diff --git a/drivers/crypto/ccp/sev-dev-tsm.c b/drivers/crypto/ccp/sev-dev-tsm.c
index 0220b27edab62..097d694b64e8c 100644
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
@@ -213,21 +207,26 @@ static struct pci_tsm *tio_pf0_probe(struct pci_dev *pdev, struct sev_device *se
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
+	/*
+	 * tsm_register() makes the TSM device visible before sev_tsm_init_locked() can set its
+	 * driver data (the TIO status, see tsm_dev_to_tio_host()), so a device connected in this
+	 * short window must be refused as the PSP commands need the status.
+	 */
+	if (!tsm_dev_to_tio_host(tsmdev))
+		return NULL;
 
 	if (is_pci_tsm_pf0(pdev))
-		return tio_pf0_probe(pdev, sev);
+		return tio_pf0_probe(pdev, tsmdev);
 	return NULL;
 }
 
@@ -346,17 +345,40 @@ static const struct pci_tsm_ops sev_tsm_ops = {
 	.disconnect = dsm_disconnect,
 };
 
+static int match_sev_tio_tsm(struct device *dev, const void *data)
+{
+	struct tsm_dev *tsmdev = container_of(dev, struct tsm_dev, dev);
+
+	return dev->class && !strcmp(dev->class->name, "tsm") &&
+	       tsmdev->pci_ops == &sev_tsm_ops;
+}
+
+/* Finds the TSM device which sev_tsm_init_locked() created under the PSP, takes a reference */
+static struct tsm_dev *sev_tio_find_tsm(struct device *psp)
+{
+	struct device *dev = device_find_child(psp, NULL, match_sev_tio_tsm);
+
+	return dev ? container_of(dev, struct tsm_dev, dev) : NULL;
+}
+
 void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
 {
-	struct sev_tio_status *t = kzalloc_obj(*t);
+	struct tio_host *host = kzalloc_obj(*host);
+	struct sev_tio_status *t;
 	struct tsm_dev *tsmdev;
 	int ret;
 
-	WARN_ON(sev->tio_status);
-
-	if (!t)
+	if (!host)
 		return;
 
+	t = &host->status;
+
+	tsmdev = sev_tio_find_tsm(sev->dev);
+	if (WARN_ON(tsmdev)) {
+		put_device(&tsmdev->dev);
+		goto free_exit;
+	}
+
 	ret = sev_tio_init_locked(tio_status_page);
 	if (ret) {
 		pr_warn("SEV-TIO STATUS failed with %d\n", ret);
@@ -369,6 +391,13 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
 
 	memcpy(t, tio_status_page, sizeof(*t));
 
+	/*
+	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
+	 * the driver data set before the device is visible. Until it is set, dsm_probe()
+	 * refuses to connect devices.
+	 */
+	dev_set_drvdata(&tsmdev->dev, host);
+
 	pr_notice("SEV-TIO status: EN=%d INIT_DONE=%d rq=%d..%d rs=%d..%d "
 		  "scr=%d..%d out=%d..%d dev=%d tdi=%d algos=%x\n",
 		  t->tio_en, t->tio_init_done,
@@ -379,21 +408,27 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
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
+free_exit:
+	kfree(host);
 }
 
 void sev_tsm_uninit(struct sev_device *sev)
 {
-	if (sev->tsmdev)
-		tsm_unregister(sev->tsmdev);
+	struct tio_host *host;
+	struct tsm_dev *tsmdev;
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
index 52fb208b71ab4..06f09d4dfe21a 100644
--- a/drivers/crypto/ccp/sev-dev.c
+++ b/drivers/crypto/ccp/sev-dev.c
@@ -2998,8 +2998,7 @@ static void sev_firmware_shutdown(struct sev_device *sev)
 	 * Calling without sev_cmd_mutex held as TSM will likely try disconnecting
 	 * IDE and this ends up calling sev_do_cmd() which locks sev_cmd_mutex.
 	 */
-	if (sev->tio_status)
-		sev_tsm_uninit(sev);
+	sev_tsm_uninit(sev);
 
 	/*
 	 * Remove the sysfs interface before taking the sev_cmd_mutex.
@@ -3014,9 +3013,6 @@ static void sev_firmware_shutdown(struct sev_device *sev)
 
 	__sev_firmware_shutdown(sev, false);
 
-	kfree(sev->tio_status);
-	sev->tio_status = NULL;
-
 	mutex_unlock(&sev_cmd_mutex);
 }
 
-- 
2.55.0

