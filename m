Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455408;
	b=c6m9/8Ls4CamimhKyePA94gVj06BHle3iTDO28cAUQDlfuQ/X78xwxSPS10JrJbCOJ/K
	 ANTGmr7eiD12Q+9LwrrJdzKOuFdzRIxoOKSnF4OSDGI7RHfmU6P9WPBvFOPjIRK6JEQKr
	 yJwmDLRJAFAiTqlbzOgvWSpvUnlG81Yyotuc9qeO6EYCEWdZFZ05mvh6Kfah2hZ4jEsVz
	 Sd1GAFuXwuGvscMHQLYF2j8v5IyUufAJgEQQ3nEjKTEvIHbZyCrQ+kRhNXwJ45bDMDvd7
	 WhHw1cvglkCbTRDqfVUsXpOoy26h0PnRb6vo0IFlXxXCDmC0We/nTPhtuoqkIx8mnuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455408;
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
	bh=vW0tHpZ3bxJpf5jKkXapBA/VseDf+Z6uDr19J32ypwA=;
	b=v3aLbzBhATM6E9ObD6lj+S5zgkl+lxOqv8AUke6gLs7dQSugoxLb50vlBFTik5TYD/Gk
	 anGR1SXZBMqw0uA6nbdyS3hK21qkX2s4gtu1Tdf4G757A/97u3C8lzMrE0xwldd03cXqO
	 L1LFAkyX4g1InkgcQaPqMOt/JGYOTwl0580vJ/aHnj6W3CrS7Il4MaE3lSZYa2cAS9vnI
	 yWUbbpLeI/7Ei1o/LQiwtWpk0RPXhyhl/DCTTkAc2IfOlIxWSNFPDI1rvb0RiGjax/t2H
	 izSWcScD/7XvTJ6Uiz7CqtstEL6q0fgkLEgPts4kou439/Qa1lzfgC+WGO0cOu7whmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=lL9UZD+X;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=dA8PBhKJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463B9606A682;
	Mon, 28 Dec 2026 10:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463B9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=lL9UZD+X;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=dA8PBhKJ
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oVAl4054458;
	Mon, 28 Dec 2026 04:56:45 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=vW0tHpZ3bxJpf5jKkXapBA/VseDf+Z6uDr19J32yp
	wA=; b=lL9UZD+XfOCO/vZ/MNlUcGnoOQF97o2hIu096Q8Mrqh+eE7F59+02uVYp
	67iir4JM4SqAxKAJTY1Cb8xSiAVTakQkWzXF5LZ1gb/1adWEFLwI+hvgtiyjJ9Y1
	fW7liql1WqO/kBXOclrvh2miFOZK/RtXB1RpmAeD6yozJtKsVvLEur+Lx3VsDQ0q
	n5Ve1c1HJdU67Knw2m68Chm3FZxuLSDh49bmjMOlrbA0ctq0ZRBAVGLqEq/1VhuA
	sHXbd9kZSrv5wQmLlAgpQX/iQEGWyAgsgiFGzsxHoOtTzWrMlNSWL1KifOjxaeiJ
	KFirN6ixlp54NxmLM4DmXOCsniRSA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012001.outbound.protection.outlook.com [52.101.53.1])
	by m0384305.ppops.net (PPS) with ESMTPS id 4ju0dscevc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:45 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YvXl4SA7RbiTGCHMiMi7UJbfUQfRUkaV4btAMPVP1LAg+AMi4UZWNSTO6AZC0owX7DswN/68we7k/5kapAjhx/r0OTFH85rKFWAsBkLGXPyi0vFuiWGvBDtdBOfaw4R+uPfGicbsPx+YfQLtV9EnXTtRJeLcdbIShDQxjJ02xnp7B4MXwVpVgmk+MPpTaMb8SyvBPCP7KEg54Xyy4wikpRKBzjRwclmosLHG8H1yTBBn2NwoLOMk1Jk4kplpB9ZjiPoTV0oQgtEXS3Z22QvNr0NxOq7eRsceXAAIBMLZ5arwtNsWYdbZFYvhf609m2i/AshczKiy4Yu+ZyGbiZhsAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vW0tHpZ3bxJpf5jKkXapBA/VseDf+Z6uDr19J32ypwA=;
 b=ALIArI63nKBKdH11p+Qsm+wRogDxmwYRvw+4F/T54eHAh5253Wy7vJsPjPvy5qHAOBiv3CICuAvqldBwHpq/UVALbJv+U7JgpeQcdOVOtfW3YAOtBVwQJ8k3xG7NsMR8xG29qdEYrI6baEpuI2I0q6TVss1TqhqBGaLuqRp1nS+1vwXvGlP2ARHEUdkktB16JX4trXlgfSwtMi9EJAbyLvgJpqHfAa+wOYbH+b/OMiolc3DDC7UOA29kh9ife0b8orXZhF+jtKqPef59mLoZGjwA6LnEYNA2Al/wLVNrSre0Qh35TzEue+edwvb3Ie4uDrTh59u9X8Y5K5yPf/OvMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vW0tHpZ3bxJpf5jKkXapBA/VseDf+Z6uDr19J32ypwA=;
 b=dA8PBhKJXNhQH6jkyfh8l6sAGjQyf13EUsKWpWEq7pQ06gwpvEmt6zkgDc1w8PcWkCz1fShxjjwklq6bF5NwNOJfvJzV52N0kHbYlyCGKVUVigC776Wqb6cpa5WKQxYINCKrAOYJ8tl+sThGJcGFxw8OR1rlwpCL17ej/xH52Io=
