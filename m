Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985529;
	b=VOXeBXA8d1+R8ELQif/HW2k3uDBF9QzRRxqc2Cwl2c4HNiyCOpSvOFHYop1gqd+1twtn
	 oEbxN3C15VA7ACI32+gUFUZRb71qyhVIcxWvXj6PTnzVlqt1GpqrJV5pi1n1OkxAVwFEI
	 80IZo39Jpjq+UG3XW1pzVpALclkGzSVCzyI4MMdrEQf8SY0XwHryLqruZ34eZhNQUYld9
	 0c0uyuDxhO6fVPnkrVdkU4WKGCCoTCHUjgj6X1XdkZ9TdP6534XJ2x5o/5KLcLFug5Moc
	 n2yu7lh/KB4Gr7+HPOsP6sMKiDuff1N0pso4TW9nY0D054pyMt7JMgf8xKBg1JTGNPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985529;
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
	bh=LcWXDw1irDW5305D3W4gxjC/Aw0p5VOHQ5gOWUa/S18=;
	b=zBirBPNREBJy/tSx6+cOFkrjv/hcEtfEUKk9HQgmqf4yNfeJT8zhmQp9087JAZG15DNv
	 4vCFeVZdS7ta3X1ybpW8Y8Y8RXgM8UC9udh9lhQ0i5GKfz7x8cN/Z1bIbNIEW0RB3X89S
	 0fwIwFFKB1QLKEXs9tivd869BwZggQC+s86WMJllCUCz0pKbQatfqefTNlBpQ2Deuzr8P
	 F6G9QdrIMbHzSfMEcVtBkfN6nR7/ZjgMUsIyK1n8bSiqIQLp+N5VsQD/HancnF5iTsik0
	 0sljUeIt1OQNJ52Uyv1rmuKHaf2F11qEmhzriYF9Wj021BJQUcUUGVnAAFbr26hfakA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wrElrN8m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.48
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010048.outbound.protection.outlook.com [52.101.46.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD30606A339;
	Fri, 11 Dec 2026 10:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD30606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wrElrN8m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xupHXHZ7UH8DL0gDvAn7Ps6/RPGlnsgf5dJwRK8gtPsFoilxH77uq94Vwho9EEOwCrfDtut6f4X1Sp+lbyXkNNWzvVWTT6XTEEjzQUYgyi9ar8XcNVbTNi7QA8K+euhc4Utu53sRI0hWNGrtzkckXqZT3u4G//2L9J4WdysEPL0sFfzs4URoJNSbA+JcqVt1JOVoSV3P/iBPu/4OLxicQHQ+DbbSFZ/5ww+WdJ+2V8D9UYVOUr6kgvonN7h29+JA6Z/4i5PRQaX2sOPfgCcdtteWDYyIeYVFjYM7PM+FaBV01y3bu5+W57NWZNPNfY+26+yKdrL3gvR7FFvfgCOPdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LcWXDw1irDW5305D3W4gxjC/Aw0p5VOHQ5gOWUa/S18=;
 b=tiT5wzbRuIWOeZL2ApC8aaVFgsTpZRsSWiVw7ASRYhPS5LBQTRT84rZE3U31DpqoHZQmtbhQMwaogSkIfKd5sMROktr9cGYntpqLpHV5Y457DQovJ6yw86uRu8gzsjsjXWWZi/eHjbrKWt4C75vjuFh/78dwsanQyJCSOCZAGOMgUeLHrOAn9+AsWrPXjGGFH/C+XiS6CqZeay6o90G+gxZjc4CoR9hcEqdgQZ5OCvLtA+cldNv5Y1M3ncnvqD1V+xEWFa7zx+0GmoNcAuKa6LmU3Ye/sLp91U3WJJ4KT2IHrx94zXKifW6U1kpBILWJ8WhGoVRU1gvlFMXhDrmnpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LcWXDw1irDW5305D3W4gxjC/Aw0p5VOHQ5gOWUa/S18=;
 b=wrElrN8maM7GRxohAxLhdfxlxLZXwqv9hSF0jwSKK//E9963vLv9OgSuovy/YszHX6yuBu+olDZDtumqnVGFYos3LOE6hxd+o9Pc0gMPKH1D7q6QpbuU5lt1mfxRJQiD+a/jJU8y6jAaAkfIA8gnguqabRP28pW5FObGnNs77qc=
Received: from CY5PR22CA0058.namprd22.prod.outlook.com (2603:10b6:930:1d::9)
 by PH7PR12MB6611.namprd12.prod.outlook.com (2603:10b6:510:211::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 10:38:41 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:930:1d:cafe::a0) by CY5PR22CA0058.outlook.office365.com
 (2603:10b6:930:1d::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 10:38:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 10:38:41 +0000
Received: from aiemdee.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 04:38:26 -0600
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
Subject: [PATCH kernel 0/4] Move AMD SEV TIO host driver to drivers/attestation
Date: Fri, 11 Dec 2026 21:38:09 +1100
Message-ID: <20261211103813.3880585-1-aik@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb08.amd.com
 (10.181.42.217)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|PH7PR12MB6611:EE_
X-MS-Office365-Filtering-Correlation-Id: 32d4fce3-78d2-4bdb-34ac-08df5772ec4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|7416014|1800799024|376014|11063799006|261009221227099003|261009223027099003|3023799007|13003099007|18002099003|261028144727099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|10067099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	zw69ucTqXZ6yerpjbekz6doOk6PNRTCilcJ6nTXioKcA2fNbCmTlqF6aetTadW/JZLN0P82Sm0jcKLlHTj9XEYt5oEKwmyzqXR+RwnRWd4ipM1A6ERfo+A024KWCzGXqpBUW7gX60fgDMC7C7wSoqp7SJYlOybh5j/JbOQwcRNFxh7DOAB9mdr2jWBfq0ivGc/TWW8jr34wHVGPVYWyurtoL+dUj8DZ9P0Y74RxW8KIEW+8F0pQ9VOZcH0OITtfwkBguN9V4p6teJgLu0u0XWS99rWCP7R9KIcHTh6bo0uR841ukcPaDkBsLpLZ4PjbMNaDiT8u5F0xASkwurd+Q6N8Du+sgFHtyz9m1Qf/d96yZKrWVM4mPJYDZSuw7Yqel6KTJnIuzPNjkpKh4CrcSYfv2JJs3DnX/YnoDkVkC5wHgAXajeEDRGiySnockweumF8ma2AGJ3WmFCY3uUzT08w4AuPVuKr7w5qaerw9c/0cx5EYYjCZ/thgbDEhnUcW1qDLh9vxeMxQw6MJVYMErBj50vKHXCfsvviR0AXkwF1TJbRI8f4BFuKvS3kwehSHRFQ7XbIbKDXAUqY/8Un0qztAjNWEpbspQrRYm6EtCGb7CbuUvEh1ewmP2Nvq7RDl+KIHIaf5OouzV6DEybOkuAQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(7416014)(1800799024)(376014)(11063799006)(261009221227099003)(261009223027099003)(3023799007)(13003099007)(18002099003)(261028144727099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(10067099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nKV3NBRTkYhrtBOoCtYW40ltxu4Rh/KmBx7vWLYJylx+71kCNqRmgHf3wkiyZdRmN4l0PZRcp+S8mbRNzqOkcxi2st/uTc8MYofRRNe9M+iwtRsf461c6Q/fj+/HBTCUSP6AQ3cGA7CBKcmxG8YSlS4xeuzFKtxKGn1b8v9kZwjyRq/J1dnwdhj5Xy05f6XwKlLOwS1U5pS9qdn2DmaNDZWguWMVPUSEln6rM6gX1ZJkLTMHs3l08k+2vJzUYTIU59aZTkcQn1YG2EIf/qTGd/1JVXzyJJAAE1ciJBqQtS/V2hF8SyLXxd3nfbepyQdWksXkRh8QrW0PVDcpkBcevsDks70C4fAsEyVBYfWOf0K941aiXNJHFV0F2DpSv2QzKGV3lzI7mrEKyChN5r0QR7pnbMjVdqA1K1TqCYqv+GqvL1IOSmAyEA+ZRxbmwmeD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:38:41.1042
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 32d4fce3-78d2-4bdb-34ac-08df5772ec4f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6611

Here is an attempt to move the AMD SEV TIO code from the CCP driver
to the new attestation subsystem so attestation code lives under
one umbrealla and the CCP driver does not know about TSM and simply
forwards SEV TIO commands to the PSP.

The previous conversation is here:
https://lore.kernel.org/r/20261209144446.GR139675@nvidia.com

This is based on 3 weeks old kvm/master +
[PATCH tsm v2 0/4] Start building drivers/attestation
and pushed here:
https://github.com/aik/linux/commits/fe024c0dcb0756dfc61f9d526b24711d3deb610f
which is a part of:
https://github.com/aik/linux/commits/tsm-next-wip/

Please comment. Thanks.



Alexey Kardashevskiy (4):
  crypto/ccp/tio: Keep the SEV-TIO host state in the TSM device driver
    data
  crypto/ccp/tio: Do not ask the TIO code for the SEV-TIO command
    lengths
  crypto/ccp/tio: Let KVM create and destroy the SEV-TIO host TSM
  crypto/ccp/tio: Move the SEV-TIO host TSM to
    drivers/attestation/amd/host as a module

 drivers/attestation/Kconfig                                |   1 +
 drivers/attestation/amd/host/Kconfig                       |  12 ++
 drivers/attestation/Makefile                               |   1 +
 drivers/attestation/amd/host/Makefile                      |   3 +
 drivers/crypto/ccp/Makefile                                |   4 -
 arch/x86/include/asm/sev.h                                 |  17 ++
 drivers/{crypto/ccp => attestation/amd/host}/sev-dev-tio.h |  13 +-
 drivers/crypto/ccp/sev-dev.h                               |  11 --
 include/linux/psp-sev.h                                    |   1 +
 arch/x86/kvm/svm/sev.c                                     |   4 +
 drivers/{crypto/ccp => attestation/amd/host}/sev-dev-tio.c |  27 +---
 drivers/{crypto/ccp => attestation/amd/host}/sev-dev-tsm.c | 163 +++++++++++++++-----
 drivers/crypto/ccp/sev-dev.c                               |  66 ++++----
 MAINTAINERS                                                |   2 -
 14 files changed, 214 insertions(+), 111 deletions(-)
 create mode 100644 drivers/attestation/amd/host/Kconfig
 create mode 100644 drivers/attestation/amd/host/Makefile
 rename drivers/{crypto/ccp => attestation/amd/host}/sev-dev-tio.h (90%)
 rename drivers/{crypto/ccp => attestation/amd/host}/sev-dev-tio.c (95%)
 rename drivers/{crypto/ccp => attestation/amd/host}/sev-dev-tsm.c (67%)

-- 
2.55.0



