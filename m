Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531867;
	b=oljlKnhQ3iueH+Mza27VCrHHlMhPJgR8VEtoKimiAicoh8G2u+fvjRkE5pu9h1/q8pFt
	 p/2WboAT3o6mCl9WnDFLx//QViy0w9gTcXsvHUdxF8X691CpBS/JNg5AxLC3TqWT2o0Y6
	 UTB6svxje4T5JtlZwHBTZST9iUiJuQnQEKGP6BPW5Y/H8NeVhk6haEDQclz36kJQ3XpPN
	 oHumsMVyF1Vw+0hdhjy91XFD35gyu3+yaS46eAuXLnj9aAL4x8dF8cDVVaDxy3uvC7+Uo
	 XHu+Nnsd18vrSrMgYEPf69FZzIAN5OB3QnXZjSzgImnOvDDG8+AORCnbUrJdmZAfvIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531867;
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
	bh=jN4kLnk8xCkuh2lYsGGFViyujSwrc3vJGKTSgoG04eE=;
	b=2JAfwB83pzywENjF4So5EWBcwwVKEBauO9bGCzy0+0lGBqRqlyiyp4cA82+Ifwr+IiJw
	 LERp0lRomyTHe5zFimzxIvj5jbKiNpyNcyCp5MHU+DliEjRyQQp1rKzMe0We6AozUEut2
	 LLTTRTfnnQdi/VjXPxk2Dw+AMWIAKnHcOKqP1gfIoRhb6x2iS6YDDEEaC6BbaVBU1PVPK
	 S56c/smA4mwvkoAf+zLfTfEZc1ahBHW253ooHmsMDNxs7UwPhTD87biB8OD3RJHr46xRW
	 dSMBySgl7HZ5BQEuKewEX+9Zf1U51Y/8wrjj5vZeZSiYEnfzjqlhhk9ADlfXnYTVMLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5PxHrL7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.7
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011007.outbound.protection.outlook.com [52.101.57.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F4B606A698;
	Thu, 17 Dec 2026 18:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F4B606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5PxHrL7U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n9eTLj8lsuU0m3v3xSw54Mhc6x5HDA6f5n7W/SDH7HyteaSajDu4TcCfIyjBO/ZR5CRlVHY4PdUPbpGhkiFaD3BOTQzDDZeP6pbuX2vEWOJuSC8SEnWWr3toWePT4qt02wss7rxlr7EY5rc/MUYAvavYJvHn2huabxuXAE/VF9XILEYOLXCkmFJwu7IrFK8J9vnlvl9/m6t9H5RApNXzPnE6iEtEWKo2jDy4KyikxEsKEBMlck4Mv7SY9dHAe1yoOiFilGb59tH+Y9Uf4mdXZlBtUK27C+9xtQmgmzQ23DLPIIATiroa+uDIV7xTw0O5N827EzYjWRkXih13FHOFHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jN4kLnk8xCkuh2lYsGGFViyujSwrc3vJGKTSgoG04eE=;
 b=yWanEPYoC/kaCaPsKej4XO5R6s0428AbFa7v5s62I+WM9mmUwkT4N+PfFz50WoBFd4hWGjwzf5/orhbYfEuKwt/KeSNZLjeFJVWga3MAvR+avifkroPPpuUt6M4i9VSEP0czj+cFp40n+LGjomInqhwUs+IGIm7OwccXrN+xNb0HeDpryt7PaRUZXlwevjCt3jwiQ6PhaYf7KWqzvgoo/ZlYjUZwoQ+Hvl7KlVibIUFRva2bD1BrUaamjX76XKasKpo0ILrvcbcwkl3Fa7u+vLh9pKxSmYJEgcyKfChmnhOll9rEySiThcm+oVtXs+fSADSTGck7DsHYXmI9DImILQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gondor.apana.org.au smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jN4kLnk8xCkuh2lYsGGFViyujSwrc3vJGKTSgoG04eE=;
 b=5PxHrL7U9eOa+GpTOHSK85fYrs7Nt1F7WAa60OLEVK2mAjth2NU8EUf3Kp0eTLCxiflGMCTSH0HK6kshuflmZpO4AxcbhfaqljzsGZc/VuQXU5dAj+z0/klljjlkFsbBiJbs9tGm5x5xRfJi2+nfEBfWOSQveRhjwBdcd060E7c=
Received: from DSSP222CA0007.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:3d4::7) by
 CH3PR12MB9395.namprd12.prod.outlook.com (2603:10b6:610:1ce::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 18:24:23 +0000
Received: from DS8PEPF000000E1.namprd05.prod.outlook.com
 (2603:10b6:8:3d4:cafe::9f) by DSSP222CA0007.outlook.office365.com
 (2603:10b6:8:3d4::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:23:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS8PEPF000000E1.mail.protection.outlook.com (10.167.23.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:23:56 +0000
Received: from dryer.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 12:23:55 -0600
From: Kim Phillips <kim.phillips@amd.com>
To: Tom Lendacky <thomas.lendacky@amd.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
CC: Ashish Kalra <ashish.kalra@amd.com>, Rijo Thomas
	<Rijo-john.Thomas@amd.com>, Mario Limonciello <mario.limonciello@amd.com>,
	<linux-crypto@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, Kim Phillips <kim.phillips@amd.com>, Claude Opus 5
	<noreply@anthropic.com>
Subject: [PATCH] crypto: ccp - stop probing the bootloader version register on pspv1
Date: Thu, 17 Dec 2026 12:23:22 -0600
Message-ID: <20261217182322.3822721-1-kim.phillips@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E1:EE_|CH3PR12MB9395:EE_
X-MS-Office365-Filtering-Correlation-Id: 14b2a7a3-38f8-4432-c6df-08df5c6ae9b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|6123799006|56012099006|11063799006|5023799004|6133799003|18002099003|261009223027099003|261022105027099003|261026121527099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261028144727099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vdypZaU63eECkqpVjVtfn4gj5B17fAZ3qmuJWcTOx4rnSY/6KsZdkvuEXkp+Vu47pT2nr2n9ecB6XCSitiw7rwQyRso4muBJ/unkIkiGrJAPdb3qJOR9LV53mEb1yZTLdXb2Oinc2VyRpGdcdDHHQ8P0gUfO6Eqr87+BloUhH+DJQ4URNPOSEmpJeqQTh2IaqlwRxueeulIKZln7QJAxd+MXs+MrgfYfCP9JyyRHnXKXU6NPjnqZN1qpw6PPBHq23bxXmTrzQ5a0/nS0gxBypLtLl9JJgvBs3Noh5UMaZqPvaCnBXp5DKEYIgLtPZgx4wJXcbgJHyY6zqb7tqiZILMOCHUQ+M1xkPbg9WZ8OPiEObPCNOPVO9eUNuA3HbotaTViVpsrMoPdlM5wJMiyzejXnezOoS1TuEBHKKOMRr9j0kcUTcIRbQbXTMWHbWm69ecc9+6WrclRT+6mMkDOPEBt1WiWSY5uhYO/yU0NUBfM2T//8a+4iw/HcThemdXF/IpYSfp1oAwxhnnPX6fMEict08sCj8pQ59RrO5arrr1nzL07ur3JORtDjApzM4bZlJeGZEGDq5PnX155Tq1T9bIjkJ8EOyWJ5/2G4chDxY09xlkGd2WG5R++CPOPdI4tOfVhIPWcIrnrRDwn1rJWeiNP7TCBZ9/U23GMFNIuo7XNJGjFX3+9tYfsBgXOTKQcSDAvl9PbSstUkGoP/wCxGaw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(6123799006)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(261009223027099003)(261022105027099003)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009221227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DY7O4d52IVPyBJg5VGAUUCmpi7KwGVhr2rSFNp4aYXXwGqpiLK4ZHYXfSwaC7MoYUC/mGG7CJQfVg1OidNK2LK84al9q7AByX3k1uRxh+Vi8RSyCwPU+b4HDNdX+abL7hxN3mWDlfbY5+i//avBl1fRagyRTgfdujEuEvZ1Ko0ibg8RmaTPw4iwZO7H3QGK5OgxZbbpOoU9uVOZ3KjUe83Rvu3J/6JnuncdNvWlxEt/ZAleIyg4mBacjfvFNM3cZ36Xp0b9K52hC36pN+rTYpcUfhkHrGPnJ+meDxPlpcaZg+bRXY1yKujQ6aoGuJ7gcWYoFJG9TYj2AjZFX9ajfU0m7p9jZNizuLkgreL7e8Ioev7yd9GWDsudJmUFUbivVyBPInpP8TSXBvpTk8JmbdN28VSpfHIs3K78t4iBhCcot3rUeNoq7Asx4dAb8sCSo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:23:56.6375
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 14b2a7a3-38f8-4432-c6df-08df5c6ae9b4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9395

Every ccp probe on a 1022:1456 PSP logs an uncorrectable PCIe error.  A
two-socket EPYC 7281 carries eight of them, so that is eight per boot:

  ccp 0000:03:00.2: PCIe Bus Error: severity=Correctable
  ccp 0000:03:00.2:   device [1022:1456] error status/mask=00002000/00000000
  ccp 0000:03:00.2:   [13] NonFatalErr       |             |
  ccp 0000:03:00.2: PCIe Bus Error: severity=Uncorrectable (Non-Fatal)
  ccp 0000:03:00.2:   device [1022:1456] error status/mask=00008000/00000000
  ccp 0000:03:00.2:   [15] CmpltAbrt         | Completer   | Transaction Layer (First)
  ccp 0000:03:00.2: AER:   TLP Header: 0x00001001 0x000000ff 0xf03105ec 0x00000000

The TLP is a one-dword memory read of 0xf03105ec, which is BAR 2 of that
device plus 0x105ec, pspv1's bootloader_info_reg.  It comes from
psp_firmware_is_visible(), which reads the register to decide whether to
publish the bootloader_version attribute.  The PSP answers with a
completer abort: this part does not implement C2PMSG_59.

That abort is also what makes the probe appear to work.  It completes the
read as all f's, which is the "platform disallows accessing this register"
case the comment there describes, so the attribute stays hidden and
nothing downstream misbehaves.

Only C2PMSG_59 answers this way.  On the master PSP, where sev_pci_init()
has already run a PLATFORM_STATUS command, C2PMSG_32, C2PMSG_56, C2PMSG_57
and C2PMSG_63 all read back values while C2PMSG_59 keeps aborting, so the
register is missing rather than the mailbox being cold.

Drop the offset so psp_firmware_is_visible() skips the read.  No attribute
goes away: the aborted read already hides bootloader_version on every
1022:1456 device, which is the only ID that selects pspv1.  Tested on
family 17h model 01h.  Other parts behind that ID are untested, and they
issue the same read today.

Fixes: e938b08ad8cd ("crypto: ccp - Add bootloader and TEE version offsets")
Cc: <stable@vger.kernel.org>
Signed-off-by: Kim Phillips <kim.phillips@amd.com>
Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 drivers/crypto/ccp/sp-pci.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/crypto/ccp/sp-pci.c b/drivers/crypto/ccp/sp-pci.c
index f79df33601cc..4d4c1df78237 100644
--- a/drivers/crypto/ccp/sp-pci.c
+++ b/drivers/crypto/ccp/sp-pci.c
@@ -400,7 +400,6 @@ static const struct platform_access_vdata pa_v2 = {
 
 static const struct psp_vdata pspv1 = {
 	.sev			= &sevv1,
-	.bootloader_info_reg	= 0x105ec,	/* C2PMSG_59 */
 	.feature_reg		= 0x105fc,	/* C2PMSG_63 */
 	.inten_reg		= 0x10610,	/* P2CMSG_INTEN */
 	.intsts_reg		= 0x10614,	/* P2CMSG_INTSTS */
-- 
2.43.0

