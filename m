Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329204;
	b=Tc8qBqOR/kOLa+OgAnKDEamBINBz2DoGZzhCCJfMYQdBsJjQEYuc5ZheU//vWcKFhxVZ
	 W6HEyIHBsI5YSZIT4ZYOm9jTfW+XriK4kDUwHczNnJe3R0xrjdcJB/Z0DH+fdf+itfeNo
	 eaDlnyc7ib6t8WBruyqZ1bpISUswHtfIXOQdvQoA67kCfkBmr9COq76pL+hJIwewoT4fz
	 QWKhe6oYqkgS2zarIY683bvyuk0hXW8A8TSEDxSCDLZ0EO6c8D8LU7FEHUN4kF6WhRMus
	 VV6fXdxBuooFz9jvDqBuz38zFP+G/MMfYD2zjpo+7ixblCMD0h040j1EQSTJi8eZkhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n3LwSutkaTATE0Qsi/OF+F+czsqg6syvMgu5QjTaQUU=;
	b=w6dFIh1mXjw3B3AC/mQ3c13YrLfOlw6A9xwkzDHM8Rt1ELtHpgQXMsLNt8QZnU5F9RoF
	 ZH+FJXmg/fkU1zKao6kwwin9yUnho2ngIc7OYYA/aFKPySz6maSDHslNFI6c7q858YlV1
	 Ofn6F0fi+rThuMEn7CutrA4iYaMp4mQXL8HEMWXvF/InSDLSkyMDYDmtaZd0a3g5pMtZz
	 7uVsHW88NJQHHGVuAvZLm6vrVkv1EYXrBgKhZNQl4esXeVqOSb55fyClB+m0N7/o6pPjF
	 Ci061j/T7G4Rx0GNut+oow88PDCjPftiDBrUZRuxNmsLP6aUp9CMsoSYMs7qnJEvxDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=pG5FZWOH;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=G1H6pVlo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64235606A31F;
	Tue, 15 Dec 2026 10:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64235606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=pG5FZWOH;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=G1H6pVlo
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5nMie4102923;
	Tue, 15 Dec 2026 04:06:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=n3LwSutkaTATE0Qsi/OF+F+czsqg6syvMgu5QjTaQ
	UU=; b=pG5FZWOHKLv+bpGHvPzHOLBNCz64P1LhBJOG+PP2gJEYkt2r/vmJsz3tB
	5nJzdsfnfzj8dMyB7gJCotAbII24MydlaguZTd3Gtqjt2HBk5vKG7CyIu1og5J6J
	p1EVsqOr1bH6eWJFvdw/UeMufYnmjJn8U1i8Hp81xaYx33K2HpgSJ3clUssUIMls
	Y0qt/4lIYEkMlIsdDTpgPP6IWYI5hXlq8IHSoOS39lPM0QT5fLzfcV5cOStYJptH
	mPQeie/G7Qj4wopfuy6JQymxB/GQsx2bWZzF9kv3loyaxiYVgZ7DtQD3J2Ybvi+r
	ZUUa7PG64TgRt5Gn/Z6W69KjzxDhA==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010040.outbound.protection.outlook.com [52.101.85.40])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7s7qn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 04:06:39 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LxTvEYtJ53ZuwvwIGI3z2W4P/iE0+vjXpklncjE1GBoXygHRYLLxjw5MHSjCrPHPTKpyg9juiVMspFCcnjm69Ws+cAaYBEFH64YJhmP3RH7N51gFArrCRqyCyQYLqBh7Agv2QpnPFyLmEvJP2KOGOsMjlEVzcusCofU28JqxibH6hSlU27lElu0jZjzqjIY3uMCdltR7GD5uaXtXP6P8xqeGD0pITafMAVhRZA/cnut1CjXVNJt3yBdsy+opsZVwdDllweVEytqxSFJhNchqovcBaUzrwZ3s3MYs6cx+o1dPiQUUBtwktVqylfIOiXDW+UOfTt7DReDDfHia2b6LrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n3LwSutkaTATE0Qsi/OF+F+czsqg6syvMgu5QjTaQUU=;
 b=x1ToGAqHDNCYFzo07UHRZZI2bYitGvE33u2svkPvl4HvrJYShIEfUflbKKynsncXJBCH2a/Q4fpBXnm4Y4gLWTx1QnekZq9bTocdmveGhgqvBeO5oUz6POefoBsmFP/OKWGxYYN0PQKonwUwjgD2VN1QDMqCU6p8OXYnujTe9fhy1NglKgFqOlR177P2p6/ah9hIIWtEeiETog46SUctw9uHgFZzhkY7cLYOO8FV05W41VvGC7442ysw/xrazQv1JRJtkkf0/EFjjdUa3kEMHnzEDfMD/UHo6GTWUu2dXzvT1j1NrttkNgqxXOOau/8Ieda/OAwsk7SP3d1lIiii2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=gondor.apana.org.au smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n3LwSutkaTATE0Qsi/OF+F+czsqg6syvMgu5QjTaQUU=;
 b=G1H6pVloCxYTehgm1He5/IrgrwkMK+0JLXXiLd7Nr48IAZI8gYgITvlrSjJ2QWY6uU+mfbqFTDhxLkAP+68KL6tmmU1ROPCudaYOQobvwN62IgreASvYEKzRBfGgSE5h+F1Pv40hSIghMVEdJKd9iSjCfIIO2f2X6ZwOb1u9GMM=
