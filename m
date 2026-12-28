Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455436;
	b=txvJjWC/osp1EdQuNiz3FTuJYdUKwdj1HZ4UkKAUcBXShIKePETNCvT2VPQaJEyL4eCp
	 iUCGU8kmLFMKAC2yPd8Ax1klLFnrSzU1VS29eQGULxz6zvEmM7RiEAayjrIaSCHYMhRcF
	 raIQfMHR8N2EuSJNagkxB2HRwfjX52Mke7Q9ZScpQWAye9WXQTAOQm3JWROxi3kXeiV+M
	 xccXnUTs8eed+4ZNSSgGLGqtkB+YikWhP3wxUPUMQR6JGMtmRvnJUARMatIy6vnhl+pl6
	 kTJtxLZd/D4Ymlr8DfsWcTHWHulNyna78EHeLZEURTlwgO8xiSMBXigx8LunW9h1ZJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TaMXuU5VNX9GZMmjtUiLFiKj4Zd8w/Tnnd1qEzua+5s=;
	b=cRXZA8ouvj2KtMP7d/cN+eLrDKESku3Q1uKUzOKVly8Rlba5QpXHPrNYRWTr8XN72dYX
	 UNVJ09eaJ6de9DzOlJCdMA2t9EwZRZffAaxiGZnqQNM2Z0WvBagkrdgFIPmlTihSyzoI3
	 YqPwkzJ+WN71mwOKFWvgPjajzePYduz0B89LGQ9aGuZT739P5wSE/xYjS0mKir0QWieHS
	 c66XUEO43sASisosgH4h2HSd8FftIjpGWmLbi7CSMHSsh2CqSaQBNmY/C0QsdCABIJy07
	 qhVma4Cw9VPK61VCZ434ZxsQslP1osDUGtkGKhWEQB6JwxcFh6LtiCPaWxSaUxDGSYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=W2+OmPhg;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=fzWrG8ut;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A73606A684;
	Mon, 28 Dec 2026 10:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A73606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=W2+OmPhg;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=fzWrG8ut
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MJGI2527288;
	Mon, 28 Dec 2026 04:57:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=TaMXuU5VNX9GZMmjtUiLFiKj4Zd8w/Tnnd1qEzua+
	5s=; b=W2+OmPhg9bbzeVWP9uHJp7Hi9IpYVc7HSQsylcwHVfgSYgNHdu4K+vCu+
	ebAk47GuKv0G5SN1AH4KRQ2cBtxa3J7Q/fIUid1tChu31bQsvPwgNzCHp5xpV+fp
	k9Fl9oGSR02tZGW40AtiHFrk0eQN1JGP5ypGg+tertaFCDKqnxjdr6Q580iggYt5
	H8QRetpvqZMKZ3LymR2rZfH/P/4GKO+jlEQB8UAkxrdqIL5SSb1KnL0EbLDalxPj
	jR87biWPaIKCAAh5lYUp2SAl0RDd7GJL4IPGSI8qPdugxUqLkFxF/Xj0jRUMBk6o
	8RaLqfGN8tSNTI02S5FMtSwi/6Lxg==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013053.outbound.protection.outlook.com [40.107.201.53])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbgq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:13 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qyykqJVdsdGM2FeXD6EYgV/GJzNFsdOj46ICLfEZQS+c8SXU2ivC2/bKQ38axdFrIy761CAorUYQ8YE4KfxgONZCIiTcoPwZb83gqXec+/QfcxZMwRDoE0BvrObvYdt+ZZu3Re/wa1SWj5OLkyPOBN572Xgtyr24+ykB7G4Z8zLhWARhGVJjhBhkZNuuFjFsYZABC5cnVLP3zY9E/z0aI8p5+be8Pz7YQXjjOPuCgf6UYpAcQ2A6gyxeFgbNpDrA5pPSMtD30kxBzRpJWND+xdqBQgRFSvUcDF9nm4HhPlhfCDAvtEnX3s0R+3ukXHBOQUTJq7EmQwW7QMMCIwakrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TaMXuU5VNX9GZMmjtUiLFiKj4Zd8w/Tnnd1qEzua+5s=;
 b=TTJJ6IAc9KfYxuOgaNudW3Zh6sP/4enensDDk3fsuuzMvGHvBzTW3g4Ep+LKBk36urKUnv5iOYmr10ivWqQ7mgVpYRH2xPvhd8X+tN1axdTe+EeTwrCA6EHNFQa9bROCFRKYls19GUmwb6hAceYqEQWilO7cuLg35dnnU0KfnfVpU3vUmZnx3ZNvavQIi2Xpl93Xi05EYtd+zPh35XHJXs+cc3/86F2nXxA9oSXcEDEbCOMJUb7YYa9kA3O29687k3fp8uInj1QWL8I/RuMdYb3SjgAqmEBCyShM0HT3MoVBub7W4EaVS8eGHeTZ4PHkGS2FzLJA3r78X0PrG/hGdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TaMXuU5VNX9GZMmjtUiLFiKj4Zd8w/Tnnd1qEzua+5s=;
 b=fzWrG8uty8MRgPZQU6ha+i4l4FQsbDsqBqxalhQxm4knTrBYdGIH46paERF4t3NHKJ0iC0aTE0DZAwH561fAkqbEnJOPED+rEIkNkjtPNV3Tg4A+QB6EqJAvRtMPMqFTB2aXFsMl86MEcLUxDbtNgaP+cH6SMyZkafIAGPDsOP4=
