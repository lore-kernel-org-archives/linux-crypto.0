Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621360;
	b=lxL62O2vMf7vp8i3hsHSV5Go+ok4kFdP7xaQDaeOSxQE9Ca8PmoePeseaMoj5q0mCDAq
	 uDqwwFRU9yblb4n/Gkn3aK7vziprBfiY8LZdumaBAFMr4nbLaEvfjewuZnO4n93/gAtt5
	 XHIK11yAKAovXnZ7XeJclkmEn6d5E60Au2Z1E1R5fWKzrqzyzVYvFfMT5sDs6aSyjplc4
	 e2yTeMp1ORMLjDBcIdZ6qmoG1XcV1vUnc+x4tnEI5OOYpNoFXleRszsOljcicY0hnq3Hi
	 rEhPmh3FtD/77zJIwUOuayh0CIwGmxyZYKCMdlOcepxxqyW6iAVS5XGJrVfucIIWlvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621360;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cOVT661oFCz6dalsdvccnnPKqnvaiZxoPOnNqf96Mu0=;
	b=PUsBrhFSDFyfIqu2YJySdEiSqU3oHCfDPaFqrCJtlOS9aA6HZIfavueM5+hbPHMUZNwZ
	 ePqNswc903izRDVlzl6A6FxYImfT1Js3vNOQlrYuhWY3CyY40lBLAHwpHxl4+lK1G7+cz
	 G4UBhx0YBDgHC81AXJSAXX4AlSqaRQ/r1YfmO/TLzFoiKilYBJ43YRsXQHBN1Dz6aKdG3
	 KdVaEmPVZ2yE9N4LZ4g2iM6SYy6XFK2WOIhvYuawi+mY4Ryuj9rKckAlJICABLUixrmkD
	 EsgT4HBaaO7pE3Np4l0nbAVa30p5qxWtZFe8cLmcIs6y+ZnoMKeFzto5sZRx9hsNAoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Mn4TImyy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.7
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012007.outbound.protection.outlook.com [52.101.53.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFF1606A68C;
	Fri, 18 Dec 2026 19:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFF1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Mn4TImyy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oTYfkCYOgAVPK5WOrNhvaeJJzH7hImMuZeFARv8o+u22qHGDi7hBQItSqAcCbCABZE7zdS4CYGesxz4D6hysB8DXFZMOo/8pl17Ym4kadUcptoXtumJmNANeNLxjRGzI5z5bn7d0UiZ7IxSAtyp6r4717f6r1yr29tmRcCKjomLv7tRB+lKGprKGZ/j8XpTiuzWIJ/1x7rdkfdJKGZnhw3GYfemBKrJb8JU44UA0JbdHtUEivj0QQWvcRyHRCgpkgcRrl9Atufy+hfHAwjp/1J1n9csyaWFUptA5mfda5Tqv03GC+4fqJFLZrbNthv9YlvqGvzXF0DOuw8B1zcGQrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cOVT661oFCz6dalsdvccnnPKqnvaiZxoPOnNqf96Mu0=;
 b=jIB/LbyLAWmNT1XoDQGwRxbnc0jWQiplS9aSBRmJm87A9/mVVTwixcD5XKmLvMl8dRx79blCmqf5HjJgxfVoLE9TwlzfWEubfsufim8dyhy6tHWyVnecPtyTwF0/xzAMUH9sGUmxSjZeaHAGdJUOnlDHLFu00jaqKXEPc7rmTJCYj43Zu6OpF0Hzz60UI3lqxaNp1X+mpCSJLFxOdCPBOcEbmHOMCSJJwY0vxwekumO5ua3qI0QQIfVGOm8hlORt3ZSWDzTZ5QeWo683pz3eLlekPZcYkvppbR5NossipswTsfAyxnktcquyORKAmBCRSmemuvwrWzD+gJUI3F3wUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cOVT661oFCz6dalsdvccnnPKqnvaiZxoPOnNqf96Mu0=;
 b=Mn4TImyyqfkdqR5TxEiKbRLcoPxX99r7lm0v5Pi+sDB4QID4R+OA5OeXaleiKePHZO+05yoREABtoYreb8/2EHweGQ5RSiisbqW4yJLHbPo2+zE0bwJIxhbjj0X51RKJIGO6DySRbpuCl3f6ZNwoKBf2aRVqrgs61T4Xo5Gk9e/ghS5aKScAxPIgdxGI+BCx1Ifmy0ZfmmcxZ3TeuiMzHYuZNUDlqyuHgB1vwTa3mO09ffi5s63bkBr0zfa2bCDG8KVrqG5Akyy+Og/7Vxau1inRMw/2mQ2OBP1Oq3Oo+G/YD3KIekyRvQa7wFixhtDf/32v7znuzE/NuGqk3033AA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by CH8PR03MB289571.namprd03.prod.outlook.com (2603:10b6:610:32f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 19:15:56 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 19:15:56 +0000
From: hang.suan.wang@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	linux-kernel@vger.kernel.org,
	Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>,
	linux-crypto@vger.kernel.org
Cc: muhammad.nazim.amirul.nazle.asmade@altera.com,
	tze.yee.ng@altera.com,
	chee.nouk.phoon@altera.com,
	genevieve.chan@altera.com,
	adrian.ho.yin.ng@altera.com
Subject: [PATCH v5 2/2] hwrng: socfpga-fcs - Add FCS random number generator driver
Date: Fri, 18 Dec 2026 11:15:50 -0800
Message-Id: <20261218191550.4181604-3-hang.suan.wang@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20261218191550.4181604-1-hang.suan.wang@altera.com>
References: <20261218191550.4181604-1-hang.suan.wang@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0095.namprd03.prod.outlook.com
 (2603:10b6:303:b7::10) To DS3PR03MB097838.namprd03.prod.outlook.com
 (2603:10b6:8:546::7)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS3PR03MB097838:EE_|CH8PR03MB289571:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b843048-7f1d-4903-3dda-08df5d3b5749
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|261009223027099003|11063799006|56012099006|3023799007|55112099003|921020|22082099003|18002099003|261102123227099003|261102130727099003|261028144727099003|261022113327099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1cjLS84T8rSjacPYNPHHXvtxaAzEDIppSEgyhneWmy6CUQ1alzN+XSZqhxq65GBPLE+xxY7HSUgr+1zB8a6yVti9m43mhF4QWj6JEOqENDvl9wxWG8tzlow38jo/Cb14pH+MymRF86lAfWymT9J9SthSuNlr3VsGF6Ckk5XcrY5CLK8RXqgy7BL2oYyjgxKTrHrekkof6mfhzOlI0h2htPOCY/Kw3duxypXcDILjROgQ5PahhAyRc2sGMjPybuh3YalDeL9HsAYvXJ0xeWHABedhh/NNi1ghyn1WZvHx2sei0AzYl4UXqlPo5/C4/QXtJSzj899UQTzVzIxb90aHFYZ9M7Tr1HHBPIKqvN5Is3Br105GBBfUIkeed7gix4Ok0TUoiX+VaYsgC3WjM89YopZOzpLhlBMIszx74HCc/1atmZ3YpsYvf8m4Oc6YHHFASsC8nYXH2I6PcMN5moogTlIBVqF3/TtwRjjQxa/Eg6L5u/ipFKj+lGaVLO3V6eVAEfiMmfVhdfFvBEMgD6PMI4yXIlTvWnxPvF2eDF58ltiCAXUt1jSpv304YFFsqtybhhNItupM2CeH2boggu/Xk9SShD0R8Wdj9jNvZu8eo6rUBhPYo6kN+i9GoFPZOTOAUeqDfW5Srfnj6QVVPs4OtDWI9W83LTEs0HR9XXzOMQilNqNrQAtG+PNLWIO/+d1cM1OcUjlp3SgL1WhwKaJdVw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(261009223027099003)(11063799006)(56012099006)(3023799007)(55112099003)(921020)(22082099003)(18002099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?plaK+9mzE7cPLVBGY5L45YGrXy/Kq6hq0368wvvTiCqAXLe5n2oQWR1STU4c?=
 =?us-ascii?Q?irXeaTTlsAt5dxY40iEsYmtUuH4CV1ptrSEsfcSRNM5LaUfVj1ysK3Z4+Fps?=
 =?us-ascii?Q?SxzaanL1A/hqc0ms0ZiU28WOk+2Kg4HXzqcXF9H2/RmTybuV5Y9wPxFMrFIV?=
 =?us-ascii?Q?R/QDSfFQSaBJcSD9zDJb83NP7JYED64Zcc/k3RATYEm2Vtao8mL1Dq/58ITa?=
 =?us-ascii?Q?0csJf83aL3gGWmgkUVLbXh/OSssMz5WdDM7X9Q9jk3cuxdxNMd/EAhqfqpMm?=
 =?us-ascii?Q?2Tu/Gvba6U6g0rPHDPcT0hnuEry/oZHtjnEBI1EIHc56qajuH8XTgEuU4/40?=
 =?us-ascii?Q?Clc43LPajRw0HAJEKxE7ftTbkXlzIUTQBnWDUCi+CPvaaLT741lZIS7Qdlh7?=
 =?us-ascii?Q?9EJMzAi4MINvM9UPDQrAB3I5HxpnII8hbJImhRQa2pHOAI3Ob70BaX+RQjjE?=
 =?us-ascii?Q?KCToC+DgmOsQdouReQqQ3HK4wsMibRaIUFtdd9CuueebLvjMp5m9D+yBg4c4?=
 =?us-ascii?Q?0Hqf94BMN0vCzxqQCKIn+QRjlFkVvSfAuMwY5zOYrGRm5qmChY4aOhzTJdfO?=
 =?us-ascii?Q?t1R4Wzg4KZMibllspryB4dFy5oz9UVM2XFH/YnKr4GhyRy447LZBKgq+DFKD?=
 =?us-ascii?Q?gb9DSjcUTqGcRpQgVZglQvAcxmFgcJVnlf0iR3Vz4IQwaNUAGanY0WcI/AfH?=
 =?us-ascii?Q?jocIQ+NwXLFzJ/3Qu66VAqhygc0rQ49wt08B8b/Tbd61msD7Ow5I9L8wRDOq?=
 =?us-ascii?Q?EZH4/VDfxXYhV1blOOEzHzNVrUVWWt/hLDDOs/y5F6QT+GFhynGDEm+1rIeU?=
 =?us-ascii?Q?t1Foqg2ThGSM8S5xBZW+ouVEmOhyoGLOz8lWGOh3MJCXUwc/VZwLoe0/FOAA?=
 =?us-ascii?Q?Aiffvxu5fx0ZUOIutQdmR9lk2tc38AO8+h7+FqIuLVU2f6I9XHew2X22QaIC?=
 =?us-ascii?Q?aLKNWJx2Xs9iJ07aPsNO0LvtwNNi1UfE9ore9fxAAhvj9m1Jwiu2/8hQfbFd?=
 =?us-ascii?Q?Wgkzxv+fWdbFiTuQv1IV3u/x0wHFIMmOoJFq7KtMPzumqlss9nGoHqUwwMgl?=
 =?us-ascii?Q?EKP0EFNApLVP4x26kRzBKuRmfROcSvzXtCC4xe7y7HMquCMOVscAiVj59tCN?=
 =?us-ascii?Q?ilGxvgQyzdKVbcGVIJ0ykxbNUlSlby2U/CIwY8t+Fs5SZCiwhVo/Y6333NK4?=
 =?us-ascii?Q?KMVHAj17giDvZxQLReBSzdPeF940U4YEEeSQhHhRRyk7mAPYKIYsxBgu00QN?=
 =?us-ascii?Q?TOtCwQPemkLPzf++8LM3QH089iAtKYQ+5CHQwYNEzDPKoyaFpkaAH65yVfyH?=
 =?us-ascii?Q?iTO5S4Szf+I0bN12x/SJcoQKmJZUZ0cMUczCtdxjU6Jpof5yHrqmeiZ2OlUo?=
 =?us-ascii?Q?r+zsAv0OzME1XnlNGDc8whlIi8H0sZ+h5W9X+uuZ76H8GQyfaqwUnuF9w9yi?=
 =?us-ascii?Q?t0XKWXeoPTkQOduKpIAkHBehpRMawIvsjfgutaklpOUy31JLtaipZKtasOBZ?=
 =?us-ascii?Q?lzLeRe/WClAdNJud9P7a6oed1eSBV5tRr3WQCYwqGv/5wFJRLMQK4pK9jNUN?=
 =?us-ascii?Q?pkcCLsT9PxSKK0zk7aOFS9xIgrmi9Ci1GvERg1KfspuQjVtsvojhJOoAnVEc?=
 =?us-ascii?Q?2qWffaah8MHtGujIVxwgBq88AFlsWwXqjJdGD0fqUh/z7o6ctVXLyq3eqg6s?=
 =?us-ascii?Q?41lVTcwIQl5XT77GejadTHBtXgiyx1ARFPNIroLBQ/KrUREGJL8sjRfijKVx?=
 =?us-ascii?Q?Fo+EstHgh/yxrDUzjFVDG7p/qRj6DTk=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b843048-7f1d-4903-3dda-08df5d3b5749
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:15:55.9638
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BVlRGi+CuJXHnRQ3QfVYaDPLtmW8rmIQePgMWt2Y0smFopym8EgXCvMej+23oI9oo59/Ulub+c7iNxJRa9mFa/kkj1nWdLALskqrsfLY3dU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR03MB289571

From: Hang Suan Wang <hang.suan.wang@altera.com>

Add a hw_random front-end for the SoCFPGA FCS random-number service.

The Agilex FPGA series generator is an SP 800-90A compliant DRNG hardware
block in the SDM, in particular, Agilex 7 is SP 800-90A compliant DRBG
generation flow and is seeded with the TRNG hardware block.

No session has to be opened from user space first. Each read calls
socfpga_fcs_random_gen() in the FCS core. If a session is already
open, it is borrowed and left open. If none is open, the core opens
a temporary kernel-owned session and closes it after the request.
The FCS lock is held throughout, so the temporary session is never
visible to other callers.

The FCS driver registers the RNG as a child platform device; failure
to do so is non-fatal and leaves the other FCS services working. Add
FCS_DEV_RANDOM_NUMBER_GEN_EXT to the FCS core to forward the request
to the SDM through ATF, and allocate context IDs from an atomic
counter (skipping 0) instead of the kernel RNG.

The ATF accepts only a non-zero, 4-byte-aligned length, from 4 bytes up to
4080 bytes per request.

The hwrng.quality is left unset. The hw_random core treats 0 as the maximum
(1024 bits of entropy per 1024 bits of input), which matches a
conditioned SP 800-90A DRNG, so the driver claims no separate estimate.

Signed-off-by: Hang Suan Wang <hang.suan.wang@altera.com>
---
 MAINTAINERS                                |   1 +
 drivers/char/hw_random/Kconfig             |  13 ++
 drivers/char/hw_random/Makefile            |   1 +
 drivers/char/hw_random/socfpga-fcs-rng.c   | 116 ++++++++++++
 drivers/firmware/socfpga-fcs-core.c        | 208 ++++++++++++++++-----
 drivers/firmware/socfpga-fcs.c             |  33 ++++
 include/linux/firmware/intel/socfpga-fcs.h |  45 ++++-
 7 files changed, 358 insertions(+), 59 deletions(-)
 create mode 100644 drivers/char/hw_random/socfpga-fcs-rng.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 8fed8012195a..52e8650d22eb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -981,6 +981,7 @@ L:	linux-kernel@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-devices-platform-stratix10-fcs
 F:	Documentation/misc-devices/socfpga-fcs.rst
+F:	drivers/char/hw_random/socfpga-fcs-rng.c
 F:	drivers/firmware/socfpga-fcs*
 F:	include/linux/firmware/intel/socfpga-fcs*
 F:	include/uapi/misc/socfpga-fcs*
diff --git a/drivers/char/hw_random/Kconfig b/drivers/char/hw_random/Kconfig
index d3108991c251..20f31830002e 100644
--- a/drivers/char/hw_random/Kconfig
+++ b/drivers/char/hw_random/Kconfig
@@ -648,6 +648,19 @@ config HW_RANDOM_QCOM
 	  To compile this driver as a module, choose M here. The
 	  module will be called qcom-rng. If unsure, say N.
 
+config HW_RANDOM_SOCFPGA_FCS
+	tristate "Altera SoCFPGA FCS Random Number Generator support"
+	depends on ALTERA_SOCFPGA_FCS
+	help
+	  This driver provides support for the random number generator
+	  of the Altera SoCFPGA FPGA Crypto Service (FCS) in the Secure
+	  Device Manager, through the FCS core engine. The FCS core
+	  manages the SDM crypto session the generator needs, so no
+	  session has to be opened from user space first.
+
+	  To compile this driver as a module, choose M here. The
+	  module will be called socfpga-fcs-rng. If unsure, say N.
+
 endif # HW_RANDOM
 
 config UML_RANDOM
diff --git a/drivers/char/hw_random/Makefile b/drivers/char/hw_random/Makefile
index 8fce2aa6cf7d..8496471d568b 100644
--- a/drivers/char/hw_random/Makefile
+++ b/drivers/char/hw_random/Makefile
@@ -55,3 +55,4 @@ obj-$(CONFIG_HW_RANDOM_ROCKCHIP) += rockchip-rng.o
 obj-$(CONFIG_HW_RANDOM_JH7110) += jh7110-trng.o
 obj-$(CONFIG_HW_RANDOM_XILINX) += xilinx-trng.o
 obj-$(CONFIG_HW_RANDOM_QCOM) += qcom-rng.o
+obj-$(CONFIG_HW_RANDOM_SOCFPGA_FCS) += socfpga-fcs-rng.o
diff --git a/drivers/char/hw_random/socfpga-fcs-rng.c b/drivers/char/hw_random/socfpga-fcs-rng.c
new file mode 100644
index 000000000000..183cf38ba440
--- /dev/null
+++ b/drivers/char/hw_random/socfpga-fcs-rng.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Altera SoCFPGA hardware random number generator driver
+ *
+ * Copyright (c) 2026 Altera Corporation
+ *
+ * Requests are sent to the SDM through socfpga_fcs_random_gen(),
+ * which handles the crypto session. The SDM reply starts with a
+ * 12-byte header, which is checked and stripped before the random
+ * bytes are returned.
+ */
+
+#include <linux/err.h>
+#include <linux/firmware/intel/socfpga-fcs.h>
+#include <linux/hw_random.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/slab.h>
+#include <linux/unaligned.h>
+
+/* Maximum bytes returned by one FCS_DEV_RANDOM_NUMBER_GEN_EXT request. */
+#define FCS_RANDOM_EXT_MAX_BYTES	(1020 * 4)
+
+/*
+ * The Agilex family SDM prefixes the random data with a 12-byte response
+ * header that consists of session ID (4), context ID (4), crypto parameter
+ * size (2), DRNG output type (1), crypto process stage (1).
+ */
+#define FCS_AGILEX_RNG_RESP_HDR_SIZE	12
+
+/* Offset of the context ID in the response header. */
+#define FCS_AGILEX_RNG_CONTEXT_ID_OFFSET	4
+
+struct socfpga_fcs_rng {
+	struct socfpga_fcs_priv *fcs;
+	struct hwrng rng;
+};
+
+static int socfpga_fcs_rng_read(struct hwrng *rng, void *buf, size_t max,
+				bool wait)
+{
+	struct socfpga_fcs_rng *frng = container_of(rng, struct socfpga_fcs_rng,
+						    rng);
+	struct fcs_cmd_params params = { };
+	size_t len;
+	int ret;
+
+	/* ATF requires a non-zero, 4-byte aligned request size. */
+	len = min_t(size_t, max, FCS_RANDOM_EXT_MAX_BYTES) & ~3UL;
+	if (!len)
+		return -EINVAL;
+
+	params.dst = buf;
+	params.dst_len = len;
+
+	ret = socfpga_fcs_random_gen(frng->fcs, &params, wait);
+	if (ret)
+		return ret;
+
+	if (params.status || params.dst_len <= FCS_AGILEX_RNG_RESP_HDR_SIZE)
+		return -EIO;
+
+	if (get_unaligned_le32(buf + FCS_AGILEX_RNG_CONTEXT_ID_OFFSET) !=
+	    params.context_id)
+		return -EIO;
+
+	/* Pass random number data to the caller */
+	params.dst_len -= FCS_AGILEX_RNG_RESP_HDR_SIZE;
+	memmove(buf, buf + FCS_AGILEX_RNG_RESP_HDR_SIZE, params.dst_len);
+
+	return params.dst_len;
+}
+
+static void socfpga_fcs_rng_put(void *data)
+{
+	socfpga_fcs_put(data);
+}
+
+static int socfpga_fcs_rng_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct socfpga_fcs_rng *frng;
+	int ret;
+
+	frng = devm_kzalloc(dev, sizeof(*frng), GFP_KERNEL);
+	if (!frng)
+		return -ENOMEM;
+
+	/* The parent (stratix10-fcs) publishes its state as drvdata. */
+	frng->fcs = dev_get_drvdata(dev->parent);
+	if (!frng->fcs)
+		return -EPROBE_DEFER;
+
+	socfpga_fcs_get(frng->fcs);
+	ret = devm_add_action_or_reset(dev, socfpga_fcs_rng_put, frng->fcs);
+	if (ret)
+		return ret;
+
+	frng->rng.name = "socfpga-fcs-rng";
+	frng->rng.read = socfpga_fcs_rng_read;
+
+	return devm_hwrng_register(dev, &frng->rng);
+}
+
+static struct platform_driver socfpga_fcs_rng_driver = {
+	.driver = {
+		.name = "socfpga-fcs-rng",
+	},
+	.probe = socfpga_fcs_rng_probe,
+};
+module_platform_driver(socfpga_fcs_rng_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Hang Suan Wang <hang.suan.wang@altera.com>");
+MODULE_DESCRIPTION("Altera SoCFPGA FCS Random Number Generator (RNG) driver");
+MODULE_ALIAS("platform:socfpga-fcs-rng");
diff --git a/drivers/firmware/socfpga-fcs-core.c b/drivers/firmware/socfpga-fcs-core.c
index 365cafb46545..fa78d58be68b 100644
--- a/drivers/firmware/socfpga-fcs-core.c
+++ b/drivers/firmware/socfpga-fcs-core.c
@@ -3,10 +3,10 @@
  * Copyright (C) 2026 Altera Corporation
  */
 
+#include <linux/atomic.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/lockdep.h>
-#include <linux/random.h>
 #include <linux/slab.h>
 #include <linux/unaligned.h>
 #include <linux/firmware/intel/socfpga-fcs.h>
@@ -20,6 +20,27 @@
 #define MSG_RETRY				3
 #define FCS_RETRY_SLEEP_MS			1
 
+/**
+ * fcs_next_context_id() - allocate a new SDM context ID
+ * @priv: FCS private state
+ *
+ * Return the next counter value, skipping 0, which the SDM rejects.
+ * The ID is only a transaction tag, so a counter is enough; it is
+ * not taken from the kernel RNG, which the RNG command itself feeds.
+ *
+ * Return: a non-zero context ID.
+ */
+static u32 fcs_next_context_id(struct socfpga_fcs_priv *priv)
+{
+	u32 context_id = (u32)atomic_inc_return(&priv->context_id_counter);
+
+	/* The SDM rejects context ID 0; on wrap take the next value. */
+	if (!context_id)
+		context_id = (u32)atomic_inc_return(&priv->context_id_counter);
+
+	return context_id;
+}
+
 /**
  * fcs_atf_version_callback() - service-layer callback for the ATF version query
  * @client: pointer to the stratix10-svc client
@@ -99,7 +120,8 @@ static int fcs_svc_send_sync(struct socfpga_fcs_priv *priv,
  * @msg: service-layer message to send
  * @timeout: time to wait for the response
  *
- * Return: 0 on success, negative errno on failure.
+ * Return: 0 once the transaction completed, negative errno on transport
+ *         failure or timeout.
  */
 static int fcs_svc_send_async(struct socfpga_fcs_priv *priv,
 			      struct stratix10_svc_client_msg *msg,
@@ -238,6 +260,22 @@ static int fcs_svc_send_request(struct socfpga_fcs_priv *priv,
 		msg->command = COMMAND_FCS_SDOS_DATA_EXT;
 		break;
 
+	case FCS_DEV_RANDOM_NUMBER_GEN_EXT:
+		if (!params) {
+			ret = -EINVAL;
+			break;
+		}
+		dev_dbg(priv->client.dev, "Sending command: COMMAND_FCS_RANDOM_NUMBER_GEN_EXT with session_id: 0x%x, context_id: 0x%x, len: 0x%x\n",
+			priv->session_id, params->context_id,
+			params->dst_len);
+		msg->arg[0] = priv->session_id;
+		msg->arg[1] = params->context_id;
+		/* The svc layer passes msg->payload as the destination. */
+		msg->payload = params->dst;
+		msg->payload_length = params->dst_len;
+		msg->command = COMMAND_FCS_RANDOM_NUMBER_GEN_EXT;
+		break;
+
 	default:
 		dev_err(priv->client.dev, "Unknown command: 0x%x\n", command);
 		ret = -EINVAL;
@@ -258,19 +296,17 @@ static int fcs_svc_send_request(struct socfpga_fcs_priv *priv,
 }
 
 /*
- * fcs_seq_begin() - start a serialized FCS request
+ * fcs_seq_begin() - begin a serialized FCS sequence
  *
- * Takes @priv->lock and checks the device is present, a session is
- * open and @owner owns it.
+ * Take @priv->lock (without waiting if @wait is false) and check
+ * that the device has not been removed. Whether a session may be
+ * used is the caller's decision, made under this lock. The caller
+ * must call fcs_seq_end() when done.
  *
- * Return: 0 on success, with @priv->lock held; negative errno on
- * failure, with the lock dropped.
+ * Return: 0 with @priv->lock held, or a negative errno without it.
  */
-static int fcs_seq_begin(struct socfpga_fcs_priv *priv,
-			 const void *owner, bool wait)
+static int fcs_seq_begin(struct socfpga_fcs_priv *priv, bool wait)
 {
-	int ret;
-
 	if (wait) {
 		if (mutex_lock_interruptible(&priv->lock))
 			return -ERESTARTSYS;
@@ -279,25 +315,11 @@ static int fcs_seq_begin(struct socfpga_fcs_priv *priv,
 	}
 
 	if (priv->removed) {
-		ret = -ENODEV;
-		goto unlock;
-	}
-
-	if (!priv->session_opened) {
-		ret = -ENOTCONN;
-		goto unlock;
-	}
-
-	if (priv->session_owner != owner) {
-		ret = -EPERM;
-		goto unlock;
+		mutex_unlock(&priv->lock);
+		return -ENODEV;
 	}
 
 	return 0;
-
-unlock:
-	mutex_unlock(&priv->lock);
-	return ret;
 }
 
 static void fcs_seq_end(struct socfpga_fcs_priv *priv)
@@ -327,18 +349,6 @@ static int fcs_engine_step_locked(struct socfpga_fcs_priv *priv,
 	if (!params->context_id)
 		return -EINVAL;
 
-	/*
-	 * Copy-out below treats the firmware response value as a byte
-	 * count, which is only defined for SDOS. Reject
-	 * an output buffer for any other command instead of silently
-	 * misinterpreting that value.
-	 */
-	if (params->dst && command != FCS_DEV_SDOS_DATA_EXT) {
-		dev_err(priv->client.dev,
-			"copy-out not supported for command %d\n", command);
-		return -EINVAL;
-	}
-
 	params->status = 0;
 	params->status_valid = false;
 
@@ -398,9 +408,9 @@ static int fcs_engine_step_locked(struct socfpga_fcs_priv *priv,
  * @params: command parameters, with a caller-generated context ID
  * @wait: true to wait for the lock, false to return -EAGAIN if busy
  *
- * Takes @priv->lock, checks the session, sends the command and copies
- * the output back. The SDM status is stored in @params->status, valid
- * only when @params->status_valid is set.
+ * Takes @priv->lock, checks the session and the owner, sends the command
+ * and copies the output back. The SDM status is stored in
+ * @params->status, valid only when @params->status_valid is set.
  *
  * Return: 0 if the transaction completed, negative errno otherwise.
  */
@@ -410,11 +420,17 @@ int socfpga_fcs_core_engine(struct socfpga_fcs_priv *priv, const void *owner,
 {
 	int ret;
 
-	ret = fcs_seq_begin(priv, owner, wait);
+	ret = fcs_seq_begin(priv, wait);
 	if (ret)
 		return ret;
 
-	ret = fcs_engine_step_locked(priv, command, params);
+	if (!priv->session_opened)
+		ret = -ENOTCONN;
+	else if (priv->session_owner != owner)
+		ret = -EPERM;
+	else
+		ret = fcs_engine_step_locked(priv, command, params);
+
 	fcs_seq_end(priv);
 
 	return ret;
@@ -563,6 +579,98 @@ int fcs_ctx_end(struct socfpga_fcs_priv *priv, const void *owner)
 	return ret;
 }
 
+/*
+ * fcs_managed_session_run() - run one command on a managed session
+ * @priv: FCS private state
+ * @command: FCS command code to send
+ * @params: command parameters, as for socfpga_fcs_core_engine(); a
+ *          context ID is allocated here if the caller left
+ *          @params->context_id at 0
+ * @wait: true to wait for the lock, false to return -EAGAIN if busy
+ *
+ * If a session is open, run @command on it and leave it open:
+ * closing a session erases all of its crypto service parameters.
+ * If no session is open, open a temporary kernel-owned session and
+ * close it again afterwards. @priv->lock is held throughout, so
+ * no caller can observe the temporary session.
+ *
+ * Only use this for commands that create no session state of their
+ * own and do not disturb existing keys or contexts. Today that is
+ * only FCS_DEV_RANDOM_NUMBER_GEN_EXT.
+ *
+ * Return: 0 if the transaction completed, negative errno otherwise.
+ */
+static int fcs_managed_session_run(struct socfpga_fcs_priv *priv,
+				   enum fcs_command_code command,
+				   struct fcs_cmd_params *params, bool wait)
+{
+	bool ephemeral = false;
+	int ret;
+
+	if (!params)
+		return -EINVAL;
+
+	ret = fcs_seq_begin(priv, wait);
+	if (ret)
+		return ret;
+
+	if (!priv->session_opened) {
+		/*
+		 * @priv is only a transient owner token here: the session
+		 * is closed again below, still under this lock, so no other
+		 * caller can ever observe or be the owner of it.
+		 */
+		ret = fcs_open_session_locked(priv, priv);
+		if (!ret)
+			ephemeral = true;
+	}
+
+	if (!ret) {
+		if (!params->context_id)
+			params->context_id = fcs_next_context_id(priv);
+
+		ret = fcs_engine_step_locked(priv, command, params);
+	}
+
+	if (ephemeral) {
+		int close_ret = fcs_close_session_locked(priv);
+
+		/* Report the command result first; the close is secondary. */
+		if (!ret)
+			ret = close_ret;
+	}
+
+	fcs_seq_end(priv);
+	return ret;
+}
+
+/**
+ * socfpga_fcs_random_gen() - run one random-number request
+ * @priv: FCS private state
+ * @params: command parameters; the caller sets @params->dst and the
+ *          request size in @params->dst_len, and checks the SDM
+ *          status and reply header itself. The context ID is
+ *          allocated by fcs_managed_session_run().
+ * @wait: true to wait for the lock, false to return -EAGAIN if busy
+ *
+ * No session has to be opened first: the session is borrowed or
+ * created by fcs_managed_session_run(). If the transaction
+ * completed, @params->dst_len is the number of bytes produced,
+ * reply header included.
+ *
+ * Return: 0 if the transaction completed, negative errno otherwise.
+ */
+int socfpga_fcs_random_gen(struct socfpga_fcs_priv *priv,
+			   struct fcs_cmd_params *params, bool wait)
+{
+	if (!params || !params->dst || !params->dst_len)
+		return -EINVAL;
+
+	return fcs_managed_session_run(priv, FCS_DEV_RANDOM_NUMBER_GEN_EXT,
+				       params, wait);
+}
+EXPORT_SYMBOL_GPL(socfpga_fcs_random_gen);
+
 /**
  * fcs_get_atf_version() - return the cached Arm Trusted Firmware version
  * @priv: state returned by fcs_init()
@@ -645,12 +753,11 @@ int fcs_sdos_crypt(struct socfpga_fcs_priv *priv, const void *owner,
 		return -EINVAL;
 
 	/*
-	 * SDM requires a non-zero context ID per request. A fresh random
-	 * value per call, not per session, also keeps a late response to a
-	 * timed-out request from being mistaken for the reply to the next
-	 * one on the same session. The engine never generates it.
+	 * SDM requires a non-zero context ID per request; see
+	 * fcs_next_context_id() for how one is allocated. The engine
+	 * never generates it.
 	 */
-	params.context_id = get_random_u32_above(0);
+	params.context_id = fcs_next_context_id(priv);
 	params.src = req->src;
 	params.src_len = req->src_len;
 	params.dst = req->dst;
@@ -771,6 +878,7 @@ void socfpga_fcs_get(struct socfpga_fcs_priv *priv)
 {
 	kref_get(&priv->refcount);
 }
+EXPORT_SYMBOL_GPL(socfpga_fcs_get);
 
 /**
  * socfpga_fcs_put() - drop a reference on the FCS state
@@ -780,6 +888,7 @@ void socfpga_fcs_put(struct socfpga_fcs_priv *priv)
 {
 	kref_put(&priv->refcount, fcs_kref_release);
 }
+EXPORT_SYMBOL_GPL(socfpga_fcs_put);
 
 /**
  * fcs_mark_removed() - refuse further operations after the device is gone
@@ -819,6 +928,7 @@ struct socfpga_fcs_priv *fcs_init(struct device *dev)
 
 	kref_init(&priv->refcount);
 	mutex_init(&priv->lock);
+	atomic_set(&priv->context_id_counter, 0);
 
 	/* kzalloc() already cleared client.receive_cb. */
 	priv->client.dev = dev;
diff --git a/drivers/firmware/socfpga-fcs.c b/drivers/firmware/socfpga-fcs.c
index c4a0c96ccca9..994595e50574 100644
--- a/drivers/firmware/socfpga-fcs.c
+++ b/drivers/firmware/socfpga-fcs.c
@@ -235,6 +235,30 @@ static int fcs_driver_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "Failed to register misc device\n");
 	}
 
+	/*
+	 * Spawn the hwrng front-end as a child device. It discovers this
+	 * state through dev_get_drvdata(dev->parent) and only ever calls
+	 * socfpga_fcs_random_gen(); a failure here is non-fatal, SDOS keeps
+	 * working without the RNG.
+	 */
+	if (!IS_ENABLED(CONFIG_HW_RANDOM_SOCFPGA_FCS))
+		return 0;
+
+	priv->rng_pdev = platform_device_alloc("socfpga-fcs-rng",
+					       PLATFORM_DEVID_NONE);
+	if (!priv->rng_pdev) {
+		dev_warn(dev, "failed to allocate socfpga-fcs-rng device\n");
+	} else {
+		priv->rng_pdev->dev.parent = dev;
+		ret = platform_device_add(priv->rng_pdev);
+		if (ret) {
+			dev_warn(dev, "failed to add socfpga-fcs-rng device: %d\n",
+				 ret);
+			platform_device_put(priv->rng_pdev);
+			priv->rng_pdev = NULL;
+		}
+	}
+
 	return 0;
 }
 
@@ -246,6 +270,12 @@ static void fcs_driver_remove(struct platform_device *pdev)
 {
 	struct socfpga_fcs_priv *priv = platform_get_drvdata(pdev);
 
+	/* Unregister the hwrng child first so it stops calling the engine. */
+	if (priv->rng_pdev) {
+		platform_device_unregister(priv->rng_pdev);
+		priv->rng_pdev = NULL;
+	}
+
 	/*
 	 * misc_deregister() does not wait for open files. Tear the svc
 	 * channel down here (parent may free it as soon as remove returns);
@@ -295,3 +325,6 @@ MODULE_LICENSE("GPL");
 MODULE_DESCRIPTION("Altera SoCFPGA FCS SDOS encrypt/decrypt driver");
 MODULE_AUTHOR("Altera Corporation");
 MODULE_ALIAS("platform:stratix10-fcs");
+#if IS_ENABLED(CONFIG_HW_RANDOM_SOCFPGA_FCS)
+MODULE_SOFTDEP("post: socfpga-fcs-rng");
+#endif
diff --git a/include/linux/firmware/intel/socfpga-fcs.h b/include/linux/firmware/intel/socfpga-fcs.h
index 4d2d9f538b16..bc0be9c8dd19 100644
--- a/include/linux/firmware/intel/socfpga-fcs.h
+++ b/include/linux/firmware/intel/socfpga-fcs.h
@@ -2,9 +2,10 @@
 /*
  * Copyright (C) 2026 Altera Corporation
  *
- * SDOS-only subset of the SoCFPGA FCS (FPGA Crypto Service) interface,
- * shared between the driver front-end (socfpga-fcs.c) and the command
- * engine (socfpga-fcs-core.c).
+ * SDOS and RNG interface for the SoCFPGA FCS (FPGA Crypto Service),
+ * shared between the driver front-end (socfpga-fcs.c), the hwrng
+ * front-end (socfpga-fcs-rng.c) and the command engine
+ * (socfpga-fcs-core.c).
  *
  * The command engine deals in kernel pointers only: front-ends own every
  * transfer to and from user space.
@@ -12,6 +13,7 @@
 #ifndef __SOCFPGA_FCS_H
 #define __SOCFPGA_FCS_H
 
+#include <linux/atomic.h>
 #include <linux/completion.h>
 #include <linux/kref.h>
 #include <linux/miscdevice.h>
@@ -57,8 +59,10 @@ struct fcs_sdos_req {
  *                         socfpga_fcs_core_engine()
  * @src: kernel input buffer, or NULL for output-only commands
  * @src_len: bytes in @src
- * @dst: kernel output buffer, or NULL for input-only commands; only
- *       FCS_DEV_SDOS_DATA_EXT supports one in this series
+ * @dst: kernel output buffer, or NULL for input-only commands.
+ *       FCS_DEV_SDOS_DATA_EXT and FCS_DEV_RANDOM_NUMBER_GEN_EXT use one;
+ *       the engine treats the firmware response value as the number of
+ *       bytes produced.
  * @dst_len: on entry the capacity of @dst, on return the bytes produced
  * @context_id: SDM context ID, generated by the caller
  * @arg: per-command scalars, passed as message arg[2]/arg[3]
@@ -85,6 +89,8 @@ struct socfpga_fcs_priv {
 	struct stratix10_svc_chan *chan;
 	struct stratix10_svc_client client;
 	struct miscdevice miscdev;
+	/* Child device for the hwrng front-end, owned by socfpga-fcs.c. */
+	struct platform_device *rng_pdev;
 	/*
 	 * Held by the driver and by every open file. An fd may outlive
 	 * driver detach, so this state is not devm-managed: the firmware
@@ -114,10 +120,16 @@ struct socfpga_fcs_priv {
 	bool session_opened;
 	/*
 	 * Opaque token of whoever opened the session (the struct file for
-	 * the ioctl front end); guarded by @lock. Only the owner may run
-	 * commands on the session or close it. Compared, never dereferenced.
+	 * the ioctl front end); guarded by @lock. Only that owner may run
+	 * ioctl commands on the session or close it. Compared, never
+	 * dereferenced.
 	 */
 	const void *session_owner;
+	/*
+	 * Counter used to allocate SDM context IDs; see
+	 * fcs_next_context_id() in socfpga-fcs-core.c.
+	 */
+	atomic_t context_id_counter;
 	u32 atf_version[3];
 	bool atf_version_valid;
 };
@@ -126,6 +138,7 @@ enum fcs_command_code {
 	FCS_DEV_CRYPTO_OPEN_SESSION,
 	FCS_DEV_CRYPTO_CLOSE_SESSION,
 	FCS_DEV_SDOS_DATA_EXT,
+	FCS_DEV_RANDOM_NUMBER_GEN_EXT,
 	FCS_DEV_ATF_VERSION,
 };
 
@@ -144,20 +157,32 @@ void fcs_mark_removed(struct socfpga_fcs_priv *priv);
 int fcs_get_atf_version(struct socfpga_fcs_priv *priv, u32 *version);
 
 /*
- * Open/close a session. Only one session may be open, and only its
- * owner may use or close it. Each takes @priv->lock itself.
+ * Open/close a session. Only one session may be open, and only the same
+ * owner that opened the session can close the session. Each takes @priv->lock
+ * itself.
  */
 int fcs_ctx_begin(struct socfpga_fcs_priv *priv, const void *owner);
 int fcs_ctx_end(struct socfpga_fcs_priv *priv, const void *owner);
 
 /*
  * Run one FCS command on the core engine. @owner must be the session
- * owner; see the kernel-doc in socfpga-fcs-core.c.
+ * owner and the session must already be open. See the kernel-doc in
+ * socfpga-fcs-core.c.
  */
 int socfpga_fcs_core_engine(struct socfpga_fcs_priv *priv, const void *owner,
 			    enum fcs_command_code command,
 			    struct fcs_cmd_params *params, bool wait);
 
+/*
+ * Run random-number request on a session. Unlike socfpga_fcs_core_engine(),
+ * this manages the crypto session itself:
+ * it never requires the caller to have opened one and never closes a
+ * session opened by someone else. See the kernel-doc in
+ * socfpga-fcs-core.c.
+ */
+int socfpga_fcs_random_gen(struct socfpga_fcs_priv *priv,
+			   struct fcs_cmd_params *params, bool wait);
+
 /*
  * Perform an SDOS (Secure Data Object Service) encrypt/decrypt operation on
  * the session opened by @owner.
-- 
2.19.0