Received: from LV3P220CA0020.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:234::7)
 by CH0PR10MB5034.namprd10.prod.outlook.com (2603:10b6:610:c9::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:39 +0000
Received: from BN3PEPF00022BC8.namprd05.prod.outlook.com
 (2603:10b6:408:234:cafe::66) by LV3P220CA0020.outlook.office365.com
 (2603:10b6:408:234::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BC8.mail.protection.outlook.com (10.167.248.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:37 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:55:57 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:55:57 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:55:57 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVR2787198;
	Mon, 28 Dec 2026 04:55:54 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:35 +0530
Subject: [PATCH v3 04/25] crypto: sa2ul - fix struct documentation for
 match_data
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-4-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=780;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=sKBgpE4684J8OwP4lVGd9wCCFRSdwvZj/z/KQKUSPU8=;
 b=KZkIsTgz5fqP4yaXwiMhVkrYvAwAr3gRS1/XKkxvB41omJdoJsE3xqHdHNe4fXceI1TU25h6P
 xRc+MYGM0QxCZmR9Sx0Vm+fRCpN5JY0lSPHGviImiWLD3LyVKVotYPQ
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC8:EE_|CH0PR10MB5034:EE_
X-MS-Office365-Filtering-Correlation-Id: 657b0298-54a2-4db4-c4b5-08df64d13ec4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|23010399003|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	PUD8HmQq/6fyoYK5KvKMpWEREaGNRn2xRyi33njva1t4RbhE5e2Q7PnW1CoI1IYUmPnHvQAUTXqc2kcyUs1Nik5Kmu2hXpEyV5clGo0scncieU9zgY6wWGiM2eXLHL5D+5QygOYUu9rTdaoy284Msef4B2jqLmtSYjE9weNCE9QH2qTEezsnx4sCDeh7QkqGCO2nu7ZeI7pFsaLd37eFL15b80l2msTF4XjMaseM4jEscwQubY0DQKQizYFylXSrKuSr6Fat+13AJoIk9o6NIy1dJ3x405jfOlPRQTOEn+Cp8+D3wZb8DmVRpwtnhvpPKcZRWwPeGVclSZ7o8XQTf4darGjT01SzFka+llvO2+jW/YyIhK2P5lI5iVf1oRZThYXc3z7Jq28vTYy8qXquig6M6YFAUDjFdTqZVnXX9o8y8CZFIVwphO8Pg/J5V2kbF569nYkGArybWivIMAiLA9wBcAhdl6kzvhpfpf+ZgtatpezPFzsVVvXGPRutPF3VwdFXT6SDSlW5eGCTFt565BnUt29ZJn+Vusi9as2T/DdnC0fcLkJOXbRk9HS7VPiD9/sh2t1NGRQlfcybaq+xlsrec3WIP1/+sVPqpXKKsHPbWwluteqlaAHqvib7gs+cOcLhq7T4WvupgEgxbamYd7WjDYQthQlQHYIEH89LBI6KTpjYDlHZGeZmYQpR4CqPjlBG4O5D1Zs0BqP2OmEH9Q==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rQZ/qhJwjIgIxqJHBxdcipfyVT9P73ugvbNagTRdwSgzeDeohOpnfoauyDd6zBH00PhaihyhlWYOmgLVE/4I1mDczfTQ+HFGkYle11eNIMvhihDvVY/5VXB6wlXyCgb2UmFydac12Nb0FC4geo/yP5M5+ralNJQ8BQgILALQTBD09jzLDHJ1gvDXDp+Og3/+IB6sNV2Px/V7aTQGVel+nqLIvGeqcHTBPzSIIXS/4QD3b33utGhY5NJRE2dlTeG02IIaC+2UVw+gAOgJuWQMWBCBPDyylAdAaGRh3a8LMwk5EThLIWB/Z2XWWAMbTCLVoCYt1CdKgJJYMF6ZVqAUXx824y4+5MzcV6K8EWTnoqOpyqWzDyxcNISAW3Xw+y7K6Dq+7b7CuIRhaZhuHdBC8yZFtlWcfd5kjlO4MAtbuooJdIPPrXwWgVnxlDtXhSqT
X-Exchange-RoutingPolicyChecked:
	jzB/WnhI2LeBCnh8S/EbesVY6xY9l2BYOPmJJ38XeSR5UwdF/Dup+CmzmUAY00eRuDNZZ1kYj58IK234Fs16aqgykzwIUSmTSOOpYRRGw3KxIfI4PeJUbDnzfpkJ/fe50G2/wwMXyxo07gWLmujtdHvCrpsCEYtcFiIxEAsGxr54n9C/GZYJcL8LmUrsEtOrnkAXI2DwTvYPzE9avnHJFDjHELXKWqZc2IHvw9K1KFMZlPShXtKSzrgzI/NwANDYkjO4hzqU+1d3fTG0mHzejN6r4Q1l0K9HNno3WooUQK9w0cjLbOtt9R8t29+lodMPyfXsC520A7r8ok4B98XrRQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:37.2757
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 657b0298-54a2-4db4-c4b5-08df64d13ec4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5034
X-Proofpoint-ORIG-GUID: 6wNE2h1kvt1Hf7hdJHlxPHp1pRIhWAme
X-Proofpoint-GUID: 6wNE2h1kvt1Hf7hdJHlxPHp1pRIhWAme
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX9t+Ll05OayRF
 KQtoxh+aegCbAiovtVN64xjyex2gGcXZ3GEY5U556egbeAwWJKc+f317xX8+DspZqrwar27koAB
 wcUhbrHKFMjGyPlqwfeKffHYfp5//gk=
X-Authority-Analysis: v=2.4 cv=JcEpPkKV c=1 sm=1 tr=0 ts=6b32406d cx=c_pps
 a=0imTBu3/wk/XLaKPibPjKw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=iYVmj71Wyj8--yNCAfUA:9
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX+iWzCPzNaYs2
 OX13hXa2fjRdSnabf/n7ybEmvhrwstr7cMnKyq39AbAE/3LQ7yVI/DkflwI3g5I7h6IHsSwmW1M
 D1wjA/cLj1CM1GzcjuRB4fbb//c7siy9dg6PAu8hAxMWmWF9uxBcaiofIr2tNrUWcWmebRYBDS3
 6ZI9yA8SbEpLh2VmAvAt939xVvLWr0UdwnKnV3LBhWz+/htk4TmR+vBPSWMKxaHNlCUIjXeJzbA
 Ms9yoDGoapm5O59MSmuABrNDYw30HXIxMawSlh+Arxq8SEk8qeXA6uPceQ5u91idNwomC7Er+f+
 XeotwnsMLD5Lt0E9mpMev9tFfzLU1N5W/JoBF45H9EjFqlhz4AFsrUx/N+wC009sTbwKhu8OFZY
 AefuFG5xn7nTiEwo+a612/Jo4r/4/KLna+CVIudS3eGNCmxRd+pmVRTps22k3wY9sAVm6GfzF3K
 1nDxNoRzcxBcGC4wHHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

The device context stores SoC-specific information in match_data, but its
kernel-doc still describes soc_data. Match the documentation to the
existing member name.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index 9d4a83f063d8..9e58963cad22 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -174,7 +174,7 @@ struct sa_match_data;
 
 /**
  * struct sa_crypto_data - Crypto driver instance data
- * @soc_data: Pointer to SoC specific data
+ * @match_data: Pointer to match data
  * @pdev: Platform device pointer
  * @sc_pool: security context pool
  * @dev: Device pointer

-- 
2.43.0

