Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455382;
	b=xmVgS2OPhdbW6hUL3ZdOuKRVip8C36SQ+XOiGmjbDwp3k/Sq+wm1mzj9f6kCQ1tcC4p1
	 uLXLH3eWN+tacbTwQdJfA5fY5RQ/kzck2KaMkQon3eHD6f4FJXj4BTqu8cKKmHpEBGltK
	 dklPMWQoH5QIdUymV8/dsnrthLxOX6+jtYpGxs2vbPe62PlM2zn1HKlOA7AiAQQUpPlPh
	 E/q18uzLpxFaTCBUW2x5u0AJEmQGHu4P9/lVmyy1Msb0qQjRl4hwziHMeYoEiHrryp79r
	 /nWQO9aXRh5dBX3odpf0m4YRPVA92M5bCY+maWKIk1DKyHtzcOd2CGwgpfEobMRz+6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455382;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2McfGexNpOBLPL+ltYh6/+fWeJTOGXjf1rl84UbvDcg=;
	b=q6ICeByP071Q0rJinkI3jrMLTKB4U+ICJhrW/s9x+SnAeINh5uHSq5dW3VkIE0Et371U
	 sbRyd8s4DSC8AbCzDrBG9GKITjot/+BnDUuQoJL1pskvIRRjOUvAgAr7GZX2BcPu6S1Nz
	 /OdWXWusevMqfBjc2XIkSDRP/eTCbwK7HYU4JKQe0euIYGfssNRrMg+97/+8Cy13mcm/c
	 EfXQm/PvW84c2mGqXQj6dg6kz9kwiaJOzAGCVgOXSp1iDNRzqiTeopKadWdtF6JUlbw0C
	 UBHMPhB8FnyBx7H5uYiLBKTVRGe8uiJkfw5x8dntgHwQvuIsfoek15Tu5NxY3orP3nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=B80hSeZk;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Sz72r46d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86006606A6A1;
	Mon, 28 Dec 2026 10:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86006606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=B80hSeZk;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Sz72r46d
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oVAj4054458;
	Mon, 28 Dec 2026 04:56:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=2McfGexNpOBLPL+ltYh6/+fWeJTOGXjf1rl84UbvD
	cg=; b=B80hSeZkY73UXuEogwc/yWW5a5KrHwdGp/JAyeMvVTQRszY3atNzwJ2PJ
	CIXeJiqOuhzwDnHIUNh9O33p1t81Sq9mfMUuZ+8Ez7AxrsseJpgOHG9YambOTOlv
	YtnEVD3NKM2wgCf005JzeUWFmgxuv2wvzi1JqAlqiOo5GvOEqWbD//+Twjj9o6oJ
	L+eAOuQQOCpHcerB1+tIu3JvBhS+DkYPD7daCUs30hz8Oi9ASY3fxgOpWnpJkFPR
	yzskWklJGj3EumMyey1+sHsIgBCP2QmoymIIxB5FBXQu0H5xG3zQPtLpdJgZKOkm
	qxnRy1yQTVlpKmw6Ti7XH8mPXiEvg==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011036.outbound.protection.outlook.com [40.107.208.36])
	by m0384305.ppops.net (PPS) with ESMTPS id 4ju0dscetq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:18 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qfxb3+mZ6grcsKjWrBsuBiXeEYiyZ+AX8b/B6luse0jhzGOiv5d//T+TvmNjRioU9eTzjb8FnUyVk1qMQOKW0LYMV6AisVaIx8a0WL26+QNMCYnwNoaXZg++Vmm/0fFImusCCG25jmkG3wd/1KeRX7DsHM7KyfrtUa+ryPObKXW+i0IAWdRxlpXbA3gmigf4chnhbQMlbhMlwWLd5l7+ZQDYmST3AEyXmKTSS2ao7GhQcjSGwHoorFpiIrqj4gwcP2ydHBLcSukRIsATLpoDhybYJIGexN7F1sUa3l6JhgO9+mDbKXc162MMP6QAI1LjlfHdM60i9aEq9CM3HH8gvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2McfGexNpOBLPL+ltYh6/+fWeJTOGXjf1rl84UbvDcg=;
 b=pYJHCxvEJnoWP8t8Zhwl7yUZiG/4brVf61hm3usqFzTxixt3rFqDNSfTV/VmO5UlonRcCK43rg1WdcihBS3VRBW730cUdnEN7nAqq/FiqcUfGEoCDrlaYm2DCvY45NCgjNW0kaE1+bl3iRFqGnMgFgvVqh2UlVD+oUeo+PkQ5wXJ3D0G5fMcRzQlxw5o23zmwUCyV8WZwkIHXKGXh50otJkhSv1cMIRDtRgjEoqpxN8tuCyELRe6Z9GaQiyDT5BTIZv00WhunwvFjGrHh2DWZZJbpReSu6ipAR032/UgxIGdRxeuFdL/yTWVTkcwluvXdqyEqOLXH0Mz3+QoW/k8kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2McfGexNpOBLPL+ltYh6/+fWeJTOGXjf1rl84UbvDcg=;
 b=Sz72r46dwywgIvOBv3JV9e8YlCocyEHP3sMs22PNHFFm3w2IZ69FGWi02Ii95MZbGANyunlPIMjuH006DF0H4cmuWMRnVjAZpumSZAv+kzpD7PkhJIQQuwddPYODQajkcEuY5HbtSi/WsU1EnkCwtX6DLQOKcxdvwCqTzsJ9Rvk=
