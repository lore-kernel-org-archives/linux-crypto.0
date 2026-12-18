Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621358;
	b=PS9/AGpRTQfh0Bq8cZWypPdw8JYfFo1J8M5gYwZIrcSzro6pDv+PulYOSxM+LbP7fHSR
	 JeB7RJy6pmF0kPoVz2OtjWuZVB0q2n3UpsGnUYby+A60T2CxQQoj8pRaFDJGwC3nklct3
	 HXYEHX4ZpVQuCVQRQekQRUjUkhZ1ROYIqyIufJBrKBj8oBRqABHnw1BRjxGgNP1y51/Ke
	 67lgMVpBe5e+7Dv3V7/35lW/dotQZI5gTpRq+jb0wLsmYZG8wJaM+LPBHRooCOL0qsXnG
	 ukI0XEEMZ3ublvpPNpOPWSrvkUV/v0qkrb9muSO3R74FtoqE8fxc9vplse/hCSdN57w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621358;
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
	bh=pY1G2B2MJbo+I5uMPW5wtZjMm+u1fqi3uD/DUMpUOfQ=;
	b=E1X9E48vyz7jM2hk41GOAmonllYxQ5/8+qg+g4iTpKg0RCLy+Zg6pg2ouG/xUnAlSmrd
	 df6qdoRhnzRoWPQ1XXzVrsx7B7zz+Mx8HXPrtcHFyNYoLDm2gn3RjwjqENfcl4S7iP8mO
	 QawipW0K77hkCXI0nVJ+POjBKD6iLehBmaxWRdKsW9xwLJEWUE/GIDWsY+7huV/BZ+GLP
	 tTrT2VTrv6vvxDc9cy1vk78q5BErttisuw9OUxvkMQIsTmunggTWH5jlDtdvjEPFb6Ji7
	 Cx8jIgs2R4QYCqpbtPmeuo75fNuCtSvA6Jfe0omVJT50xEBlrHNP5oa4PwJ1AUsYUgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=CAiOSGME;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.7
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012007.outbound.protection.outlook.com [52.101.53.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FA5606A333;
	Fri, 18 Dec 2026 19:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66FA5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=CAiOSGME
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cJwRza6kXvxd8xA37KJtlaAqveE6jtT5WdIH0RHrzvn9MJ/ssyY0FrBZMF7mscWI6JRV/CcPBwsc1djGeKd5EeB+8/XrceddRbE/3EdcGe2o6oC0UwMdvKo5PPH7TUYtYaPSGZpIHjEEKLJau4f4j3zknCNd9r650GZUQ7Qm9/otzLEat8F0oQQ+aulbmegxayOjUumBHxqFs66IZSIPRsRy1Cf5x4dTE9hmWCpQ4eGkzbl3EbSqGxyWDxXbrn4eRe6b5QpW+L2dQbEHuuNclmTvwlKxanhlvyQRX4wBIw6F8enMjhN5mCpeCBIi9s1ZwY1ngCt0LKMhp7kAnnaggQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pY1G2B2MJbo+I5uMPW5wtZjMm+u1fqi3uD/DUMpUOfQ=;
 b=Sd92BGqHFaYXyq0FpXQcuLi9qPppW9kOohnXvyHX7ZZ0EE01vgdRQIZs0Ny0MtF6iK40CC+ECcj9RbjEL19NKGJLeXGB5xB0mEMHYHcGpvHNDeoSiV7ef+BRUQNdEJxnsqtpJcuf5vyjVYTG/Htb8Yk0rD45jFtL2URcIo/l8GswZhbdQup6inVT/cEEQITD4kwMbiUzY0FGOuxWsz1MAnrmAMV4vZQSYtQsqdEQq6uWnwSRj3dNVFHNTOI0dTOyingYZQ3kQEuFIW7X9Pr5KCnIe96Z+WFh30sxySxtKieIRTysGxDQYfuCKgNJVUcKKcXTepK0jqEoJyhE54n6+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pY1G2B2MJbo+I5uMPW5wtZjMm+u1fqi3uD/DUMpUOfQ=;
 b=CAiOSGMEKRPdjITExUUkEyoMGvYQOco+Jo4aMk54ACGnFAwq807ZNJNCaP2wetz/SGeOd+ThpbFP5AmA7tLob0xN56sbOGvTZCpzZo074vgjqjHFVduxbkmUelMWdx6dMXv+hYjd6X4xizl6xFogNJorHfEZhb2I3oAENjSWcrOGpz1vw67DctCarQU+Om092/cf67UIO2qfWbw6jfbBpDidgxv5KovFOQzZq43OudFhJ0qhxeFDR4ogIzVfHaYd5NjN3bRGvWboBiuxpwjPjEO2+bRhP/zBhn0VQ0mVHuzMgIsnR4DQNBP8sfEHkUp8pKHjFJHShIdUz368Op4Jhw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by CH8PR03MB289571.namprd03.prod.outlook.com (2603:10b6:610:32f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 19:15:55 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 19:15:55 +0000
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
Subject: [PATCH v5 1/2] firmware: stratix10-svc: add FCS random-number command for Agilex 5
Date: Fri, 18 Dec 2026 11:15:49 -0800
Message-Id: <20261218191550.4181604-2-hang.suan.wang@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: dcafe91a-a8fd-4a10-0212-08df5d3b56a9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|261009223027099003|11063799006|56012099006|6133799003|3023799007|55112099003|921020|22082099003|18002099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YjKb3Mzar/+JCvj0G/6uSuRD7JdXWKv7rddS69aNe/8QtdSSzSinL4jeTxHoSE6jPdGB5NI3Skes6hyCgub1AhpuOymF6AycK/Y677fLHBkXn4pBjdT9nCsWY9FuPkZ+tMSlfzq07aWfZAlmV6n9l0cMz9/DQ1gjC8zd8Dz+hLALzA4p2WR2K6V3QvZRq+CNNOfR9pt6qMJXJjJRiH/y/YAryeD7KE/Hiq/lU0eszhtz4WCHEvluUe6DHuITgIYjm94jMlLERXnatpMH1JOdn6y7rkeU+F2BQ0+K2/2DfWtfaCl0ZglZI8gfeQOIFrRjsFLEvG4RQnWWBvOlI3TDLMWxyh9/UQYV8+jPqWpHNT9WMI85/1O4xQEZ87Ow0gqoVlTZ3spl8SqF4VXeUnvpMzEi2nRW23KY11w/spBK22hXhd5jDDsx7fcjQ925XsNiF3qblNCZ0x4rTJF2CTBAKcG7jcNequ5eQrjV225OhZ01ovCP3yb/Hs4bP4sd3SCaVpSwGBsdwva9W/ERzu3/CMXiw0JK//Nv/ymxH1CWvbgH1xaVO1oQb0Zo6YOy+lHC3K7APuLclACeZOp9Iwkf4BJI7MFjV7nIRSjz6848U1uYfvq5HKLhMg2lwqVi1mKMgUeoWKFrXoWrSNBTcJDJvGwYMTh9AXICmS5DamtIPA25o2VXzzBUACamAXFrvsEwhTxA3XddhvNN70PF/y5u1g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(261009223027099003)(11063799006)(56012099006)(6133799003)(3023799007)(55112099003)(921020)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xFATKPO5dmQ8+JsZM79Byb2j596KE5gKE/EpYx2ac1WNv4G8UcSBisloN170?=
 =?us-ascii?Q?0IUDyXono5P8MYSaoCFNUY2nNsLNM7M5Jhb09VPcmxlzvlbb1LeU27jiesbw?=
 =?us-ascii?Q?/POMwUQyTFWaeV82z8i4SGkDrEW3QJ/otWk67KGqagvQvo2K2zMfpJPeCWMT?=
 =?us-ascii?Q?gdz9a3/Qyr0qZTSTTV0Bb4oYRj4eS+B9FiNOa1i73lAOM3yxmi0BIRupGv3D?=
 =?us-ascii?Q?Lg5+uo5jO0tgxMPd4hruQApFS6h0+ZeDyoDEyzdw/vIqwX0EGAfYG9VYNNfW?=
 =?us-ascii?Q?36luzlrnmJclyEg/uh5A90UxqYK9BMTAs4tDVdaxivH0E1PTktCkMvLB7XSt?=
 =?us-ascii?Q?yzmKQ/DMjy361Z7SazJcBoUwD1LjACt0oMQy1TnkwbYW/AxnEwc04XBhYMoU?=
 =?us-ascii?Q?GIQj7DUVJGpZ+xniuvTvCGnDBE/giEqp6pHY0GTajEXU+iHSCF+EIj3XfLXE?=
 =?us-ascii?Q?BiIh+mJPOEItWU0NlsiMvzVO8QnR+Jej9STawNBrNm5F1m0b26FHeEHJJm7G?=
 =?us-ascii?Q?e5EHO23yGq7WTANJAGzF72VSH02tP5TgACTdCo+K4lQkyLQtObWOfbYzl/LI?=
 =?us-ascii?Q?MeV2JIuYw386ljuJ+9wbwF3aDVDo28Qizd4Y09u+ncNdxXQHfWS7Urms4Kg5?=
 =?us-ascii?Q?1cddzccFr23UYVfjDmJ3ZLYo6SOgRLhK609ztOOPdi6jd9GhbZGM7SyzYCgR?=
 =?us-ascii?Q?zQeVMUsgjxMhOBsSR82a0jTpPJgalxhfGI9VZQ5Pa1Lm5s9fLmqUYihQtjPA?=
 =?us-ascii?Q?KdR6gR3m9caVOZDUCvzzA2THMTUBxbbmvr2O5seZUcFS8wTG4DuoeteFL0/k?=
 =?us-ascii?Q?rhFNTQKxG/OS8OAaPGRQBRRn+lH+53j5opoSiZIcuJouqEGUDOEiSxJMvg95?=
 =?us-ascii?Q?YUH0wWBKzfuDiJLnZQ7DFAAEGFjedXenpIlECYqzfKzbZqHVVAL0Ndlg0ujd?=
 =?us-ascii?Q?Gaf8EXBH438uVAjZ+l3mIbOsB4eUNM6/ur+BexVfszTBg2ebISfqW1dPtHk+?=
 =?us-ascii?Q?0v57g6+0RDzagiWWyNpidbLYfKRVUhOLxd45AzcphTSxAakhqaFxMGUOcoIb?=
 =?us-ascii?Q?m1XAHjZvumPgK4y+oG2TG27VCaLzgAG1RfiqOkIaAxq5ceMEczbw4hKkvsYo?=
 =?us-ascii?Q?MsRTfb9xZkBnPrEMbJ1S7AbP3PosIrfwZtQigUmCdC9NCeieJiOjXo96pnMI?=
 =?us-ascii?Q?ZqSjJ6UreHH1XjJkg5mtMk0Oy0O6StsJMtaZ/oZ/HQZjQIQfVtX6kFybivBF?=
 =?us-ascii?Q?e6qQIgCmPsZGDgDc8Uw+xRtycBtrPytXVCR9adajfnDDueDtvNzW47vak2XZ?=
 =?us-ascii?Q?tNChfVGO6/f078AFNlfv6pxQlwIor/shvTaYiwoC6QHUlrJUjCLx2snam7/B?=
 =?us-ascii?Q?L3R/LfhUDItjKLaUDGV6dM24C+eLEPd/VBwLm3cUzCnt6HpuEW3doN+asQyr?=
 =?us-ascii?Q?RtDHJ3V9Hx4Dhdz9zMzjD6HzATK7BXHPsR+d7kypqf7qob9/QfCBC0v0QSQH?=
 =?us-ascii?Q?utpC+nc4ptQOC35SHji8iFi/QcnN7Tipilz0cdC8XjzG7wbXiVmVwN+9P9ao?=
 =?us-ascii?Q?c544BV2pgAMK441rTJQguCvBwi00c4mlSWHfmYYl22oe+gHo1p/iSMdLps7z?=
 =?us-ascii?Q?fcKc/n2xEEes/RXY2KMNE4ls4psiZyJTFmZaPu6TVayGuM430O6fLeQmzTnH?=
 =?us-ascii?Q?z/xDRaLUiXVNStekY0vTXzVoULPJ12kDreFm8vLkifM+KhPxeee00SNUPWn1?=
 =?us-ascii?Q?GtQztrhjQUmfNUmJlAjxj5aX+SMzHWA=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcafe91a-a8fd-4a10-0212-08df5d3b56a9
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:15:54.8958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: htGmHAy4a9H62j6W20uMRIoe1aHUZx+W7iPSI1bhu+MkcuO+ZhqYEA9MkJ8FYPYKBIEVXUf9rPX4Sw9eNSE469Udjym8XDZ+J3j6bjIUj9U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR03MB289571

From: Hang Suan Wang <hang.suan.wang@altera.com>

The Agilex 5 Secure Device Manager (SDM 1.5) exposes an FPGA Crypto
Service (FCS) random-number primitive over the existing SIP SMC
mailbox: a session-based interface, alongside SDOS encrypt/decrypt.
The service layer has no command to drive it yet.

Configure stratix10-svc about this interface so an in-kernel FCS client
can use it:

  - add the asynchronous client command code
    COMMAND_FCS_RANDOM_NUMBER_GEN_EXT

  - add the matching SIP SMC function IDs and
    INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT, with their register-usage
    documentation

The transport is unchanged: Agilex 5 reuses the SIP SMC calling
convention and async mailbox ABI the driver already implements, so no
new transport mechanism is required.

COMMAND_FCS_RANDOM_NUMBER_GEN_EXT is dispatched as
INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT. The session ID and context
ID are taken from the client message. The destination buffer is the
physical address of the service-layer payload, and the payload length is
the number of random bytes requested (4080 bytes at most). On completion
the value returned in a2 is passed back to the client, as for the other
asynchronous FCS commands.

This is a prerequisite for the SoCFPGA FCS hw_random driver, the in-tree
consumer of this command.

Signed-off-by: Hang Suan Wang <hang.suan.wang@altera.com>
---
 drivers/firmware/stratix10-svc.c              |  8 +++++++
 include/linux/firmware/intel/stratix10-smc.h  | 24 +++++++++++++++++++
 .../firmware/intel/stratix10-svc-client.h     |  4 ++++
 3 files changed, 36 insertions(+)

diff --git a/drivers/firmware/stratix10-svc.c b/drivers/firmware/stratix10-svc.c
index 74127cd9384b..966f0e81eb1f 100644
--- a/drivers/firmware/stratix10-svc.c
+++ b/drivers/firmware/stratix10-svc.c
@@ -1661,6 +1661,13 @@ int stratix10_svc_async_send(struct stratix10_svc_chan *chan, void *msg,
 		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CLOSE_CS_SESSION;
 		args.a2 = p_msg->arg[0];
 		break;
+	case COMMAND_FCS_RANDOM_NUMBER_GEN_EXT:
+		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT;
+		args.a2 = p_msg->arg[0];
+		args.a3 = p_msg->arg[1];
+		args.a4 = svc_va_to_pa(ctrl, p_msg->payload);
+		args.a5 = p_msg->payload_length;
+		break;
 	case COMMAND_FCS_SDOS_DATA_EXT:
 		args.a0 = INTEL_SIP_SMC_ASYNC_FCS_CRYPTION_EXT;
 		args.a2 = p_msg->arg[0];
@@ -1775,6 +1782,7 @@ static int stratix10_svc_async_prepare_response(struct stratix10_svc_chan *chan,
 	case COMMAND_RSU_NOTIFY:
 		break;
 	case COMMAND_FCS_CRYPTO_OPEN_SESSION:
+	case COMMAND_FCS_RANDOM_NUMBER_GEN_EXT:
 	case COMMAND_FCS_SDOS_DATA_EXT:
 		data->kaddr1 = (void *)&handle->res.a2;
 		break;
diff --git a/include/linux/firmware/intel/stratix10-smc.h b/include/linux/firmware/intel/stratix10-smc.h
index fb01116c1cb9..2ed5036fed27 100644
--- a/include/linux/firmware/intel/stratix10-smc.h
+++ b/include/linux/firmware/intel/stratix10-smc.h
@@ -669,6 +669,30 @@ INTEL_SIP_SMC_FAST_CALL_VAL(INTEL_SIP_SMC_FUNCID_FPGA_CONFIG_COMPLETED_WRITE)
 #define INTEL_SIP_SMC_FCS_GET_PROVISION_DATA \
 	INTEL_SIP_SMC_STD_CALL_VAL(INTEL_SIP_SMC_FUNCID_FCS_GET_PROVISION_DATA)
 
+/**
+ * Request INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT
+ *
+ * Async call used to query the random number generated by the firmware.
+ * The maximum random number is 4080 bytes.
+ *
+ * Call register usage:
+ * a0 INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT
+ * a1 transaction job id
+ * a2 session ID
+ * a3 context ID
+ * a4 buffer pointer for random data
+ * a5 size of the requested random data
+ * a6-a17 not used
+ *
+ * Return status:
+ * a0 INTEL_SIP_SMC_STATUS_OK ,INTEL_SIP_SMC_STATUS_REJECTED
+ * or INTEL_SIP_SMC_STATUS_BUSY
+ * a1-a17 not used
+ */
+#define INTEL_SIP_SMC_ASYNC_FUNC_ID_FCS_RANDOM_NUMBER_EXT (0x12D)
+#define INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT \
+	INTEL_SIP_SMC_ASYNC_VAL(INTEL_SIP_SMC_ASYNC_FUNC_ID_FCS_RANDOM_NUMBER_EXT)
+
 /**
  * Request INTEL_SIP_SMC_ASYNC_FCS_CRYPTION_EXT
  * Async call to perform encryption/decryption
diff --git a/include/linux/firmware/intel/stratix10-svc-client.h b/include/linux/firmware/intel/stratix10-svc-client.h
index edd7953d5d08..8dacd1fb239b 100644
--- a/include/linux/firmware/intel/stratix10-svc-client.h
+++ b/include/linux/firmware/intel/stratix10-svc-client.h
@@ -128,6 +128,9 @@ struct stratix10_svc_chan;
  * @COMMAND_FCS_CRYPTO_CLOSE_SESSION: close the crypto service session(s),
  * return status is SVC_STATUS_OK or SVC_STATUS_ERROR
  *
+ * @COMMAND_FCS_RANDOM_NUMBER_GEN_EXT: extend random number generation,
+ * return status is SVC_STATUS_OK or SVC_STATUS_ERROR
+ *
  * @COMMAND_FCS_SDOS_DATA_EXT: extend SDOS data encryption & decryption,
  * return status is SVC_STATUS_OK or SVC_STATUS_ERROR
  *
@@ -202,6 +205,7 @@ enum stratix10_svc_command_code {
 	/* for crypto service */
 	COMMAND_FCS_CRYPTO_OPEN_SESSION = 50,
 	COMMAND_FCS_CRYPTO_CLOSE_SESSION,
+	COMMAND_FCS_RANDOM_NUMBER_GEN_EXT = 81,
 	/* for extended SDOS encrypt/decrypt */
 	COMMAND_FCS_SDOS_DATA_EXT = 82,
 	/* for generic mailbox send command */
-- 
2.19.0

