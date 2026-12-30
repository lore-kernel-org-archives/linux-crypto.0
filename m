Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798594274;
	b=ZVTBAYjDNDrhwqUfTBPPCeuKVebcQjInrFB1A0I+/fiHzhwocfJwNIt67U0mJKTWP/KP
	 YkB6v2EJIMRn+BmYazq+RBJh8KFJAxzZWXjZvhYZigWTno8xPg770HcdQjHjoD46ShNyv
	 7YU3cq8hmy8BzDfdEvvBCINkW7tifAu7eD61trdRW2vlv0IbKzdaaFL8Xro2mzF3hu4rK
	 cngWHNypDKWQPs+Qg6MlnRePRkTbFqBgPHWAapD/SPRAHM04AGJleSClf/XHXhKlJkLCU
	 7QG0wUCI5COzICHTvEfakONIosLko86ksqGt3JJm/IZcNwCPa2qKqcG0JYxxoBibwjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594274;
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
	bh=d8qSIQw2jY7Q0JcouiAwwQDklsHjchS5hZwr0Sn0NBk=;
	b=eNlGcRZcPSQLnwRPxbhabN4kwBD239EXcnAzDUm8inNnGM7DDM14hMRY5qepDSzAvSVC
	 0JkenElN/+au0JrbJu8A+Z74KS/G7dHyDZvJowL8PrnZPPyHySSm9+Xfeo8/w2qQurafX
	 Aum0kLLvDk2BhOTwBbhgI3v0wqJC4jS3SF4vpcNKi9aqgo7m19veVB0Zooz67JLnLhbDE
	 Uua3/r/Kyt3hM2kB7IzgPBEVM9v1XIXWsAKbQUCZgHIqgRFi4XbAz6elU03fe96ttbL0k
	 lUUBtZg3naCk1VBT4B3yicwEYpmBr7z+WlzjDnrjvTfdGqRNdYZmgnKdHyZ/AwnBDtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GJUTaCvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.11
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010011.outbound.protection.outlook.com [52.101.85.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8DE606A31F;
	Wed, 30 Dec 2026 01:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D8DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GJUTaCvF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oWoJ6/tiJeJh5S1fq0uenZxtMa9RxW6fzbiAO592IsQTymqqldMLOUD/nzCZwdHiAHrIh/xuHTjvdVx8+1/mMJIsDs/D80xln0971F9XjOhZ5T8n9Fg2F5EGEVAQq+RF6dcIJ2HnewtAxd5fbM9vRbdx+BGGweYIjNRFK3vRvcZQXPxgV/ZFURAwb9TFtULCsTXq40fCUJ8j5/9qsiS6mb6s9ntkfqonPB3qZT4+Cw6KiMUvMGco8gvXKImeYSDKkyRGRIsPyfEOCHNXgedrST2xP/d3tMAPCA5u8zAP9S9HPGz4APuVdzIg17tSQ/R09P+k/XiLxB4hsZreWaSsiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d8qSIQw2jY7Q0JcouiAwwQDklsHjchS5hZwr0Sn0NBk=;
 b=V2ZmOBjH1tDBoJmB0VzrSPnLehkDBfITAgWmCgILYc7/JRR0KCqaIDHDLCKGQi5jv6a8aFw4Na0FBG5jsXp5Brijn3b/V68+pJR8rH6X7MxfEIzE+k/dy63zg/nOXGCOM72/6qZHYrEmsV0NP1rZaq67MCega+18AcnLoc5t5cYNkE2A60VmnOCISwKrmf+/pkJV5Z0X2jde8hLh0bp1Bjhw2n1H7J2xNAmvLLqPJxx5iTTUBSDOXlETETRwnTmZYfFnONrOtsLcYOe1MjXBRGXzYDM5+h8xMWKmTJWN7bt62YyfdT6l29Lqgi9xFR9ioVt+qgF9+/EfUagn0aFHVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d8qSIQw2jY7Q0JcouiAwwQDklsHjchS5hZwr0Sn0NBk=;
 b=GJUTaCvFIne8BzW5nQ4bgbCeNo2nesuSLEjk1UggRypjzRi/R4FBzU+GP1JTvzJ9AjxUr0KXDR33rq10L8gA2NtC5+cN3HAMq1ldLIVsok3XlaeeUXo8jQQD1soFmejyD5zSm4Y1FhjxcUoiXWqDE24en1pdBcGZCZJANk0SODg=
Received: from CH5PR04CA0017.namprd04.prod.outlook.com (2603:10b6:610:1f4::17)
 by CY8PR12MB8242.namprd12.prod.outlook.com (2603:10b6:930:77::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 01:31:06 +0000
Received: from CH2PEPF000166BC.namprd04.prod.outlook.com
 (2603:10b6:610:1f4:cafe::53) by CH5PR04CA0017.outlook.office365.com
 (2603:10b6:610:1f4::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 01:31:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166BC.mail.protection.outlook.com (10.167.252.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 01:31:05 +0000
Received: from aiemdee (10.180.168.240) by satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 19:30:48 -0600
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
Subject: [PATCH kernel v2 0/5] Move AMD SEV TIO host driver to drivers/tsm
Date: Wed, 30 Dec 2026 12:30:32 +1100
Message-ID: <20261230013037.2314048-1-aik@amd.com>
X-Mailer: git-send-email 2.55.0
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BC:EE_|CY8PR12MB8242:EE_
X-MS-Office365-Filtering-Correlation-Id: 4dd4e955-38a1-4166-12b3-08df661492e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|7416014|376014|82310400026|261223233116899003|18002099003|10067099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009221227099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	mGCSAAKB5htTgOM2skCfSa1xaNpLr0PcEzMm1dRFOw1PcFG8Y9/ayFybItJ+PqBY9xyUOdYV1aKiwjVUTjwDilil3/bRj9TNDmCqQFSEI4a08xQt0qd+KLVcmFDERQKUa/sFrsyTr0toiT9Yb0UCUQyDKEZm7dU9MYJMz95QmwXUiuQAYpC6mtVkKU9oM+0ccFE2RfaRkd/vZ8piOndxtjK0D/iAet4CcVatCVkxW+Ql5YIajVfH4KQ6LJ21rKrVKa9Khrc9fJbquAY/Z2NyhQbseAI0a8ksvAFSb1Ifs7QcI0x3kLpIiF8kSidJvMUzhxOCt3xrhpHnjj9T6I9CUO9a6DIHO4OImjXpzeSoiajM/LbOXLcCOLT5zJ0R6kZlQlPggYHIjsdOGD4XunfG5XYSLbsPw9a23Vz2Ub5Srz1Kqvqfe+tGUrq40Nz5XKRGcI84UOhoyt39YbzQ6/0ZLa/QsGfJlWgSiCf2cSPMU2R5gvgCqN1QVcd57sFI2SCbC30x4TmzSSbLlrOsLcrgviVyOKmOGTy+dUCu/J/nbRn0Em6PE6IGwFdcquCsXD3su6Cgwt2M0CF8hK1aDHicwL1Uz9cqV3cUCH8ZhG6UHgR41UYaQ7GEfpA6y71FaUtimMPc5RFM8mnkCWyIgxT3YA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(7416014)(376014)(82310400026)(261223233116899003)(18002099003)(10067099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009221227099003)(261009223027099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iqmm9PGT/J6rSGOdtjase81Ztij5OUMTXfh2QjqkfiPkgh22FqpRmxuOnVIYxF7N+A8Npwj5KaRo6YpRCxFHSQ4TQFeMx2EwaNSQPpFKxBKyhH8rmSW+qJ6pc/fWsK6UUtwiEPlrpT4s68zI6kBLE6kRAKeaQgychZ+cWrKKtuvfU2TdPE1YHwFF1CeclMeJ/wPId0e/tXkjDBihom+AnpeBVvSxLOiGCbkEOFdyMddlKNxweld71RDz1uZXOK6hy0geJAL1l4rm5/YR+yBwzrraXJbOPYZuepOFE5g+QJ8uGVIZ4GGXFwxkrgst2qlPzPU3ujJaN2m1JcChjPkLrlw6bJrCkKQTS5ZTqB0RW57S/OKdy/kSe6cWUhav0njQjF5BAdW2X25vL4y0IJ2+0CU2baQRSESxFITdCHgFdC3osfL6vmlq6v+LviM2aQRG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 01:31:05.9430
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4dd4e955-38a1-4166-12b3-08df661492e9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8242

Here is another attempt to move the AMD SEV TIO code from
the CCP driver to the TSM subsystem (vs the attestation subsystem
in v1) so the TSM code lives under one umbrealla and the CCP driver
does not need to know about TSM and can simply forward SEV TIO commands
to the PSP.

Assisted by AI.

The previous conversations are there:
https://lore.kernel.org/r/20261211103813.3880585-1-aik@amd.com
https://lore.kernel.org/r/20261209144446.GR139675@nvidia.com

This is based on sha1
8a37805349ebe Jason Gunthorpe "attestation: Move AMD SEV Guest tsm_report driver".

Please comment. Thanks.

and happy New Year :)


Alexey Kardashevskiy (5):
  crypto/ccp/tio: Rename struct tsm_dsm_tio to struct tio_dsm_data
  crypto/ccp/tio: Do not ask the TIO code for the SEV-TIO command
    lengths
  crypto/ccp/tio: Keep the SEV-TIO host state in the TSM device driver
    data
  crypto/ccp/tio: Let KVM create and destroy the SEV-TIO host TSM
  crypto/ccp/tio: Move the SEV-TIO host TSM to drivers/tsm/amd as a
    module

 drivers/Kconfig                                              |   2 +
 drivers/tsm/Kconfig                                          |   6 +
 drivers/tsm/amd/Kconfig                                      |  12 ++
 drivers/Makefile                                             |   1 +
 drivers/crypto/ccp/Makefile                                  |   4 -
 drivers/tsm/Makefile                                         |   2 +
 drivers/tsm/amd/Makefile                                     |   3 +
 arch/x86/include/asm/sev.h                                   |  17 +++
 drivers/crypto/ccp/sev-dev.h                                 |  11 +-
 drivers/{crypto/ccp/sev-dev-tio.h => tsm/amd/sev-host.h}     |  26 ++--
 include/linux/psp-sev.h                                      |   1 +
 arch/x86/kvm/svm/sev.c                                       |   4 +
 drivers/crypto/ccp/sev-dev.c                                 |  71 ++++++-----
 drivers/{crypto/ccp/sev-dev-tio.c => tsm/amd/sev-host-psp.c} |  85 ++++++-------
 drivers/{crypto/ccp/sev-dev-tsm.c => tsm/amd/sev-host.c}     | 131 +++++++++++++++-----
 MAINTAINERS                                                  |   3 +-
 16 files changed, 243 insertions(+), 136 deletions(-)
 create mode 100644 drivers/tsm/Kconfig
 create mode 100644 drivers/tsm/amd/Kconfig
 create mode 100644 drivers/tsm/Makefile
 create mode 100644 drivers/tsm/amd/Makefile
 rename drivers/{crypto/ccp/sev-dev-tio.h => tsm/amd/sev-host.h} (80%)
 rename drivers/{crypto/ccp/sev-dev-tio.c => tsm/amd/sev-host-psp.c} (91%)
 rename drivers/{crypto/ccp/sev-dev-tsm.c => tsm/amd/sev-host.c} (74%)

-- 
2.55.0



