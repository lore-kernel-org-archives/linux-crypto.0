Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329204;
	b=EiHoMiMq9xzA3SP1YUbq1VDkMrwKQlYLfSAkuQ43xTy50r6IN+lkOWjYpUBYBdPsZO+q
	 9jHnskZnbmdn6jrIL9Tjl8qzGF6GnPGlmISZqIgEDUi2tCmE7kdjGym0oB3jXOyP9SrVv
	 qzv0542MQPi70Md/7w4K/hGa7iJOmFAio7g7QIv4Af3IUjKC/7srj4JBvkrjyYhoueZ/u
	 ciFnZxwfo9mXhFFBEJcazL0ituqNP91M+7qdN0uQ34FkqpkgwzXO6Lf2Uc2liiMhZzGjH
	 rsWErdugZCtxOvxh8WTsOQTboG7UcM+MJGoQf7kgM8pMcKDp1INU/RXLriZrPGK5sBQ==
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
	bh=pY7gJbJw+gjOq8a32obLbi9dBYiBorRuS/juGpoC0zk=;
	b=i/ZH8z5KEe2PQWBrFlrue0tB0oEmM/xZeNUCL5aZG+gHDvyqE3dxUYAkaAFFK3HAeBl4
	 xm1pHgtwB+rZw2oe5Z19zJLA9P39e7ZS6SVFSGICs+n06O7gCvmUncXiVV60eytuq5xgs
	 7KULLPWPW+y9e5uH8gL89RNLR9sAQg/ucuMPNNjyJIsH06g+Ld/MNSxoGBIV9Mr7/Rqfg
	 CoBcmAb8w0PVzNRC7+QCSlO92wPkJzA6+nSqKjfqWTam3KrcnsPDh7k9L0yyFwY8XB/nR
	 mth/cPU7ZRclymNg2/rAGV0wEUG46ky+m/w+JtDZF62flh6Tt7d+xgLhTnom4eNzaeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kYIVrTip;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ExPkOsIE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64157606A31D;
	Tue, 15 Dec 2026 10:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64157606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kYIVrTip;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ExPkOsIE
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5nQB64103076;
	Tue, 15 Dec 2026 04:06:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=pY7gJbJw+gjOq8a32obLbi9dBYiBorRuS/juGpoC0
	zk=; b=kYIVrTiplM/Wwi/mf+965TlXThgVC+rODrUsrf7yDaXZLxyT0CJeopwSJ
	vknijawA7TSmlrSu6UjceEWdcBgE6yDyL2oa1+MgSbhpamtigQAFftBYquR3ZtW8
	3xosXtYytLhV4rxYDG1KKlPrOkX2GqCot2j7l8jRewuniHUxTSYpAaW/WYvpwApo
	YCQ0QI6Q9B1kfmBaLuhQfZsTUOjrilhsUucnGx97F/rcfJZH9xebzLRcz5XUmoCc
	coIO08Wzhd4LeDUxiCmsxn7njiwiaNwJrfCdl889USxCW6WFSpQ7IamdQ3rjhBfB
	LX7Y8haEfkNSXAJaNaO5dg9/gutxw==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012044.outbound.protection.outlook.com [52.101.53.44])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7s7qg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 04:06:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EdUvhVnjZ6xWjeRUWWe2pAa0678q0OZgtuvRj4ZI4PzeCQBU9tNZJaPcnDr2YATQ8kSYsC+/Ol16axvnbDiIdI/h2Q72yJXb/EUYhRerz03D0R1UPW/YevluHy+RZVX0QmAwcbSM7JkxIeMjcg0LsmFQzsbNDRJyycqy5lLP0bmgTU4X40F5LDfFeyiuM9JkskFsAAg30a06vbuImr/CfI5OLExYavF930ZVmFAukQGzfPpzqYEf2FU9U3ArPUSI50IdPxrVs9YUzWZtmWA6YvS3oPfwdb1jwZ/W/Zr+F4SPt3Upm+gAjtWR1A5lXSWLUIA7MuEpZjWsQbYn09sh8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pY7gJbJw+gjOq8a32obLbi9dBYiBorRuS/juGpoC0zk=;
 b=kc9ZHP0O97SwXbAcwW6Q+oeNSnCj0UDtDIxoQHKzodObTPPGqJNwPWSY2F21kbyLtqcvgs4IePdaGAi/aU9TwjuUhYqNjuLvVb/XLm9QI61Jq6/ZIfh2eueWAk25GN/bps3IpKYeHo16NtyYqGPKAeQHMcS+CI4sDpLoejYlC/fGjkoLfTlCbCjAgv6jQRKKTpmi+e/5aAUo98jAQHP/yH/eYXS6qYEi2NFYcxlVF/MJ7+gTKYcv1yAUyYIg0RDlttIMdLrzcGExwiVHBCOFp74PGEPTLxoR//YdlsRgI5klZrjO5pe06L4ADWKXxkFTQH1zd7WxJC8f8qU9ue20WQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=gondor.apana.org.au smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pY7gJbJw+gjOq8a32obLbi9dBYiBorRuS/juGpoC0zk=;
 b=ExPkOsIEnBTNpA3lKCBYeeUH6NIYsOFsJ3UlqKiTDOauKW68cmYg5TpKlJ0tmrH8F6apFZxRoZdOwzgcoQgVcCpmr7Ci0pZwH/6hgfg0L5lYHpB6Te0XS0DZ+mAH+LZwA2bIxn3RC5vhSs76m1Ch971zLoruIdoB8EipGra/TJg=
