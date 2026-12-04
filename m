Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402617;
	b=enAxlE2vfrw5Z3wK/DjMKw7OQn4eJiGpTJ9Biblk9qTzh+lTnzf8e4aX8p8L7YTx0+t9
	 eRAWYQ2Ske2AfFPCQJ1ccZwzAIWbAZqegD/4riIRFZ+7y8k7q/YFHRYayeNWSPt6m1XK/
	 W0SGaNssaUbf1v5pRvvcV/K1Q7QiP+/I6n4tj2A9rn/QNSuPeFi2Z+bklcGmmRlG1+zuD
	 cGfdvr5OOdbhUkpXYzKPz+aIFZB1nZuSdfyYFfEZFUIDZA1fza8b7vqQ/+6HGfZR2VP6u
	 +qa4UxMG6QMv3j3HOKhMY97OeMZDTA5YDqb7VpXlgp0vKH6gatNt3kgAkQutvKAGC4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402617;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HjCpVw8qWmaAkNU5FfTksqnQaQqwTpWd9WIEGshVKuA=;
	b=N3Y6/WRaF6oBGGRhx3LRXpCIFj+o6CSQKRzqhMLWUXscFvszDrZTKC7ZYjv93ouDhdbX
	 Hqe2L0oPrMwdFt7ds1ruj4ZUr8P0AGx7UmNW9Emkvv0hKPwX6SNHcNFFgAuM3I3Pc8bne
	 he6aaXDOBdClUWT1qGhrEoHAw4q93rXp2lEaJWJCbN+8ctHCAXJQpjlokXJkR6yRdbjqB
	 oGLP77gKcZ0AfJnVp5awMVjqWhldPc/tkDdS3KMhrZdYG2nt6kLR1+9V7he+sSYqM0hzy
	 +QirFLXckwfXtRxFoQvNuv/WXTXgEiKgoIsmlQbM6W+X6wmTYBxyPEiAJWjeEN+w8Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=nIAUar8u;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nK0W7G6H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CAC606A32C;
	Fri,  4 Dec 2026 16:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37CAC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=nIAUar8u;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nK0W7G6H
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ESl5V181343;
	Fri, 4 Dec 2026 10:43:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=HjCpVw8qWmaAk
	NU5FfTksqnQaQqwTpWd9WIEGshVKuA=; b=nIAUar8uKN4UTgkI0uc1lIZ71tU0I
	0vOllWIoS7m8QTzBENPPBBJYOGONHJbvsIr3ADCwwYvHgqttvo8xt8YQ1MohOONZ
	EG8GL5tODMiojIh5FgbL6mOGpL20NRHQulaoL2KhwzUr8Ua5HGMRCGZK3Pv8QLLy
	vwXaqDWy/8Jl3U4QriaKe2MvjNQNB1jqls+OT+Tdoyk/+7+JMoNa8e/Z9D4jae2K
	CNnzNmlQ1s/wxiJTAkm7JZUb+Utdi0ZRaUIMZytllgQ8RiOrmc4L9DDMe6L1Lt5P
	PxE/0tusOFyvMy6zpa7IcSJunoLX/SfyJdi3BnV6VhG+3bGsUx018DHgw==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010053.outbound.protection.outlook.com [52.101.201.53])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jbq9s3bcq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:43:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FCzIScxR990nICd0HyLpbW2fCM+k6FOHWjTXbGsZofbrDjFIC2LMoLMm7hPZUYEFFL1P2MwEYVdUTP6Of/wm3AQ3Fm6G09smtY6rmXKxMGciczjlUYokm+VVZsmBcdgDwMZZbvUahv4Pkpwo+6aVN+SspbBkjjPh/srDE9XLDfe4uaXbGij3HmPT3eqOghJQhlJtdUvpHqpNVcyU3mp1LFpNqos7E4GoSwMckgMt9CrD25Cb2BxqEi9b3MDnYB/1wkr8J/K5XmTI3BlKeGpNE5hvRH/CmuT4/1bQEBhtisEfAPNwg7D977NkijyyuiEcTdWEj4HhzoAwa+fon2yjUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HjCpVw8qWmaAkNU5FfTksqnQaQqwTpWd9WIEGshVKuA=;
 b=FB7Blq49TlrhjO8e6a9bYz6FEb2O0di/NlanwKE01VdVMiwrEuB4WEtguVA0UsvuBCjKsjhW4lVcvl/nXdjXfE2Iwv4QTYYwFesX1fWfcekv5RCxwYyVVFxo6RXK2gkHRM4K8HaczKsg+FKIuew7igV2peHT1YoXj6eRJ8g2bxskLjnZTwQxPx00LJtfZrQbiGH5ap6EdsH4cJjwSVoRrkqtAkialzO+eDcwoN6LSB0LV68Ujx3lBimeq72iZSXqkXBRATHV1ZyGgfQJCn7chqFg4RR2Q10wZgWn7hWBxJ02y6am7TzRNXPuYPPahQdu+Y+qpepGqStmfazxcNlnYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=gondor.apana.org.au smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HjCpVw8qWmaAkNU5FfTksqnQaQqwTpWd9WIEGshVKuA=;
 b=nK0W7G6Hi2G1TsD7At0ImGE05sysLAIxTX+AXNS9nHFYMxFO5ZwaVZo33gKXMgLnIGbNu+VqtinK/AcprAcdD+ggHe5urvGTU6I4wc0DVJGAgsWG13qBoxIoIO219E8ZcIZiTMY34QlrbDu9UEXD4vzZ9EKc2m2LuKl6a4061+M=
