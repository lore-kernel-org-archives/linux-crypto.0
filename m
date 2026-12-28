Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455402;
	b=fgH1U7qlXTlWVwZfezgk5h0FDR7CaRvvaaHPzxxbYLgcF7eDg5/vC5RUTS5VCDMeYKMM
	 xKRc4TDRI1egN5xLo6swtccKDcIxYCMRXBRiaC4icInNiLHgB/xQsoigaH2IFpsW5chZZ
	 eusqHc+XVr1QEq1+ypmKR6DmTtwsS+TA2xwa5wZ+3v6ZYelyXKr69onx27PQecKNepLa3
	 ofFD4hLgZ0vnuoRQNKJKg06/530SxoTPVt1qTfNRy4ql7aZdI/hKfJsMB32AjVSTvr5PE
	 fEGVDBYuRvMqWupLmWYKEictGM0WeFM1e/AN8gUaZxNGJ7U5lr5U0ei8me+AW1/fkXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455402;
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
	bh=V1R5XWIE2Yag8vHLlZq28bGXTOrh2QqSRDybsPGBonY=;
	b=unWRuyS785E+W4Lz/VL2s7dsVVsfDffUORZLujxok8GsJYdBu5hMSMUO5Kc8q7PMcoP7
	 n/O91g9ArMZy+ox+YfIY6+lUZWsSNN96GeUh4yZjkz/7o00AJkDOscUCLkwF1sQbXnMYi
	 xvC8H28Ak1ap8BwdD7eidNsgmAOUZwOopOT582JAh04orhDyZ5AuPlS/ZfrVpxP+GNEZC
	 Jp5PMQGitJwweLT7qUDmD8i6seq1jI9DegLUnpVM2PSfgUggfkxK0CCa0sk81BzCU3om3
	 jM+hqoxZEQ47bdNMKVfQi811OLEEw72bCHpubHnGIaLbRRTqi8wgaorOiFftnPTnVkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="dF/Ffa1N";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rhrBO0uJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D995606A687;
	Mon, 28 Dec 2026 10:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D995606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=dF/Ffa1N;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rhrBO0uJ
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MJGC2527288;
	Mon, 28 Dec 2026 04:56:38 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=V1R5XWIE2Yag8vHLlZq28bGXTOrh2QqSRDybsPGBo
	nY=; b=dF/Ffa1NZsR8oU85D30hSfBi0hTjFWZDYDg6dCum3P/u+LnM3yaFXP84N
	Ltn8GhJMxmdRCZppRsJEbwkT9bSzMVTOZ/Vz7PnIdwUodcbP8XM1bQpMaN7T9wWF
	VzHi12H9yl3aBdpBKR6u9tVnpcz+CTvaDhAi/ktLEmDcaHQpll1ifjihgsIVUUyw
	4I60t0usbUjicMHZqGk7Ktj37aSnMcLMZPbhCoqS6SEb+R8yDF0/iGGvb8RfZvSn
	3g5794dvH3WIQoFrfX3XZWm6tQBskD+42p7yS6P1lOyEsJWs0phkoJiyK1cjENxP
	RGVNBnEeFNL6Z6+CSyOWrDJ3l9DzA==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010048.outbound.protection.outlook.com [52.101.201.48])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbec-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=moS+VvOMSdhDsPW2t2kKz5nIITUxYd5TKsUV6I+WvKRajHOjl6iujKU1Dmr1HjT53/pKDemHNykV/APu5N/gdKfeslFxxckmFsWUWH/gAzQiSeAb4sQXgH9cU2reebgIq4sNhivvNXLGGJ8Bb9DTZAc6mxnCQql/+AewgFe8Ms8LDQT/+kn1RfJOKES0uuhBNH91GHLQCafff4gsxdm0lJUYPP4IwHzRCITGiIVBdvmRVfdfpBzMj8N/CHZR4tguPkI7MgvcSzXUptzGp914HAm0BMJaOsUmEVxoIY5YxNYAmuBLSdvn7Lv8A4fr1ky8uSrGvnOkADqV9lrBP+lAVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V1R5XWIE2Yag8vHLlZq28bGXTOrh2QqSRDybsPGBonY=;
 b=sQYB474fBdILvvH7WeNgRAEpuZgCql3Uk1NoyaIlVchRSw5KapmkFkR7qUJjT8qAy0C6ZN1RFtfbULgXcXL0SuxZS4ArMPZd6I/38SYY4ynYUI20g7wOJdgbLcx1vEuaOgfLK69FSD7502tHwj8Kg2f5ZzUHiFIZicwDq/0i/iT0Om3jY94SzICWC1hFn3p0JqIU6guCEoKXfq9Rn5hb98Osws6LSAsLYQ/fVWXNSAiZmT41IAM1Z0EBhpyixcpc3UtEywuwYoZzhRZnOvw+zSkQiI2nwWjS8a3QAtjZKuH2rDZB8zXwN3PIgURIOU+kMxvQv6A99cy1QeayDEAJIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V1R5XWIE2Yag8vHLlZq28bGXTOrh2QqSRDybsPGBonY=;
 b=rhrBO0uJWaDy8sHyX/wAOQ4zA8wVfwPt7CdITO95eSDtRj/+f7tpWr5M/w3dAxhsUcSyz2w3ykVe3xJtY199z2gALTj51a2vbpzbWQZs79dYHwTYPS/9U3jiiYdNONYJblKoa1gfVhcQ8yDSrS7qHZobf1W/u02+t1gkWLc50qY=