Received: from CY8PR19CA0045.namprd19.prod.outlook.com (2603:10b6:930:6::15)
 by DM3PPF1BD38130F.namprd10.prod.outlook.com (2603:10b6:f:fc00::c0e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:15 +0000
Received: from CY7PEPF000000F5.namprd05.prod.outlook.com
 (2603:10b6:930:6:cafe::29) by CY8PR19CA0045.outlook.office365.com
 (2603:10b6:930:6::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY7PEPF000000F5.mail.protection.outlook.com (10.167.247.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:15 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:01 -0600
Received: from DLEE205.ent.ti.com (157.170.170.85) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:00 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:00 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVS2787198;
	Mon, 28 Dec 2026 04:55:57 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:36 +0530
Subject: [PATCH v3 05/25] crypto: sa2ul - keep the probe register mapping
 local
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-5-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=871;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=FM1js6dTDZLdRGC9sKM5RkqgV8ckHSOkrHjymEEqOMk=;
 b=zKUE7eFKN2n5kXkpgqs3m+tx00wiV/EN+uK/389lVn4ILCEw7K5e1xBm0d5FjkGvlblPtFoDU
 k3Lb5jHy+2hB0dOOgIYBJdOw0uqqLKalwhCsdH9Fpl4GBtjE0MadDnE
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F5:EE_|DM3PPF1BD38130F:EE_
X-MS-Office365-Filtering-Correlation-Id: cad3ac59-eb15-4f77-55e3-08df64d131a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|261223233116899003|376014|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	kdhKdgjCV9elnp0t+AilgoD5lWPQKOR+pIVYLx9mKy1ma8kcjfihvwKjVTFfctQ8ZjTxTFD4wh0E3c8cJ7CTuF7uQVncitF9/5aTwLFzDSPPaOfy2p81vsPzIPpYB5ABgIrs1Fpqj1SMqsI1QQ6CWBtGH5REzTR1HbyynXXlLJTEQmZv1/UvgseR5RFVHazTcXnHwGMXjgUX+nHC/ok9Nv4qrhzSTodk2oCNA/nU6x6eQMZuTOsF3mu8m1GY8qKOGSV92VKUtVFC/dWIFTHa+0Dd2cUo3Z08NOr1R/DXzhbfPCLAOpXPj9BZ9YQOJ7oWPQPnfx0LjqLOx8SNKD+YR7FzJgObfRj7fcNd+TQwvrLdZ98XNMPFtCdXSM8QNo9sRoq54udgTnnvXZkNqs3nN81JU3NiEeMa2/QDTVF6JBnZ4hbYJMYv8NgluhF3wBhbNOpuXSew4v0uqFvzPisYLt+hvu29j/3ziJr1DWA1VfMMeE7h8Lr5sf3Tzi97Az6rPdRKpegYm0ZmanjWEsD8iJKV+0o3YsT5CCF9bSy2S2Jf6OB84zKsfwrkQG7TKSN+KEYM+ssWu95ph8bPA/Bt7/KKZmHHIUtANyuWcf/miunaJYDRdWwYhcyXooyMsA7oAa6Ogqn1t7JvKd76dVbb/09qIg+80kZ5EMBzW9NbX11K3+i0OLX6QPYoIPyD4Qvv4sSs4znvMKq38s9j+30CXQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(261223233116899003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	n576u5onXMD1Lnfuuem1rg0X9lvAKZJi0Ww7l1Zd0zhsNg4p+IlSAGgHUeEpAPzOC+3G6RI4CCjevfQQN+TxqtGlMznNDmyR9VopFpJJxHxgbDUd8mhWGZGBLejsD6Y3nC3fRaiT4rXva+Pn/OTHHRyjGkDS9qr2KqLaKCS8FfRY11KoqGYjD7dYHKKZeW72OxSRzLofsWtWZgLpX2ZANI81CObd6VoFO2iX49jD2ubvDXHVcQJxyKnTHyYS2sjh5hmka5OxPfZsGXJ7a5G6GE0sbpcbe7tJYjonalV7W3/s3RQQa+huxlWB2SpwQtahi2oielXXJ5RkhVj+q3t6HBegTEa6w/cDixbplUK2ENuhRR7etNMK1+3AxVFVSU83Yjy4TwhOFzet7xdnH3t7dDU4sOg9La5Ko4fGYXCcF+3EvTtqDCWTqQhEHX32nAg1
X-Exchange-RoutingPolicyChecked:
	hzJIvyXsZKC2ljxFEhakIRb2usdytJnhvtlo1G7qlO5sUev7i45zul56/pTwdLJ5DTBbnrM50It1R8jO2dsMadKIt8LFUSTSiCMvCFonRsmdneWrUcUbHYQ9jPfKKSe4pk25Fq5cj9G+wpz4Y8QvlX9Bg517lC188/EiR6Swdj4XAUYxM/i30vzKwm84vEKDyFootSFpbNIhXq+FtPwRXu/lG+hsqSO0fYCsmlzaifJis8975ti90tig36WZcmxjYfzyLE8hKNEZR7ZBhAqjd+dpfqEC3ZdxEl2sqoLSZUlNZXGYh1B+HT/IH+pRggwSkIMQbdvXtQz58jKcmR5Yqg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:15.2686
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cad3ac59-eb15-4f77-55e3-08df64d131a1
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF1BD38130F
X-Proofpoint-ORIG-GUID: gPqWXI6qRsxEPI5AhP7JYKVJMmOAm4DJ
X-Proofpoint-GUID: gPqWXI6qRsxEPI5AhP7JYKVJMmOAm4DJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXxBVTEFCP33Mt
 KjDEuAWXco5J7yR1tfbSTPeGdFQKJBipUQoC/jHrqSCW1WGZAkCWaJBd0FbZ4n85tuJOvry7jSQ
 Nz3dM2cj8FaWS7peUpGnGaLeTA2aFzU=
X-Authority-Analysis: v=2.4 cv=JcEpPkKV c=1 sm=1 tr=0 ts=6b324052 cx=c_pps
 a=uJxR2RjB/d5PFa0hjvWx4w==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8
 a=LxumMG_y6LCWoEMKAKEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX04t6gONDfCxV
 /Qlsiz68C7chF+M1IjsHtKNNz9HiGkd5R0qxY3BqO4lSafqo9Vzqaa4KrWk6Ncx8vFJyidcA1CD
 efqycp5Je4DtZDpEmkOe9xxBWrPnftkxms/WNLwgDvhVNfdgjt7tEm0uMcwP9jX6aeZ4e6VYzQm
 fFsnpWklhr2Kftswy6eOvHXYwMpHsA2iwRrrj5QhjN+pyAVzJ5IoZLH7IsGd+TX6DzDRK0vzt3V
 I8JGQOGXJWRNTTDrhBGJUhUke73xgYcbs1TyFmuQanUWGFiq2yC4BMdSpJT09BY5sZ4TpoWTQbp
 SFQ7IwqYPHMty+ShtB5IwOX6QC5SH9u47/skWhCnuxQUA3Sz/JmZ7+SHwiGTkrVvQFOohwzW8I1
 V/m86KziknthQiaTO/yYlADuuo2WcQFaZFX85s4AVWafDyu3HgKVeZ10Yme44K4+oouiJ5KaxIM
 TJcQm1julbCFPi+sjjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

A static mapping pointer is shared by concurrent probe calls, which can
redirect register accesses to another device. Fix it even though there
aren't multiple devices getting probed today in Linux.

Fixes: 7694b6ca649f ("crypto: sa2ul - Add crypto driver")
Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 51271e043812..f6e0e39df084 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -2234,7 +2234,7 @@ static int sa_ul_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct device_node *node = dev->of_node;
-	static void __iomem *saul_base;
+	void __iomem *saul_base;
 	struct sa_crypto_data *dev_data;
 	u32 status, val;
 	int ret;

-- 
2.43.0

