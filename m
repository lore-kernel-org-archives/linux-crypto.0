Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455438;
	b=GoFYnEW4+OuZt5XfOhY/fQ1gtd8R8yW/nloa5snaQed+iCDc+Y8q2zW/7Y6QQSQNVYeY
	 xs89SglJVsQtDmRewhr9giHzsXCay35RpdjeDzz2/6y5Nuhy/9RSMdRRlF+sUer39DPJ6
	 Lqn4FG2zKBvdPgZa34eP9t3KaRhecf7Gy5d3tR4BpmwLSuSgD0jc0827M3cmSdWBFsIJS
	 dDTtenEEgPsHHWbIrU+lAqSui8U4/tgoAK4kEHCICXiKKq48fE0AJmqZANXvvGdEk/xL9
	 7gBZXH3J2RPyRh7jsop33YKAtp5AN8/57MKAhFy62/I1moQGOEk6tVYOofdzN7p9WrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455438;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cI2g8anNZuvS3ckt1e5jSIlsiUCE+O44My94OrRRkdI=;
	b=tvWwGxghUJZzaiB73ESyTFgKUqyYDL2PHx6LB6Li6eT3GzMhxqdKtc0L5kiF8L4456o8
	 tYt0XT1CnVQ/o04NpF+jQqoMc3fVtbDWyxs9HynB9hcFhxOybB3lge7emo84aXv0N8AKX
	 uvU/4Bd8sn/DIK06SrjID68SH+HKvNbrOqa0XPz7Vvm0+Xg0Azy9ZnJNJhVu5qqAbcP0H
	 gxq3p2pbOoRqJL4GcG0gZoxdIZ8etFdznHivJYRs/Nrh3BlpI1KUgvxlLO4en3bKvsSS2
	 nEY9AiMtlfBlRmvhEgsBa0lr1FHW8azktPYATdSPsJP8KdJCtFvW0Cd0ofPh7oDL61A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bm4X1Fwv;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=CR8qw2uq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BA760A260A;
	Mon, 28 Dec 2026 10:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BA760A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bm4X1Fwv;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=CR8qw2uq
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7odW92788850;
	Mon, 28 Dec 2026 04:57:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=cI2g8anNZuvS3ckt1e5jSIlsiUCE+O44My94OrRRk
	dI=; b=bm4X1Fwv1fkSJcWmx86sj/lmL2Qx/4JiYWOiHcpUgPJC38/ZRKjF3gWsF
	bxC47h0PiL0Ixd0dPLawi/SHIMROoXqI2Ye7UUQ6k4n6m26SBOsy4dnN8/32iBus
	VAWnyjKmgLftQvd1M6Yy4TQJN/NlSd5fD3yyfPc3JdqRoRpaKGVn4Qhz3D4tYNE6
	vhL2Bu0aD+JlbCmmkggEwGHnUBMbtwkzSFNL/D8aenPqOufIfmc/7k+KLU79Hhar
	ymjxADVCMEygqB60UWxJNRGa/aiGAi/NyizKm91nZbrHSeyrAJ9NXVvyNNDCtUSj
	A9DklXHZgcUTiaGyaBXFN+A4r47wQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011007.outbound.protection.outlook.com [40.93.194.7])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jtwu9crba-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:13 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aLs6W2ZbDsyrDM+lZi9XJMnBxwsUXJOeonTgCfyrnsyYFHsQ/lkQg1gnVRn/iqIm8HaJpzr+Ve8YcmKAqHfz7jokz9ve7uinZG5i0Co4QMEPVrRm1TokXlLA+Z87c5LLFFHeq/OF2D/UcbtAz4giJNsvk9eMKX+oEAA2R8QHI7k3e/Wefc2Duz+55pQ0yjTzMkn/bXj1f5eAZYT7AsYR65ivXV1IqF4q7okE5XHOoXvXQoyDd8o6XU3tiJUR6oqZnxL26EQ/1BM4YbQjClHl+Y9QJXefUSOiYbbtWjsUep/KCwAGsOyHKwNf6XvzEy1PS5EjCYcYHNZ9flD1WNtjXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cI2g8anNZuvS3ckt1e5jSIlsiUCE+O44My94OrRRkdI=;
 b=uyg8QPRfpuIHUr+fPn8jt1yEg/pqLsKJmcOPHlNwiIFhln0VB8xhlrO+/JzpVeSnpX7MyF3iU2QFUOGYuHB+PKQxna72VmZzTAifPwrxBesTIvdc8/uYoJ/XmMxPS5d1bfpLbTv1zgSOewWgugRu+jobrWJ0ThzGDZb36oGz1QOwatipifkJZDZhHTGhT7b8qyUQ/GYHzMOyqLtYKx7FzEW0A0HNqrrnSK/Cude9C3IEIA58pzT9p3baPv1r3N7G29BmkVh+Ufc8J0Z6rYUENagcfZhABVaSOK9Q0No5Mqecg0z2EZVVas4BVb5BMqTB2JKKsh4W/KYbROVi1nogfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cI2g8anNZuvS3ckt1e5jSIlsiUCE+O44My94OrRRkdI=;
 b=CR8qw2uqGHKofFslRxt4fhQR2ZdNgLdFFVHZAGCKRFfZqE3XxYd/Zh4Wr1OBhgFNNGFrxo0VImv71plbBDdqKsRc7QxqN7jsEopxhDcSMLZnuzuMzTYxYiIrhgmRmWwc+5+KACjcOBsrT5DrxLEv6cuaV1+4qH3TnDN9JztMWMw=
