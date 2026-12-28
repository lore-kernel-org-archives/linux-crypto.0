Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455418;
	b=yaY6uXsAk/KqSP4tWwJ+Bd2gYK85wwmhIu39izH3ULhS2YFffs9hcjrUGupjW0a95n+E
	 dp8lsMpxwJNV3KIRwxns2kkH+CLG7zV9YD3sD0UpK6ZaizRhjWaq7L+z7tRytYywHqVjq
	 khIHbokhkEqeX45v3b19AgTQ+vmKzEi8GtXWSW/xmJtU+ENgoy9szCDhpHPJpgvc3Xn4m
	 Ejv8e4BtZWOZKerBBAgqvHYMBfr1IQS7+xOrVQVm9X7DanYx2xxCQVFntH7E2Tqp6IAOm
	 WGIpzRypgsMMJSGrdPfmuEoyLEs/FumcXmojo18lyz5JPS0FrmKFbWS1CxOH1DHyu2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455418;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5HHtfltF6NKJ7eNc3OJleVWmti82vK4O9SKeUyHqOus=;
	b=QQNQSvquPjOAZfMDpE4IaeeaMovgeeXEqJS0Bi4hvc6JLfLdWO+VqCTV8krnD1MtZlkc
	 c3gjdcjX3EHHt7hwDuqKpAqvCgTZj1MZILliWLvZhE+cFUX6UyEXKdSVKMVF79eXw+Qoq
	 btDcJGNwkwUAvjZk+TkA6h/gMhn3v8NOhB7wweeqBq8xy9miYB4Sfn8k02ISar+pcWFUw
	 zWHLfmccwIi54sYXYkAIvnxKcu0Rf9M/gzlMwntUsOE92ZaX3C5cbMCeNo9pERxi6qSYn
	 4aSuU8H39lECgNhDrHHTtM6nzDq6F3AdNXLnoPh8lsXxFfgDVEr647s6XTyLRJz8FDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="oQ13/u+H";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=I9Zfm8Oh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE84606A68A;
	Mon, 28 Dec 2026 10:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE84606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=oQ13/u+H;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=I9Zfm8Oh
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7qJXd1978585;
	Mon, 28 Dec 2026 04:56:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=5HHtfltF6NKJ7eNc3OJleVWmti82vK4O9SKeUyHqO
	us=; b=oQ13/u+HZV7s2+/mHWlpBsdnL4EOv1wBqZ1Q3Cjk/he8cQKcwmHP/ocmu
	OKi5Iz1gTITzs4J4PFdiWya2vgzFswRu6T9rc2O2YcDCAXRlsgFoNRy5ajsDQOVR
	TGuXnf6NVrIk8YKD6bmfQYwrbSCn8geUGwenqNjOeW6zblLTR9pD68aTUTQk5/aJ
	9oAAa+MvXkb/ZJ1uS3/zRRUO/bs4t3Q3swCPhXq7j5KC3/qzR/e3VYyvhEErtNNf
	PSmmEO4HGm/ei/DBFJ79ae6bNKxCRQCyaWE8iHc0Z0zt03e1lDdPqFts5ikZPSYB
	ozHsohmvHJaBP+/qcq+WgnpLyIvDQ==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011064.outbound.protection.outlook.com [52.101.52.64])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jtwksmrhh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:53 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d3LVHAdVrvoKgw7R4Hu3co2ZpRy5FZnYSPF85KZuoVZdr02193XZjVg+UrsOTMPyQ0z/0VTcDjuRQhbxtzmjTxhZRC8q95SngArBRt6Ln2bOCGeayoPxBvb+0GhPaqU5PZXeibz3yGTNGbUH9MvmXF0svK+Y1cmGYlEjmltiEWC9/QW0d75HYvveOUABHl3krc6vAo/Mi/1giWllcPs3eUhqQ1EJymfwYPSd/wTU6+DXDVVyxreRB9Y9k+6vpkWhblIddMs2A+ewlEZwWJGoRK4pjTFtMYfJMXT0kw+OpCoEHxQZJmzkB6eiP8X21jhffddFq0mSE1drKwIafq5kKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5HHtfltF6NKJ7eNc3OJleVWmti82vK4O9SKeUyHqOus=;
 b=p//a1N5g2/Au6La6CD24yequxNzZ9zYoWVYeu9gjHiXjPi1jI9KA/Pk/fuc2E67vMNksaU3qS11lRWXY1C0GOma8w5B0xBVChDtADryXrlsHq6Cu0seQiZrmFTecbcPSl0l2XKkwVBIc6wrxAzLERXqk0+Xse00GKldOA1CUQbd1orWxIWKoBkq0eYVT/JolwQQ4e8hcBbVgXh7r8N9J5CWjp9hByNgYEJLdQIwqyQc3O9EFxGlAhDKodrcs2CO1qm2dTChjBzI/OHGLD7HLv/hK6D5RYIaoqiwCsnKeT1Ja2AgPVsZlAMKRbNbZNMVZ1XTfZ2cILordVBwK6unYqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5HHtfltF6NKJ7eNc3OJleVWmti82vK4O9SKeUyHqOus=;
 b=I9Zfm8Oh6EI381lcB7yYX8lWPwZvkpDvyAzZYlAKCn7r97XPv3DwwXBTfoW0DFzC4N3Swvq6njGq0b1zdSNGZF7JlnoKOiOcvJzNuZIwnBF5In6vWJbBhDDVYgzWlIWZOl4rR5CGQn20Im47Mfc+l9w0vfNlKGw3JJmZN1KfFr4=
