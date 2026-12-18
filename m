Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621358;
	b=PqVM957igHafKfYWWFDVukBk2lXjV+pbhqnOOtfk/FEtaNFc89esqPWzTwAiUqVoqQRl
	 qhZOX/S1IdLpNg/sjis7mjS4gLOw6b8p4VZhXKq0Dc5PwNXzF8HhFbdGP20M/k/EDj5Ne
	 wIIojPU3MPIiy7uXX/TYUPrAiWCTCvBJJgjHHjNAAlclc7QxHKSFWrX3A6UT5ySOtT+SU
	 SA27AcSMFhzxsobz6IrZoxyU252Qp0ZTrPj6sPcqb7kvYviWIG3lhEUBitkcNdLcwLr8v
	 hP3LavFL4g3nshClbvJ1n8wSzYwEtOA8oZZ0zrEXLqlaQK141Q61hDyJk5+OlSCLUog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621358;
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
	bh=zwX9jGbzWgN/R51lGxOaTz5npkeruIKCpdiJqtgHXVI=;
	b=BvWL7qslW6xKf9HZ+JCf4AoFlvEDZEkFuwqc+Pg1Btxc/KARm1FE5m2vWd3RwVtFfk2l
	 UgvqZeQjoCtaolN7pqcYyutKkgWdGZZlsBAZHNTFY7XRqIb7O03PDtqA64Eo52mo5dC6d
	 AstQF0eWx62OW/I0F5q/ch3WEkSBwpGW1kSyE38XpkSGJEgFIt/unueMsqC1m+asZnqwL
	 zJMFms+NeKIw4caSFC871g02Zam48GXf6N0WL2Im5LbHLOukNrs6prMmRRdgesmlz/RQc
	 Rr9p4VCEuJ/Fxc9z/i4LKdGc620xJs6E8Y4soalvwesE8Igti50xNfVMrZkpEM5jSog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=xAZuHJ10;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.7
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012007.outbound.protection.outlook.com [52.101.53.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3772A606A681;
	Fri, 18 Dec 2026 19:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3772A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=xAZuHJ10
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QfAW9BV0Mepdh4sm+ab/sG0ClCmb+EmNv9uyV4VKxH3Ud5sawFSqJcMHc+elde3PVEnZ/2kP4GfUZ7I8yhACMrYWwRhsmfXCTgFGJEyFikmFhVMGzzE/pCCS8mKq4EZE72WZ86FNOXqq3AWIJ9oU6GPKKCAHMw/GAQbGlrMR5hm122lpe7Jv4cDHsyVo76k1iwNsD6Bw6//eb9bTbUAbTGFNxpfG68sf83PX0WS+743lewPC9cmo15sLAMUE2ZAbZtPQjs/x5u5HglOjSMRQiSd9iCutmclbZm6Sc5JhWby1ICP9ZVVP+9UEecge4BHDgUnnJXEuENbh6CPQTET+kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zwX9jGbzWgN/R51lGxOaTz5npkeruIKCpdiJqtgHXVI=;
 b=ZD98vE7KIj8PmI3819bfh/AUk26yLlfp7/Mb9grqU1xKSulORok1PozqTxngkMvRK6dPeecy9wUKhh12J/P7i+dgrVkpTjI/2LGK6KGEJrR/WHXVV88PvNxqy+P9kdgOvjl1/idt+5F3WWYPR7DEbuzscqtNT0dCP5xP9/Q1frr34Y3My2eyRZxIz6CAVnvTIkRy+hHySbMu+AglRBiXRw+tB6WjsP9dkgQ5Dij95aeWfZ5UandrU4/qfi+s61eIuSL0omJk5XzIXmdFDD7PEicIwM030YbHY3J4XsoxfMyZyst9aSgN+xlschN12OTAZiKxb0H2BUiDlPiCeOUqGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zwX9jGbzWgN/R51lGxOaTz5npkeruIKCpdiJqtgHXVI=;
 b=xAZuHJ103QrioyE6ppumc53GjjozrYBmG2OGxre4i88GHr/lfyWxALCY1WFhqxXjcLmsCeUzFkhMGXy0XhcLRdegsnk4zXubFNSk4UlLNfzWd8eu8LqUpfVaFTQJ61MnipIdt5G3YgqGNuFkprgMZP+tca9RI3MzKJGl7tGx8Dxt7bOlZKwMxKEiOYuYr6FwHpl82TLmDAu59mvrQZJiv4Z0rFtc/v6mwA0XxH4CvLpL5257K70jAaWSyB4LNXW9wBOgoG2aV0UpPebpScmdHFEQgEgxPiK3U/Nn4dUeluIEO9ufj/W7VcPH93EazvdFBtMimtkisRXXiOlFT5FIDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by CH8PR03MB289571.namprd03.prod.outlook.com (2603:10b6:610:32f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 19:15:53 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 19:15:53 +0000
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
Subject: [PATCH v5 0/2] Add FCS Random Number Generator (RNG) driver
Date: Fri, 18 Dec 2026 11:15:48 -0800
Message-Id: <20261218191550.4181604-1-hang.suan.wang@altera.com>
X-Mailer: git-send-email 2.19.0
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
X-MS-Office365-Filtering-Correlation-Id: e4b2c81d-e9bb-4fe1-4667-08df5d3b5604
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|261009223027099003|11063799006|56012099006|6133799003|3023799007|55112099003|921020|18002099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261021135927099003|261026140227099003|261026121527099003|261021123027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9sEz75nODXeVPCg9VTGfSvRwEHKE1IuOIQRylUuxanW5SpKxyMYemWlS9jdOGRA8jr6g9XnAtiXuLfIdbtEdgeV/5PxFOIBh5a4WinAHGwKY5CXN65Mb95zaMsVQ9eSdDDyouwnwjxV68Wuv504goMGhnk1Ihftyl6ZTlGTKpOaRqwSjpdJX1KJIkZONyCMdiGkI2DqhpsOxNIWhHcEGKzsWPmu+XS5jYGnOYaR/ZLqBPGq3ylHX99mP9FHzqZ1fYIkbIEbdd0Z5JotAaU3AOrY9eV4U2AUDmaL9IDPWbQn73Q7M3fRIepC/ZNudBcURBgqXxIYkW0J63CqRSNtc2mJlg0ptmOGU1RYvWmKxggTsYTQcDSsmNZ+Jacs35Qhi0Ek1pZkEkJlywlm0SMHadQLujDlSIETI0GMvT9Nz6+K2AoHGfNnEYpdhpf29HDNn+tY98BG8Z4hNqT/msgTlKbMq8TZ8/iTeHZ9/EpUe4F5R/7HApIo9jZKLAzNCOOY1633iCWovMMKE+EuGlfWokyxqMVQAAnn12JAAAOQTF7XO26f7VRcNyb74p+97MFwOwXqaBqwC7CX+1RJJfU6bA1ix4VXidLy13gO/tk5ZhLvkaDfMWCZtyiiKsBSxSsYFrFwC0Tz3gdyQmafuLPximmngYqhgymtiz8QCwuU6HvE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(261009223027099003)(11063799006)(56012099006)(6133799003)(3023799007)(55112099003)(921020)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261021135927099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JW7k00sYiG16qSEJs2oX3AopuBLME0wRqI0Fe4irZyqHth5EgEs39c3ZC6yQ?=
 =?us-ascii?Q?JEZogKCl2XXPsXAA7fyIGUusoEhw7NSO52XrdCr9FWH6a7xYrV/xXvuwVbov?=
 =?us-ascii?Q?ZN0vE1KwEdSbFDDXD8tVMhaohDlnaRGxo5Xu48mrZ6GAOnQD40Zu/55vuCKa?=
 =?us-ascii?Q?sgdxOz7ogXg6GxeE1DymM6hRmxWdW2My22Ife71EM5PKzI/UueHnUdUcCmh5?=
 =?us-ascii?Q?zUBOo3NW0s1rqxEpHzLuoFCt2mYL7BqwvVlKIJmvJPuPx9ZguD6FVr4AE9A1?=
 =?us-ascii?Q?fC2DmJGqCr7D1snnlsZ0pBf9HR0WE2EAJnvmWQH8Iwnga60AxnQ/ma4evDvP?=
 =?us-ascii?Q?Re8sMdLMTjt2RhvSw5E/ihjLAZRYAjB46ThKplBa3Fbper6eiK4BGWIcdrer?=
 =?us-ascii?Q?X68BGmtEvslg8Qnosm9v/D3aHiM3rwzADHryfmmuQZFta2xotFn3DAOTVwrg?=
 =?us-ascii?Q?rfwWOWHOWfJnvA+QEVteewryx2a96Y/OLV6Bf/ivgvXqhnQs9ylpRiAjGZr0?=
 =?us-ascii?Q?kBKAMEmCqEj/gFTkGwjmTmxxaz/HYZxtFZUt1YUTBvfrjfNkzhjbuuSJ5qyq?=
 =?us-ascii?Q?J1XSObdZa/p2q5EAyw0z8oV9SGhCaKQ2LIRaxwnwgVgnkfUc11m2+VFY20MH?=
 =?us-ascii?Q?Coutcp5Z/DY6Ar8k6M4dfa4F3s1OKtjnYhBQJuJx7rI27ZriRh43QzakgKQa?=
 =?us-ascii?Q?6qBCvsY6zg4y7iLZtJgzPlJSpC38gwzMfqAyagylf908cgn1evZQZMtmKgFJ?=
 =?us-ascii?Q?3+y7DvPS8eIA56FSUXYGw5cykABNMJhf1sFg+Tndy1ZPmNF69EEpeAMmb6jb?=
 =?us-ascii?Q?0ftzHraLRTMHeP5Gp5T9FZyapEznc11DhoIaNLnxCi0dCbAHeQhjkLSR+dWG?=
 =?us-ascii?Q?NlNx1oiZCZj9sddRKzG/M45qv9gfAO1RZaPHqopeM4DKeD7QrbiKg5hCC7Uh?=
 =?us-ascii?Q?ETM2VTU1ftdSyTHpZYdjys6jQWY1MbxekIrOfMNDbk9S1LA2Bbx6uAc+6qXM?=
 =?us-ascii?Q?4CaLjVCeZm3fWCVuMTwV/gMvB6hbwLYxBbPlKvrcpAaNYCwwtWR6u2xxoXHr?=
 =?us-ascii?Q?8At/i9ftyZnSAWfBp9y29qnYxs/av3g1mjlw9F2q9e8AgHUDNVabW5I+xkfS?=
 =?us-ascii?Q?BNyTO3NmnYYR5WeC5dOcHCsr5TipAKBii2JWmJA84vKBeV6MqR2w8sry5l2Y?=
 =?us-ascii?Q?dHxDHBcGB+dwsfQ50qX3jQI/DlEKzM9dlGRq/0SCOp/SVnPiHNbPfaavWXUG?=
 =?us-ascii?Q?eQoUrKc3DKDCj6Qw1WTQd0QH3iGLlD/M3q03rj1jdxG3J03kZwlszZD1DN5U?=
 =?us-ascii?Q?Dv+N+MrCjnq3j5j9LJiHaffzOzqdS9dqM+y8TFulneY5ufv4EFUzBiUAvbIM?=
 =?us-ascii?Q?a2PVOrvdWNTjGNUuYrGx83a+KyZKhco1Ydy1pG6FXWIuYzMJ4Pg1v5mx62fU?=
 =?us-ascii?Q?uomR3ONeRLGt4U/z3MlOpjUsQYniRoBJiDUFqHfun8YGPU+Y2T1ryCt/EuMZ?=
 =?us-ascii?Q?HxuJ/JRDOWodC8Rrj97xECVDvhkulWXFvF8aKLDBUABeBBzbTG3l/crTSrMY?=
 =?us-ascii?Q?fqLmbGWFR3A7IY5pm1OQ9K0j6R/SfiM5/cbJ0qzpWoYwrXM+jGYagE6ErqZV?=
 =?us-ascii?Q?gtXrW677FDI6owaGqlp8xgnyVxTOpTRS+Dr1ROyq9fhpQ9x0s4VWa3dbMvji?=
 =?us-ascii?Q?D++nXUrgwtgw2iPVrhnPtFyir7z1+J3mmmivQHrAUGNf1MwP70pKiq2R7iAF?=
 =?us-ascii?Q?/5ZlQL3nd1gVrL8EfnPY2bD5EVDBO2U=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4b2c81d-e9bb-4fe1-4667-08df5d3b5604
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:15:53.8475
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M8PuqcPPNcayn6myXEoM57mmJxHKVSvIMLVCo42FfWT0CarIC2qaTr/TPpz6o+/NRCsoBsRLYM0SaKYdIenODT5rt85e/cygl+Y1BdgXHbY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR03MB289571

From: Hang Suan Wang <hang.suan.wang@altera.com>

In v4 of this series, the RNG was exposed as an ioctl on /dev/socfpga-fcs
("firmware: socfpga-fcs: add FCS random number ioctl").
Following the v4 review, v5 drops that ioctl and restores the hw_random 
driver from v3: there is no userspace use case for a vendor RNG ioctl
beyond getrandom(), so the SDM RNG belongs in the kernel RNG as an
entropy source: https://lore.kernel.org/all/20261216211546.GB11875@quark/

The v3 objection was that the SDM RNG needs a crypto session, which
userspace had to open first. The FCS core now manages the session itself,
so no session has to be opened before the RNG can be used.

The SDM is the hardware security controller in Altera SoCFPGA devices. Host
software reaches it through the existing stratix10-svc mailbox, which uses
Arm Trusted Firmware SIP SMC calls.

The Agilex FPGA series generator is an SP 800-90A compliant DRNG hardware
block in the SDM, in particular, Agilex 7 is SP 800-90A compliant DRBG
generation flow and is seeded with the TRNG hardware block.

Random numbers are generated through the hw_random front-end in
drivers/char/hw_random/socfpga-fcs-rng.c, which calls
socfpga_fcs_random_gen() in the FCS core. Under the FCS lock, that runs
the request on a session that is already open without closing it
(closing a session erases its crypto service parameters), or,
if no session is open, opens a temporary kernel-owned session and closes
it before releasing the lock.

The SDM supports a single session, and context IDs are allocated from a
counter, not from the kernel RNG the hwrng feeds.

The ATF accepts only a non-zero, 4-byte-aligned length, from 4 bytes up
to 4080 bytes per request. The SDM writes a 12-byte header in front of
the random data, inside that length. The kernel checks it and returns
only the bytes after it.

The series is organized as follows:
Patch 1 (prerequisite) extends the stratix10-svc service layer with the
FCS command codes and matching SIP SMC function IDs.

Patch 2 adds the hw_random driver and teaches the FCS core the new command,
including the managed-session handling described above.

Testing:
Built for arm64 (defconfig + CONFIG_ALTERA_SOCFPGA_FCS=m).
Tested on an Agilex 5 SoC FPGA board
root@testsocfpga# ./fcs_client -R 256_2.bin -j 256
00000000  80 e8 90 7f 17 cd 95 f9  5b a2 8f 66 17 56 b3 d5  |........[..
00000010  ae c3 c4 03 95 ae 26 40  3e da b9 db ad 07 6a 3a  |......&@>..
00000020  da 8d a8 46 f0 29 fa 8c  55 e8 f4 a0 68 33 61 59  |...F.)..U..
00000030  50 0e 8c 74 8e 45 25 3d  42 37 4b d1 9e c2 8f b4  |P..t.E%=B7K

root@testsocfpga# Set timeout to 2000s for operation: rngtest
cat /dev/hwrng | rngtest -c 2000 -t 60 2>&1
rngtest 6.17
Copyright (c) 2004 by Henrique de Moraes Holschuh
This is free software; see the source for copying conditions.
There is NO warranty; not even for MERCHANTABILITY or FITNESS FOR A
PARTICULAR PURPOSE.

rngtest: starting FIPS tests...
rngtest: bits received from input: 40000032
rngtest: FIPS 140-2 successes: 1998
rngtest: FIPS 140-2 failures: 2
rngtest: FIPS 140-2(2001-10-10) Monobit: 1
rngtest: FIPS 140-2(2001-10-10) Poker: 0
rngtest: FIPS 140-2(2001-10-10) Runs: 0
rngtest: FIPS 140-2(2001-10-10) Long run: 1
rngtest: FIPS 140-2(2001-10-10) Continuous run: 0
rngtest: input channel speed: (min=495.213; avg=52181.215;
          max=20000000000.000)bits/s
rngtest: FIPS tests speed: (min=38.925; avg=67.947; max=91.699)Mibits/s
rngtest: Program run time: 807477920 microseconds

---
Changes in v5:
- Drop FCS_IOC_RANDOM and restore the hw_random driver, following the v4
  review (link above).
- The FCS core manages the crypto session for the RNG (borrow an open
  session without closing it, or a temporary kernel-owned session when
  none is open), so no userspace session is required.
- Context IDs come from a monotonic counter instead of 
  get_random_u32_above(), removing the circular dependency on the kernel
  RNG.
- The NULL-owner exception in the FCS core is gone again; the session
  ownership rule is unchanged for all ioctl commands.

Changes in v4:
- Drop the hw_random driver. The Agilex 5 SDM serves random numbers
  only inside a crypto session, which does not fit hwrng:
  https://lore.kernel.org/all/b15fe1d0-5666-4d93-85b8-63f6ebe90421@altera.com/
  The design for single command that call open, enquiry for random number
  and close session is also not approachable due to the session will destroy
  other crypto keys in the session.
- Expose the RNG as FCS_IOC_RANDOM on /dev/socfpga-fcs, next to
  FCS_IOC_SDOS. The caller must own the session, so the NULL-owner
  exception in the FCS core and the symbol exports are gone and the
  session ownership rule from the previous series is unchanged.
- RNG code lives in drivers/firmware/socfpga-fcs-rng.c. It built into
  the existing FCS module, so there is no new Kconfig option or
  MAINTAINERS entry.
- Document FCS_IOC_RANDOM in socfpga-fcs.rst and reorganize the page
  by operation, with one userspace example per ioctl.
- Drop the unused synchronous macro INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT
  in stratix10-smc.h. This driver sends
  INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT.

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

---
Hang Suan Wang (2):
  firmware: stratix10-svc: add FCS random-number command for Agilex 5
  hwrng: socfpga-fcs - Add FCS random number generator driver

 MAINTAINERS                                   |   1 +
 drivers/char/hw_random/Kconfig                |  13 ++
 drivers/char/hw_random/Makefile               |   1 +
 drivers/char/hw_random/socfpga-fcs-rng.c      | 116 ++++++++++
 drivers/firmware/socfpga-fcs-core.c           | 208 +++++++++++++-----
 drivers/firmware/socfpga-fcs.c                |  33 +++
 drivers/firmware/stratix10-svc.c              |   8 +
 include/linux/firmware/intel/socfpga-fcs.h    |  45 +++-
 include/linux/firmware/intel/stratix10-smc.h  |  24 ++
 .../firmware/intel/stratix10-svc-client.h     |   4 +
 10 files changed, 394 insertions(+), 59 deletions(-)
 create mode 100644 drivers/char/hw_random/socfpga-fcs-rng.c


base-commit: 749f026d9275448157e858a418a2662154346b99
-- 
2.19.0

