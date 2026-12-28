Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455452;
	b=vX2owERYwGW6Z3inryuLHHUedZZ+uWz2is2IXFizRsd0KMzq40INcakjljNFM0oXtBvh
	 ZLAvq11nFNlnR98oKxPVbrvD9Jc6D6siA414Y97z1zcyJhfWmGgECCcQTA/fCcsKyk69l
	 /AOOq6ULIdBUZiemwAySuD3O7NMVJOoQO++ZUhLOHNSXOzY//98fx6w8oWziNSyTNBi/n
	 cvI3eXTJuMODL8kxTwRlNoX3ZHKkuyL4YzuNbz2IwcPJZ9JiC6uRs6/KkURsmPxSiL1+o
	 L5vDX5mFKogdWDRYj2j9tC5UzpaxXlV0jM9trqpXPwkNwvLg30hODotZ2qs0tUYm1bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455452;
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
	bh=p05OUdm3PAmCkBfW8dTM/yBZ6qRUX/DQSOm+QNfbYT4=;
	b=PHAPeMIE9+28Nz2FG1I9S54yDHaoarCLrA3+9r78mb+fTxD47yIgx4XY+6dS3+4KiNFj
	 6C0LtYrgToSUIRk90mxtdtZbIAwvcqfwh40I7die9pmXs/xNwSTH2jOZI4m2zCwOGGC/+
	 Op9/cqBBnysTTvQ9OWwZDe9d6JYeTkKVi5Hf76FCbsQhAcxDVp2Jgud1KPBd70DfjU6Lo
	 2ctFS34U64XybEuHlO9IN+1lrfpMfPasXvGTHlIkynAZQXlfGnV1bD0bCuZ9ECwtD4OZd
	 mfyLfm+9Lj7FdBhkSIJFsFCCYcEIs5FswyLxXV1C5k/gc1anhvzGq/WF3CZ1aC4dtSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UNcQ0U3b;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="d/j+Al+y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4E7606A690;
	Mon, 28 Dec 2026 10:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE4E7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UNcQ0U3b;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=d/j+Al+y
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9Mjw82527652;
	Mon, 28 Dec 2026 04:57:29 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=p05OUdm3PAmCkBfW8dTM/yBZ6qRUX/DQSOm+QNfbY
	T4=; b=UNcQ0U3bz4dl5Kel9VLV2iPUghjSd5cm5nJOv5hndta7Y9V/+VODuRvTU
	Y4ORJIwP5AlFjVUgjr3HuGEVRm6SH3NvdbU+wE0pdsj2mq5Rz2UmD5YTI1zBeoNX
	j8/Yzg49PWToQ6sb9pQ1hP986u4XP7lv0RbxRHklbAwtr8ZFYV0laxWsSI6mHuME
	P3buIbLJDfG7RAUWeGAseVt4cwX9keIDQt0fE5WtrURwK6jZZq6jTzEzGIPkW23v
	JgfH535R79jc36ZEf2gFEg7QrSkcahp7K5v7PdGn5m73wEPe7uwSwdPNtD1U0F5Q
	55yd1uUkrpGYA0hrHnKM+DqDXeg6w==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012027.outbound.protection.outlook.com [40.107.200.27])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbhm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FDeroPsFTc+89GQRCWoJMmOnWCPd7+duuv6Ug9sOPRB4WsgjQK7af/0n/qK6oDXIuV4b8nQVe1eGeraiKr7171BJf5WVZRAJt0K7CW61/56KlNYevKXe5quYREByVNbwWaP7aSGpN+i1axHPcDShsLON+q7YMC/K0ewzS0oysiuFhN1wdbGo52/VeJIn6yYcUoJkpnpDevkDe3Hy2juKMvZH+xh6qx4VJZKp4B7wqE5Y1/R/QMSMOMgtP1wQZ4HN+K8VXRXQqw/p4bOVpC4kQ5Th1HsgQy/8xD5k1aCXFyX0snQeXwC/9xP+dq+9RZMaajWFKUHGb6qi6SJoSN2uww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p05OUdm3PAmCkBfW8dTM/yBZ6qRUX/DQSOm+QNfbYT4=;
 b=bLicnD35RqapCwjRiDwMXxTbqKfE3NnE8bKfHwJSXFhJn4/Un+N43HPEfOkpiukW884mQmbjUV87jG+S+/ng5dgN4rxyG4yk+vClfPkyvaL07hpoMqOIRzMB9RwZ1PRIQVS9AY1h2txCJylHdQdMesq60uTWub/DXvlZGPSBOpYf+AYoFoyR5zvgfHlEenztKXJeo57ez2YhorsoUHhnJON+AbLZEiRZg7XIb2srW1DaxpnW61F4GQg5LiPDazJQ2jw4rJf+jYv3b5u4UDP0TW1RGuSGOs9yURk1f5o2fREgQjldmQSdtGhh5oDMX/uHgUxZMfI8+2wCOsRs6tvFtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p05OUdm3PAmCkBfW8dTM/yBZ6qRUX/DQSOm+QNfbYT4=;
 b=d/j+Al+ym6Xp7UByRDAmaJwNQDdZMDSiR7xKau8JZZZwVwBXlNIRkY2wgLPwyzJcUcctjTQ0CQ31ccieLOZLHgjekhPXtuOl1As+QR2Iv7KcaM1nuWXkdaYy1sYiFMJMkTqBYO9oU89e/6AH9FJSqdowUur+uaUAqA7IT4FJiVw=