Received: from BYAPR11CA0006.namprd11.prod.outlook.com (2603:10b6:a03:80::45)
 by MW4PR10MB6396.namprd10.prod.outlook.com (2603:10b6:303:1e9::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 10:06:31 +0000
Received: from PH4PEPF0000B610.namprd21.prod.outlook.com
 (2603:10b6:a03:80:cafe::2e) by BYAPR11CA0006.outlook.office365.com
 (2603:10b6:a03:80::45) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:06:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH4PEPF0000B610.mail.protection.outlook.com (10.167.243.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Tue, 15 Dec 2026 10:06:30 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 04:06:09 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 04:06:08 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 04:06:08 -0600
Received: from pratham-Workstation-PC (pratham-workstation-pc.dhcp.ti.com [10.24.53.205])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFA67qi2173742;
	Tue, 15 Dec 2026 04:06:07 -0600
From: T Pratham <t-pratham@ti.com>
To: T Pratham <t-pratham@ti.com>, Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>
CC: Sebin Francis <sebin.francis@ti.com>,
        Manorit Chawdhry
	<m-chawdhry@ti.com>,
        Vishal Mahaveer <vishalm@ti.com>, Praneeth Bajjuri
	<praneeth@ti.com>,
        <linux-kernel@vger.kernel.org>, <linux-crypto@vger.kernel.org>
Subject: [PATCH v12 1/2] crypto: ti - Add support for SHA224/256/384/512 in DTHEv2 driver
Date: Tue, 15 Dec 2026 15:35:53 +0530
Message-ID: <20261215100554.3865990-2-t-pratham@ti.com>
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
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B610:EE_|MW4PR10MB6396:EE_
X-MS-Office365-Filtering-Correlation-Id: 2672dd58-7e48-4bd8-0154-08df5a931735
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|56012099006|261009221227099003|261009223027099003|6133799003|3023799007|18002099003|22082099003|261021130227099003|261022115727099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261021133027099003|261026121527099003|261026130827099003|261021135927099003|261022105027099003|261022113327099003|261026140227099003|261021123027099003|261026135527099003|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7rtkIgcNevCUKM1jsX6X9FD/gvagztfP4kt9jBM1oTVE0EovNGIH21bZJIonT0D9+6TJ/YykpyJOLYl/r17yL9LP3hRwdV8b7LcsiS9rmIRamSLuGpFKK6sevk13bkLaWvAFF+61WQtD/ORaTXVXaDdec/vV7YiAaZ0oXHr/DzRnsZsYIjsjLOma+G3uLwy7gKik8iW6UyInfFE1RWQvBaZQEluPD0TTiYQP6VqNsgFQPhInNXERtpGY30jw9q/aD3Ok2xna5TsXeu7OsXqWXLV6oIlAfkKOJQ7FdINqomClzfx8Oy/YIEpv2RzurRtwk2+xs2R1fmGHi/ehFsZ3fOT/xA8jfyEpa4QSlXGPt6dakiLa9OYmFgHZi5KUz+CT60Vv8GjGcTOTs7u0aARhggqvZq5NZ6MOg+A2TnZqgG/rPXoLnTLSmqluYmouWrCZS732tne993Jm6OPsBO/n+r2UNkcl8JQjxSEr7YXL0vJZYxuVHNAMojgKv5UQeCrYMW5cYK/up2k2wUIvJt3B1QFDmxpC6XFc/p0Z6/JMPOBJa3dZWynZitvyjD7JkYUXnMpleedmBEWA8r6KmXVArc0SkkSbUD9VIjdHS4i7Ztn4R0pEzbSPk5tE40O+/UdZ3aa16O47BydRIu9817wmEg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(56012099006)(261009221227099003)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261021130227099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021133027099003)(261026121527099003)(261026130827099003)(261021135927099003)(261022105027099003)(261022113327099003)(261026140227099003)(261021123027099003)(261026135527099003)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AESQ6Hxw8iSu4Iin+2D/FrX9cnJpiJY8ybaoxFJAIHmPhqQ2CMG/x+qb+VW07gZ0QzVpK1HxtVfWbtI4UVlu1vJ++ys0GjRO4BouAlvYK5X77Knmve2mwuwEaJoZIum73NS2lHTwg/MH5k0vnFbo14IbRJoXC4AIF9DxLX/z8Zv4v7dOUCQftsERLuhpmhVS7uEFU/GvPVQxmI8Ck+aUaxTwq7xUvckqeqYStFQSXoCh4nvBqvNcVWyUygtpv8lF+N++mE/Lviy6pLVtIzuVzhH5/bjjYdzX+Asbl+q25j2zdopEw/bmM43ZFgPL4Jq4CdCcRu0GCCkQq/rdnEr2TBOddSRi+LBAVmfiGJzgM6NtflbbvE8xo/xM6k2QMoplBB4K0SPhs8nlcS9WHFXhyuonGeV8N4XJiUX7vBI7EFdDWQft0pqdBHaVx5tRQx6/
X-Exchange-RoutingPolicyChecked:
	L5clmeHUZZn5ejHKCTuJpgKsjydmdjefWYt+cSgUsj33cc7Wefn77M6n6uVsYKBmMBgs10IkTBzvp1NYPPHoKlOJONuVULNk93b8UX4391CmfEH8WXDS22w32YBoMN9tZu0uIMTRsZUxJv5Tfa0ORxW0F77vetXV59570G5tCF7toc64wwX4L46r2vXBbUKZXt16LbbmIro58hYfo7PQpprwQcLpqMIjXPRqqEUuq05BZqSJgFayp/FeNjGMekGS7wr3uqobch2c/KfB0/mDjrEgYBPMwdZMxuuh6iZl0J8IjomwbsqMj5v/HxN7ppPO0ge3ooQ1ztAjN0AJxtzyiQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:06:30.4943
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2672dd58-7e48-4bd8-0154-08df5a931735
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B610.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6396
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXzJs3h7qKW2LY
 o6LgIbGlgDy0GWBGASRs5vwI8ZCZWDEu+pVOnvt1jq8EXXxVTGuLKFS3lqKegxnx3Sxa75v+x15
 2VB+OVqVoTqyWBm4XvfUPK6svi54zd6wk8+FTwv7rVRcsX7enWdfWTx6S1ceMC5bCPu2bf6qYo4
 3l+2x28JJCJTuLL3uAtesu13UcgHyEaeXtV8qwB7QWQmigfv8o2PXj32uaOuCXAe1COdsxng9rg
 jcTRULpjCOIkmAQobM7z/FG0BEf/1DZsVnAMG6ZnAkxhBehuk16V1NhQUO97pefiKF3T+3a6CoN
 GX+TngvIrfHIwCG6FDEzfdaRK91b4V+V+7NtOPxkAzyjZ9t2MAbNUUqQxGcNKZuvtuFGfSntWHC
 Gy89i5DKs02hKVNqBr5OBM5TbVQNFQ==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b21112c cx=c_pps
 a=j0PM1b0aAxJgDjDzr34Dzg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=5Sg8emkS-ZBBt38bjr8A:9
X-Proofpoint-GUID: UZjeuBk1ynpjY2MHqayajlQdIkgO6Tdv
X-Proofpoint-ORIG-GUID: UZjeuBk1ynpjY2MHqayajlQdIkgO6Tdv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX1LBU7+NnOPWn
 S3TkMppNwlaZyZMZPO1Efh5HB5yFzNPx53fpgkApfsB2Z89PVm298hUraq7p+Z34YTZ6jL5lYQM
 DQIA+gUFHnLtPE04p9vwx0qA172OT0w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 adultscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150040

Add support for SHA224, SHA256, SHA384, SHA512 algorithms in the Hashing
Engine of the DTHEv2 hardware cryptographic engine.

Signed-off-by: T Pratham <t-pratham@ti.com>
---
 drivers/crypto/ti/Kconfig         |   2 +
 drivers/crypto/ti/Makefile        |   2 +-
 drivers/crypto/ti/dthev2-aes.c    |  66 ++-
 drivers/crypto/ti/dthev2-common.c |  43 +-
 drivers/crypto/ti/dthev2-common.h |  65 ++-
 drivers/crypto/ti/dthev2-hash.c   | 809 ++++++++++++++++++++++++++++++
 6 files changed, 940 insertions(+), 47 deletions(-)
 create mode 100644 drivers/crypto/ti/dthev2-hash.c

diff --git a/drivers/crypto/ti/Kconfig b/drivers/crypto/ti/Kconfig
index 1a3a571ac8cef..90af2c7cb1c55 100644
--- a/drivers/crypto/ti/Kconfig
+++ b/drivers/crypto/ti/Kconfig
@@ -10,6 +10,8 @@ config CRYPTO_DEV_TI_DTHEV2
 	select CRYPTO_XTS
 	select CRYPTO_GCM
 	select CRYPTO_CCM
+	select CRYPTO_SHA256
+	select CRYPTO_SHA512
 	select SG_SPLIT
 	help
 	  This enables support for the TI DTHE V2 hw cryptography engine
diff --git a/drivers/crypto/ti/Makefile b/drivers/crypto/ti/Makefile
index b883078f203d7..a90bc97a52321 100644
--- a/drivers/crypto/ti/Makefile
+++ b/drivers/crypto/ti/Makefile
@@ -1,3 +1,3 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_CRYPTO_DEV_TI_DTHEV2) += dthev2.o
-dthev2-objs := dthev2-common.o dthev2-aes.o
+dthev2-objs := dthev2-common.o dthev2-aes.o dthev2-hash.o
diff --git a/drivers/crypto/ti/dthev2-aes.c b/drivers/crypto/ti/dthev2-aes.c
index 3d494de552656..60a9b5e14dc80 100644
--- a/drivers/crypto/ti/dthev2-aes.c
+++ b/drivers/crypto/ti/dthev2-aes.c
@@ -21,7 +21,6 @@
 #include <linux/dmaengine.h>
 #include <linux/dma-mapping.h>
 #include <linux/io.h>
-#include <linux/iopoll.h>
 #include <linux/scatterlist.h>
 
 /* Registers */