Received: from CYZPR12CA0007.namprd12.prod.outlook.com (2603:10b6:930:8b::25)
 by LVUPR10MB997832.namprd10.prod.outlook.com (2603:10b6:408:3a4::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:36 +0000
Received: from EA8PEPF00000006.namprd05.prod.outlook.com
 (2603:10b6:930:8b:cafe::4b) by CYZPR12CA0007.outlook.office365.com
 (2603:10b6:930:8b::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 EA8PEPF00000006.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:34 +0000
Received: from DFLE215.ent.ti.com (10.64.6.73) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:55:54 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:55:54 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:55:54 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVQ2787198;
	Mon, 28 Dec 2026 04:55:51 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:34 +0530
Subject: [PATCH v3 03/25] crypto: sa2ul - remove redundant sa_sha_digest()
 wrapper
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-3-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=1587;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=yzA2rwvK7uo5IlTKNZIT9LfVuVaVHP7EuoBCKwfHi7s=;
 b=Gkne+raF7U+g/jZyTfFg317477/QHAN9d+PudlTVn6ecURXNNcZH7wuScCia5CnBT6laBoy7z
 8riVSeBwYHECxX4PImZLYmd3UbOMo05TkyydsJubJHaOXwNnKyo/QF0
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000006:EE_|LVUPR10MB997832:EE_
X-MS-Office365-Filtering-Correlation-Id: da7d5f9d-1ae4-4d42-c60d-08df64d13d1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|23010399003|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261102130727099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	LcjgD3Zkz6LXkrNP8MZjRlO2tU7Qlq65/z6afGlrUcqB7M8Y11y0RSGqHxwYyenX2BA6SvlmaKRwAD4NEyAaQ3brX15ukm5rTrPULVLOc6rPDIaahhaXvFnPSJENite60DhYpu9NRe59a8uD+3akplgxeyi+wTSlnnj6qxrpQLk8VdK1deAHGEJ0sAXX+eGv9+Xok+aISp87Exs1dfbtAcJUYaYGTerpe7JW8HN/Yr5+4xVmuUuxtMjQJqtGT9FWnTjPxUp1kASWLDvJXGYhJ/JX+XVv1B7RoLqSrp/vfWBOMrsqLACi+0FTf+IY9SI3t+YyipUgnMOTuoq/SUYAFoHSGiOXpEtxf8Oo3rFvyj906oykReR5ui5nX0mSoa2RrXEftjIqVaB23BJwH2yYbxwveNU8YVhHQSIJNXWN76rh5S1AefFyWcelIhoAKnsFD37b766FLOnMb9iNMchg32niDr5KtIe+O5A3e2i7NAJ7TDFG3ezlcyI0yw+iyPbMowpII9+Lcsh21pu/zEWUDHfg+6kb9Il/lomgpb7JGdMmF5nczIbplwk12dTb9NRlLVm6G0C4pdPjv5cTubt5ryIaIjxQFKV7ApGUpwPdz6r+QIGeuLtaXnUoQCarzuTN8C5Tz+fxcEsE/O7XJ0owWFzMqGnGNxLpXGO/t7HrfMcD2EbLA2QDCY6yr89J2WLhsBUbbipeH76Z2qqWLTJbvQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:sk;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261102130727099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8ZGg9bip2SA7KTeAWklMr9HQ+zgjPu5pB96k3jZev3xcJnZEqHYoWGlu1c57CQcoR6hbmFUmb1U7Ud3gX10bLnXGQePkuEaojnQzrCa8JLI0OLpqhPGxIw249y0QV/JK7lKJCTl+QQJTnJBH8gpEEi09bER3j/AksuuZBS0LCG4l8en5/0vDewUgLPkbdQphodbZdr/8A3kez20Ethw56OzIgD/iV9mAREOaSobtRLsKVgDqCvWJvdqABOQTxZDU3JpOaj4n2bT/PTvREo4DOFToJo4fBAXhlRZQDXcEZUhQxYrufRwHlboTZ8dBJp2OoOaNPeikC6WYJ7Yu1UqaSRX75ic+izsVmsaxjapaJaxCimSzxT1T+Emi2CM4pcbLhbwyLksdBRLINWBUPPSEUv4iQYaSGvVygbWnrU77UvqL86DX9h+1f6a5MyI90Hky
X-Exchange-RoutingPolicyChecked:
	E3/AgqvrB9yj2O3ctVtoXVuf7ZsMxk78YSx84O4C5k0w7wCROl2v3LttOEG/wEr6EJhe6ToLUWhjpQCIPxLleey5tyv+yccY4xPj8AQqvF+F2rZPWOvuu2L2Z0Ipb04n2eJgHv95xhx1oIxkJeuLuQPe/cpihZxHaPSagZNb9+EDqJz+MC3MEBsj+igTaby1oBdTfwO0cXZkzRzA0m7k6IHps5Vt4VxenSmDT+ToWoUtgo1GissexHANOdJ/lkfIH9kf5IuvvRcDq6lSDQfH2vPslSmtwAAv0pKYY+n9zxVAMvOFagMBPOL3B91jSDt3g8cOwtl/sOwkGWpTr1qoGQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:34.4610
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: da7d5f9d-1ae4-4d42-c60d-08df64d13d1a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000006.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR10MB997832
X-Proofpoint-ORIG-GUID: ju8rZq8wgPWiPx-yOgo3VDy0rKwMtj0U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX1YKT6m6I/Jyb
 PBS/p64jxrwD+/Na+2SOpRexagQs+YgZu9Sa1c+2W7yHW7p3jJthDTgcLkSZre9jttYm9ti4SPc
 2Mk5MCrugABPYu52lZ7I9/gEoiZpsBI=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b324066 cx=c_pps
 a=FHNT3LFbDro5wzOX4rYsGQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=cMfzeC3mFewOuh9jzn0A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: ju8rZq8wgPWiPx-yOgo3VDy0rKwMtj0U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXzL8lshqYPZDj
 yA6U/vXGbmAd3x+PdrRNAvlyD+FwKdIomSqhqdkUb1/XhYrfbS4wzS0JiVTM9OYYcqtHfbwSk60
 szceGbkC6A6X+QHwovP1m0c6fcJ0BCRJQ9LyUXJLMJ1iLLmcb/YaPnvqFeJbQIiCLIHe5obZPLD
 eMwJbHHkmlzC06oG2r8LEmJptCE7kCvHwY913PzYOVQBeswjsYxQc+8/Jg1goYcLfXqcNYMi6Qa
 FDXkC/MLLuNLuF2JgrMnasI4d0NRZy2HODnBbtZH7mvRRj8K/nHpZhA8psIpjAFtNguiNUrrh0q
 /XMl8xGF/KIRYkNQ2r3W6xUo0ewtcrkzXr7ivB/16o3hTRWyq1p5MAth4JJOTndkjNMtg9j4D5A
 JSBVH/SdoyLsENpoYL68yybvxXlfGYR2ZvPUvFfPADcRz99PtC3UlxeF7aAXlad4fjOnn3Y97YY
 sUJBlKqXuJtlxJa+DlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

sa_sha_digest() only calls sa_sha_run(). Use sa_sha_run() directly.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 438c77d3ba06..51271e043812 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -1410,11 +1410,6 @@ static int sa_sha_cra_init_alg(struct crypto_tfm *tfm, const char *alg_base)
 	return 0;
 }
 
-static int sa_sha_digest(struct ahash_request *req)
-{
-	return sa_sha_run(req);
-}
-
 static int sa_sha_init(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
@@ -1928,7 +1923,7 @@ static struct sa_alg_tmpl sa_algs[] = {
 			.update			= sa_sha_update,
 			.final			= sa_sha_final,
 			.finup			= sa_sha_finup,
-			.digest			= sa_sha_digest,
+			.digest			= sa_sha_run,
 			.export			= sa_sha_export,
 			.import			= sa_sha_import,
 		},
@@ -1957,7 +1952,7 @@ static struct sa_alg_tmpl sa_algs[] = {
 			.update			= sa_sha_update,
 			.final			= sa_sha_final,
 			.finup			= sa_sha_finup,
-			.digest			= sa_sha_digest,
+			.digest			= sa_sha_run,
 			.export			= sa_sha_export,
 			.import			= sa_sha_import,
 		},
@@ -1986,7 +1981,7 @@ static struct sa_alg_tmpl sa_algs[] = {
 			.update			= sa_sha_update,
 			.final			= sa_sha_final,
 			.finup			= sa_sha_finup,
-			.digest			= sa_sha_digest,
+			.digest			= sa_sha_run,
 			.export			= sa_sha_export,
 			.import			= sa_sha_import,
 		},

-- 
2.43.0