Received: from CH2PR20CA0030.namprd20.prod.outlook.com (2603:10b6:610:58::40)
 by SJ5PPFEBE40EC96.namprd10.prod.outlook.com (2603:10b6:a0f:fc02::7db) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:43:20 +0000
Received: from CH01EPF000BE943.namprd02.prod.outlook.com
 (2603:10b6:610:58:cafe::58) by CH2PR20CA0030.outlook.office365.com
 (2603:10b6:610:58::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:43:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH01EPF000BE943.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:43:19 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:42:45 -0600
Received: from DLEE204.ent.ti.com (157.170.170.84) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:42:44 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 10:42:44 -0600
Received: from pratham-Workstation-PC (pratham-workstation-pc.dhcp.ti.com [10.24.53.205])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4GghqB1880698;
	Fri, 4 Dec 2026 10:42:44 -0600
From: T Pratham <t-pratham@ti.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller"
	<davem@davemloft.net>
CC: T Pratham <t-pratham@ti.com>, <linux-crypto@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Sebin Francis <sebin.francis@ti.com>,
        "Manorit Chawdhry" <m-chawdhry@ti.com>,
        Vishal Mahaveer <vishalm@ti.com>, "Praneeth Bajjuri" <praneeth@ti.com>
Subject: [PATCH v11 0/2] Add support for hashing algorithms in TI DTHE V2
Date: Fri, 4 Dec 2026 22:12:33 +0530
Message-ID: <20261204164236.489112-1-t-pratham@ti.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE943:EE_|SJ5PPFEBE40EC96:EE_
X-MS-Office365-Filtering-Correlation-Id: f21372ae-1994-440e-cffe-08df5225b3ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|6133799003|18002099003|3023799007|13003099007|261021121427099003|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261009223027099003|261021123027099003|261102123227099003|261022075727099003|261102130727099003|261009221227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	bhFOUnPUQSHXV4ElTmbpo7pqz15k7Q329ER+gaxOxwTytUJeTWTT/UmtN9jJ2m80wQWWiNO4ji8qWMFTvvq80aQ/04tCS+LIHOUqimvTVghizs/v9rqtJagQ4F7kude7MYXlZDgS1DI1mA1T/5iEQgDlLt4DsdVnaCCpyuAxMfKeT0UxBvBsiLa3b+3JysTOUiFul7d5w2whfwBECopho3tFh0Eak5kTaPQC1jnrXnK1GnqkIJb5XO7fZVGZL3xSQwq8X26fniACuZTNu/Wr3MU5xZjScEodc1LeRa7HB/oaHE01ZADeWHYdxCDFhmnaU3DZS8uoBnxxvjhwpfVEtxvCGhCtyc/CF3B5OqU/e99ZtcfC1/XLHOpAH/U2Jr0/1gfz8FeLGDPmxXIrZB9ebB2F2RusCH/TgmKcUCRDNp5V/IrBfOaU20B54It1v4AN+6AfqFvCE3rCXcu0D/vJT+QE7PlPPI0j9GrAXpVAeCFrHyyuZC3wLGIoGxUh/XgY3p9dM+xd2vIx1GPrQXbdfZb2Ca6K1Ne7Ebhfuo3D82xPqxwP306O2PzxfRsj7plN9O7zY8k5FaBnh6LUtEibRC4j1zb/WoFulP+/RujVnfepfi1zhlKo3JMzWDQBH95PzTO4Db5boMujZF97wF94dM9RAQT+JNQuTxI3xBxahBU=
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(6133799003)(18002099003)(3023799007)(13003099007)(261021121427099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022075727099003)(261102130727099003)(261009221227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HBmUzN7zzGslXX9lk9j8tXMP9uUNZOqOrq6QPpTU/FozXy2wSPOT8cpZhJrZQfHCyqst277ezlyKgD0U6a+1V/V1wg9mNcpnRLZJW/v6MZpAKAMs2cskVwS1qCwvtO/lE4uMf7gabxbREY7w1sJtoN6XqudnZaMKxX7FmKCFZnM0Qwr70+BgLP/uY173UB0McSt5SE1mtZaORugMQy1sLlEwLbyddVdOJ6M6KVTk9LJxtECn+bhM+fDAguk1wsi9tPBhunXh5V2spRG0htTM6x5mPCvlJBe/nXAcpzJLgl/dNdG/VB8eXdc/QOsZbjX0pAOKXbVAFBZO+5qTIgqmTNFHOpFHeo4O/5wC9b+iCiiQxxpFahQxtijHNvaxA2HFdUuXySWpTZWqfumFzB9MKZrcKD7cGcA72WRtKAM35zKVoHnoeKCsRoXmzRlWHGJv
X-Exchange-RoutingPolicyChecked:
	aid2nQ8w0Q2oevNZGnh1y2x6Wo4Kf/7Jj2ZR6bTmpAsYmXj4KFryNyrzJGCvCrPEQLL+LAUKhiBzHSCJb5ApNUxeJx7kui1r0kaD43y/hHHM0HXp7+OgmWYofEKo21BqWWmysJQ/l/i/5NDs+wGTHdhDZ3o+IBrDXSYNngCdLb8ms9cBzdsU/hiBXSXHVwzgu/uBnb/rCQ9Qi3igHgLgg7XMATwKYN/Oc7xRywBSV8lmsVIzOWbtYQhRIcGRyp9h1f0xF1GXZZlN74n5BRP8F0cpTlfTLltPJUYKLBdKQwePSNeBQDo7HRqh7X865pTQjHOvq0SkZ5PgbEwN0Lh1AA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:43:19.4836
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f21372ae-1994-440e-cffe-08df5225b3ed
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE943.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFEBE40EC96
X-Authority-Analysis: v=2.4 cv=TrJzFzXh c=1 sm=1 tr=0 ts=6b12edb0 cx=c_pps
 a=0vJwjWeN+wUybMchBBml3A==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=NEAV23lmAAAA:8
 a=snZgaE2kzfIizjYEWR0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX3suk/x+8UXwb
 UcsFViLuxMCUZltCxEtXfORGVMpDlTy4O/OLCP5qFSa3rnq0E3Z2lELUKvcdibAGMFR3O7/fKRa
 ggHWH4e7PSD5WrnguvRwFHgWDUOMM3M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfXw00uxD5YGVnl
 1uhrAs6pBvxTdfjhX5wFRpxP/JgcFYQ8op5lsgFH70lxv/I36nA0hJfqNGJ86UqY4Z2ldUFULQW
 fXkfEChGG/l5blIHK2u+8T4CqyTg28AP2fAD6oKfDZkQtGNh7U7R9MNWkR6sab33+5kPgUcPRI+
 OOxu4xPQgS1eTxnh+aGvLx31Xd41Z0qiAALOrA02F55rx7mQU2iUvBdaRIfGgiQ+j2zy6+LBTxR
 jESVj5alY5dggBvu96jM08ViAlz4XFO1s+m3okcfVgpscje4vdi/95+z5qMgx62w7k5uKH3BToh
 fEfWum22eSzYqio4b1/6IZgOzc8zzlWz1RKxivGM5SJ52FlTJpVLOVu53z230s+fjTiYTrrwx7k
 3VQ9uwBnr7PMu5VvivjU/WEKnU+CjmEVrwpRaSlKIoTYv1VQZ5SvQfbU5PJDdj/yNo8ImgmoC22
 hA7vgqdxf4nRPz05gsg==
X-Proofpoint-GUID: QgmmAtMeYWMRT5cGEH85JUnPLLc_Ah2i
X-Proofpoint-ORIG-GUID: QgmmAtMeYWMRT5cGEH85JUnPLLc_Ah2i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040066

DTHEv2 is a new cryptography engine introduced in TI AM62L SoC. The
features of DTHEv2 were detailed in [1]. Additional hardware details
available in SoC TRM [2]. DTHEv2 includes, among its various
sub-components, a hashing engine which is compliant with various IETF
and NIST standards, including FIPS 180-3 and FIPS PUB 198.

This patch series adds support for the hashing algorithms
SHA224/256/384/512 as well as their HMAC counnterparts for the hashing
engine of Texas Instruments DTHE V2 crypto driver.

The driver is tested using full kernel crypto selftests
(CRYPTO_SELFTESTS_FULL) which all pass successfully [3].

Signed-off-by: T Pratham <t-pratham@ti.com>
---
[1]: [PATCH v7 0/2] Add support for Texas Instruments DTHEv2 Crypto
Engine
Link: https://lore.kernel.org/all/20250820092710.3510788-1-t-pratham@ti.com/

[2]: Section 14.6.3 (DMA Control Registers -> DMASS_DTHE)
Link: https://www.ti.com/lit/ug/sprujb4/sprujb4.pdf

[3]: DTHEv2 kernel self-tests logs
Link: https://gist.github.com/Pratham-T/fd15b8e0ee815bcb420a60d451a0cf18

[4]: [PATCH v13 0/15] Fix several issues in DTHEv2 driver
Link: https://lore.kernel.org/all/20261112081204.1146395-1-t-pratham@ti.com/

Changelog:
v11:
 - Separate AES and Hashing engine tfm_ctx structs.
 - Revise hash state export/import, with only exporting/inporting
   partial state and bytecount (which the software hash uses).
 - Do endian-ness conversion of state exported/imported so that software
   gets it in the expected format.
 - Drop NO_EXPORT_CORE flag.
 - HMAC Key preprocessing rework. The key preprocess now gets completed
   within setkey function and not with the first request. As a result,
   the ctx now has the processed ipad/opad values.
 - Remove zero final handling through hardware by holding back a block.
   Thus simplifying state handling. Do software fallback for zero sized
   final/finup.
 - Renaming of some variables.
 - Re-arranging of some functions.
 - Updated to using dmaengine_desc_set_callback() utility.
v10:
 - Rebase on top of latest tree. 
 - Changed reqsize in algorithms to adjust for DMA padding.
v9:
 - Added overflow check on addition of lengths
v8: 
 - Minor fixes based on Sashiko comments on [4] and changes in [4]
v7:
 - Minor fixes based on Sashiko comments on [4]
v6:
 - Dropped MD5 and HMAC(MD5)
 - Fixed errors pointed by Sashiko
v5:
 - Removed CRYPTO_AHASH_ALG_FINAL_NON_ZERO and FINUP_MAX. Implemented
   the same mechanism in the driver itself by witholding one block in
   the req ctx. 
v4:
 - Export initial state when phash_available = 0
v3:
 - Check for error in registration individualy for hash and aes driver
   algos.
 - Fixed comment style in dthev2-common.c
v2:
 - Completely revamped the driver to use the new CRYPTO_AHASH_BLOCK_ONLY
   framework for handling partial blocks and crypto_engine for queueing.
 - Added HMAC as well.

Link to previous versions:
v10:
https://lore.kernel.org/all/20261123142918.3451969-1-t-pratham@ti.com/
v9:
https://lore.kernel.org/all/20260910180424.2131193-1-t-pratham@ti.com/
v8:
https://lore.kernel.org/all/20260910105014.1552521-1-t-pratham@ti.com/
v7:
https://lore.kernel.org/all/20260827133542.619717-1-t-pratham@ti.com/
v6:
https://lore.kernel.org/all/20260827112653.530273-1-t-pratham@ti.com/ 
v5:
https://lore.kernel.org/all/20260807110501.975130-1-t-pratham@ti.com/
v4:
https://lore.kernel.org/all/20260526094355.555712-1-t-pratham@ti.com/
v3:
https://lore.kernel.org/all/20260226131103.3560884-1-t-pratham@ti.com/
v2:
https://lore.kernel.org/all/20260121132408.743777-1-t-pratham@ti.com/
v1:
https://lore.kernel.org/all/20250218104943.2304730-1-t-pratham@ti.com/
---

T Pratham (2):
  crypto: ti - Add support for SHA224/256/384/512 in DTHEv2 driver
  crypto: ti - Add support for HMAC in DTHEv2 driver

 drivers/crypto/ti/Kconfig         |    3 +
 drivers/crypto/ti/Makefile        |    2 +-
 drivers/crypto/ti/dthev2-aes.c    |   66 +-
 drivers/crypto/ti/dthev2-common.c |   43 +-
 drivers/crypto/ti/dthev2-common.h |   86 ++-
 drivers/crypto/ti/dthev2-hash.c   | 1112 +++++++++++++++++++++++++++++
 6 files changed, 1263 insertions(+), 49 deletions(-)
 create mode 100644 drivers/crypto/ti/dthev2-hash.c

-- 
2.34.1