@@ -105,11 +104,10 @@ enum aes_ctrl_mode_masks {
 #define DTHE_AES_GCM_AAD_MAXLEN			(BIT_ULL(32) - 1)
 #define DTHE_AES_CCM_AAD_MAXLEN			(BIT(16) - BIT(8))
 #define DTHE_AES_CCM_CRYPT_MAXLEN		(BIT_ULL(61) - 1)
-#define POLL_TIMEOUT_INTERVAL			HZ
 
 static int dthe_cipher_init_tfm(struct crypto_skcipher *tfm)
 {
-	struct dthe_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
 	const char *alg_name = crypto_tfm_alg_name(crypto_skcipher_tfm(tfm));
 
 	ctx->dev = dthe_get_dev();
@@ -131,7 +129,7 @@ static int dthe_cipher_init_tfm(struct crypto_skcipher *tfm)
 
 static void dthe_cipher_exit_tfm(struct crypto_skcipher *tfm)
 {
-	struct dthe_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
 
 	crypto_free_sync_skcipher(ctx->skcipher_fb);
 	dthe_put_dev(ctx->dev);
@@ -139,7 +137,7 @@ static void dthe_cipher_exit_tfm(struct crypto_skcipher *tfm)
 
 static int dthe_aes_setkey(struct crypto_skcipher *tfm, const u8 *key, unsigned int keylen)
 {
-	struct dthe_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
 
 	ctx->keylen = keylen;
 	memcpy(ctx->key, key, keylen);
@@ -154,7 +152,7 @@ static int dthe_aes_setkey(struct crypto_skcipher *tfm, const u8 *key, unsigned
 
 static int dthe_aes_ecb_setkey(struct crypto_skcipher *tfm, const u8 *key, unsigned int keylen)
 {
-	struct dthe_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
 
 	if (keylen != AES_KEYSIZE_128 && keylen != AES_KEYSIZE_192 && keylen != AES_KEYSIZE_256)
 		return -EINVAL;
@@ -166,7 +164,7 @@ static int dthe_aes_ecb_setkey(struct crypto_skcipher *tfm, const u8 *key, unsig
 
 static int dthe_aes_cbc_setkey(struct crypto_skcipher *tfm, const u8 *key, unsigned int keylen)
 {
-	struct dthe_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
 
 	if (keylen != AES_KEYSIZE_128 && keylen != AES_KEYSIZE_192 && keylen != AES_KEYSIZE_256)
 		return -EINVAL;
@@ -178,7 +176,7 @@ static int dthe_aes_cbc_setkey(struct crypto_skcipher *tfm, const u8 *key, unsig
 
 static int dthe_aes_ctr_setkey(struct crypto_skcipher *tfm, const u8 *key, unsigned int keylen)
 {
-	struct dthe_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
 
 	if (keylen != AES_KEYSIZE_128 && keylen != AES_KEYSIZE_192 && keylen != AES_KEYSIZE_256)
 		return -EINVAL;
@@ -190,7 +188,7 @@ static int dthe_aes_ctr_setkey(struct crypto_skcipher *tfm, const u8 *key, unsig
 
 static int dthe_aes_xts_setkey(struct crypto_skcipher *tfm, const u8 *key, unsigned int keylen)
 {
-	struct dthe_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
 	int ret;
 
 	if (keylen != 2 * AES_KEYSIZE_128 &&
@@ -207,7 +205,7 @@ static int dthe_aes_xts_setkey(struct crypto_skcipher *tfm, const u8 *key, unsig
 	return 0;
 }
 
-static void dthe_aes_set_ctrl_key(struct dthe_tfm_ctx *ctx,
+static void dthe_aes_set_ctrl_key(struct dthe_aes_tfm_ctx *ctx,
 				  struct dthe_aes_req_ctx *rctx,
 				  u32 *iv_in)
 {
@@ -297,7 +295,7 @@ static void dthe_aes_set_ctrl_key(struct dthe_tfm_ctx *ctx,
 
 static int dthe_aes_do_fallback(struct skcipher_request *req)
 {
-	struct dthe_tfm_ctx *ctx = crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
+	struct dthe_aes_tfm_ctx *ctx = crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
 	struct dthe_aes_req_ctx *rctx = skcipher_request_ctx_dma(req);
 
 	SYNC_SKCIPHER_REQUEST_ON_STACK(subreq, ctx->skcipher_fb);
@@ -322,7 +320,7 @@ static void dthe_aes_dma_in_callback(void *data)
 static int dthe_aes_run(struct crypto_engine *engine, void *areq)
 {
 	struct skcipher_request *req = container_of(areq, struct skcipher_request, base);
-	struct dthe_tfm_ctx *ctx = crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
+	struct dthe_aes_tfm_ctx *ctx = crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
 	struct dthe_aes_req_ctx *rctx = skcipher_request_ctx_dma(req);
 	struct dthe_data *dev_data = rctx->dev_data;
 
@@ -520,7 +518,7 @@ static int dthe_aes_run(struct crypto_engine *engine, void *areq)
 
 aes_inval_nent_err:
 	local_bh_disable();
-	crypto_finalize_skcipher_request(dev_data->engine, req, ret);
+	crypto_finalize_skcipher_request(engine, req, ret);
 	local_bh_enable();
 	dthe_put_drvdata(dev_data);
 	return 0;
@@ -528,7 +526,7 @@ static int dthe_aes_run(struct crypto_engine *engine, void *areq)
 
 static int dthe_aes_crypt(struct skcipher_request *req)
 {
-	struct dthe_tfm_ctx *ctx = crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
+	struct dthe_aes_tfm_ctx *ctx = crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
 	struct dthe_aes_req_ctx *rctx = skcipher_request_ctx_dma(req);
 	struct dthe_data *dev_data;
 	struct crypto_engine *engine;
@@ -564,7 +562,7 @@ static int dthe_aes_crypt(struct skcipher_request *req)
 
 	rctx->dev_data = dev_data;
 
-	engine = dev_data->engine;
+	engine = dev_data->aes_engine;
 	ret = crypto_transfer_skcipher_request_to_engine(engine, req);
 	if (ret != -EINPROGRESS && ret != -EBUSY)
 		dthe_put_drvdata(dev_data);
@@ -590,7 +588,7 @@ static int dthe_aes_decrypt(struct skcipher_request *req)
 
 static int dthe_aead_init_tfm(struct crypto_aead *tfm)
 {
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(tfm);
 	const char *alg_name = crypto_tfm_alg_name(crypto_aead_tfm(tfm));
 
 	ctx->dev = dthe_get_dev();
@@ -611,7 +609,7 @@ static int dthe_aead_init_tfm(struct crypto_aead *tfm)
 
 static void dthe_aead_exit_tfm(struct crypto_aead *tfm)
 {
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(tfm);
 
 	crypto_free_sync_aead(ctx->aead_fb);
 	dthe_put_dev(ctx->dev);
@@ -741,7 +739,7 @@ static int dthe_aead_read_tag(struct dthe_aes_req_ctx *rctx, u32 *tag)
 
 	ret = readl_relaxed_poll_timeout(aes_base_reg + DTHE_P_AES_CTRL, val,
 					 (val & DTHE_AES_CTRL_SAVED_CTX_READY),
-					 0, POLL_TIMEOUT_INTERVAL);
+					 0, DTHE_POLL_TIMEOUT_INTERVAL);
 	if (ret)
 		return ret;
 
@@ -754,7 +752,7 @@ static int dthe_aead_read_tag(struct dthe_aes_req_ctx *rctx, u32 *tag)
 
 static int dthe_aead_enc_get_tag(struct aead_request *req)
 {
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
 	struct dthe_aes_req_ctx *rctx = aead_request_ctx_dma(req);
 	u32 tag[AES_BLOCK_WORDS];
 	u64 assoclen = req->assoclen;
@@ -784,7 +782,7 @@ static int dthe_aead_enc_get_tag(struct aead_request *req)
 
 static int dthe_aead_dec_verify_tag(struct aead_request *req)
 {
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
 	struct dthe_aes_req_ctx *rctx = aead_request_ctx_dma(req);
 	u32 tag_out[AES_BLOCK_WORDS];
 	u32 tag_in[AES_BLOCK_WORDS];
@@ -818,7 +816,7 @@ static int dthe_aead_dec_verify_tag(struct aead_request *req)
 
 static int dthe_aead_setkey(struct crypto_aead *tfm, const u8 *key, unsigned int keylen)
 {
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(tfm);
 
 	if (keylen != AES_KEYSIZE_128 && keylen != AES_KEYSIZE_192 && keylen != AES_KEYSIZE_256)
 		return -EINVAL;
@@ -833,7 +831,7 @@ static int dthe_aead_setkey(struct crypto_aead *tfm, const u8 *key, unsigned int
 
 static int dthe_gcm_aes_setkey(struct crypto_aead *tfm, const u8 *key, unsigned int keylen)
 {
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(tfm);
 	int ret;
 
 	ret = dthe_aead_setkey(tfm, key, keylen);
@@ -849,7 +847,7 @@ static int dthe_gcm_aes_setkey(struct crypto_aead *tfm, const u8 *key, unsigned
 
 static int dthe_ccm_aes_setkey(struct crypto_aead *tfm, const u8 *key, unsigned int keylen)
 {
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(tfm);
 	int ret;
 
 	ret = dthe_aead_setkey(tfm, key, keylen);
@@ -865,7 +863,7 @@ static int dthe_ccm_aes_setkey(struct crypto_aead *tfm, const u8 *key, unsigned
 
 static int dthe_aead_setauthsize(struct crypto_aead *tfm, unsigned int authsize)
 {
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(tfm);
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(tfm);
 
 	/* Invalid auth size will be handled by crypto_aead_setauthsize() */
 	ctx->authsize = authsize;
@@ -875,7 +873,7 @@ static int dthe_aead_setauthsize(struct crypto_aead *tfm, unsigned int authsize)
 
 static int dthe_aead_do_fallback(struct aead_request *req)
 {
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
 	struct dthe_aes_req_ctx *rctx = aead_request_ctx_dma(req);
 
 	SYNC_AEAD_REQUEST_ON_STACK(subreq, ctx->aead_fb);
@@ -900,7 +898,7 @@ static void dthe_aead_dma_in_callback(void *data)
 static int dthe_aead_run(struct crypto_engine *engine, void *areq)
 {
 	struct aead_request *req = container_of(areq, struct aead_request, base);
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
 	struct dthe_aes_req_ctx *rctx = aead_request_ctx_dma(req);
 	struct dthe_data *dev_data = rctx->dev_data;
 
@@ -1209,7 +1207,7 @@ static int dthe_aead_run(struct crypto_engine *engine, void *areq)
 
 static int dthe_aead_crypt(struct aead_request *req)
 {
-	struct dthe_tfm_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct dthe_aes_tfm_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
 	struct dthe_aes_req_ctx *rctx = aead_request_ctx_dma(req);
 	struct dthe_data *dev_data;
 	struct crypto_engine *engine;
@@ -1272,7 +1270,7 @@ static int dthe_aead_crypt(struct aead_request *req)
 
 	rctx->dev_data = dev_data;
 
-	engine = dev_data->engine;
+	engine = dev_data->aes_engine;
 	ret = crypto_transfer_aead_request_to_engine(engine, req);
 	if (ret != -EINPROGRESS && ret != -EBUSY)
 		dthe_put_drvdata(dev_data);
@@ -1315,7 +1313,7 @@ static struct skcipher_engine_alg cipher_algs[] = {
 						  CRYPTO_ALG_NEED_FALLBACK,
 			.cra_alignmask		= AES_BLOCK_SIZE - 1,
 			.cra_blocksize		= AES_BLOCK_SIZE,
-			.cra_ctxsize		= sizeof(struct dthe_tfm_ctx),
+			.cra_ctxsize		= sizeof(struct dthe_aes_tfm_ctx),
 			.cra_reqsize		= sizeof(struct dthe_aes_req_ctx) +
 						  CRYPTO_DMA_PADDING,
 			.cra_module		= THIS_MODULE,
@@ -1341,7 +1339,7 @@ static struct skcipher_engine_alg cipher_algs[] = {
 						  CRYPTO_ALG_NEED_FALLBACK,
 			.cra_alignmask		= AES_BLOCK_SIZE - 1,
 			.cra_blocksize		= AES_BLOCK_SIZE,
-			.cra_ctxsize		= sizeof(struct dthe_tfm_ctx),
+			.cra_ctxsize		= sizeof(struct dthe_aes_tfm_ctx),
 			.cra_reqsize		= sizeof(struct dthe_aes_req_ctx) +
 						  CRYPTO_DMA_PADDING,
 			.cra_module		= THIS_MODULE,
@@ -1367,7 +1365,7 @@ static struct skcipher_engine_alg cipher_algs[] = {
 						  CRYPTO_ALG_KERN_DRIVER_ONLY |
 						  CRYPTO_ALG_NEED_FALLBACK,
 			.cra_blocksize		= 1,
-			.cra_ctxsize		= sizeof(struct dthe_tfm_ctx),
+			.cra_ctxsize		= sizeof(struct dthe_aes_tfm_ctx),
 			.cra_reqsize		= sizeof(struct dthe_aes_req_ctx) +
 						  CRYPTO_DMA_PADDING,
 			.cra_module		= THIS_MODULE,
@@ -1393,7 +1391,7 @@ static struct skcipher_engine_alg cipher_algs[] = {
 						  CRYPTO_ALG_NEED_FALLBACK,
 			.cra_alignmask		= AES_BLOCK_SIZE - 1,
 			.cra_blocksize		= AES_BLOCK_SIZE,
-			.cra_ctxsize		= sizeof(struct dthe_tfm_ctx),
+			.cra_ctxsize		= sizeof(struct dthe_aes_tfm_ctx),
 			.cra_reqsize		= sizeof(struct dthe_aes_req_ctx) +
 						  CRYPTO_DMA_PADDING,
 			.cra_module		= THIS_MODULE,
@@ -1422,7 +1420,7 @@ static struct aead_engine_alg aead_algs[] = {
 						  CRYPTO_ALG_ASYNC |
 						  CRYPTO_ALG_NEED_FALLBACK,
 			.cra_blocksize		= 1,
-			.cra_ctxsize		= sizeof(struct dthe_tfm_ctx),
+			.cra_ctxsize		= sizeof(struct dthe_aes_tfm_ctx),
 			.cra_reqsize		= sizeof(struct dthe_aes_req_ctx) +
 						  CRYPTO_DMA_PADDING,
 			.cra_module		= THIS_MODULE,
@@ -1448,7 +1446,7 @@ static struct aead_engine_alg aead_algs[] = {
 						  CRYPTO_ALG_ASYNC |
 						  CRYPTO_ALG_NEED_FALLBACK,
 			.cra_blocksize		= 1,
-			.cra_ctxsize		= sizeof(struct dthe_tfm_ctx),
+			.cra_ctxsize		= sizeof(struct dthe_aes_tfm_ctx),
 			.cra_reqsize		= sizeof(struct dthe_aes_req_ctx) +
 						  CRYPTO_DMA_PADDING,
 			.cra_module		= THIS_MODULE,
diff --git a/drivers/crypto/ti/dthev2-common.c b/drivers/crypto/ti/dthev2-common.c
index 0507bcf952c29..4bac096870632 100644
--- a/drivers/crypto/ti/dthev2-common.c
+++ b/drivers/crypto/ti/dthev2-common.c
@@ -127,6 +127,11 @@ static int dthe_dma_init(struct dthe_data *dev_data)
 		goto err_dma_sha_tx;
 	}
 
+	/*
+	 * Do AES Rx and Tx channel config here because it is invariant of AES mode
+	 * SHA Tx channel config is done before DMA transfer depending on hashing algorithm
+	 */
+
 	memzero_explicit(&cfg, sizeof(cfg));
 
 	cfg.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
@@ -161,11 +166,21 @@ static int dthe_dma_init(struct dthe_data *dev_data)
 
 static int dthe_register_algs(void)
 {
-	return dthe_register_aes_algs();
+	int ret = 0;
+
+	ret = dthe_register_hash_algs();
+	if (ret)
+		return ret;
+	ret = dthe_register_aes_algs();
+	if (ret)
+		dthe_unregister_hash_algs();
+
+	return ret;
 }
 
 static void dthe_unregister_algs(void)
 {
+	dthe_unregister_hash_algs();
 	dthe_unregister_aes_algs();
 }
 
@@ -188,15 +203,26 @@ static int dthe_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	dev_data->engine = crypto_engine_alloc_init(dev, 1);
-	if (!dev_data->engine) {
+	dev_data->aes_engine = crypto_engine_alloc_init(dev, 1);
+	if (!dev_data->aes_engine) {
 		ret = -ENOMEM;
 		goto probe_engine_err;
 	}
+	dev_data->hash_engine = crypto_engine_alloc_init(dev, 1);
+	if (!dev_data->hash_engine) {
+		ret = -ENOMEM;
+		goto probe_hash_engine_err;
+	}
+
+	ret = crypto_engine_start(dev_data->aes_engine);
+	if (ret) {
+		dev_err(dev, "Failed to start crypto engine for AES\n");
+		goto probe_engine_start_err;
+	}
 
-	ret = crypto_engine_start(dev_data->engine);
+	ret = crypto_engine_start(dev_data->hash_engine);
 	if (ret) {
-		dev_err(dev, "Failed to start crypto engine\n");
+		dev_err(dev, "Failed to start crypto engine for hash\n");
 		goto probe_engine_start_err;
 	}
 
@@ -225,7 +251,9 @@ static int dthe_probe(struct platform_device *pdev)
 	dthe_put_drvdata(dev_data);
 	wait_for_completion(&dev_data->drain_compl);
 probe_engine_start_err:
-	crypto_engine_exit(dev_data->engine);
+	crypto_engine_exit(dev_data->hash_engine);
+probe_hash_engine_err:
+	crypto_engine_exit(dev_data->aes_engine);
 probe_engine_err:
 	dma_release_channel(dev_data->dma_aes_rx);
 	dma_release_channel(dev_data->dma_aes_tx);
@@ -248,7 +276,8 @@ static void dthe_remove(struct platform_device *pdev)
 	dthe_put_drvdata(dev_data);
 	wait_for_completion(&dev_data->drain_compl);
 
-	crypto_engine_exit(dev_data->engine);
+	crypto_engine_exit(dev_data->aes_engine);
+	crypto_engine_exit(dev_data->hash_engine);
 
 	dma_release_channel(dev_data->dma_aes_rx);
 	dma_release_channel(dev_data->dma_aes_tx);
diff --git a/drivers/crypto/ti/dthev2-common.h b/drivers/crypto/ti/dthev2-common.h
index f1b0396b322a0..dbf403af44203 100644
--- a/drivers/crypto/ti/dthev2-common.h
+++ b/drivers/crypto/ti/dthev2-common.h
@@ -17,6 +17,7 @@
 #include <crypto/internal/aead.h>
 #include <crypto/internal/hash.h>
 #include <crypto/internal/skcipher.h>
+#include <crypto/sha2.h>
 
 #include <linux/completion.h>
 #include <linux/delay.h>
@@ -24,16 +25,28 @@
 #include <linux/dmapool.h>
 #include <linux/dma-mapping.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/scatterlist.h>
 
 #define DTHE_REG_SIZE		4
 #define DTHE_DMA_TIMEOUT_MS	2000
+#define DTHE_POLL_TIMEOUT_INTERVAL	(10 * USEC_PER_MSEC)
 /*
- * Size of largest possible key (of all algorithms) to be stored in dthe_tfm_ctx
+ * Size of largest possible key (of all algorithms) to be stored in dthe_aes_tfm_ctx
  * This is currently the keysize of XTS-AES-256 which is 512 bits (64 bytes)
  */
 #define DTHE_MAX_KEYSIZE	(AES_MAX_KEY_SIZE * 2)
 
+enum dthe_hash_alg_sel {
+	DTHE_HASH_MD5		= 0,
+	DTHE_HASH_SHA1		= BIT(1),
+	DTHE_HASH_SHA224	= BIT(2),
+	DTHE_HASH_SHA256	= BIT(1) | BIT(2),
+	DTHE_HASH_SHA384	= BIT(0),
+	DTHE_HASH_SHA512	= BIT(0) | BIT(1),
+	DTHE_HASH_ERR		= BIT(0) | BIT(1) | BIT(2),
+};
+
 enum dthe_aes_mode {
 	DTHE_AES_ECB = 0,
 	DTHE_AES_CBC,
@@ -50,7 +63,8 @@ enum dthe_aes_mode {
  * @dev: Device pointer
  * @regs: Base address of the register space
  * @list: list node for dev
- * @engine: Crypto engine instance
+ * @aes_engine: Crypto engine instance for AES Engine
+ * @hash_engine: Crypto engine instance for Hashing Engine
  * @dma_aes_rx: AES Rx DMA Channel
  * @dma_aes_tx: AES Tx DMA Channel
  * @dma_sha_tx: SHA Tx DMA Channel
@@ -62,7 +76,8 @@ struct dthe_data {
 	struct device *dev;
 	void __iomem *regs;
 	struct list_head list;
-	struct crypto_engine *engine;
+	struct crypto_engine *aes_engine;
+	struct crypto_engine *hash_engine;
 
 	struct dma_chan *dma_aes_rx;
 	struct dma_chan *dma_aes_tx;
@@ -84,7 +99,7 @@ struct dthe_list {
 };
 
 /**
- * struct dthe_tfm_ctx - Transform ctx struct containing ctx for all sub-components of DTHE V2
+ * struct dthe_aes_tfm_ctx - Transform ctx struct for AES engine
  * @dev: Device this transform is bound to.
  * @keylen: AES key length
  * @authsize: Authentication size for modes with authentication
@@ -93,7 +108,7 @@ struct dthe_list {
  * @aead_fb: Fallback crypto aead handle
  * @skcipher_fb: Fallback crypto skcipher handle for AES-XTS mode
  */
-struct dthe_tfm_ctx {
+struct dthe_aes_tfm_ctx {
 	struct device *dev;
 	unsigned int keylen;
 	unsigned int authsize;
@@ -127,6 +142,43 @@ struct dthe_aes_req_ctx {
 	struct dthe_data *dev_data;
 };
 
+/**
+ * struct dthe_hash_tfm_ctx - Transform ctx struct for hashing engine
+ * @dev: Device this transform is bound to.
+ * @hash_mode: Hashing Engine mode
+ * @idigest_size: intermediate digest size in bytes of the hash algorithm selected
+ */
+struct dthe_hash_tfm_ctx {
+	struct device *dev;
+	enum dthe_hash_alg_sel hash_mode;
+	unsigned int idigest_size;
+};
+
+/**
+ * struct dthe_hash_req_ctx - Hashing engine ctx struct
+ * @idigest: buffer to store intermediate digest from a previous operation
+ * @digestcnt: stores the digest count (in bytes) from a previous operation; hardware only
+ *             provides a single 32-bit value even for SHA384/512
+ * @padding: padding buffer for handling unaligned data
+ * @flags: bitfield of flags for internal use.
+ *         bit 0-1: Current operation (update/finup/key preprocessing)
+ *         bit 2: If intermediate digest is available from a previous operation
+ * @hash_compl: Completion variable for use in manual completion in case of DMA callback failure
+ * @dev_data: Device data struct pointer
+ */
+struct dthe_hash_req_ctx {
+	u32 idigest[SHA512_DIGEST_SIZE / sizeof(u32)];
+	u64 digestcnt[2];
+
+	__dma_from_device_group_begin();
+	u8 padding[SHA512_BLOCK_SIZE];
+	__dma_from_device_group_end();
+
+	u8 flags;
+	struct completion hash_compl;
+	struct dthe_data *dev_data;
+};
+
 /* Struct definitions end */
 
 /**
@@ -185,4 +237,7 @@ struct scatterlist *dthe_copy_sg(struct scatterlist *dst,
 int dthe_register_aes_algs(void);
 void dthe_unregister_aes_algs(void);
 
+int dthe_register_hash_algs(void);
+void dthe_unregister_hash_algs(void);
+
 #endif
diff --git a/drivers/crypto/ti/dthev2-hash.c b/drivers/crypto/ti/dthev2-hash.c
new file mode 100644
index 0000000000000..55d01c9b96a6c
--- /dev/null
+++ b/drivers/crypto/ti/dthev2-hash.c
@@ -0,0 +1,809 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * K3 DTHE V2 crypto accelerator driver
+ *
+ * Copyright (C) Texas Instruments 2025 - https://www.ti.com
+ * Author: T Pratham <t-pratham@ti.com>
+ */
+
+#include <crypto/algapi.h>
+#include <crypto/hash.h>
+#include <crypto/internal/hash.h>
+#include <crypto/sha2.h>
+
+#include "dthev2-common.h"
+
+#include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/dmaengine.h>
+#include <linux/dma-mapping.h>
+#include <linux/io.h>
+#include <linux/scatterlist.h>
+
+/* Registers */
+
+#define DTHE_P_HASH_BASE		0x5000
+#define DTHE_P_HASH512_IDIGEST_A	0x0240
+#define DTHE_P_HASH512_DIGEST_COUNT	0x0280
+#define DTHE_P_HASH512_MODE		0x0284
+#define DTHE_P_HASH512_LENGTH		0x0288
+#define DTHE_P_HASH512_DATA_IN_START	0x0080
+#define DTHE_P_HASH512_DATA_IN_END	0x00FC
+
+#define DTHE_P_HASH_SYSCONFIG		0x0110
+#define DTHE_P_HASH_IRQSTATUS		0x0118
+#define DTHE_P_HASH_IRQENABLE		0x011C
+
+/* Register write values and macros */
+#define DTHE_HASH_SYSCONFIG_INT_EN		BIT(2)
+#define DTHE_HASH_SYSCONFIG_DMA_EN		BIT(3)
+#define DTHE_HASH_IRQENABLE_EN_ALL		GENMASK(3, 0)
+#define DTHE_HASH_IRQSTATUS_OP_READY		BIT(0)
+#define DTHE_HASH_IRQSTATUS_IP_READY		BIT(1)
+#define DTHE_HASH_IRQSTATUS_PH_READY		BIT(2)
+#define DTHE_HASH_IRQSTATUS_CTX_READY		BIT(3)
+
+#define DTHE_HASH_MODE_USE_ALG_CONST		BIT(3)
+#define DTHE_HASH_MODE_CLOSE_HASH		BIT(4)
+
+/* Size of the exported state: hash state + byte count. */
+#define DTHE_SHA256_STATESIZE	(SHA256_DIGEST_SIZE + sizeof(u64))
+#define DTHE_SHA512_STATESIZE	(SHA512_DIGEST_SIZE + 2 * sizeof(u64))
+
+static_assert(offsetof(struct __sha256_ctx, buf) == DTHE_SHA256_STATESIZE);
+static_assert(offsetof(struct __sha512_ctx, buf) == DTHE_SHA512_STATESIZE);
+
+/* rctx flag bitfields */
+#define DTHE_HASH_FLAG_OP		BIT(0)
+#define DTHE_HASH_FLAG_IDIGEST_AVAIL	BIT(1)
+
+enum dthe_hash_op {
+	DTHE_HASH_OP_UPDATE = 0,
+	DTHE_HASH_OP_FINUP  = 1,
+};
+
+static inline bool dthe_hash_has_flag(struct dthe_hash_req_ctx *rctx, u8 flag)
+{
+	return rctx->flags & flag;
+}
+
+static inline void dthe_hash_flag_set(struct dthe_hash_req_ctx *rctx, u8 flag)
+{
+	rctx->flags |= flag;
+}
+
+static inline void dthe_hash_flag_clear(struct dthe_hash_req_ctx *rctx, u8 flag)
+{
+	rctx->flags &= ~flag;
+}
+
+static inline bool dthe_hash_flag_is_op(struct dthe_hash_req_ctx *rctx, enum dthe_hash_op op)
+{
+	return FIELD_GET(DTHE_HASH_FLAG_OP, rctx->flags) == op;
+}
+
+static inline void dthe_hash_flag_set_op(struct dthe_hash_req_ctx *rctx, enum dthe_hash_op op)
+{
+	FIELD_MODIFY(DTHE_HASH_FLAG_OP, &rctx->flags, op);
+}
+
+static enum dthe_hash_alg_sel dthe_hash_get_hash_mode(struct crypto_ahash *tfm)
+{
+	unsigned int ds = crypto_ahash_digestsize(tfm);
+	enum dthe_hash_alg_sel hash_mode;
+
+	/*
+	 * Currently, all hash algorithms supported by DTHEv2 have unique digest sizes.
+	 * So we can do this. Otherwise, we would have to get the algorithm from the
+	 * alg_name and do a strcmp.
+	 */
+	switch (ds) {
+	case SHA512_DIGEST_SIZE:
+		hash_mode = DTHE_HASH_SHA512;
+		break;
+	case SHA384_DIGEST_SIZE:
+		hash_mode = DTHE_HASH_SHA384;
+		break;
+	case SHA256_DIGEST_SIZE:
+		hash_mode = DTHE_HASH_SHA256;
+		break;
+	case SHA224_DIGEST_SIZE:
+		hash_mode = DTHE_HASH_SHA224;
+		break;
+	default:
+		hash_mode = DTHE_HASH_ERR;
+		break;
+	}
+
+	return hash_mode;
+}
+
+static unsigned int dthe_hash_get_idigest_size(struct dthe_hash_tfm_ctx *ctx)
+{
+	unsigned int idigest_size = 0;
+
+	switch (ctx->hash_mode) {
+	case DTHE_HASH_SHA512:
+	case DTHE_HASH_SHA384:
+		idigest_size = SHA512_DIGEST_SIZE;
+		break;
+	case DTHE_HASH_SHA256:
+	case DTHE_HASH_SHA224:
+		idigest_size = SHA256_DIGEST_SIZE;
+		break;
+	default:
+		/* We should not reach here. Print a warning */
+		dev_warn(ctx->dev, "hash_mode not supported or corrupted! Results might be incorrect\n");
+		break;
+	}
+
+	return idigest_size;
+}
+
+static const u32 sha224_init_state[SHA256_DIGEST_SIZE / sizeof(u32)] = {
+	SHA224_H0, SHA224_H1, SHA224_H2, SHA224_H3,
+	SHA224_H4, SHA224_H5, SHA224_H6, SHA224_H7
+};
+
+static const u32 sha256_init_state[SHA256_DIGEST_SIZE / sizeof(u32)] = {
+	SHA256_H0, SHA256_H1, SHA256_H2, SHA256_H3,
+	SHA256_H4, SHA256_H5, SHA256_H6, SHA256_H7
+};
+
+static const u64 sha384_init_state[SHA512_DIGEST_SIZE / sizeof(u64)] = {
+	SHA384_H0, SHA384_H1, SHA384_H2, SHA384_H3,
+	SHA384_H4, SHA384_H5, SHA384_H6, SHA384_H7
+};
+
+static const u64 sha512_init_state[SHA512_DIGEST_SIZE / sizeof(u64)] = {
+	SHA512_H0, SHA512_H1, SHA512_H2, SHA512_H3,
+	SHA512_H4, SHA512_H5, SHA512_H6, SHA512_H7
+};
+
+static const void *dthe_hash_get_init_state(struct dthe_hash_tfm_ctx *ctx)
+{
+	switch (ctx->hash_mode) {
+	case DTHE_HASH_SHA224:
+		return sha224_init_state;
+	case DTHE_HASH_SHA256:
+		return sha256_init_state;
+	case DTHE_HASH_SHA384:
+		return sha384_init_state;
+	case DTHE_HASH_SHA512:
+		return sha512_init_state;
+	default:
+		return NULL;
+	}
+}
+
+static int dthe_hash_init_tfm(struct crypto_ahash *tfm)
+{
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+
+	ctx->dev = dthe_get_dev();
+	if (!ctx->dev)
+		return -ENODEV;
+
+	ctx->hash_mode = dthe_hash_get_hash_mode(tfm);
+	if (ctx->hash_mode == DTHE_HASH_ERR) {
+		dthe_put_dev(ctx->dev);
+		return -EINVAL;
+	}
+
+	ctx->idigest_size = dthe_hash_get_idigest_size(ctx);
+
+	return 0;
+}
+
+static void dthe_hash_exit_tfm(struct crypto_ahash *tfm)
+{
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+
+	dthe_put_dev(ctx->dev);
+}
+
+static int dthe_hash_config_dma_chan(struct dma_chan *chan, struct crypto_ahash *tfm)
+{
+	struct dma_slave_config cfg;
+	int bs = crypto_ahash_blocksize(tfm);
+
+	memzero_explicit(&cfg, sizeof(cfg));
+
+	cfg.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
+	cfg.dst_maxburst = bs / 4;
+
+	return dmaengine_slave_config(chan, &cfg);
+}
+
+static void dthe_hash_dma_in_callback(void *data)
+{
+	struct ahash_request *req = (struct ahash_request *)data;
+	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+
+	complete(&rctx->hash_compl);
+}
+
+static int dthe_hash_run_dma(struct ahash_request *req, struct sg_table *src, size_t len)
+{
+	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+	struct dthe_data *dev_data = rctx->dev_data;
+	struct device *tx_dev;
+	struct dma_async_tx_descriptor *desc_out;
+	enum dma_data_direction src_dir = DMA_TO_DEVICE;
+	u32 hash_mode;
+	int ds = crypto_ahash_digestsize(tfm);
+	int ret = 0;
+	u32 *dst;
+	u32 dst_len;
+	u32 _status;
+	void __iomem *sha_base_reg = dev_data->regs + DTHE_P_HASH_BASE;
+
+	u32 hash_sysconfig_val = DTHE_HASH_SYSCONFIG_INT_EN | DTHE_HASH_SYSCONFIG_DMA_EN;
+	u32 hash_irqenable_val = DTHE_HASH_IRQENABLE_EN_ALL;
+
+	writel_relaxed(hash_sysconfig_val, sha_base_reg + DTHE_P_HASH_SYSCONFIG);
+	writel_relaxed(hash_irqenable_val, sha_base_reg + DTHE_P_HASH_IRQENABLE);
+
+	/* Config SHA DMA channel as per SHA mode */
+	ret = dthe_hash_config_dma_chan(dev_data->dma_sha_tx, tfm);
+	if (ret) {
+		dev_err(dev_data->dev, "Can't configure sha_tx dmaengine slave: %d\n", ret);
+		goto hash_err;
+	}
+
+	tx_dev = dmaengine_get_dma_device(dev_data->dma_sha_tx);
+	if (!tx_dev) {
+		ret = -ENODEV;
+		goto hash_err;
+	}
+
+	ret = dma_map_sgtable(tx_dev, src, src_dir, 0);
+	if (ret)
+		goto hash_err;
+
+	desc_out = dmaengine_prep_slave_sg(dev_data->dma_sha_tx, src->sgl, src->nents,
+					   DMA_MEM_TO_DEV, DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
+	if (!desc_out) {
+		dev_err(dev_data->dev, "OUT prep_slave_sg() failed\n");
+		ret = -EINVAL;
+		goto hash_prep_err;
+	}
+
+	dmaengine_desc_set_callback(desc_out, dthe_hash_dma_in_callback, NULL, req);
+
+	init_completion(&rctx->hash_compl);
+
+	hash_mode = ctx->hash_mode;
+
+	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_FINUP))
+		hash_mode |= DTHE_HASH_MODE_CLOSE_HASH;
+
+	if (dthe_hash_has_flag(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL)) {
+		for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
+			writel_relaxed(rctx->idigest[i],
+				       sha_base_reg +
+				       DTHE_P_HASH512_IDIGEST_A +
+				       (DTHE_REG_SIZE * i));
+
+		writel_relaxed(rctx->digestcnt[0],
+			       sha_base_reg + DTHE_P_HASH512_DIGEST_COUNT);
+	} else {
+		hash_mode |= DTHE_HASH_MODE_USE_ALG_CONST;
+	}
+
+	writel_relaxed(hash_mode, sha_base_reg + DTHE_P_HASH512_MODE);
+	writel_relaxed(len, sha_base_reg + DTHE_P_HASH512_LENGTH);
+
+	dmaengine_submit(desc_out);
+
+	dma_async_issue_pending(dev_data->dma_sha_tx);
+
+	ret = wait_for_completion_timeout(&rctx->hash_compl,
+					  msecs_to_jiffies(DTHE_DMA_TIMEOUT_MS));
+	if (!ret) {
+		dmaengine_terminate_sync(dev_data->dma_sha_tx);
+		ret = -ETIMEDOUT;
+	} else {
+		ret = 0;
+	}
+
+	/* Poll output ready status register */
+	if (!ret)
+		ret = readl_relaxed_poll_timeout(sha_base_reg + DTHE_P_HASH_IRQSTATUS, _status,
+						 (_status & DTHE_HASH_IRQSTATUS_OP_READY),
+						 10, DTHE_POLL_TIMEOUT_INTERVAL);
+
+	/*
+	 * We need to read the output registers when doing final operation even in case of failure
+	 * (ret != 0) to clear them properly for future operations. Read them everytime regardless
+	 * to simplify logic here. But the function returning a non-zero value should indicate that
+	 * something went wrong and the result value should not be used.
+	 */
+	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_UPDATE)) {
+		/* If coming from update, we need to read the idigest and store it for future */
+		dst = rctx->idigest;
+		dst_len = ctx->idigest_size / sizeof(u32);
+	} else {
+		/* If coming from finup or final, we need to read the final digest */
+		dst = (u32 *)req->result;
+		dst_len = ds / sizeof(u32);
+	}
+
+	for (int i = 0; i < dst_len; ++i)
+		put_unaligned(readl_relaxed(sha_base_reg +
+					    DTHE_P_HASH512_IDIGEST_A +
+					    (DTHE_REG_SIZE * i)),
+			      &dst[i]);
+
+	/* Always need to read digestcnt to trigger completion */
+	rctx->digestcnt[0] = readl_relaxed(sha_base_reg + DTHE_P_HASH512_DIGEST_COUNT);
+	dthe_hash_flag_set(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL);
+
+hash_prep_err:
+	dma_unmap_sgtable(tx_dev, src, src_dir, 0);
+hash_err:
+	return ret;
+}
+
+static int dthe_hash_run(struct crypto_engine *engine, void *areq)
+{
+	struct ahash_request *req = container_of(areq, struct ahash_request, base);
+	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
+	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+	struct dthe_data *dev_data = rctx->dev_data;
+
+	struct sg_table src;
+	struct scatterlist *sg;
+	int src_nents = 0;
+	unsigned int bs = crypto_ahash_blocksize(tfm);
+	unsigned int tot_len = req->nbytes;
+	unsigned int len_to_process;
+	unsigned int len_to_buffer;
+	unsigned int pad_len = 0;
+	u8 *pad_buf = rctx->padding;
+	int ret = 0;
+
+	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_UPDATE)) {
+		len_to_buffer = tot_len % bs;
+		len_to_process = tot_len - len_to_buffer;
+
+		if (len_to_process == 0) {
+			ret = len_to_buffer;
+			goto hash_buf_all;
+		}
+	} else {
+		len_to_process = tot_len;
+		len_to_buffer = 0;
+	}
+
+	src_nents = sg_nents_for_len(req->src, len_to_process);
+	if (src_nents < 0) {
+		ret = src_nents;
+		goto hash_buf_all;
+	}
+
+	/*
+	 * Certain DMA restrictions forced us to send data in multiples of BLOCK_SIZE
+	 * bytes. So, add a padding 0s at the end of src scatterlist if data is not a
+	 * multiple of block_size bytes (Can only happen in final or finup). The extra
+	 * data is ignored by the DTHE hardware.
+	 */
+	if (len_to_process % bs) {
+		pad_len = bs - (len_to_process % bs);
+		src_nents++;
+	}
+
+	ret = sg_alloc_table(&src, src_nents, GFP_KERNEL);
+	if (ret)
+		goto hash_buf_all;
+
+	sg = dthe_copy_sg(src.sgl, req->src, len_to_process);
+	if (pad_len > 0) {
+		memset(pad_buf, 0, pad_len);
+		sg_set_buf(sg, pad_buf, pad_len);
+	}
+
+	ret = dthe_hash_run_dma(req, &src, len_to_process);
+	if (!ret)
+		ret = len_to_buffer;
+
+	sg_free_table(&src);
+
+hash_buf_all:
+	local_bh_disable();
+	crypto_finalize_hash_request(engine, req, ret);
+	local_bh_enable();
+	dthe_put_drvdata(dev_data);
+	return 0;
+}
+
+static int dthe_hash_transfer_to_engine(struct dthe_hash_tfm_ctx *ctx, struct ahash_request *req)
+{
+	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+	struct dthe_data *dev_data;
+	int ret;
+
+	dev_data = dthe_get_drvdata(ctx->dev);
+	if (!dev_data)
+		return -ENODEV;
+
+	rctx->dev_data = dev_data;
+
+	ret = crypto_transfer_hash_request_to_engine(dev_data->hash_engine, req);
+	if (ret != -EINPROGRESS && ret != -EBUSY)
+		dthe_put_drvdata(dev_data);
+
+	return ret;
+}
+
+/*
+ * DTHE uses the same digest-byte stream order for every algorithm; convert it
+ * to the native software state words using each hash's word encoding.
+ */
+static void dthe_hash_state_to_sw(struct dthe_hash_tfm_ctx *ctx,
+				  const u32 *hw_state, void *sw_state)
+{
+	union {
+		const u32 *u32;
+		const u64 *u64;
+	} src = { .u32 = hw_state };
+	union {
+		u32 *u32;
+		u64 *u64;
+	} dst = { .u32 = sw_state };
+	int i;
+
+	switch (ctx->hash_mode) {
+	case DTHE_HASH_SHA512:
+	case DTHE_HASH_SHA384:
+		for (i = 0; i < ctx->idigest_size / sizeof(u64); i++)
+			put_unaligned(get_unaligned_be64(&src.u64[i]), &dst.u64[i]);
+		break;
+	case DTHE_HASH_SHA256:
+	case DTHE_HASH_SHA224:
+		for (i = 0; i < ctx->idigest_size / sizeof(u32); i++)
+			put_unaligned(get_unaligned_be32(&src.u32[i]), &dst.u32[i]);
+		break;
+	default:
+		/* We should not reach here. Print a warning */
+		dev_warn(ctx->dev, "hash_mode not supported or corrupted! Results might be incorrect\n");
+		break;
+	}
+}
+
+static void dthe_hash_state_from_sw(struct dthe_hash_tfm_ctx *ctx,
+				    const void *sw_state, u32 *hw_state)
+{
+	union {
+		const u32 *u32;
+		const u64 *u64;
+	} src = { .u32 = sw_state };
+	union {
+		u32 *u32;
+		u64 *u64;
+	} dst = { .u32 = hw_state };
+	int i;
+
+	switch (ctx->hash_mode) {
+	case DTHE_HASH_SHA512:
+	case DTHE_HASH_SHA384:
+		for (i = 0; i < ctx->idigest_size / sizeof(u64); i++)
+			put_unaligned_be64(get_unaligned(&src.u64[i]), &dst.u64[i]);
+		break;
+	case DTHE_HASH_SHA256:
+	case DTHE_HASH_SHA224:
+		for (i = 0; i < ctx->idigest_size / sizeof(u32); i++)
+			put_unaligned_be32(get_unaligned(&src.u32[i]), &dst.u32[i]);
+		break;
+	default:
+		/* We should not reach here. Print a warning */
+		dev_warn(ctx->dev, "hash_mode not supported or corrupted! Results might be incorrect\n");
+		break;
+	}
+}
+
+static int dthe_hash_export(struct ahash_request *req, void *out)
+{
+	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	union {
+		u8 *u8;
+		u64 *u64;
+	} p = { .u8 = out };
+
+	if (dthe_hash_has_flag(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL))
+		dthe_hash_state_to_sw(ctx, rctx->idigest, out);
+	else
+		memcpy(out, dthe_hash_get_init_state(ctx), ctx->idigest_size);
+
+	p.u8 += ctx->idigest_size;
+	put_unaligned(rctx->digestcnt[0], p.u64++);
+
+	if (ctx->idigest_size == SHA512_DIGEST_SIZE)
+		put_unaligned(rctx->digestcnt[1], p.u64);
+
+	return 0;
+}
+
+static int dthe_hash_import(struct ahash_request *req, const void *in)
+{
+	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	unsigned int bs = crypto_ahash_blocksize(tfm);
+	union {
+		const u8 *u8;
+		const u64 *u64;
+	} p = { .u8 = in };
+
+	p.u8 += ctx->idigest_size;
+	rctx->digestcnt[0] = get_unaligned(p.u64++);
+
+	if (ctx->idigest_size == SHA512_DIGEST_SIZE)
+		rctx->digestcnt[1] = get_unaligned(p.u64);
+
+	if (rctx->digestcnt[0] % bs)
+		return -EINVAL;
+
+	rctx->flags = 0;
+
+	if (rctx->digestcnt[0] == 0 && rctx->digestcnt[1] == 0)
+		return 0;
+
+	dthe_hash_state_from_sw(ctx, in, rctx->idigest);
+	dthe_hash_flag_set(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL);
+
+	return 0;
+}
+
+static int dthe_hash_init(struct ahash_request *req)
+{
+	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+
+	rctx->flags = 0;
+	rctx->digestcnt[0] = 0;
+	rctx->digestcnt[1] = 0;
+
+	return 0;
+}
+
+static int dthe_hash_update_fb(struct ahash_request *req)
+{
+	HASH_FBREQ_ON_STACK(fbreq, req);
+	u8 state[DTHE_SHA512_STATESIZE];
+	unsigned int bs = crypto_ahash_blocksize(crypto_ahash_reqtfm(req));
+	unsigned int len_to_buffer = req->nbytes % bs;
+	unsigned int len_to_process = req->nbytes - len_to_buffer;
+	int ret;
+
+	if (!len_to_process)
+		return len_to_buffer;
+
+	ahash_request_set_crypt(fbreq, req->src, NULL, len_to_process);
+
+	ret = dthe_hash_export(req, state) ?:
+	      crypto_ahash_import_core(fbreq, state) ?:
+	      crypto_ahash_update(fbreq) ?:
+	      crypto_ahash_export_core(fbreq, state) ?:
+	      dthe_hash_import(req, state);
+
+	ret = ret ? ret : len_to_buffer;
+
+	memzero_explicit(state, sizeof(state));
+	HASH_REQUEST_ZERO(fbreq);
+	return ret;
+}
+
+static int dthe_hash_update(struct ahash_request *req)
+{
+	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+
+	if (req->nbytes == 0)
+		return 0;
+
+	if (rctx->digestcnt[1] || rctx->digestcnt[0] > U32_MAX ||
+	    overflows_type(rctx->digestcnt[0] + req->nbytes, u32))
+		return dthe_hash_update_fb(req);
+
+	dthe_hash_flag_set_op(rctx, DTHE_HASH_OP_UPDATE);
+
+	return dthe_hash_transfer_to_engine(ctx, req);
+}
+
+/*
+ * Hardware cannot do CLOSE_HASH on zero bytes of data. Fallback to software for this.
+ * Also fallback if digestcount has overflown u32 type.
+ */
+static int dthe_hash_finup_fb(struct ahash_request *req)
+{
+	HASH_FBREQ_ON_STACK(fbreq, req);
+	u8 state[DTHE_SHA512_STATESIZE];
+	int ret;
+
+	ahash_request_set_crypt(fbreq, req->src, req->result, req->nbytes);
+
+	ret = dthe_hash_export(req, state) ?:
+	      crypto_ahash_import_core(fbreq, state) ?:
+	      crypto_ahash_finup(fbreq);
+
+	memzero_explicit(state, sizeof(state));
+	HASH_REQUEST_ZERO(fbreq);
+	return ret;
+}
+
+static int dthe_hash_final(struct ahash_request *req)
+{
+	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+
+	/*
+	 * With AHASH_ALG_BLOCK_ONLY, nbytes includes the API's partial block.
+	 * Hardware can process last block of upto U32_MAX bytes which can otherwise
+	 * overflow digestcnt, given that digestcnt is less than U32_MAX before this.
+	 */
+	if (req->nbytes == 0 || rctx->digestcnt[1] || rctx->digestcnt[0] > U32_MAX)
+		return dthe_hash_finup_fb(req);
+
+	dthe_hash_flag_set_op(rctx, DTHE_HASH_OP_FINUP);
+
+	return dthe_hash_transfer_to_engine(ctx, req);
+}
+
+static int dthe_hash_finup(struct ahash_request *req)
+{
+	/* With AHASH_ALG_BLOCK_ONLY, final becomes same as finup. */
+	return dthe_hash_final(req);
+}
+
+static int dthe_hash_digest(struct ahash_request *req)
+{
+	dthe_hash_init(req);
+	return dthe_hash_finup(req);
+}
+
+static struct ahash_engine_alg hash_algs[] = {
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
+		.base.halg	= {
+			.digestsize = SHA512_DIGEST_SIZE,
+			.statesize = DTHE_SHA512_STATESIZE,
+			.base = {
+				.cra_name	 = "sha512",
+				.cra_driver_name = "sha512-dthev2",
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
+		.base.halg	= {
+			.digestsize = SHA384_DIGEST_SIZE,
+			.statesize = DTHE_SHA512_STATESIZE,
+			.base = {
+				.cra_name	 = "sha384",
+				.cra_driver_name = "sha384-dthev2",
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
+		.base.halg	= {
+			.digestsize = SHA256_DIGEST_SIZE,
+			.statesize = DTHE_SHA256_STATESIZE,
+			.base = {
+				.cra_name	 = "sha256",
+				.cra_driver_name = "sha256-dthev2",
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
+		.base.halg	= {
+			.digestsize = SHA224_DIGEST_SIZE,
+			.statesize = DTHE_SHA256_STATESIZE,
+			.base = {
+				.cra_name	 = "sha224",
+				.cra_driver_name = "sha224-dthev2",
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
+};
+
+int dthe_register_hash_algs(void)
+{
+	return crypto_engine_register_ahashes(hash_algs, ARRAY_SIZE(hash_algs));
+}
+
+void dthe_unregister_hash_algs(void)
+{
+	crypto_engine_unregister_ahashes(hash_algs, ARRAY_SIZE(hash_algs));
+}
-- 
2.34.1