Received: from MW4PR04CA0332.namprd04.prod.outlook.com (2603:10b6:303:8a::7)
 by MW5PR10MB5851.namprd10.prod.outlook.com (2603:10b6:303:19b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:49 +0000
Received: from PH7PEPF00000007.namprd04.prod.outlook.com
 (2603:10b6:303:8a:cafe::48) by MW4PR04CA0332.outlook.office365.com
 (2603:10b6:303:8a::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF00000007.mail.protection.outlook.com (10.167.243.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:49 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:30 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:30 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:30 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVb2787198;
	Mon, 28 Dec 2026 04:56:27 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:45 +0530
Subject: [PATCH v3 14/25] crypto: sa2ul - handle transform initialization
 failures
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-14-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=5763;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=NYL5HCaEfHsOHrfLwyUcFrOZMrqx1Cd4yW8GjLPFVoQ=;
 b=hVxDw7YwRdGmjtFcZew/lfiXsJOJnvhzvXr8oQUktLASAcUAxoXENPMtzG90faoLBzjQ6tFPw
 NTvhw4QcnCYAVx6ota6THG378CzrwXqfByvNfETyd8DzM5bZqzjDaSK
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000007:EE_|MW5PR10MB5851:EE_
X-MS-Office365-Filtering-Correlation-Id: 112a2a08-03b5-4338-c94b-08df64d145e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Gr46bgzV486WmpEIVWXvdfS/Gieqv/dXYUEjuIhWBA/3xAQHEFavQ4AxCAGo46m+FxsgtLFcOQhGvTgC7vrvoVu6i4iRdh2doV1qhs1gPc497OWQtFu+564MlPFcC7TyuDYTxoIZ/oaaUvilMPqaAVKp/QmEZFAO0bJPDFQ7CaAo+EUtA+qOX4RMdb6INdtwgsV8PAYjqj6A7H+BNSbo4OV10CWiP+ngp8qaoEefOjZhyFqBjpk0IpJiG412c9Zo1bfePOyswpscrteq+wf+a651wJMJ8dwTUjLa7CuS/+e+c/Ai3WEvndilW2+P3el/sqZC+v9YUsmjS3d+x35jsdWUfdkxYQRzrikdOck/SevVGkgqpgYrLmSrQXYtkNaMDoqDyqOWwU/LDg/Dax2+EIuj6hyscbVh7icqM8765PVlA1Fj6bdapxzdHfydkm2w1/Kf9k1NmS1vigEzQU7VLtPy3JYIWQwnFzpmdQsTml/Xcg5dIui4+Gfaq6F0zT+w4GmDhCz4bpd25aZZBQRl6YtjPkZrMhk9DI75fcq51xxDYR1lhSjSEjtL6TA+mJENmAPDmRSU1opO28BLnL7dMDH2c4C3dMVOSMHq4dRMpvu5XhtR8V53IqUsCaz3LsMDOPD0hD8gtZoQUaZfS+PE/XyC69oS5PwmgcwdLxAQQJNu0xaPYCd3kKI/Iclka3kqceJCsS80YzXqAup2TpDuRQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GNqOB+kZ4DYRU97QaL0CHgcqfkxLB+JuTE1M+71pF/HSlYFV25y2phgvcJitBofcRGp9dJCCRVX6iTYI+UkYOAmSTThf1JWHprsX1NRkmX6KUskfsX1kf2ETfdcVSItvoYG5hJUREWsuSL4MYJREGwgSGsi5B8cWRYLiK9wzaEf1jRC9tNrHumgzr6JnNjS8pG3WLV3XbBlD4Xcmuikp3KcZIjhxujGqCPi31xHVoNoneG5KJ9kJU6b8UlzoMoXiopYBSaVPNtlEBisG4ki0HLH0lnfCkBEtoCuczNJg8udeea28zI9BqOwx+v1krCmmy6YgeDiC2g9iUoK2JbvxVwHW4IA+TYMabXlGFQyzKUWKF95ck4APT4pA86NUu3jiTPZEIUIIXpsotc6IOsHYn7gYbyUmUsuX9wIMfnF6f7ys/2WCKPL71uv+Q8w1NjrK
X-Exchange-RoutingPolicyChecked:
	JfO0jadrZNxK6jA+BPBNbIkeDWF50KZncrxZxDXmRMfmWscY4yEJJyd8VXH1MhVd7DxT9/EX++rkfhJ7neXhEbuK+EhG3enhq6LNljifv7f6tk11J1giCG54/qse3Maghf8rB71qzxTXlJLLI49+b4sn1VH0CDqMXfGvcrRB+c5IIcIzckCqfl1opl/fwg4ll7vN7Fzz6hmmTTm+8zdCm4FPMLcapC5yb1bZelMNhUQXo+sDDgt+Uo7dX1KGm0EIIsbgNu8Wq7t7efzqSdFAnzJKUxYhEYkoRWRrdKQL6xeGSDQZZuSR5ZOWPBSeNjEjnJj19yjXBqZNcxVXmsnirA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:49.2760
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 112a2a08-03b5-4338-c94b-08df64d145e9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000007.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR10MB5851
X-Authority-Analysis: v=2.4 cv=P7KvFSAu c=1 sm=1 tr=0 ts=6b324075 cx=c_pps
 a=KRP2IWdqZ9jDnyY58Ngf7Q==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8
 a=a37CpUJfmVxH-a9DhhQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: yuYzC2vzodMWUBbRKF1ewxyE3AovJcZX
X-Proofpoint-GUID: yuYzC2vzodMWUBbRKF1ewxyE3AovJcZX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX3K++Qsvmv4wt
 IQo9AuNETIh03wCCC+hKJOhwOJRQvQWtXevCliUKM1Vqtht4qDbX7mbFSyXZ0x7qeuRAL6CSY3Y
 F9JThnYI71AsFjWPg8GUSsE4qmVmiIOtIvQTA9h7Bntuq8B8FGUQB+550OAoglrmn3C4iXgYFff
 hgs2rC9hpQ2uIQMFSi2UjTx+nO2CsWs5kdWPqj88N2q83PobfRRp/hDma2bHsyDGFsHW2ZGWo/I
 88lAFaT6kyJdisN0EUp/xII4DhwIeJtBs9gebKNFdZwCTLt0clxKAnWYbyNFruOwEG7RMkilXai
 Tv86biSATbLTP2h1N6Yq921lHZ4cMzBFfVjI/NTs+fLtAPxvNn9DcJ3Vln3GdkbFtcfqUF+MqVH
 u0y/Z6D4jg9KWSboD/9JN/E8R16I2JaNVgJUQBgXo/rLN2DsCzPb3yOYngZHS8WMHwfqnQAmk/j
 izZ8TtuKmQZMBS+3UhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXxz56fFcH3I5e
 13qaqRGACUlERIRPTTCKtHvwXQQo/6rrF3ZATAOS/y6Hwm/6d9+KQnYyVvAmQ2+tcJFu6tPBcT1
 thsQjVE29e9PRL4SDUT5IGiwKcL55RM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 bulkscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Stop initialization when security-context or fallback allocation fails,
and propagate hash setup errors instead of exposing a partial transform.

Unwind acquired fallback transforms and security contexts in reverse
order. Release the hash context on fallback allocation failure, and use
the hash teardown path when command-label setup fails.

Fixes: 7694b6ca649f ("crypto: sa2ul - Add crypto driver")
Fixes: 2dc53d004745 ("crypto: sa2ul - add sha1/sha256/sha512 support")
Fixes: d2c8ac187fc9 ("crypto: sa2ul - Add AEAD algorithm support")
Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 94 ++++++++++++++++++++++++++++++++------------------
 1 file changed, 61 insertions(+), 33 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 279665a59883..3ee1b7c3d633 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -769,16 +769,14 @@ static int sa_cipher_cra_init(struct crypto_skcipher *tfm)
 	if (ret)
 		return ret;
 	ret = sa_init_ctx_info(&ctx->dec, data);
-	if (ret) {
-		sa_free_ctx_info(&ctx->enc, data);
-		return ret;
-	}
+	if (ret)
+		goto ctx_dec_err;
 
 	child = crypto_alloc_skcipher(name, 0, CRYPTO_ALG_NEED_FALLBACK);
-
 	if (IS_ERR(child)) {
 		dev_err(sa_k3_dev, "Error allocating fallback algo %s\n", name);
-		return PTR_ERR(child);
+		ret = PTR_ERR(child);
+		goto alloc_err;
 	}
 
 	ctx->fallback.skcipher = child;
@@ -789,6 +787,11 @@ static int sa_cipher_cra_init(struct crypto_skcipher *tfm)
 		__func__, tfm, ctx->enc.sc_id, &ctx->enc.sc_phys,
 		ctx->dec.sc_id, &ctx->dec.sc_phys);
 	return 0;
+alloc_err:
+	sa_free_ctx_info(&ctx->dec, data);
+ctx_dec_err:
+	sa_free_ctx_info(&ctx->enc, data);
+	return ret;
 }
 
 static int sa_cipher_setkey(struct crypto_skcipher *tfm, const u8 *key,
@@ -1404,7 +1407,9 @@ static int sa_sha_cra_init_alg(struct crypto_tfm *tfm, const char *alg_base)
 		if (IS_ERR(ctx->fallback.ahash)) {
 			dev_err(ctx->dev_data->dev,
 				"Could not load fallback driver\n");
-			return PTR_ERR(ctx->fallback.ahash);
+			ret = PTR_ERR(ctx->fallback.ahash);
+			ctx->fallback.ahash = NULL;
+			goto err_free_ctx;
 		}
 	}
 
@@ -1417,6 +1422,25 @@ static int sa_sha_cra_init_alg(struct crypto_tfm *tfm, const char *alg_base)
 				 crypto_ahash_reqsize(ctx->fallback.ahash));
 
 	return 0;