Received: from CH2PR19CA0020.namprd19.prod.outlook.com (2603:10b6:610:4d::30)
 by IA3PR10MB556404.namprd10.prod.outlook.com (2603:10b6:208:70d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:57:10 +0000
Received: from BN3PEPF00022BC9.namprd05.prod.outlook.com
 (2603:10b6:610:4d:cafe::7f) by CH2PR19CA0020.outlook.office365.com
 (2603:10b6:610:4d::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:57:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BC9.mail.protection.outlook.com (10.167.248.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:57:07 +0000
Received: from DFLE211.ent.ti.com (10.64.6.69) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:27 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:27 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:27 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVa2787198;
	Mon, 28 Dec 2026 04:56:24 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:44 +0530
Subject: [PATCH v3 13/25] crypto: sa2ul - remove redundant algorithm ID
 fields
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-13-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=8480;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=BhS9fw4L6uH+ueY/oBvtcueRoQeMz8sfvAAZfqZtx20=;
 b=G6ht6U4bZ2rS4t45SFSxppTHIiKtsU5S2QC5l+iMPoTTrMsu7uMU8jAnhp6q2kEUxAJAjtAyS
 jCgCl1Al2EXD1DDLkRxs4LEtnfLF93UTdT7gEeLyl9T/BUeaqeRJPNf
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC9:EE_|IA3PR10MB556404:EE_
X-MS-Office365-Filtering-Correlation-Id: 40b0951c-ce38-434e-521c-08df64d15112
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	nU6o8yZ2qqXDxta3UlWB8FUjd39xArhKBGsyCbhnhJYdx2OQXeKto3pt8W5XAF4yoXO8XD63AL8gndUQCZM4nNcz6Cb4C13T0/ueRh1c5nSUCYwfzuedPEujDE+Hq7vNTkqgumPIqJHY/ZgQey0vvMLIMV/5Cz6oVYgQVb/GxS0vlQfsB2DSPEEtwCwzdeClr1up1yHaPXaoCaWIV61Eeb70OYa3HjENSZArcvd0c4mCUznMYNjW4Q4S/jtMXOhC4nBwoYK44K44EaJGk1bschJYCJPOobnH1o3NTmEyYbrWfz8iG1Fj26TsQPn2YxwMc74TVIxvpRGiKv3utb73ErVICpG6X2lelD3+49ITgPQYGnSbCPEi+1MxBUlV/4aopMJXGUuSH58wgnhPXlXSgq71WP6GfUm+7DgsSwdXpsraX3tlyjiGf5xbLCkNsA21pbgGgKOsLKoFCq4/WcYMTFvDpRRxkq5FsydL65sYwH3PoJO+BcQWiWNaDPA7QHH8S4TpvPfCdBqWAd6RmYvjuBhYBuKOypry8o7G4ru2aKmEqj0c1+JM1o0fwlRHGc3xNUMi7niZp/iUvTb2Z1XxwLV/L4kjBRiBZ6NOF6nsEfJpJOTWkf7X1QHWQCVYffI5D5bvHPmUu6L+ONiFoTbpusRNL8bo0yi7zFsZRYKkxktigGXVX1JMpsuZM/HOLZhv3IIByHFkVa3UcvH12EjwAA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JY4xUzGw8ylg5hkLTtZMleM459/R2BX+IUARN6Sqeoc3PiZXdLP8xK45cKY/biamCh0QUEBtV+cnIAf3WMsUVhAgK6cJ8qfNJGlIUVl0kTv1yWu6sDQ6Hj/ubPuo+Y5fxGZpOC6j/ZBKATZxyJ/hQt8zDRCTpHS74edXfluxjFUNUxW6InJNR9mjsH8tYVyudmZsM/dwk/DpngXzWc3NWmiuDtT71UrfnvA3FNWvtSgGlxK2rlmAOkoeMeK2UqRTZtlXPbU3QaM7gQdjDzGKFkg2fBH0Trz2bqo/PtduJ/dKtfZSjKTJzjc/1XwHuSv0DemjePCcEtxIFN4uMYPhjFBMycE4cTtUzYYlk8N90PFi7A6kfQiHVChWz6XA+eZliETXCTvDL9Zj32cno5FLskX85oIbC+1O3gbH+ubyE+RF1OtUlsuMYXmwZn5umJua
X-Exchange-RoutingPolicyChecked:
	HtML/9hEnzdqRcp/HA3oEdF0qKVHAaWRzta/B7Kz3/yq8DYLEz5RpTwJpnTwv2NBXTwkHSlHe6fixxcCr3k8xVDjL8lZ8rlGCOSbTpAp73uAg1wDj8eJ7ZX+qgWaCvDy27FwyD1ZOGIyCui6TCkPUTIa2dJ3eKz5USemr4bnGRSAt1qK1OEXoFRr2tgzYeFVgPY0tQu+7I8+4WmtNxzqkbNSqimaVQu1+FrCW1aUYAg4EJfgHqbNy+Zt9ED28ovCWQB8uTpFtezlABLzxNTDGPoXU8V6F5JHs7jeYUaNyjnh0jrg+XXsI0JHOKmPnjv3zZa5phR+n5xtijDvt3As4w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:57:07.9713
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40b0951c-ce38-434e-521c-08df64d15112
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB556404
X-Proofpoint-ORIG-GUID: yazPWjHUwYVSwCpxjPDa1mdPLBVS9-9m
X-Proofpoint-GUID: yazPWjHUwYVSwCpxjPDa1mdPLBVS9-9m
X-Authority-Analysis: v=2.4 cv=FKiOVOos c=1 sm=1 tr=0 ts=6b324089 cx=c_pps
 a=4hG4CnY/eg4LDOVkUp5rMg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=DQxZnFX1stb8967Vh34A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX+CASAaijWoxs
 2XvVcBo2yljoRuKGAhSfbqghkGUtr6lMEmZI7gsjfksLfwZXU+zbS//Y1TFNLHGpkm5GB/40GRQ
 yili5z3p4FUOdKjzRs0rujvpSbqd1HFZIcOdrR7D2caYXdrn2hEmIKZ7jxkWA6yb1Vmm5Bb1Dw+
 N+o8APVfyeC3odU5PN9mOv3ycIkwZV6b8C8/68xKSJVjpqG3dsppkfoTKal4obygd2eFp6JQrL9
 teiWWN266D7dANC+v81dTetJWd8BlTfqtJGyKhNl7CEWjhM55jQYUaI2gm2iV4Qrl+mTt3BMiBJ
 qqYd69F1cAScVfgiCBzO0L1n5WM/y+/ktwB7TvtLCGSCf1uX/2alnUKK22pk9faOEYnmr8NnZ6W
 cJ+36PmhvyFe2kPOQA3ys7wDUFmqmuUzjkatlz8elio2N/9LaK71H2BvIP1NpOXxGGIkVTdCcaU
 PrDRsd0SkHvEpMJMkTA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5i0I43sLurYs
 7NTlZYRsx6xmiAblA1pUfSusftdrCbPn0FG3XKuwK7rRcGooyTZ6C5ZaXLzMx48xd+QY0qkfLa3
 H6gMyMG079qFAXq+7UiRVd57NXQH3DY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 phishscore=0 malwarescore=0
 clxscore=1015 spamscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Use the full digest size to select HMAC-SHA1 or HMAC-SHA256 when
preparing ipad and opad. The size is already populated for the SHA and
AEAD paths, so a separate software algorithm ID is unnecessary.

Keep the digest size unchanged during context setup and round only the
hardware egress length, so SHA1 still selects its 20-byte digest after
both encryption and decryption contexts are prepared.

The encryption algorithm ID and command-label algorithm field are unused,
so remove them and their assignments along with the legacy authentication
and encryption ID enums.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 32 ++++++--------------------------
 drivers/crypto/sa2ul.h | 34 ----------------------------------
 2 files changed, 6 insertions(+), 60 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 63bd5c7a9bd9..279665a59883 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -95,14 +95,12 @@ static struct device *sa_k3_dev;
 
 /**
  * struct sa_cmdl_cfg - Command label configuration descriptor
- * @aalg: authentication algorithm ID
  * @enc_eng_id: Encryption Engine ID supported by the SA hardware
  * @auth_eng_id: Authentication Engine ID
  * @iv_size: Initialization Vector size
  * @enc: True, if this is an encode request
  */
 struct sa_cmdl_cfg {
-	int aalg;
 	u8 enc_eng_id;
 	u8 auth_eng_id;
 	u8 iv_size;
@@ -117,8 +115,6 @@ struct sa_cmdl_cfg {
  * @hash_size: Size of digest
  * @iv_idx: iv index in psdata
  * @iv_out_size: iv out size
- * @ealg_id: Encryption Algorithm ID
- * @aalg_id: Authentication algorithm ID
  * @mci_enc: Mode Control Instruction for Encryption algorithm
  * @mci_dec: Mode Control Instruction for Decryption
  * @inv_key: Whether the encryption algorithm demands key inversion
@@ -131,8 +127,6 @@ struct algo_data {
 	u8 hash_size;
 	u8 iv_idx;
 	u8 iv_out_size;
-	u8 ealg_id;
-	u8 aalg_id;
 	u8 *mci_enc;
 	u8 *mci_dec;
 	bool inv_key;
@@ -375,15 +369,15 @@ static void sa_prepare_iopads(struct algo_data *data, const u8 *key,
 		struct hmac_sha256_key sha256;
 	} k;
 
-	switch (data->aalg_id) {
-	case SA_AALG_ID_HMAC_SHA1:
+	switch (data->hash_size) {
+	case SHA1_DIGEST_SIZE:
 		hmac_sha1_preparekey(&k.sha1, key, key_sz);
 		cpu_to_be32_array(ipad, k.sha1.istate.h,
 				  ARRAY_SIZE(k.sha1.istate.h));
 		cpu_to_be32_array(opad, k.sha1.ostate.h,
 				  ARRAY_SIZE(k.sha1.ostate.h));
 		break;
-	case SA_AALG_ID_HMAC_SHA2_256:
+	case SHA256_DIGEST_SIZE:
 		hmac_sha256_preparekey(&k.sha256, key, key_sz);
 		cpu_to_be32_array(ipad, k.sha256.key.istate.h,
 				  ARRAY_SIZE(k.sha256.key.istate.h));
@@ -391,8 +385,8 @@ static void sa_prepare_iopads(struct algo_data *data, const u8 *key,
 				  ARRAY_SIZE(k.sha256.key.ostate.h));
 		break;
 	default:
-		dev_err(sa_k3_dev, "%s: bad aalg_id=%d\n", __func__,
-			data->aalg_id);
+		dev_err(sa_k3_dev, "%s: bad hash_size=%u\n", __func__,
+			data->hash_size);
 		return;
 	}
 
@@ -652,7 +646,6 @@ int sa_init_sc(struct sa_ctx_info *ctx, const struct sa_match_data *match_data,
 		sc_buf[1] = SA_SCCTL_FE_AUTH_ENC;
 		if (!ad->hash_size)
 			return -EINVAL;
-		ad->hash_size = roundup(ad->hash_size, 8);
 
 	} else if (ad->enc_eng.eng_id && !ad->auth_eng.eng_id) {
 		enc_sc_offset = SA_CTX_PHP_PE_CTX_SZ;
@@ -688,7 +681,7 @@ int sa_init_sc(struct sa_ctx_info *ctx, const struct sa_match_data *match_data,
 	sa_swiz_128(sc_buf, SA_CTX_MAX_SZ);
 
 	sa_set_swinfo(first_engine, ctx->sc_id, ctx->sc_phys, 1, 0,
-		      SA_SW_INFO_FLAG_EVICT, ad->hash_size, swinfo);
+		      SA_SW_INFO_FLAG_EVICT, roundup(ad->hash_size, 8), swinfo);
 
 	sa_dump_sc(sc_buf, ctx->sc_phys);
 
@@ -873,7 +866,6 @@ static int sa_aes_cbc_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	ad.mci_enc = mci_cbc_enc_array[key_idx];
 	ad.mci_dec = mci_cbc_dec_array[key_idx];
 	ad.inv_key = true;
-	ad.ealg_id = SA_EALG_ID_AES_CBC;
 	ad.iv_idx = 4;
 	ad.iv_out_size = 16;
 
@@ -893,7 +885,6 @@ static int sa_aes_ecb_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	ad.mci_enc = mci_ecb_enc_array[key_idx];
 	ad.mci_dec = mci_ecb_dec_array[key_idx];
 	ad.inv_key = true;
-	ad.ealg_id = SA_EALG_ID_AES_ECB;
 
 	return sa_cipher_setkey(tfm, key, keylen, &ad);
 }
@@ -905,7 +896,6 @@ static int sa_3des_cbc_setkey(struct crypto_skcipher *tfm, const u8 *key,
 
 	ad.mci_enc = mci_cbc_3des_enc_array;
 	ad.mci_dec = mci_cbc_3des_dec_array;
-	ad.ealg_id = SA_EALG_ID_3DES_CBC;
 	ad.iv_idx = 6;
 	ad.iv_out_size = 8;
 
@@ -1370,7 +1360,6 @@ static int sa_sha_setup(struct sa_tfm_ctx *ctx, struct  algo_data *ad)
 	ad->auth_eng.sc_size = SA_CTX_AUTH_TYPE2_SZ;
 
 	memset(&cfg, 0, sizeof(cfg));
-	cfg.aalg = ad->aalg_id;
 	cfg.enc_eng_id = ad->enc_eng.eng_id;
 	cfg.auth_eng_id = ad->auth_eng.eng_id;
 	cfg.iv_size = 0;
@@ -1505,7 +1494,6 @@ static int sa_sha1_cra_init(struct crypto_tfm *tfm)
 
 	sa_sha_cra_init_alg(tfm, "sha1");
 
-	ad.aalg_id = SA_AALG_ID_SHA1;
 	ad.hash_size = SHA1_DIGEST_SIZE;
 	ad.auth_ctrl = SA_AUTH_SW_CTRL_SHA1;
 
@@ -1521,7 +1509,6 @@ static int sa_sha256_cra_init(struct crypto_tfm *tfm)
 
 	sa_sha_cra_init_alg(tfm, "sha256");
 
-	ad.aalg_id = SA_AALG_ID_SHA2_256;
 	ad.hash_size = SHA256_DIGEST_SIZE;
 	ad.auth_ctrl = SA_AUTH_SW_CTRL_SHA256;
 
@@ -1537,7 +1524,6 @@ static int sa_sha512_cra_init(struct crypto_tfm *tfm)
 
 	sa_sha_cra_init_alg(tfm, "sha512");
 
-	ad.aalg_id = SA_AALG_ID_SHA2_512;
 	ad.hash_size = SHA512_DIGEST_SIZE;
 	ad.auth_ctrl = SA_AUTH_SW_CTRL_SHA512;
 
@@ -1689,11 +1675,9 @@ static int sa_aead_setkey(struct crypto_aead *authenc,
 	ad->mci_dec = mci_cbc_dec_no_iv_array[key_idx];
 	ad->inv_key = true;
 	ad->keyed_mac = true;
-	ad->ealg_id = SA_EALG_ID_AES_CBC;
 
 	memset(&cfg, 0, sizeof(cfg));
 	cfg.enc = true;
-	cfg.aalg = ad->aalg_id;
 	cfg.enc_eng_id = ad->enc_eng.eng_id;
 	cfg.auth_eng_id = ad->auth_eng.eng_id;
 	cfg.iv_size = crypto_aead_ivsize(authenc);
@@ -1747,8 +1731,6 @@ static int sa_aead_cbc_sha1_setkey(struct crypto_aead *authenc,
 {
 	struct algo_data ad = { 0 };
 
-	ad.ealg_id = SA_EALG_ID_AES_CBC;
-	ad.aalg_id = SA_AALG_ID_HMAC_SHA1;
 	ad.hash_size = SHA1_DIGEST_SIZE;
 	ad.auth_ctrl = SA_AUTH_SW_CTRL_SHA1;
 
@@ -1760,8 +1742,6 @@ static int sa_aead_cbc_sha256_setkey(struct crypto_aead *authenc,
 {
 	struct algo_data ad = { 0 };
 
-	ad.ealg_id = SA_EALG_ID_AES_CBC;
-	ad.aalg_id = SA_AALG_ID_HMAC_SHA2_256;
 	ad.hash_size = SHA256_DIGEST_SIZE;
 	ad.auth_ctrl = SA_AUTH_SW_CTRL_SHA256;
 
diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index 3086c3759a6f..c2c51b441a19 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -276,40 +276,6 @@ struct sa_sha_req_ctx {
 	struct ahash_request	fallback_req;
 };
 
-/* Encryption algorithms */
-enum sa_ealg_id {
-	SA_EALG_ID_NONE = 0,        /* No encryption */
-	SA_EALG_ID_NULL,            /* NULL encryption */
-	SA_EALG_ID_AES_CTR,         /* AES Counter mode */
-	SA_EALG_ID_AES_F8,          /* AES F8 mode */
-	SA_EALG_ID_AES_CBC,         /* AES CBC mode */
-	SA_EALG_ID_DES_CBC,         /* DES CBC mode */
-	SA_EALG_ID_3DES_CBC,        /* 3DES CBC mode */
-	SA_EALG_ID_CCM,             /* Counter with CBC-MAC mode */
-	SA_EALG_ID_GCM,             /* Galois Counter mode */
-	SA_EALG_ID_AES_ECB,
-	SA_EALG_ID_LAST
-};
-
-/* Authentication algorithms */
-enum sa_aalg_id {
-	SA_AALG_ID_NONE = 0,      /* No Authentication  */
-	SA_AALG_ID_NULL = SA_EALG_ID_LAST, /* NULL Authentication  */
-	SA_AALG_ID_MD5,           /* MD5 mode */
-	SA_AALG_ID_SHA1,          /* SHA1 mode */
-	SA_AALG_ID_SHA2_224,      /* 224-bit SHA2 mode */
-	SA_AALG_ID_SHA2_256,      /* 256-bit SHA2 mode */
-	SA_AALG_ID_SHA2_512,      /* 512-bit SHA2 mode */
-	SA_AALG_ID_HMAC_MD5,      /* HMAC with MD5 mode */
-	SA_AALG_ID_HMAC_SHA1,     /* HMAC with SHA1 mode */
-	SA_AALG_ID_HMAC_SHA2_224, /* HMAC with 224-bit SHA2 mode */
-	SA_AALG_ID_HMAC_SHA2_256, /* HMAC with 256-bit SHA2 mode */
-	SA_AALG_ID_GMAC,          /* Galois Message Auth. Code mode */
-	SA_AALG_ID_CMAC,          /* Cipher-based Mes. Auth. Code mode */
-	SA_AALG_ID_CBC_MAC,       /* Cipher Block Chaining */
-	SA_AALG_ID_AES_XCBC       /* AES Extended Cipher Block Chaining */
-};
-
 /**
  * struct sa_eng_info: Security accelerator engine info
  * @eng_id: Engine ID

-- 
2.43.0