Received: from BN9PR03CA0708.namprd03.prod.outlook.com (2603:10b6:408:ef::23)
 by SJ0PR10MB5600.namprd10.prod.outlook.com (2603:10b6:a03:3dc::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:57:25 +0000
Received: from BN3PEPF00022BC5.namprd05.prod.outlook.com
 (2603:10b6:408:ef:cafe::e) by BN9PR03CA0708.outlook.office365.com
 (2603:10b6:408:ef::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:57:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BC5.mail.protection.outlook.com (10.167.248.217) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:57:24 +0000
Received: from DFLE20.ent.ti.com (10.64.6.57) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:44 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE20.ent.ti.com
 (10.64.6.57) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:43 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:43 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVf2787198;
	Mon, 28 Dec 2026 04:56:40 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:49 +0530
Subject: [PATCH v3 18/25] crypto: sa2ul - propagate DMA transfer errors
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-18-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=4730;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=OUM8aA6Vn9fY3klGR/1eiuse2k0olHdummLaiIsJjh8=;
 b=CafzS3SuUlmdoaVl8zYxliiTSJ+BHa8R+MZFI1gZepmJmV5nU3WaTjOo1jk9JXzJfhjmmod3A
 1B5htYaM/94CiYdVqFgk1JjbwA1n4kz+T08KqO70D6D2W/zeSxBBfzB
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC5:EE_|SJ0PR10MB5600:EE_
X-MS-Office365-Filtering-Correlation-Id: a4cb024a-5b8d-4bea-185a-08df64d15abb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	RpcvySVtIrXLhykhyE8NoQ5267ZsRrwtAUZ5egim2qPgtOlPmf0VhcP8l81mUo5l3QmsEgjazF6ySADZP0jSXYhiPwRKLjMF+UywiQz7bW8P4UVkaDtg05kkGCvCmqDcAaJnEAks9DuOktP+2T2C4m3W2rTJMBES1dCUv+Dv8RWWHdlZxw3wJHls3ETdqD3MEho8BfJDpTCduRf9WEWgXvq3hveR+3vYCsDXPccwk3mqfGb3CKXErALfPtKXFhVp1o0otFR9MJR/2eXFQEKyg9L4PQtPsr1AkHhvJBPk85gmofekhvtjf71BgYYRShVHsydYXWqcuw18E2v/ZQ+L3PfcoXtyyXmzI26+53oTcx/Tk9uCjQskcR9v5hknFqejjQdKNpDwFwIm58VKnkGCRsmry7qX2ARnCGDa6YWu/tesyi7RTZkqlsrAzJYLXIIefSgfF6NCA9QtZu+FZjPdgPwxRIc47j1GVCDQdaDM3cBw8hmZKSLeNB789UAj0GhgVUDSw+JebQmOrva67EtEkT56kuk0ZuhTTwD1wHSaBpsWX2DOA2CgoNRiFDF2Rhtmi/sJp+Fsq7MdwBCsFv5OeqfnH/HG/+w8jdMzTkyyhAGVNtZtf92EVfwnQcwBEQdvgdfqjWMMWwraqSc69mgRuhtrymLmIswt1hq2MfkFEhu3/jDFYJNVSpABPN5rms/B/R0T50UB5wki6Lwa0DUuAQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TovPGRYCN/RF/9VFuOTvjrTvLQV7GSDPe2C7J+3StyRYwX74fhI8RWdQrWIFw/yu4qomBYhwo7L0GZs/3rAfMPRCQEihcGL6PFZoKcztzSqEes6CkRy3bMgUD0THsN2k/X2AvkktDIQ36gJmz9z+fnEfXNSKHTew0mlX0dREGVzXruwbr2ehVf1+U7WJBCoOfQ2nAHQueqjtBmu13hAAdal+7tMAi1CVxTDR/71VP1KuBuCpLYZnbSc/0W/AA70Q2JXZJTa99lLoChCIXvRK2BRJQRF/9a+hjoH1A7I6v7qFKyFOmkqCnJ+6UHeWKJn0Y7luTR3moq3/p1FOk/p7Y8OhH1Dq+vQxHTJzMNe7Qme7kS7ixepQZRgzM/6GOSlRCnzQfKseTYvmqr2bENqmD7Ie5naqOi5gTQISkFWHrGxSavNTO07W2ROeAjFGAKPV
X-Exchange-RoutingPolicyChecked:
	WrO0qkB/pFXEFqK9GuX+8yQz3gxS6rbmgwnU62WcUmh1b6Xpl9apRvuDTeI+kZZQeNGED3QOAI/aRg1kxJuq8GpzbITCmW3bpU1SLeTdbSUg/mO1QShNRqjTC4fM0giVRGE0KoyuzOhehaBaaLQKt+cNOTzh3cCDUaPRQe+w2YYLkkdr6FQLd15cjxdqQAQQhk/zTZtqCl45Pkv4eBHiqzFKzxn2zCD1V51aHnblCw+yq/Ii9/Dmh8hduerZBDXkQ3XNw06cHtinne8GI5vb85pGzaK2O8ApYec00A1cPNCScYDsLajAXNmjNI56XdLbwHGKAiHvK3RQktUhMSwwhg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:57:24.1810
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a4cb024a-5b8d-4bea-185a-08df64d15abb
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5600
X-Proofpoint-ORIG-GUID: sLh4k3ZQbIXxPoyNRq7lm2Q__5F3wrk9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX3YyqjR1bTd1h
 tJYiZpUMDYnt2aiaiRDmpNdetTlXPEIAGiO19QiCerCX/ka4i3gAUkS9jnYrsZYYT49GWt9dJM8
 kUFH7IGnnaaJdpTvL1aTWLxwZhsGPI4=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b324099 cx=c_pps
 a=ScYCyfYCeG8NXYeL6jRcjA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=mgCP53XaKREKiEuWi3wA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: sLh4k3ZQbIXxPoyNRq7lm2Q__5F3wrk9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX43IReP/8nSt5
 pQiIuVlrGsa+JPyFJY8Cd+9zlb2n3nrMPriO1vsggi8GLJxUyLqnLN3j0CyBK47ZELYw0hLof+F
 6cilGR49FT8Hx0r4w98hjcF7afDgocCVuK+hqv7sbNlGB57+48b60XPViKHL2N1ZRm5pFWdPk76
 dVcZtRkTmc0gvT1CZIalr7zkn8nfEYMtmfX4Ae2S1owDmhxSBZ9gWPGb82X5XH61tcqd5/CmT4a
 spToGg2frIeebq6NDpUpRNRJjYx8dEWNYoR515oNDrQXKYedrwhePVtAyrYAbHSCTPd3cWq6Lie
 7gBj3jFO+OmtK0uLsvEN2kp+psI8FIjGPo9AvKs1epfYfsHLdVzx+qCj9mu5adVzBS9JRShhlBT
 hCNJiJ27ExZ2HQtYOqOwDRLEzA1NyxrQ8/ZVFMjoX7AL8ybWS8RX6iuQCUVn8nBsDi/F27Hq1Q2
 GuhDuNRMB9Tb7VX4lFQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

DMA completion callbacks discard the transfer result and process output
metadata even when a transfer fails. This can report failed cipher or
hash requests as successful, or an AEAD transfer failure as a bad tag.

Use result-aware callbacks and return -EIO for failed or incomplete
transfers. Skip IV, digest and tag processing on error while preserving
DMA cleanup and completing each request once.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index bdc55e90819e..e479c499074b 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -198,7 +198,7 @@ struct sa_rx_data {
  * @enc: true if this is an encode request
  * @src: source data
  * @dst: destination data
- * @callback: DMA callback for the request
+ * @callback: DMA callback receiving the transfer result
  * @mdata_size: metadata size passed to DMA
  */
 struct sa_req {
@@ -214,7 +214,7 @@ struct sa_req {
 	bool enc;
 	struct scatterlist *src;
 	struct scatterlist *dst;
-	dma_async_tx_callback callback;
+	dma_async_tx_callback_result callback;
 	u16 mdata_size;
 };
 
@@ -949,19 +949,21 @@ static void sa_free_sa_rx_data(struct sa_rx_data *rxd)
 	kfree(rxd);
 }
 
-static void sa_aes_dma_in_callback(void *data)
+static void sa_aes_dma_in_callback(void *data,
+				   const struct dmaengine_result *dma_result)
 {
 	struct sa_rx_data *rxd = data;
 	struct skcipher_request *req;
 	u8 *result;
 	__be32 *mdptr;
 	size_t ml, pl;
+	int err = dma_result->result == DMA_TRANS_NOERROR && !dma_result->residue ? 0 : -EIO;
 	int i;
 
 	sa_sync_from_device(rxd);
 	req = container_of(rxd->req, struct skcipher_request, base);
 
-	if (req->iv) {
+	if (!err && req->iv) {
 		mdptr = (__be32 *)dmaengine_desc_get_metadata_ptr(rxd->tx_in, &pl,
 							       &ml);
 		result = req->iv;
@@ -973,7 +975,7 @@ static void sa_aes_dma_in_callback(void *data)
 
 	sa_free_sa_rx_data(rxd);
 
-	skcipher_request_complete(req, 0);
+	skcipher_request_complete(req, err);
 }
 
 static void
@@ -1177,7 +1179,7 @@ static int sa_run(struct sa_req *req)
 	rxd->enc = req->enc;
 	rxd->iv_idx = req->ctx->iv_idx;
 	rxd->enc_iv_size = cmdl_upd_info.enc_iv.size;
-	dmaengine_desc_set_callback(rxd->tx_in, req->callback, NULL, rxd);
+	dmaengine_desc_set_callback(rxd->tx_in, NULL, req->callback, rxd);
 
 	tx_out = dmaengine_prep_slave_sg(pdata->dma_tx, src,
 					 src_nents, DMA_MEM_TO_DEV,
@@ -1268,7 +1270,8 @@ static int sa_decrypt(struct skcipher_request *req)
 	return sa_cipher_run(req, req->iv, 0);
 }
 
-static void sa_sha_dma_in_callback(void *data)
+static void sa_sha_dma_in_callback(void *data,
+				   const struct dmaengine_result *dma_result)
 {
 	struct sa_rx_data *rxd = data;
 	struct ahash_request *req;
@@ -1278,9 +1281,12 @@ static void sa_sha_dma_in_callback(void *data)
 	size_t ml, pl;
 	u32 *result;
 	__be32 *mdptr;
+	int err = dma_result->result == DMA_TRANS_NOERROR && !dma_result->residue ? 0 : -EIO;
 
 	sa_sync_from_device(rxd);
 	req = container_of(rxd->req, struct ahash_request, base);
+	if (err)
+		goto out;
 	tfm = crypto_ahash_reqtfm(req);
 	authsize = crypto_ahash_digestsize(tfm);
 
@@ -1290,9 +1296,10 @@ static void sa_sha_dma_in_callback(void *data)
 	for (i = 0; i < (authsize / 4); i++)
 		result[i] = be32_to_cpu(mdptr[i + 4]);
 
+out:
 	sa_free_sa_rx_data(rxd);
 
-	ahash_request_complete(req, 0);
+	ahash_request_complete(req, err);
 }
 
 static int sa_sha_run(struct ahash_request *req)
@@ -1551,7 +1558,8 @@ static int sa_sha512_cra_init(struct crypto_tfm *tfm)
 	return ret;
 }
 
-static void sa_aead_dma_in_callback(void *data)
+static void sa_aead_dma_in_callback(void *data,
+				    const struct dmaengine_result *dma_result)
 {
 	struct sa_rx_data *rxd = data;
 	struct aead_request *req;
@@ -1561,11 +1569,13 @@ static void sa_aead_dma_in_callback(void *data)
 	u8 auth_tag[SA_MAX_AUTH_TAG_SZ];
 	size_t pl, ml;
 	int i;
-	int err = 0;
+	int err = dma_result->result == DMA_TRANS_NOERROR && !dma_result->residue ? 0 : -EIO;
 	u32 *mdptr;
 
 	sa_sync_from_device(rxd);
 	req = container_of(rxd->req, struct aead_request, base);
+	if (err)
+		goto out;
 	tfm = crypto_aead_reqtfm(req);
 	start = req->assoclen + req->cryptlen;
 	authsize = crypto_aead_authsize(tfm);
@@ -1585,6 +1595,7 @@ static void sa_aead_dma_in_callback(void *data)
 		err = crypto_memneq(&mdptr[4], auth_tag, authsize) ? -EBADMSG : 0;
 	}
 
+out:
 	sa_free_sa_rx_data(rxd);
 
 	aead_request_complete(req, err);

-- 
2.43.0

