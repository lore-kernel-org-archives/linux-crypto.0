Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798594327;
	b=QkXq1+xbw7/XL1iOeI6/PVI/2iAdrlDS7kw81gxV5OFRxK0aPJ1om/vSC1UH4R+RFigr
	 V7tuuGQa5Ylz6F4Nfy5kcYGE0gvV1gLYFHbON+56gPHGTQAvKbEw/ZeuHLOquH2LY7dyf
	 l0Zzp1/NvCD5tNcRQYCrSp5RHq1hiKqpDHB80CcRB3L35quewjZ7A2qMXIcj8t0prQCNb
	 rQhcHAn3mpT0cSJP5/sOkxdVIJCSwU43bAT82F1yIR6wHoX07y46+a4ibjihg/vDOO4GL
	 2/KKfA2o3hwKCOFZYKvkWKCIgYwMgsF3c87a0j/GB4tpwE1M3qv7am2+X09ub3I2zCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594327;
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
	bh=RIq+6PJIkWqn2ABAya6ini4zY0jKxPJ4vWO3hmeBPJA=;
	b=XGaBE19bXAj+SbAxfB0PzKlvVflggLu99JH0gJRDaN6Gfz/u+GRX9hGNvc8LegeAv7xo
	 ckpJhXmo5Xh2HHaivhRJbgloCP8lBSp+0bym7F0bz1lPMAEjPA2SaVGbs0W2YUkS44l/1
	 3iOYM9w4p0ZwcMEKYdTAme6CGwQ6oMTbIwNOApZz81XniyyFj9AzbqPyBPixbLysLZzUp
	 dTcrcuuH2sGEimtfqyU83ea/5RdGd8DWwO2MTvWzGeLm6IxDUCC6FgwTr/upzjHQYVLJ5
	 IuhyDG/GBGT/Vd0oQY98L5g6rpV9ee4RL7tggrVZJ4VfQaXsbVbQD7mUDHBvLzW0IyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Wr7snXSf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.13
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012013.outbound.protection.outlook.com [40.107.209.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A84B606A31F;
	Wed, 30 Dec 2026 01:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A84B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Wr7snXSf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WBsuJuBKbBeZ3ajHLDqtGoA3IRFYyXMgFI5nn+7lF7KzcdyZPaIapwCuUw1cgHNn4Dk6TUOjvDEU7C8lyx9g0yxJZBTT64n94mqDwMjR2NGyCsrLhJmaM3vz+Vw1FiXFbsjZubD1Wyq+NgAX7u2DVT66LbftHE67uIKn0t09MQnO6LhL0m3Z5Mjdp8gGRzavIQT+A4Suq3IWeWYl2YgTKjcq48pYwW5rueKd3HCIGEv5de7q/aR6hBPX7L5PZXO9CkRx+S6tKN5jn4AXRT2pdqatvHbq1/qOkACQLFDVxEUhSfLtI5pjq2KDrLp3OCQdQNyiEp0EkO+Wofn6FfarhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RIq+6PJIkWqn2ABAya6ini4zY0jKxPJ4vWO3hmeBPJA=;
 b=Zm2TCfrHaziyN2/bvULeTL/AY7imXUC22nEqw7ZPtO2HrU1qH4llp6NBCZ0WvrzRjXq9iaQdAMSlO/V+3xO3o4pbnG03WjG87k0Mnc1DCTLxO8domn5DpdfHTyJpxQctUM/7fZ8gcLgw6v2RKOu3vW+ANrID56B7Z4p2PvoBbVe5Ty3je5N0kM02ljRlnofOqzVi6A6ccv+XGzko5LWog0ycOh75WyIjp5iIbvIZ7+618gvjf0UCE+St6zaC/m5616mx9Ih3JM41qJD62gWkZraW4Xd1ivr9UHuFaReV7R2NtvYEw3KXi4+g35FTZbXL1N/ohCgj6EGU9glR5Xw6MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RIq+6PJIkWqn2ABAya6ini4zY0jKxPJ4vWO3hmeBPJA=;
 b=Wr7snXSfDPI+XRwVnWISLR39oAmA5cXVZzit29f8dP3+odwTcsG+ThRpOkK1ddPYNteBfBZt+9JFeOYaau80r+am1+S07sNK9fIzwPfJyNYwDtsiIvfU0z/oY6rIheriZBsD8JKZro7zouio02ukcOXJx8nyHneeVa7nS7vnmAE=
Received: from BN9P220CA0018.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:13e::23)
 by SA1PR12MB999084.namprd12.prod.outlook.com (2603:10b6:806:4a1::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 01:32:02 +0000
Received: from BN7PEPF00000092.namprd03.prod.outlook.com
 (2603:10b6:408:13e:cafe::34) by BN9P220CA0018.outlook.office365.com
 (2603:10b6:408:13e::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 01:32:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF00000092.mail.protection.outlook.com (10.167.245.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 01:32:02 +0000
Received: from aiemdee (10.180.168.240) by satlexmb10.amd.com (10.181.42.219)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 19:31:32 -0600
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
Subject: [PATCH kernel v2 1/5] crypto/ccp/tio: Rename struct tsm_dsm_tio to struct tio_dsm_data
Date: Wed, 30 Dec 2026 12:30:33 +1100
Message-ID: <20261230013037.2314048-2-aik@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF00000092:EE_|SA1PR12MB999084:EE_
X-MS-Office365-Filtering-Correlation-Id: 10dcc3d8-9e07-4ad8-3b20-08df6614b46c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|3023799007|22082099003|18002099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	N7PGZJiIWZQiq0UStHFTIBkyy7lzpMGRgwnD5TaN827BmtdndrZRm00IUrdyDoOlWqdUoCcXDgaN7Mw07O7uju6wPlSTvETnP7FqP98k6Vwu+hObGzddCxrl1IY+0UA9n6MguCk8JYQ3z7jMb+WNSBGNJyd3/xb0qycprsyUuhmhXEagpWr4lvjxFILR61TIQvx0zCIJXkB99jg+MuS5Yg5iFqLKitvianCLchPsKVaW6LZnghGdJD4qg64yR4JddTGF7GtxHbGw16D1dvGkWbKnV/Xs2+qSPkznxd8d+aSaCvqoLMbiR2pmPreJOudU9KFU1ttItmIhrbDL7QwLpc9ftRz5TL/5xDIdJooSLASeHBqMqf87L2R5q7pTPUclaGZN1jQDwD/jeQpyCFsJDWGmATaNXovLh6UhHbDyUpkUmFUu8PLcZCRQJcZ1EXa+kxW1aIVGIJ7Cko7BgOGkyhDaXQN/GP4ud0n8WYyKRrR8hrLHyDVZ2itR+y47sIEdgjG8syYoujJ3GFS4ED7u9BC8ydeVVobXV/LGyvfYF/cXuAG12hzGKJgnNDr4LgDAPoAydMJFTeuRDV/a+a7lJyzyEkJ75tvv4Mo6JBXIB6bfVSPi8N3sVO1LUKWhMHEYV8h5lokCKXKBYhOXWoDe+jf16NDqzpa93YE45+omS6dWuTbMzdb3QAsw81xBLsH+5vxAhkc27noWvH9SG2HGLw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(3023799007)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	b98i1zdZiVA34s/rUE0ld1F9kkjArUgqnPpPnJjL8QdfHUtNoZLyedlzXTg7rb4BtwOaTLTdzxvFrRiFLb5ceakicJ6pLTwRHahNQJjM2S0a7+qedUphPGuleoy63yuIj3QeRkEWk5Ni2k0VcZjprN5IhJF3Sl0nWB0iPxHHEETAFs7mROBwJC/tWBI+w06XLFoNrstr4MQq0RYBBZr5Zm2Y+7lRjh/USS8AHKKXrXbPX4nbrMu9i13XrfQVasuYNTp+aBpulTM5VSGeqMc+POzfjjIOizkDQqJ4ia0XfqKR7qzJ5WAMqTQZc1bGNWIMavce5SZ/mlQnKveDbbZ+BBBbcXIrs/AYfOZl3tRaDvFTANHT/NxIP+VehaNsVcBFqhPQ9VxvgmCOipaF4jzDk0mhO4nnMiVwsZXyMEjL1grvphKZuUWYl2DJ3+I/lyqs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 01:32:02.1865
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 10dcc3d8-9e07-4ad8-3b20-08df6614b46c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000092.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999084

struct tsm_dsm_tio is the per-device data of the SEV-TIO PSP commands.
The prefix suggests it is from the TSM subsystem but it all belongs
to the TIO TSM driver.

Change the prefix to tio_ to make the subsystem<->driver distinction
clearer.

No functional change.

Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
---

Too many small structures around and it got confusing to myself :-/
---
 drivers/crypto/ccp/sev-dev-tio.h | 14 +++++++-------
 drivers/crypto/ccp/sev-dev-tio.c | 18 +++++++++---------
 drivers/crypto/ccp/sev-dev-tsm.c |  6 +++---
 3 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/ccp/sev-dev-tio.h b/drivers/crypto/ccp/sev-dev-tio.h
index 67512b3dbc538..8916a04e87b7c 100644
--- a/drivers/crypto/ccp/sev-dev-tio.h
+++ b/drivers/crypto/ccp/sev-dev-tio.h
@@ -31,7 +31,7 @@ struct tsm_spdm {
 };
 
 /* Describes TIO device */
-struct tsm_dsm_tio {
+struct tio_dsm_data {
 	u8 cert_slot;
 	struct sla_addr_t dev_ctx;
 	struct sla_addr_t req;
@@ -56,7 +56,7 @@ struct tsm_dsm_tio {
 /* Describes TSM structure for PF0 pointed by pci_dev->tsm */
 struct tio_dsm {
 	struct pci_tsm_pf0 tsm;
-	struct tsm_dsm_tio data;
+	struct tio_dsm_data data;
 	struct sev_device *sev;
 };
 
@@ -112,12 +112,12 @@ struct sev_tio_status {
 } __packed;
 
 int sev_tio_init_locked(void *tio_status_page);
-int sev_tio_continue(struct tsm_dsm_tio *dev_data);
+int sev_tio_continue(struct tio_dsm_data *dev_data);
 
-int sev_tio_dev_create(struct tsm_dsm_tio *dev_data, u16 device_id, u16 root_port_id,
+int sev_tio_dev_create(struct tio_dsm_data *dev_data, u16 device_id, u16 root_port_id,
 		       u8 segment_id);
-int sev_tio_dev_connect(struct tsm_dsm_tio *dev_data, u8 tc_mask, u8 ids[8], u8 cert_slot);
-int sev_tio_dev_disconnect(struct tsm_dsm_tio *dev_data, bool force);
-int sev_tio_dev_reclaim(struct tsm_dsm_tio *dev_data);
+int sev_tio_dev_connect(struct tio_dsm_data *dev_data, u8 tc_mask, u8 ids[8], u8 cert_slot);
+int sev_tio_dev_disconnect(struct tio_dsm_data *dev_data, bool force);
+int sev_tio_dev_reclaim(struct tio_dsm_data *dev_data);
 
 #endif	/* __PSP_SEV_TIO_H__ */
diff --git a/drivers/crypto/ccp/sev-dev-tio.c b/drivers/crypto/ccp/sev-dev-tio.c
index 37ace91a7d4d8..0dc314e28cce6 100644
--- a/drivers/crypto/ccp/sev-dev-tio.c
+++ b/drivers/crypto/ccp/sev-dev-tio.c
@@ -532,7 +532,7 @@ static int sla_expand(struct sla_addr_t *sla, size_t *len)
 }
 
 static int sev_tio_do_cmd(int cmd, void *data, size_t data_len, int *psp_ret,
-			  struct tsm_dsm_tio *dev_data)
+			  struct tio_dsm_data *dev_data)
 {
 	int rc;
 
@@ -604,7 +604,7 @@ static int sev_tio_do_cmd(int cmd, void *data, size_t data_len, int *psp_ret,
 	return rc;
 }
 
-int sev_tio_continue(struct tsm_dsm_tio *dev_data)
+int sev_tio_continue(struct tio_dsm_data *dev_data)
 {
 	struct spdm_dobj_hdr_resp *resp_hdr;
 	int ret;
@@ -628,7 +628,7 @@ int sev_tio_continue(struct tsm_dsm_tio *dev_data)
 	return 0;
 }
 
-static void spdm_ctrl_init(struct spdm_ctrl *ctrl, struct tsm_dsm_tio *dev_data)
+static void spdm_ctrl_init(struct spdm_ctrl *ctrl, struct tio_dsm_data *dev_data)
 {
 	ctrl->req = dev_data->req;
 	ctrl->resp = dev_data->resp;
@@ -636,7 +636,7 @@ static void spdm_ctrl_init(struct spdm_ctrl *ctrl, struct tsm_dsm_tio *dev_data)
 	ctrl->output = dev_data->output;
 }
 
-static void spdm_ctrl_free(struct tsm_dsm_tio *dev_data)
+static void spdm_ctrl_free(struct tio_dsm_data *dev_data)
 {
 	struct sev_tio_status *tio_status = to_tio_status(dev_data);
 	struct tsm_spdm *spdm = &dev_data->spdm;
@@ -658,7 +658,7 @@ static void spdm_ctrl_free(struct tsm_dsm_tio *dev_data)
 	dev_data->output.sla = 0;
 }
 
-static int spdm_ctrl_alloc(struct tsm_dsm_tio *dev_data)
+static int spdm_ctrl_alloc(struct tio_dsm_data *dev_data)
 {
 	struct sev_tio_status *tio_status = to_tio_status(dev_data);
 	struct tsm_spdm *spdm = &dev_data->spdm;
@@ -736,7 +736,7 @@ int sev_tio_init_locked(void *tio_status_page)
 	return 0;
 }
 
-int sev_tio_dev_create(struct tsm_dsm_tio *dev_data, u16 device_id,
+int sev_tio_dev_create(struct tio_dsm_data *dev_data, u16 device_id,
 		       u16 root_port_id, u8 segment_id)
 {
 	struct sev_tio_status *tio_status = to_tio_status(dev_data);
@@ -775,7 +775,7 @@ int sev_tio_dev_create(struct tsm_dsm_tio *dev_data, u16 device_id,
 	return ret;
 }
 
-int sev_tio_dev_reclaim(struct tsm_dsm_tio *dev_data)
+int sev_tio_dev_reclaim(struct tio_dsm_data *dev_data)
 {
 	struct sev_tio_status *tio_status = to_tio_status(dev_data);
 	struct sev_data_tio_dev_reclaim r = {
@@ -802,7 +802,7 @@ int sev_tio_dev_reclaim(struct tsm_dsm_tio *dev_data)
 	return ret;
 }
 
-int sev_tio_dev_connect(struct tsm_dsm_tio *dev_data, u8 tc_mask, u8 ids[8], u8 cert_slot)
+int sev_tio_dev_connect(struct tio_dsm_data *dev_data, u8 tc_mask, u8 ids[8], u8 cert_slot)
 {
 	struct sev_data_tio_dev_connect connect = {
 		.length = sizeof(connect),
@@ -831,7 +831,7 @@ int sev_tio_dev_connect(struct tsm_dsm_tio *dev_data, u8 tc_mask, u8 ids[8], u8
 			      &dev_data->psp_ret, dev_data);
 }
 
-int sev_tio_dev_disconnect(struct tsm_dsm_tio *dev_data, bool force)
+int sev_tio_dev_disconnect(struct tio_dsm_data *dev_data, bool force)
 {
 	struct sev_data_tio_dev_disconnect dc = {
 		.length = sizeof(dc),
diff --git a/drivers/crypto/ccp/sev-dev-tsm.c b/drivers/crypto/ccp/sev-dev-tsm.c
index 0220b27edab62..cc6071c98b9e8 100644
--- a/drivers/crypto/ccp/sev-dev-tsm.c
+++ b/drivers/crypto/ccp/sev-dev-tsm.c
@@ -27,7 +27,7 @@ MODULE_IMPORT_NS("PCI_IDE");
 
 static int sev_tio_spdm_cmd(struct tio_dsm *dsm, int ret)
 {
-	struct tsm_dsm_tio *dev_data = &dsm->data;
+	struct tio_dsm_data *dev_data = &dsm->data;
 	struct tsm_spdm *spdm = &dev_data->spdm;
 
 	/* Check the main command handler response before entering the loop */
@@ -273,7 +273,7 @@ static int dsm_create(struct tio_dsm *dsm)
 static int dsm_connect(struct pci_dev *pdev)
 {
 	struct tio_dsm *dsm = pdev_to_tio_dsm(pdev);
-	struct tsm_dsm_tio *dev_data = &dsm->data;
+	struct tio_dsm_data *dev_data = &dsm->data;
 	u8 ids[TIO_IDE_MAX_TC];
 	u8 tc_mask;
 	int ret;
@@ -322,7 +322,7 @@ static void dsm_disconnect(struct pci_dev *pdev)
 {
 	bool force = SYSTEM_HALT <= system_state && system_state <= SYSTEM_RESTART;
 	struct tio_dsm *dsm = pdev_to_tio_dsm(pdev);
-	struct tsm_dsm_tio *dev_data = &dsm->data;
+	struct tio_dsm_data *dev_data = &dsm->data;
 	int ret;
 
 	ret = sev_tio_dev_disconnect(dev_data, force);
-- 
2.55.0