+
+err_free_ctx:
+	sa_free_ctx_info(&ctx->enc, data);
+	return ret;
+}
+
+static void sa_sha_cra_exit(struct crypto_tfm *tfm)
+{
+	struct sa_tfm_ctx *ctx = crypto_tfm_ctx(tfm);
+	struct sa_crypto_data *data = dev_get_drvdata(sa_k3_dev);
+
+	dev_dbg(sa_k3_dev, "%s(0x%p) sc-ids(0x%x(%pad), 0x%x(%pad))\n",
+		__func__, tfm, ctx->enc.sc_id, &ctx->enc.sc_phys,
+		ctx->dec.sc_id, &ctx->dec.sc_phys);
+
+	crypto_free_ahash(ctx->fallback.ahash);
+
+	if (crypto_tfm_alg_type(tfm) == CRYPTO_ALG_TYPE_AHASH)
+		sa_free_ctx_info(&ctx->enc, data);
 }
 
 static int sa_sha_init(struct ahash_request *req)
@@ -1491,60 +1515,60 @@ static int sa_sha1_cra_init(struct crypto_tfm *tfm)
 {
 	struct algo_data ad = { 0 };
 	struct sa_tfm_ctx *ctx = crypto_tfm_ctx(tfm);
+	int ret = 0;
 
-	sa_sha_cra_init_alg(tfm, "sha1");
+	ret = sa_sha_cra_init_alg(tfm, "sha1");
+	if (ret)
+		return ret;
 
 	ad.hash_size = SHA1_DIGEST_SIZE;
 	ad.auth_ctrl = SA_AUTH_SW_CTRL_SHA1;
 
-	sa_sha_setup(ctx, &ad);
+	ret = sa_sha_setup(ctx, &ad);
+	if (ret)
+		sa_sha_cra_exit(tfm);
 
-	return 0;
+	return ret;
 }
 
 static int sa_sha256_cra_init(struct crypto_tfm *tfm)
 {
 	struct algo_data ad = { 0 };
 	struct sa_tfm_ctx *ctx = crypto_tfm_ctx(tfm);
+	int ret = 0;
 
-	sa_sha_cra_init_alg(tfm, "sha256");
+	ret = sa_sha_cra_init_alg(tfm, "sha256");
+	if (ret)
+		return ret;
 
 	ad.hash_size = SHA256_DIGEST_SIZE;
 	ad.auth_ctrl = SA_AUTH_SW_CTRL_SHA256;
 
-	sa_sha_setup(ctx, &ad);
+	ret = sa_sha_setup(ctx, &ad);
+	if (ret)
+		sa_sha_cra_exit(tfm);
 
-	return 0;
+	return ret;
 }
 
 static int sa_sha512_cra_init(struct crypto_tfm *tfm)
 {
 	struct algo_data ad = { 0 };
 	struct sa_tfm_ctx *ctx = crypto_tfm_ctx(tfm);
+	int ret = 0;
 
-	sa_sha_cra_init_alg(tfm, "sha512");
+	ret = sa_sha_cra_init_alg(tfm, "sha512");
+	if (ret)
+		return ret;
 
 	ad.hash_size = SHA512_DIGEST_SIZE;
 	ad.auth_ctrl = SA_AUTH_SW_CTRL_SHA512;
 
-	sa_sha_setup(ctx, &ad);
-
-	return 0;
-}
-
-static void sa_sha_cra_exit(struct crypto_tfm *tfm)
-{
-	struct sa_tfm_ctx *ctx = crypto_tfm_ctx(tfm);
-	struct sa_crypto_data *data = dev_get_drvdata(sa_k3_dev);
-
-	dev_dbg(sa_k3_dev, "%s(0x%p) sc-ids(0x%x(%pad), 0x%x(%pad))\n",
-		__func__, tfm, ctx->enc.sc_id, &ctx->enc.sc_phys,
-		ctx->dec.sc_id, &ctx->dec.sc_phys);
-
-	if (crypto_tfm_alg_type(tfm) == CRYPTO_ALG_TYPE_AHASH)
-		sa_free_ctx_info(&ctx->enc, data);
+	ret = sa_sha_setup(ctx, &ad);
+	if (ret)
+		sa_sha_cra_exit(tfm);
 
-	crypto_free_ahash(ctx->fallback.ahash);
+	return ret;
 }
 
 static void sa_aead_dma_in_callback(void *data)
@@ -1609,12 +1633,12 @@ static int sa_cra_init_aead(struct crypto_aead *tfm, const char *fallback)
 
 	ret = sa_init_ctx_info(&ctx->enc, data);
 	if (ret)
-		return ret;
+		goto err_free_fallback;
 
 	ret = sa_init_ctx_info(&ctx->dec, data);
 	if (ret) {
 		sa_free_ctx_info(&ctx->enc, data);
-		return ret;
+		goto err_free_fallback;
 	}
 
 	dev_dbg(sa_k3_dev, "%s(0x%p) sc-ids(0x%x(%pad), 0x%x(%pad))\n",
@@ -1622,6 +1646,10 @@ static int sa_cra_init_aead(struct crypto_aead *tfm, const char *fallback)
 		ctx->dec.sc_id, &ctx->dec.sc_phys);
 
 	return ret;
+
+err_free_fallback:
+	crypto_free_aead(ctx->fallback.aead);
+	return ret;
 }
 
 static int sa_cra_init_aead_sha1(struct crypto_aead *tfm)

-- 
2.43.0