Received: from SJ0PR05CA0022.namprd05.prod.outlook.com (2603:10b6:a03:33b::27)
 by SJ0PR10MB4736.namprd10.prod.outlook.com (2603:10b6:a03:2d6::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 10:06:35 +0000
Received: from PH4PEPF0000B60B.namprd21.prod.outlook.com
 (2603:10b6:a03:33b:cafe::64) by SJ0PR05CA0022.outlook.office365.com
 (2603:10b6:a03:33b::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.4 via Frontend Transport; Tue, 15
 Dec 2026 10:06:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH4PEPF0000B60B.mail.protection.outlook.com (10.167.243.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Tue, 15 Dec 2026 10:06:34 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 04:06:12 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 04:06:12 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 04:06:12 -0600
Received: from pratham-Workstation-PC (pratham-workstation-pc.dhcp.ti.com [10.24.53.205])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFA6BFg1266912;
	Tue, 15 Dec 2026 04:06:11 -0600
From: T Pratham <t-pratham@ti.com>
To: T Pratham <t-pratham@ti.com>, Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>
CC: Sebin Francis <sebin.francis@ti.com>,
        Manorit Chawdhry
	<m-chawdhry@ti.com>,
        Vishal Mahaveer <vishalm@ti.com>, Praneeth Bajjuri
	<praneeth@ti.com>,
        <linux-crypto@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v12 2/2] crypto: ti - Add support for HMAC in DTHEv2 driver
Date: Tue, 15 Dec 2026 15:35:54 +0530
Message-ID: <20261215100554.3865990-3-t-pratham@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215100554.3865990-1-t-pratham@ti.com>
References: <20261215100554.3865990-1-t-pratham@ti.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60B:EE_|SJ0PR10MB4736:EE_
X-MS-Office365-Filtering-Correlation-Id: 60b1b67a-72f4-42d3-8af8-08df5a93197a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|56012099006|6133799003|18002099003|22082099003|261009223027099003|261026135527099003|261026121527099003|261102123227099003|261021121427099003|261026140227099003|261021135927099003|261022115727099003|261022113327099003|261021133027099003|261022105027099003|261022075727099003|261021123027099003|261009221227099003|261021130227099003|261026130827099003|261102130727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Z32ogrNV2YUP5JTTfXkgX/hRSg6K40lOvTfGeBYRF8BDJg1XjgzFeQJabAviCrabxkb+iqe0uXpch3YNvRDN+0a3S7iYQ0SoaP1ryBkHEB6kGxY5HV9qGYGpalOZOX5+0pAIDT9yDtlDWeCJncVwjxZquQpeyxTEaLJRf6ri5SnEWeS5ocDjcONEUR1R/vn52u0fiDxwGOv0r0q1dIlNKUEkVpejeA/NPI363cWUBlIdPl/5EWSjzTef6BpUtadMBWb4b5N/lPjWKobGzOVvjg0g66d2bIVoMxzBkLmSVlTgO7WuteaC7hJA0nyu9j5WSh4SEufwvbGySC+Rb643E+hdKZ/6Jcx86bZynaWJqVqgKCQB37cqxPLd6VQenIaz8mFeqFReNNde42+7TSMLn8CqAkmb6yL+8oocaV3xW7rRb3Gi/Rh8heBEDtONaTZEaxpIOYCP5ONzErspW7fNwrxvK/wKoViX+lo7e7yaFndiiWIDoJS0Bp9J1IGiP12oOFuJ5WJoWWL/NV7LNmACy8cxCdNLinQs272695gUQ4gzlxeDzSEyIBRDmDQ7Uq8z+sX0iZLcll6/SdemMSqh1FKyl0qc6wQW/hCVqvFuX/IFAED4drPROtOBg15VWyg3nQuIeYNb9nih/+mvPtQQbZNPeSubHyeL/trtGrCHynMW23lkiCWPUL0EXAI9VImWqbAKl+2DbOPFKeiFUTBrrA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(56012099006)(6133799003)(18002099003)(22082099003)(261009223027099003)(261026135527099003)(261026121527099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021135927099003)(261022115727099003)(261022113327099003)(261021133027099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009221227099003)(261021130227099003)(261026130827099003)(261102130727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	asb+qjJ2scvy0quuC8tUnRmHXAbj8nXFAU0M2+xfGTnNEfYE8QxN06QYAIHTpmOhg81EvJn72C2yAKSnWGMlIv3ltBRajtid6/PP5fDsIeCIn+gd++jDbG3bXjksCw8TSoZIvF9jlEnf23aEUEuhdzQJCCyTHbk1Af0ZKWL7/b7LLLM5CfxSeFKPuc6uoYEhpDWlIYXCmg19BH3gi9wJ5ddseVFVFe92j54S3uHbYU6IqSNPaE5Pvw33QThxWDyfemjWCx9e4gba/cP5igY0DhH5o2/yu+SSE4BzPPcGb2nwqcXfb/SqnxkpXQ38LwFt59HPM7vQrV7Nvj8fcJvEU+3RIA/9GQQHq4DZhwBN4MhiMYZxjJtCF93Zb2vsLk+aigvUywWA1sh9JaeWP7U82EweonSv7iSRv/lLZV5yPOgUwsUum+ywBEIJe5xQx8Fo
X-Exchange-RoutingPolicyChecked:
	njbKjQtE1LNGia38mptvZpOsMdDi3C6CIrRj9RGV/I8d+UQWU11QVeOeDqW5eVK0V5+5/JBAZhyLhhDyZTnxJO8yjgK5N+fzsybo/Dl1Wyz2v5QcjpQHxZsRu2xTbWfGdgQOEFASMF7xnvoEpGAfrL3ULVlY5xrGON3ifQ0wb9e+YoalSi+vF1rELGBIdcypiBgoiqnsH9/e2eGbR2Gz0viYNeHyl8VlSat6CRe9CEw/ltvm+0vlTGorNXqzzT7tbZ2UjuWhJsDVdasTvDdrHqpzLld3kY6UbAe22cnG8gvxhTqDoLskkpsjVpe3mcZk49wkNhSDPbhhVtDlDT4pag==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:06:34.3026
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 60b1b67a-72f4-42d3-8af8-08df5a93197a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4736
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXwbUxDtfFe6y7
 Ggsq0RDzF4Ehsoz4Ua8ynBqsHnM8i+840+sab1fiPJcP8d4Hovw9hicP9FlijK0i6dvOkj3lDxQ
 fCXHm/09qmbDZtQcIyNMjjK+vfN70/OLEXriBZjh3579thyvkdgplxxdL1DfVB7ODP4OihSVCFz
 mEzwXOhZ/gbx5L78ZOGf/aFOABaBqvRAFFeJPOyJSoA91GOqYhweBQw9N03jg8ouc6uS3PKhbZV
 CEQX8ycU+VMW5tGBGuEImYGrbRvcJNg9efyO/dvkg6mSKrf1j5Plpo8A/qWOrF+CZFAbaHjF3ev
 eFnrFn1hOxB7RquSftm8Mz7HNM85c2U7SO3Tujphwir3j2Tw4rdbgigsytw1Zi5fExgK+VVV9pD
 PFUuMIMqVfGhJLOxbHKqcElmRBQ4gg==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b21112f cx=c_pps
 a=G4czNpscrl+lNx4D7BJ0lA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=UtUZg0ZapEtlTN-WgSsA:9
X-Proofpoint-GUID: C2dHQVUCY5Uzs8FOEHcN8wAcbKr3NpI5
X-Proofpoint-ORIG-GUID: C2dHQVUCY5Uzs8FOEHcN8wAcbKr3NpI5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX/V9vghvYzwvZ
 qFwYzS4/ZfyW+wn5+PMzlCAQRrAgCX0wEVygyyVF3I7p51BZp/JTAX71xR3NADm9oZwTh1hDSYx
 t4fWlLSXQFgj19lN8Yx3RXKI4Nn2MtI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 adultscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150040

Add support for HMAC-SHA512/384/256/224 algorithms in the hashing engine
driver of the DTHEv2 hardware cryptographic engine.

Signed-off-by: T Pratham <t-pratham@ti.com>
---
 drivers/crypto/ti/Kconfig         |   1 +
 drivers/crypto/ti/dthev2-common.h |  23 +-
 drivers/crypto/ti/dthev2-hash.c   | 356 +++++++++++++++++++++++++++++-
 3 files changed, 371 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/ti/Kconfig b/drivers/crypto/ti/Kconfig
index 90af2c7cb1c55..200728b919fca 100644
--- a/drivers/crypto/ti/Kconfig
+++ b/drivers/crypto/ti/Kconfig
@@ -12,6 +12,7 @@ config CRYPTO_DEV_TI_DTHEV2
 	select CRYPTO_CCM
 	select CRYPTO_SHA256
 	select CRYPTO_SHA512
+	select CRYPTO_HMAC
 	select SG_SPLIT
 	help
 	  This enables support for the TI DTHE V2 hw cryptography engine
diff --git a/drivers/crypto/ti/dthev2-common.h b/drivers/crypto/ti/dthev2-common.h
index dbf403af44203..5dc17cd2ffc2f 100644
--- a/drivers/crypto/ti/dthev2-common.h
+++ b/drivers/crypto/ti/dthev2-common.h
@@ -32,10 +32,15 @@
 #define DTHE_DMA_TIMEOUT_MS	2000
 #define DTHE_POLL_TIMEOUT_INTERVAL	(10 * USEC_PER_MSEC)
 /*
- * Size of largest possible key (of all algorithms) to be stored in dthe_aes_tfm_ctx
+ * Size of largest possible AES key to be stored in dthe_aes_tfm_ctx
  * This is currently the keysize of XTS-AES-256 which is 512 bits (64 bytes)
  */
-#define DTHE_MAX_KEYSIZE	(AES_MAX_KEY_SIZE * 2)
+#define DTHE_MAX_AES_KEYSIZE	(AES_MAX_KEY_SIZE * 2)
+/*
+ * Size of largest possible HMAC key to be stored in dthe_hash_tfm_ctx
+ * This is currently the keysize of HMAC-SHA512 which is 1024 bits (128 bytes)
+ */
+#define DTHE_MAX_HMAC_KEYSIZE	(SHA512_BLOCK_SIZE)
 
 enum dthe_hash_alg_sel {
 	DTHE_HASH_MD5		= 0,
@@ -112,7 +117,7 @@ struct dthe_aes_tfm_ctx {
 	struct device *dev;
 	unsigned int keylen;
 	unsigned int authsize;
-	u32 key[DTHE_MAX_KEYSIZE / sizeof(u32)];
+	u32 key[DTHE_MAX_AES_KEYSIZE / sizeof(u32)];
 	enum dthe_aes_mode aes_mode;
 	union {
 		struct crypto_sync_aead *aead_fb;
@@ -147,11 +152,23 @@ struct dthe_aes_req_ctx {
  * @dev: Device this transform is bound to.
  * @hash_mode: Hashing Engine mode
  * @idigest_size: intermediate digest size in bytes of the hash algorithm selected
+ * @keylen: Key length for HMAC algorithms
+ * @key: Buffer storing the raw HMAC key
+ * @istate: buffer to store the HMAC inner digest/ipad, in hardware register format
+ * @ostate: buffer to store the HMAC outer digest/opad, in hardware register
  */
 struct dthe_hash_tfm_ctx {
 	struct device *dev;
 	enum dthe_hash_alg_sel hash_mode;
 	unsigned int idigest_size;
+	unsigned int keylen;
+	union {
+		u32 key[DTHE_MAX_HMAC_KEYSIZE / sizeof(u32)];
+		struct {
+			u32 istate[SHA512_DIGEST_SIZE / sizeof(u32)];
+			u32 ostate[SHA512_DIGEST_SIZE / sizeof(u32)];
+		};
+	};
 };
 
 /**
diff --git a/drivers/crypto/ti/dthev2-hash.c b/drivers/crypto/ti/dthev2-hash.c
index 55d01c9b96a6c..b75214fb47715 100644
--- a/drivers/crypto/ti/dthev2-hash.c
+++ b/drivers/crypto/ti/dthev2-hash.c
@@ -23,6 +23,7 @@
 /* Registers */
 
 #define DTHE_P_HASH_BASE		0x5000
+#define DTHE_P_HASH512_ODIGEST_A	0x0200
 #define DTHE_P_HASH512_IDIGEST_A	0x0240
 #define DTHE_P_HASH512_DIGEST_COUNT	0x0280
 #define DTHE_P_HASH512_MODE		0x0284
@@ -45,6 +46,12 @@
 
 #define DTHE_HASH_MODE_USE_ALG_CONST		BIT(3)
 #define DTHE_HASH_MODE_CLOSE_HASH		BIT(4)
+#define DTHE_HASH_MODE_HMAC_KEY_PROCESSING	BIT(5)
+#define DTHE_HASH_MODE_HMAC_OUTER_HASH		BIT(7)
+
+/* Misc */
+#define DTHE_HMAC_SHA512_MAX_KEYSIZE		(SHA512_BLOCK_SIZE)
+#define DTHE_HMAC_SHA256_MAX_KEYSIZE		(SHA256_BLOCK_SIZE)
 
 /* Size of the exported state: hash state + byte count. */
 #define DTHE_SHA256_STATESIZE	(SHA256_DIGEST_SIZE + sizeof(u64))
@@ -54,12 +61,13 @@ static_assert(offsetof(struct __sha256_ctx, buf) == DTHE_SHA256_STATESIZE);
 static_assert(offsetof(struct __sha512_ctx, buf) == DTHE_SHA512_STATESIZE);
 
 /* rctx flag bitfields */
-#define DTHE_HASH_FLAG_OP		BIT(0)
-#define DTHE_HASH_FLAG_IDIGEST_AVAIL	BIT(1)
+#define DTHE_HASH_FLAG_OP		GENMASK(1, 0)
+#define DTHE_HASH_FLAG_IDIGEST_AVAIL	BIT(2)
 
 enum dthe_hash_op {
 	DTHE_HASH_OP_UPDATE = 0,
 	DTHE_HASH_OP_FINUP  = 1,
+	DTHE_HASH_OP_KEY_PREPROCESS = 2,
 };
 
 static inline bool dthe_hash_has_flag(struct dthe_hash_req_ctx *rctx, u8 flag)
@@ -234,6 +242,7 @@ static int dthe_hash_run_dma(struct ahash_request *req, struct sg_table *src, si
 	enum dma_data_direction src_dir = DMA_TO_DEVICE;
 	u32 hash_mode;
 	int ds = crypto_ahash_digestsize(tfm);
+	bool is_hmac = (ctx->keylen > 0);
 	int ret = 0;
 	u32 *dst;
 	u32 dst_len;
@@ -277,8 +286,17 @@ static int dthe_hash_run_dma(struct ahash_request *req, struct sg_table *src, si
 
 	hash_mode = ctx->hash_mode;
 
-	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_FINUP))
+	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_FINUP)) {
 		hash_mode |= DTHE_HASH_MODE_CLOSE_HASH;
+		if (is_hmac) {
+			hash_mode |= DTHE_HASH_MODE_HMAC_OUTER_HASH;
+			for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
+				writel_relaxed(ctx->ostate[i],
+					       sha_base_reg +
+					       DTHE_P_HASH512_ODIGEST_A +
+					       (DTHE_REG_SIZE * i));
+		}
+	}
 
 	if (dthe_hash_has_flag(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL)) {
 		for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
@@ -289,6 +307,14 @@ static int dthe_hash_run_dma(struct ahash_request *req, struct sg_table *src, si
 
 		writel_relaxed(rctx->digestcnt[0],
 			       sha_base_reg + DTHE_P_HASH512_DIGEST_COUNT);
+	} else if (is_hmac) {
+		for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
+			writel_relaxed(ctx->istate[i],
+				       sha_base_reg +
+				       DTHE_P_HASH512_IDIGEST_A +
+				       (DTHE_REG_SIZE * i));
+		writel_relaxed(rctx->digestcnt[0],
+			       sha_base_reg + DTHE_P_HASH512_DIGEST_COUNT);
 	} else {
 		hash_mode |= DTHE_HASH_MODE_USE_ALG_CONST;
 	}
@@ -347,6 +373,55 @@ static int dthe_hash_run_dma(struct ahash_request *req, struct sg_table *src, si
 	return ret;
 }
 
+static int dthe_hmac_run_key_preprocess(struct crypto_ahash *tfm, struct dthe_hash_req_ctx *rctx)
+{
+	struct dthe_data *dev_data = rctx->dev_data;
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	u32 hash_mode = ctx->hash_mode | DTHE_HASH_MODE_HMAC_KEY_PROCESSING;
+	void __iomem *sha_base_reg = dev_data->regs + DTHE_P_HASH_BASE;
+	u32 hash_sysconfig_val = DTHE_HASH_SYSCONFIG_INT_EN;
+	u32 hash_irqenable_val = DTHE_HASH_IRQENABLE_EN_ALL;
+	u32 _status;
+	int ret;
+
+	writel_relaxed(hash_sysconfig_val, sha_base_reg + DTHE_P_HASH_SYSCONFIG);
+	writel_relaxed(hash_irqenable_val, sha_base_reg + DTHE_P_HASH_IRQENABLE);
+
+	for (int i = 0; i < (ctx->keylen / 2) / sizeof(u32); ++i)
+		writel_relaxed(ctx->key[i], sha_base_reg +
+			       DTHE_P_HASH512_ODIGEST_A +
+			       (DTHE_REG_SIZE * i));
+	for (int i = 0; i < (ctx->keylen / 2) / sizeof(u32); ++i)
+		writel_relaxed(ctx->key[i + (ctx->keylen / 2) / sizeof(u32)],
+			       sha_base_reg +
+			       DTHE_P_HASH512_IDIGEST_A +
+			       (DTHE_REG_SIZE * i));
+	writel_relaxed(hash_mode, sha_base_reg + DTHE_P_HASH512_MODE);
+	writel_relaxed(0, sha_base_reg + DTHE_P_HASH512_LENGTH);
+
+	ret = readl_relaxed_poll_timeout(sha_base_reg + DTHE_P_HASH_IRQSTATUS, _status,
+					 (_status & DTHE_HASH_IRQSTATUS_OP_READY),
+					 10, DTHE_POLL_TIMEOUT_INTERVAL);
+
+	/* Read into ctx buffers only when poll is not timed out */
+	if (!ret) {
+		for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
+			ctx->istate[i] = readl_relaxed(sha_base_reg +
+						       DTHE_P_HASH512_IDIGEST_A +
+						       (DTHE_REG_SIZE * i));
+
+		for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
+			ctx->ostate[i] = readl_relaxed(sha_base_reg +
+						       DTHE_P_HASH512_ODIGEST_A +
+						       (DTHE_REG_SIZE * i));
+	}
+
+	/* Need to read this to trigger completion */
+	rctx->digestcnt[0] = readl_relaxed(sha_base_reg + DTHE_P_HASH512_DIGEST_COUNT);
+
+	return ret;
+}
+
 static int dthe_hash_run(struct crypto_engine *engine, void *areq)
 {
 	struct ahash_request *req = container_of(areq, struct ahash_request, base);
@@ -365,6 +440,11 @@ static int dthe_hash_run(struct crypto_engine *engine, void *areq)
 	u8 *pad_buf = rctx->padding;
 	int ret = 0;
 
+	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_KEY_PREPROCESS)) {
+		ret = dthe_hmac_run_key_preprocess(tfm, rctx);
+		goto hash_buf_all;
+	}
+
 	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_UPDATE)) {
 		len_to_buffer = tot_len % bs;
 		len_to_process = tot_len - len_to_buffer;
@@ -516,6 +596,8 @@ static int dthe_hash_export(struct ahash_request *req, void *out)
 
 	if (dthe_hash_has_flag(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL))
 		dthe_hash_state_to_sw(ctx, rctx->idigest, out);
+	else if (ctx->keylen > 0)
+		dthe_hash_state_to_sw(ctx, ctx->istate, out);
 	else
 		memcpy(out, dthe_hash_get_init_state(ctx), ctx->idigest_size);
 
@@ -534,6 +616,7 @@ static int dthe_hash_import(struct ahash_request *req, const void *in)
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	unsigned int bs = crypto_ahash_blocksize(tfm);
+	unsigned int freshcnt = ctx->keylen > 0 ? bs : 0;
 	union {
 		const u8 *u8;
 		const u64 *u64;
@@ -541,17 +624,25 @@ static int dthe_hash_import(struct ahash_request *req, const void *in)
 
 	p.u8 += ctx->idigest_size;
 	rctx->digestcnt[0] = get_unaligned(p.u64++);
+	rctx->digestcnt[1] = 0;
 
 	if (ctx->idigest_size == SHA512_DIGEST_SIZE)
 		rctx->digestcnt[1] = get_unaligned(p.u64);
 
-	if (rctx->digestcnt[0] % bs)
+	if ((!rctx->digestcnt[1] && rctx->digestcnt[0] < freshcnt) ||
+	    rctx->digestcnt[0] % bs)
 		return -EINVAL;
 
 	rctx->flags = 0;
 
-	if (rctx->digestcnt[0] == 0 && rctx->digestcnt[1] == 0)
+	if (rctx->digestcnt[0] == freshcnt && rctx->digestcnt[1] == 0) {
+		if (ctx->keylen > 0) {
+			dthe_hash_state_from_sw(ctx, in, rctx->idigest);
+			if (memcmp(rctx->idigest, ctx->istate, ctx->idigest_size))
+				return -EINVAL;
+		}
 		return 0;
+	}
 
 	dthe_hash_state_from_sw(ctx, in, rctx->idigest);
 	dthe_hash_flag_set(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL);
@@ -561,10 +652,12 @@ static int dthe_hash_import(struct ahash_request *req, const void *in)
 
 static int dthe_hash_init(struct ahash_request *req)
 {
+	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 
 	rctx->flags = 0;
-	rctx->digestcnt[0] = 0;
+	rctx->digestcnt[0] = (ctx->keylen > 0) ? crypto_ahash_blocksize(tfm) : 0;
 	rctx->digestcnt[1] = 0;
 
 	return 0;
@@ -667,6 +760,125 @@ static int dthe_hash_digest(struct ahash_request *req)
 	return dthe_hash_finup(req);
 }
 
+static int dthe_hmac_preparekey_hw(struct crypto_ahash *tfm)
+{
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	struct dthe_hash_req_ctx *rctx;
+	struct ahash_request *req;
+	DECLARE_CRYPTO_WAIT(wait);
+	int ret;
+
+	might_sleep();
+
+	/* Send key preprocessing to hardware through a dummy request */
+	req = ahash_request_alloc(tfm, GFP_KERNEL);
+	if (!req)
+		return -ENOMEM;
+
+	ahash_request_set_callback(req, CRYPTO_TFM_REQ_MAY_BACKLOG |
+				   CRYPTO_TFM_REQ_MAY_SLEEP,
+				   crypto_req_done, &wait);
+	ahash_request_set_crypt(req, NULL, NULL, 0);
+
+	rctx = ahash_request_ctx_dma(req);
+	rctx->flags = 0;
+	rctx->digestcnt[0] = 0;
+	rctx->digestcnt[1] = 0;
+	dthe_hash_flag_set_op(rctx, DTHE_HASH_OP_KEY_PREPROCESS);
+
+	ret = dthe_hash_transfer_to_engine(ctx, req);
+	ret = crypto_wait_req(ret, &wait);
+
+	ahash_request_free(req);
+	return ret;
+}
+
+static void dthe_hmac_preparekey_sw(struct dthe_hash_tfm_ctx *ctx)
+{
+	const u8 *key = (const u8 *)ctx->key;
+	union {
+		struct hmac_sha224_key sha224;
+		struct hmac_sha256_key sha256;
+		struct hmac_sha384_key sha384;
+		struct hmac_sha512_key sha512;
+	} k;
+	const void *istate = NULL;
+	const void *ostate = NULL;
+
+	switch (ctx->hash_mode) {
+	case DTHE_HASH_SHA224:
+		hmac_sha224_preparekey(&k.sha224, key, ctx->keylen);
+		istate = &k.sha224.key.istate;
+		ostate = &k.sha224.key.ostate;
+		break;
+	case DTHE_HASH_SHA256:
+		hmac_sha256_preparekey(&k.sha256, key, ctx->keylen);
+		istate = &k.sha256.key.istate;
+		ostate = &k.sha256.key.ostate;
+		break;
+	case DTHE_HASH_SHA384:
+		hmac_sha384_preparekey(&k.sha384, key, ctx->keylen);
+		istate = &k.sha384.key.istate;
+		ostate = &k.sha384.key.ostate;
+		break;
+	case DTHE_HASH_SHA512:
+		hmac_sha512_preparekey(&k.sha512, key, ctx->keylen);
+		istate = &k.sha512.key.istate;
+		ostate = &k.sha512.key.ostate;
+		break;
+	default:
+		break;
+	}
+
+	dthe_hash_state_from_sw(ctx, istate, ctx->istate);
+	dthe_hash_state_from_sw(ctx, ostate, ctx->ostate);
+
+	memzero_explicit(&k, sizeof(k));
+}
+
+static int dthe_hmac_setkey(struct crypto_ahash *tfm, const u8 *key,
+			    unsigned int keylen)
+{
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	u8 *k = (u8 *)ctx->key;
+	unsigned int max_keysize;
+
+	memzero_explicit(ctx->key, sizeof(ctx->key));
+	ctx->keylen = 0;
+
+	switch (ctx->hash_mode) {
+	case DTHE_HASH_SHA512:
+	case DTHE_HASH_SHA384:
+		max_keysize = DTHE_HMAC_SHA512_MAX_KEYSIZE;
+		break;
+	case DTHE_HASH_SHA256:
+	case DTHE_HASH_SHA224:
+		max_keysize = DTHE_HMAC_SHA256_MAX_KEYSIZE;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (keylen <= max_keysize)
+		memcpy(k, key, keylen);
+	else if (ctx->hash_mode == DTHE_HASH_SHA512)
+		sha512(key, keylen, k);
+	else if (ctx->hash_mode == DTHE_HASH_SHA384)
+		sha384(key, keylen, k);
+	else if (ctx->hash_mode == DTHE_HASH_SHA256)
+		sha256(key, keylen, k);
+	else
+		sha224(key, keylen, k);
+
+	ctx->keylen = max_keysize;
+
+	/* Unlikely, but fallback to sw for key prep if hw fails */
+	if (unlikely(dthe_hmac_preparekey_hw(tfm)))
+		dthe_hmac_preparekey_sw(ctx);
+
+	return 0;
+}
+
 static struct ahash_engine_alg hash_algs[] = {
 	{
 		.base.init_tfm	= dthe_hash_init_tfm,
@@ -796,6 +1008,138 @@ static struct ahash_engine_alg hash_algs[] = {
 		},
 		.op.do_one_request = dthe_hash_run,
 	},
+	{
+		.base.init_tfm	= dthe_hash_init_tfm,
+		.base.exit_tfm	= dthe_hash_exit_tfm,
+		.base.init	= dthe_hash_init,
+		.base.update	= dthe_hash_update,
+		.base.final	= dthe_hash_final,
+		.base.finup	= dthe_hash_finup,
+		.base.digest	= dthe_hash_digest,
+		.base.export	= dthe_hash_export,
+		.base.import	= dthe_hash_import,
+		.base.setkey	= dthe_hmac_setkey,
+		.base.halg	= {
+			.digestsize = SHA512_DIGEST_SIZE,
+			.statesize = DTHE_SHA512_STATESIZE,
+			.base = {
+				.cra_name	 = "hmac(sha512)",
+				.cra_driver_name = "hmac-sha512-dthev2",
+				.cra_priority	 = 299,
+				.cra_flags	 = CRYPTO_ALG_TYPE_AHASH |
+						   CRYPTO_ALG_ASYNC |
+						   CRYPTO_ALG_NEED_FALLBACK |
+						   CRYPTO_ALG_KERN_DRIVER_ONLY |
+						   CRYPTO_ALG_ALLOCATES_MEMORY |
+						   CRYPTO_AHASH_ALG_BLOCK_ONLY,
+				.cra_blocksize	 = SHA512_BLOCK_SIZE,
+				.cra_ctxsize	 = sizeof(struct dthe_hash_tfm_ctx),
+				.cra_reqsize	 = sizeof(struct dthe_hash_req_ctx) +
+						   CRYPTO_DMA_PADDING,
+				.cra_module	 = THIS_MODULE,
+			}
+		},
+		.op.do_one_request = dthe_hash_run,
+	},
+	{
+		.base.init_tfm	= dthe_hash_init_tfm,
+		.base.exit_tfm	= dthe_hash_exit_tfm,
+		.base.init	= dthe_hash_init,
+		.base.update	= dthe_hash_update,
+		.base.final	= dthe_hash_final,
+		.base.finup	= dthe_hash_finup,
+		.base.digest	= dthe_hash_digest,
+		.base.export	= dthe_hash_export,
+		.base.import	= dthe_hash_import,
+		.base.setkey	= dthe_hmac_setkey,
+		.base.halg	= {
+			.digestsize = SHA384_DIGEST_SIZE,
+			.statesize = DTHE_SHA512_STATESIZE,
+			.base = {
+				.cra_name	 = "hmac(sha384)",
+				.cra_driver_name = "hmac-sha384-dthev2",
+				.cra_priority	 = 299,
+				.cra_flags	 = CRYPTO_ALG_TYPE_AHASH |
+						   CRYPTO_ALG_ASYNC |
+						   CRYPTO_ALG_NEED_FALLBACK |
+						   CRYPTO_ALG_KERN_DRIVER_ONLY |
+						   CRYPTO_ALG_ALLOCATES_MEMORY |
+						   CRYPTO_AHASH_ALG_BLOCK_ONLY,
+				.cra_blocksize	 = SHA384_BLOCK_SIZE,
+				.cra_ctxsize	 = sizeof(struct dthe_hash_tfm_ctx),
+				.cra_reqsize	 = sizeof(struct dthe_hash_req_ctx) +
+						   CRYPTO_DMA_PADDING,
+				.cra_module	 = THIS_MODULE,
+			}
+		},
+		.op.do_one_request = dthe_hash_run,
+	},
+	{
+		.base.init_tfm	= dthe_hash_init_tfm,
+		.base.exit_tfm	= dthe_hash_exit_tfm,
+		.base.init	= dthe_hash_init,
+		.base.update	= dthe_hash_update,
+		.base.final	= dthe_hash_final,
+		.base.finup	= dthe_hash_finup,
+		.base.digest	= dthe_hash_digest,
+		.base.export	= dthe_hash_export,
+		.base.import	= dthe_hash_import,
+		.base.setkey	= dthe_hmac_setkey,
+		.base.halg	= {
+			.digestsize = SHA256_DIGEST_SIZE,
+			.statesize = DTHE_SHA256_STATESIZE,
+			.base = {
+				.cra_name	 = "hmac(sha256)",
+				.cra_driver_name = "hmac-sha256-dthev2",
+				.cra_priority	 = 299,
+				.cra_flags	 = CRYPTO_ALG_TYPE_AHASH |
+						   CRYPTO_ALG_ASYNC |
+						   CRYPTO_ALG_NEED_FALLBACK |
+						   CRYPTO_ALG_KERN_DRIVER_ONLY |
+						   CRYPTO_ALG_ALLOCATES_MEMORY |
+						   CRYPTO_AHASH_ALG_BLOCK_ONLY,
+				.cra_blocksize	 = SHA256_BLOCK_SIZE,
+				.cra_ctxsize	 = sizeof(struct dthe_hash_tfm_ctx),
+				.cra_reqsize	 = sizeof(struct dthe_hash_req_ctx) +
+						   CRYPTO_DMA_PADDING,
+				.cra_module	 = THIS_MODULE,
+			}
+		},
+		.op.do_one_request = dthe_hash_run,
+	},
+	{
+		.base.init_tfm	= dthe_hash_init_tfm,
+		.base.exit_tfm	= dthe_hash_exit_tfm,
+		.base.init	= dthe_hash_init,
+		.base.update	= dthe_hash_update,
+		.base.final	= dthe_hash_final,
+		.base.finup	= dthe_hash_finup,
+		.base.digest	= dthe_hash_digest,
+		.base.export	= dthe_hash_export,
+		.base.import	= dthe_hash_import,
+		.base.setkey	= dthe_hmac_setkey,
+		.base.halg	= {
+			.digestsize = SHA224_DIGEST_SIZE,
+			.statesize = DTHE_SHA256_STATESIZE,
+			.base = {
+				.cra_name	 = "hmac(sha224)",
+				.cra_driver_name = "hmac-sha224-dthev2",
+				.cra_priority	 = 299,
+				.cra_flags	 = CRYPTO_ALG_TYPE_AHASH |
+						   CRYPTO_ALG_ASYNC |
+						   CRYPTO_ALG_NEED_FALLBACK |
+						   CRYPTO_ALG_KERN_DRIVER_ONLY |
+						   CRYPTO_ALG_ALLOCATES_MEMORY |
+						   CRYPTO_AHASH_ALG_BLOCK_ONLY,
+				.cra_blocksize	 = SHA224_BLOCK_SIZE,
+				.cra_ctxsize	 = sizeof(struct dthe_hash_tfm_ctx),
+				.cra_reqsize	 = sizeof(struct dthe_hash_req_ctx) +
+						   CRYPTO_DMA_PADDING,
+				.cra_module	 = THIS_MODULE,
+			}
+		},
+		.op.do_one_request = dthe_hash_run,
+	},
 };
 
 int dthe_register_hash_algs(void)
-- 
2.34.1

