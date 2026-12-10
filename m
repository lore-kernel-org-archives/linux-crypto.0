Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878039;
	b=aJRML/1HHaTjGc2JbuFZFrnHrbM87EzGt89Qo/NEXomGmwueDXvTILHIei4E8zPnHiwQ
	 NjlRT/xPFU5xqUFfoepo+Yx8I8Ir4OsLD9L5K7IpL0lvMR76gdJTS1IaSwlPvjkC2UmZ7
	 zkXu3bWYpY5KPVPBVrjUFbhjVnwGUoxur87nYmKeWVwE8UkeO6IIPgZ//9WPGCZG2g+hw
	 km5SUqKw+KDh2ta5pK0i8c5p1wrv0g5cjpw8vakiNLWl2U5YbHu2R+Sf5MzLeL28Y6CLv
	 /in2dhIqFs4ELAV/bQUi84RodldbEJjVQdMQrH2jIRf3EQfg7+vKpAHfT/PspOKkXiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878039;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=dqLMY3jd0WTZOeix/YVb5eH+yIPVTqjudDasF4igotk=;
	b=evmy23lUwqJ+D0K7tUxxhmUt6idfnrbwpnYy2hQxeK1STBQQY5b4kDJCAXX+5aORmd6h
	 kp5QNC+NnbbMsv9wSLmnxT8zDVWnGmexjo5AfIM+mQ4GkyW/ZP8Co95Wb6cPsXArZV3EI
	 vx3WBNn8HycyKjvoiqWr4k+R2qI/0x1jUaM+AWdxUpdBsElqcFkWt3plbKeRMr+jUI5GO
	 Z12Cleav+703TuI76JTg8Z0XdwzsgPbHspDQG+aVwvsvEDxNSQJTwym5FjwxJFFQASjGO
	 bkZUvflQ2bU/Hn0X0nJmgxQSunyYvlF6PfvggyM9/626YPSNrBRRNBuckc6IBgKDTJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=cP9dvVYM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.10
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011010.outbound.protection.outlook.com [40.107.208.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF759606A685;
	Thu, 10 Dec 2026 04:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF759606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=cP9dvVYM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I5Y8CKL3FvmlknSsvHbXavcNpnou/CJmtq2FmRr7IAuZaljt0wsFERii97wE9EAZRCQsmspmkOyUG6SyNWY7Ad4dJSYMlq1XFtMxVYtsykZ7bUv5ZOyq0LFp674XJC0vpIaFz00mp3fdLEwLVXR3ggGR2Fdl+leG4ltfKE/sXVCEGb0lussVaVidiwTcBiXAkbSTZ2StUS4xRCUmPLZb8n8wft5YaEtb5LNwFzJ372IoC8rP2ayS1urpzumaFxui9+gRM+URFCCYy1BizTSO+4hV1OtDl06wKFhimDVJliLlakDfb++KX63CHMUaS69YS6Zo8oBUxH6xWBjgaVDJZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dqLMY3jd0WTZOeix/YVb5eH+yIPVTqjudDasF4igotk=;
 b=cAFoWLvMH/46mFqSf+USXOpYxtjVrJNIYZj1X7ALqhkjRzq/f91U8bLF4o9ll4+AvG9mj0qYw0Ka8zzy8L35cXiY0N41yfqHR/llGsTcwIw5rlUJupYwkNogptzokfz6IntHQh4t5aZmSMU1j/WfsqFv6zFN98DIX92PJUTeTeOsXMz1Z4wyVi087mZ4sfB5xAXCOF720o/oqAkacAQ8Cqa08kReUjfcwF8V9zuu9aKZIHzlizIBblOS5jZkQL9hS22120TaY5drBa2c04ulL7J2kRzimeVf2V/YQZAVmZxWJJR+cXJPHY6xWAFMS9ZYoHzA1s95ugG1Q7jxIt2SGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dqLMY3jd0WTZOeix/YVb5eH+yIPVTqjudDasF4igotk=;
 b=cP9dvVYM4LtxkWzPrD4U7S9rbv2DVrxkVoru3dPsmzjD+c9i6vUVy7Ntha6EvC6TsgZc0yMO0wcv4yRtFkaUVbSk5/ysI3TT52OJ9ZYFKMz6dJX8k49PBGY6VltthRYzQ5P69xs8HHivIV3l7+bPCQZphU6GLaXdtqMYMRxYOmcQtcEUnmP/muqsjBjPdvIcXqiiN+AVtVLnPd7V6hLLuWzIZHMWszpzDR1gmE5G5Eorjb9pqMcAvmmvjYaytwT97dbqgLwxCBn3cTUZl6NzgmO5HsGIfncFOW9O2wno6a/HzFFX17dAIy0IgJf+KsT9Ueyf+UOuwN26bPZdoRozdA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by SJ0PR03MB5870.namprd03.prod.outlook.com (2603:10b6:a03:2de::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 04:47:14 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 04:47:13 +0000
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
Subject: [PATCH v3 0/2] Add FCS Random Number Generator (RNG) driver
Date: Wed,  9 Dec 2026 20:47:09 -0800
Message-Id: <20261210044711.21178-1-hang.suan.wang@altera.com>
X-Mailer: git-send-email 2.32.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0087.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::32) To DS3PR03MB097838.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS3PR03MB097838:EE_|SJ0PR03MB5870:EE_
X-MS-Office365-Filtering-Correlation-Id: 692c7a3f-4571-46d7-f0a4-08df5678a89e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|6133799003|18002099003|921020|261022105027099003|55112099003|261028144727099003|260925021311599003|10067099003|260925021911599003|260925022911599003|261021123027099003|56012099006|261021121427099003|261022075727099003|261026121527099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	Hnj2JLZ2HGzkndTKceISsSuSi7fnuhrINDNxHwik/xiFcbxYOW4eQbDZUZN1mmt1Xvf2H8HgKEZ9MGKtX2dl2sIa6sbRuuE9IYyIv5L8zOdLobVRzp8S9ug8CLU99tG4l+6+D4Qoy+siDUHo73A9pCqd5qwjPvUD59Z29qfQQfcUINK9Kh5Z61H7qDbIXFgHsQ+4SxJwUIoDiN2UkXXUcjhRXC0WA8OOHAHZhD7A7PNKR6RWTyudfOutB3U5qc+0tQL3SfOPOV6n5qZCVKySXG9JIqz6TDUDjfE/3PKfhQ6ZDm8IFdjIA9+X9GyKsq44iXUGlvR6QFrYLRJy9Pkl3Z4RUraPYxtYyE8rs0R/QGkdix2cx7vU20SPrg4DeAymhFqlo2qoaMr85sc+co6Vh0PuoWGNzzHNIGtRca33BAaph12CwLavXGCYTIS7qUEg9+r9UDr6FQ+GO+Gxppk2yvQMtgsoNUI5Fta++In8H4d/03o83x6LuDRfWasRycP/1CTbWcKTaPsxIut58C/LrGfvAbXPNVQ2dku3kh3gU6/PdvFisw+0M127rTwb5vn6mv8bKK1lJQEf2TMkubV6SIGi5BYb/fPBPFp7bYkCpXljDKAvRdo3ZGhhd8BVRcbMVx2S5Xj6069SGJDk5Z+pXWsSioN42nVDK0UMiZETS1w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(921020)(261022105027099003)(55112099003)(261028144727099003)(260925021311599003)(10067099003)(260925021911599003)(260925022911599003)(261021123027099003)(56012099006)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(261009223027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7Yac3GONqaNwSZof2csAgRcQphzDvq1YpgqC5N8bW4g8pEjI3JuoAil1cMA0?=
 =?us-ascii?Q?UeqIeVoh76yENlu/8vAYyZlUt20W7y4PV9LkwxJQDA2GofyNqhb2/tMF5gGy?=
 =?us-ascii?Q?OMCiWbtNJqzPxs+2vTllOW7CHC0QsoPcU61j6csIcOyfTnDx3QftvyoDne0F?=
 =?us-ascii?Q?c2hcOCFTonLAY5PH6rKSzd1uqGH/VMuQ6ooPoSig8LYM68o9RCCu/WfnysAq?=
 =?us-ascii?Q?zg1LVuXKBkFPPDpJENhfu+m4G4+dShbA7uWZZHClXy2BZe8usiKkfZml9p3z?=
 =?us-ascii?Q?JjgqVDnIXOeBaS4sj+Dycts3vI5z9HoZ3hj5JplE3/aCL+5HqEZwaMcVAPyU?=
 =?us-ascii?Q?ZN8fngmBPiJ5MyK4edw2Z1n+VFhVOr46qUpqQADdMJylC1dO2qQNZNRqa+BZ?=
 =?us-ascii?Q?W83kCpzoQ2EPHcq3qzz1013WIxoupmNHLXjp3r0fDCD+C7VXVlS5iIeGbgk1?=
 =?us-ascii?Q?PLQZoVjJPMi+JSP9dHou2GRuVBmqSJzpNB7NXzJALyrA+iceG+SmljgSLX4+?=
 =?us-ascii?Q?bsXO5bo/z2Pw6RtMQDMb8jCxKHUJwQAlxW/+CXR2WDEByTmn/X+FMcWwzjjw?=
 =?us-ascii?Q?dL7AwPmdO+KLiL3Do8Bxq0YWj9l5CTdB1K9K2V/9eWStzyqVTR3w80qLzFI/?=
 =?us-ascii?Q?FDAw0bvJOmOtdHSK1vIbIbtlQJZPxsvByVDa2PPy0I2AjCKMBjeV0G6T+iGn?=
 =?us-ascii?Q?DPZptDpVLtQVPIBvuLAKWzN4JUVtfKlbwP5hDgp3CqSgpCV6nOdAabFDMyaM?=
 =?us-ascii?Q?aevjRFEckf7u0t/fGaagmP8yTv0KPnU5k+USodtRo/Kspc16a8+RBkXq1auT?=
 =?us-ascii?Q?SharlVw58AEH/ZU1uUSG+hdt5O134w2js5EVRM7EZvTNRpMWwBeklWEVrVlQ?=
 =?us-ascii?Q?9haI65kZrhNfo8e9MmtLKukQVe/jHznxonrON/YY9lK0my0bVAQNFJ4+I0EQ?=
 =?us-ascii?Q?gqkdw4t1iC63AwJkDBE0gnOceae7FpkXO8uWpqlnzxmYpGn2H1nNVsIvoESM?=
 =?us-ascii?Q?8HAWqV3ABRLmLKqQZeJ3Y+QuN9AZHE3bGC0nG34ZeIyKEkXzNmbbz+fhiohk?=
 =?us-ascii?Q?lKLpTuDswk1bd9PsNLYio4Wr5bBOuMyZ1vZW2Jy92lbol1oEw8Zo2e6jSQKf?=
 =?us-ascii?Q?tisKCPPKS+Om9qPT3wymk5L19eeZwLEcFOaf/9D+L1AkxiJul9NYW/zFwIwx?=
 =?us-ascii?Q?iiV38plYZFbE2kwqGz/6llTGsQ/mEYqLkKQ+A84GJdVdrAxuugNVL344X6Ce?=
 =?us-ascii?Q?W1GUT9iB9fqASNirwfRnp6HojCMN3VOCC6jaIlJfQ9DR7eE00aCsLOE5qBOL?=
 =?us-ascii?Q?PEblICB42OgAbxmG9X1krO2yj+gx/EYZGp/xLxLzS/+88RUkGvLRgyRehO/B?=
 =?us-ascii?Q?VIVoFnOzMn3uxzOWuYYhDLhPtQscCBmm2iwpzy8h4frIK7zRc43KBPa3dLfZ?=
 =?us-ascii?Q?sskU5FgFJbI/aIkmw6UYTkY3H3KwiMHgblIhzlTbzzPKcgZ0B19q/azy1ric?=
 =?us-ascii?Q?8eLerblTkyhamQjCOo9XltY+sUfPhnaR3p1h74MV0zuo9Yu6fFKk99lk5dK9?=
 =?us-ascii?Q?ga4ugOhmTPe1l9uKo25b0ABSs2LP8wqK4fQo+TaiUP/vsU0G/VLbv7QbVUXs?=
 =?us-ascii?Q?MHOXmR4fMUf7RhxL61shAbSejsnDRF1Dj2w+IGt7q6jSyjXwr8NKkyX5M7RT?=
 =?us-ascii?Q?PzbvnBV1C1Cs9MeWZ3MhVHfZuJk1i59/Al30RqRhCeiC/FmEKY0t5uV8Ya8C?=
 =?us-ascii?Q?3X0vL18LIvsiF0tz5mY93fYN7pU+i+s=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 692c7a3f-4571-46d7-f0a4-08df5678a89e
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:47:13.5856
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tMlvAWGkTotXComxiS5nPEhScGv2GC+B59n0Fh1bKLpLBXbch/OyKwxGeVQt6pUZ4KpITD6iu1cgwKTW+qDkjENhQdNbykRry+Xu/HYoYC0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB5870

From: Hang Suan Wang <hang.suan.wang@altera.com>

This series adds a hw_random front-end for the random-number service of
the Altera SoCFPGA Crypto Service (FCS).

The driver owns no session or service-layer state: every request goes
through the FCS core, which serializes access to the SDM crypto session
and forwards it to the SDM through ATF.

The SDM is the hardware security controller in Altera SoCFPGA devices. Host
software reaches it through the existing stratix10-svc mailbox, which uses
Arm Trusted Firmware SIP SMC calls.

The Agilex FPGA series generator is an SP 800-90A compliant DRNG hardware
block in the SDM, in particular, Agilex 7 is SP 800-90A compliant DRBG
generation flow and is seeded with the TRNG hardware block.

Unlike existing hw_random drivers, this RNG produces data only while an
SDM crypto session is open (for example, via FCS_IOC_OPEN_SESSION on
/dev/socfpga-fcs). The session belongs to the file that opened it, not
to this driver. With no session open, socfpga_fcs_core_engine() returns
-ENOTCONN and the error is passed through unchanged: read() on
/dev/hwrng fails with that error, and the hw_random entropy thread treats
it as a transient failure and retries. The open and close session ioctl
was added in the previous series:
https://lore.kernel.org/all/179492434088.3111216.6016447945055810112.b4-ty@kernel.org/

The ATF accepts only a non-zero, 4-byte-aligned length, from 4 bytes up
to 4080 bytes per request.

hwrng.quality is left at 0. The hw_random core documents 0 as the maximum
(1024 bits of entropy per 1024 bits of input), and with the default
quality of 1024 that is the value applied at registration. That matches
a conditioned SP 800-90A DRNG, so the driver does not publish a separate
estimate.

The series is organized as follows:
Patch 1 (prerequisite) extends the stratix10-svc service layer with the
FCS command codes and matching SIP SMC function IDs.

Patch 2 adds the RNG driver: socfpga-fcs-rng hw_random driver. Add
FCS_DEV_RANDOM_NUMBER_GEN_EXT in the FCS core. The socfpga-fcs-rng child
device registered by the FCS driver. Also, add MAINTAINERS entry for
this new driver.

Testing:
Built for arm64 (defconfig + CONFIG_HW_RANDOM_SOCFPGA_FCS=m).
Tested on an Agilex 5 SoC FPGA board
root@testsocfpga# ./fcs_client -R dbg.bin -j 64 && hexdump -C dbg.bin
00000000 15 fc 77 a9 86 17 0b b5 91 b3 db ce a9 39 48 f1 |..w..........9H.|
00000010 65 00 80 9a 63 b8 1e 99 df 56 6f b4 ef 66 73 f9 |e...c....Vo..fs.|
00000020 91 66 c6 94 94 38 f1 9f cd 3a c7 6e b1 63 1d e2 |.f...8...:.n.c..|
00000030 03 ec 29 01 4f 27 4a de e7 7e 67 95 c2 44 e7 04 |..).O'J..~g..D..|
00000040

Set timeout to 1000s for operation: rngtest
cat /dev/hwrng | rngtest -c 2000 2>&1
rngtest 6.17
Copyright (c) 2004 by Henrique de Moraes Holschuh
This is free software; see the source for copying conditions. There is NO 
warranty;
not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

	rngtest: starting FIPS tests...
	rngtest: bits received from input: 40000032
	rngtest: FIPS 140-2 successes: 1998
	rngtest: FIPS 140-2 failures: 2
	rngtest: FIPS 140-2(2001-10-10) Monobit: 0
	rngtest: FIPS 140-2(2001-10-10) Poker: 0
	rngtest: FIPS 140-2(2001-10-10) Runs: 1
	rngtest: FIPS 140-2(2001-10-10) Long run: 1
	rngtest: FIPS 140-2(2001-10-10) Continuous run: 0
	rngtest: input channel speed: (min=495.429; avg=52178.721; 
                                   max=10000000000.000)bits/s
	rngtest: FIPS tests speed: (min=47.329; avg=70.926; max=91.699)Mibits/s
	rngtest: Program run time: 807497698 microseconds

---
Changes in v3:
- Patch 1: add the missing kernel-doc description for
  COMMAND_FCS_RANDOM_NUMBER_GEN_EXT in enum stratix10_svc_command_code,
  reported by Sashiko:
  https://lore.kernel.org/all/sashiko-outbox-236995@kernel.org/
- Patch 1: no change for the Sashiko note about the unchecked
  svc_va_to_pa() return in stratix10_svc_async_send(); see my reply
  on the v2 thread.

Changes in v2:
- Rebase directly onto
  git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git
  branch socfpga_firmware_for_v7.5 and include the base-commit trailer.

Hang Suan Wang (2):
  firmware: stratix10-svc: add FCS random-number command for Agilex 5
  hwrng: socfpga-fcs - Add FCS random number generator driver

 MAINTAINERS                                   |   1 +
 drivers/char/hw_random/Kconfig                |  12 ++
 drivers/char/hw_random/Makefile               |   1 +
 drivers/char/hw_random/socfpga-fcs-rng.c      | 133 ++++++++++++++++++
 drivers/firmware/socfpga-fcs-core.c           |  71 +++++++---
 drivers/firmware/socfpga-fcs.c                |  33 +++++
 drivers/firmware/stratix10-svc.c              |   8 ++
 include/linux/firmware/intel/socfpga-fcs.h    |  23 ++-
 include/linux/firmware/intel/stratix10-smc.h  |  46 ++++++
 .../firmware/intel/stratix10-svc-client.h     |   4 +
 10 files changed, 303 insertions(+), 29 deletions(-)
 create mode 100644 drivers/char/hw_random/socfpga-fcs-rng.c


base-commit: c5548ffea1db1b77756145bfbbb7839edf0576ff
-- 
2.32.0