Received: from PH8P223CA0023.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::11)
 by SN4PR10MB998044.namprd10.prod.outlook.com (2603:10b6:806:214::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:57:10 +0000
Received: from PH7PEPF00000009.namprd04.prod.outlook.com
 (2603:10b6:510:2db:cafe::79) by PH8P223CA0023.outlook.office365.com
 (2603:10b6:510:2db::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:57:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF00000009.mail.protection.outlook.com (10.167.243.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:57:10 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:50 -0600
Received: from DLEE205.ent.ti.com (157.170.170.85) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:50 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:50 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVh2787198;
	Mon, 28 Dec 2026 04:56:47 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:51 +0530
Subject: [PATCH v3 20/25] crypto: sa2ul - correct scatterlist DMA ownership
 transitions
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-20-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller"
	<davem@davemloft.net>, Keerthy <j-keerthy@ti.com>,
        Colin Ian King
	<colin.i.king@gmail.com>
CC: Andrew Davis <afd@ti.com>, Pratham T <t-pratham@ti.com>,
        "Kamlesh
 Gurudasani" <kamlesh@ti.com>, Udit Kumar <u-kumar1@ti.com>,
        <linux-crypto@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        "Manorit
 Chawdhry" <m-chawdhry@ti.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=1955;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=5TOi4xbPlrvsPnfQ3TnHcJwK7N0kMt6NDRt339fNKbQ=;
 b=2Xo35AtCiZknA4Lo+lltt1V/rDOy1gVWG41XMnBc7mdQiLrbOPftQlB5W/lObDxuBbyE6YsBq
 JOuZQxC9ROPCoLzJt5604wtaI7iTGnQ6VPGY/00ZLs+RTdgJ1dr+GOl
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000009:EE_|SN4PR10MB998044:EE_
X-MS-Office365-Filtering-Correlation-Id: d77d9adb-d55a-4c23-4a89-08df64d152a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|56012099006|261009223027099003|18002099003|22082099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/pSXsL6mv4vLVra1jOC3p5SX9EGkmN/rj3IEv6LMh05epgqz55SzYed0WLR+zCR+daJfGagJfLP9x/USE4YLHmIQCehG1nd5QnVU7yHo3ApKBFFajLzFde13o+cGRY0ugSyjiw6hSUOezgLH+tNA6dkj8mJ/EDMfeRlz2Hn9tEIeE6iVywXF0rDwtwDw1zniVX+ae5qTC26NvxDHaEoqkAptOkOiErRbK1fq2Fvu4mvAoQdtccBaLIPrQ/3B9lte5WewNIV8sDHwzI9sl3cmdjKUBLefXNSPLT9/QvIy0d4k+ml1WbOsflJg+60X9lGOiIAFmBUnV9MPW9BUBe+4qKcJyW5iJDtylIePB0YrDYscnnyY5JFLjzEZqwKtSMwIxlvoIEfU3EQsf4SgGPRaz3EQKR2Vmpf1X/BPjFoEJadxOUZglwXAHytVZBfWu6YI8y9y5fdw8qeX+bzgita4Sj+Bi7zmpM0NescpMPJV734ZFt3ZjoLSN12aRqBhm++QC9AhZ23u8aPSfWkX7lUPkikj7bZxsxXNeVs/KUtI3/LLWAm51qVxDjC2NDPgx7ce3D5XjHqx2ThGpJJLM7Aw0Fk3AwxXwN9ZWFBPtVC3Le3cFQU2VWHjKAQhkG7FeOn8QwptRSDvziBVA0AGoXM5kMw1ZmrhUFBz3Mlq/INQYbaWOtcnoV2kgyxw5RZlrObukHKE0RGTQoCqADlV3XvCQg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YzYiKXnxLEJJgOuYs2UD1DPi/9TxgzMH9z75QUC79m/SKsdfdrF21BV7CxAd2cpB44w+IWhMGMAQkDJHYWf2I6uZpTvl2XX91wY91EhhS5DzqDzjcAwWis/aoNc7QeNigjsAWpSByO4K7zFKBCWCu9CJfknSf/yfnFe8qMgym1/bp1Cq/agzDeGOrJ4giHmB2z39Q9vmSY3tWLQgq1flCVJwiKvdg/hcWHIHY6hnQPQ5mdT+tuRqdw3AO+7LsscQ+SLkC83Zc95fiJkzfSKPZ/pW0vNDFb7gjveempw+Vs556Z4rXc6BxdXIdCVqoLtlx28P//R8hqg4OtWxz8yCFHNRM5XMHlEgLhFq2J/7Pn6YK1S+3GV3mWrzcNjxGEAnUcZpECTdITnYSC07FcCasfVVtrVX/2tk+FnnUhrIt70Cqyk0lZOfxaXE4ApvjL0E
X-Exchange-RoutingPolicyChecked:
	ZIdETkg7UluP667ZOCn5oUJqxhdyO70s0TEy+6ioWccmBiyz+csLRC8PNd0w1j9SA9/X1wzf0/wK6KYT9UmWnK12HUNogfDOZwMU/y1tgguV9vY0HlN4cte8fD5ss7JmDjtN0Va7FNZ533YWQeK+XQIwK0S/fjSIRQIYh1V5ZBsntTf0r3NoFgtJ/ziCc2w5/QzrpxIODNtpZxOMSSa8wnvUs93ILAB3cz4ge+LKHFIBpTlswa0R15M8Z8fQmp9S4BXId/hpTLVbRVPSda7LTFLH3TdOJ66ium7qLAESWy1dgg3oVZNelXaY4TOgDDRK1EbaTjeOYvUMYmHkhhYbCQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:57:10.6273
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d77d9adb-d55a-4c23-4a89-08df64d152a2
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000009.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB998044
X-Proofpoint-ORIG-GUID: 4veIBw08SkMdshL_6Uvpa5RNwo5e8rrT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXxFjHGmOymwxx
 DNjzOnYp8qDngsShG6vuVNOiSrP5M0O8ScEPSq/dd2S+YRyM9IzURD5lqgZpaKGJAtxHmaA+xK7
 R7tl2Cidk373xvF1qL/dC25g0JB4v2g=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b324089 cx=c_pps
 a=5+LGht9gDMVyy/gYI/Qwww==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=cG5UY5NkamPOuPjzYtEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 4veIBw08SkMdshL_6Uvpa5RNwo5e8rrT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5PbkP+en/aJr
 An99+x6c5Qxy6EyDnug1j1a7fb1kdEwh/vx0ttMB1j+wVIbTAbB40Mdf9RkwPOkKqG+MKXwq6jQ
 /E3j4FHzT7hpZ3MurqcWkVp6jbkUrCTgeOes9XWHNCF3K55eGWnAYf2vqqLtmcLFBTb1DVv6Wb6
 7+QWkwIX1/1nntUIOht8Am20NRjX/j+gtWzcBf6Hj9Xkcnl/SPPd/yhP2Pnu1DaV9Fsmrkn73YU
 5ehDY3K/dGRprwcT4oLGBWDCx9U5q6XGGdCEAngjm/crrcGXwJNcUq/E3VVpJXMTkA9X2qFqnfG
 9cW5nDfpzBoU8enMxFb402clJZq28qyGUzTTPFJJyYGSuhdOcYWxG/kjADKRbw9VsZmbxo8IjvA
 EZs6g6TtIdbwg3wDKE6xkaRJYnBKJwgjtDxecMu2dD9PPNU+TjT3h1r6cFb8sAhSIjQKMA8CXcE
 vWIX3efqXRb+4qiuoBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Use each scatterlist's recorded mapping direction for CPU/device
ownership transitions, including bidirectional in-place buffers.

Completion callbacks modify results after synchronizing them for CPU
access. Skip the implicit synchronization on unmap so cache maintenance
or bounce-buffer copyback cannot overwrite those CPU modifications.

Fixes: 00c9211f60db ("crypto: sa2ul - Fix DMA mapping API usage")
Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 2bd1251f2337..4be2c5339f35 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -923,13 +923,17 @@ static int sa_3des_ecb_setkey(struct crypto_skcipher *tfm, const u8 *key,
 static void sa_sync_from_device(struct sa_rx_data *rxd)
 {
 	struct sg_table *sgt;
+	u32 dir;
 
-	if (rxd->mapped_sg[0].dir == DMA_BIDIRECTIONAL)
+	if (rxd->mapped_sg[0].dir == DMA_BIDIRECTIONAL) {
 		sgt = &rxd->mapped_sg[0].sgt;
-	else
+		dir = rxd->mapped_sg[0].dir;
+	} else {
 		sgt = &rxd->mapped_sg[1].sgt;
+		dir = rxd->mapped_sg[1].dir;
+	}
 
-	dma_sync_sgtable_for_cpu(rxd->ddev, sgt, DMA_FROM_DEVICE);
+	dma_sync_sgtable_for_cpu(rxd->ddev, sgt, dir);
 }
 
 static void sa_free_sa_rx_data(struct sa_rx_data *rxd)
@@ -941,7 +945,7 @@ static void sa_free_sa_rx_data(struct sa_rx_data *rxd)
 
 		if (mapped_sg->mapped) {
 			dma_unmap_sgtable(rxd->ddev, &mapped_sg->sgt,
-					  mapped_sg->dir, 0);
+					  mapped_sg->dir, DMA_ATTR_SKIP_CPU_SYNC);
 			kfree(mapped_sg->split_sg);
 		}
 	}
@@ -1108,7 +1112,7 @@ static int sa_run(struct sa_req *req)
 		mapped_sg->split_sg = src;
 	}
 
-	dma_sync_sgtable_for_device(ddev, &mapped_sg->sgt, DMA_TO_DEVICE);
+	dma_sync_sgtable_for_device(ddev, &mapped_sg->sgt, dir_src);
 
 	if (!diff_dst) {
 		dst_nents = src_nents;

-- 
2.43.0

