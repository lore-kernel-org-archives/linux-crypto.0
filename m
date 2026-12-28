Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455425;
	b=NXsvjraMMuEl3zUVtUvHbIcN8YJTWaJAxhUYtb1pDMYNgvxqxcdjNHnvDjeBYBjBtDR/
	 UFbnnql0ZJXk3gNs5isuxxdxNMamPOd7uKpnXF4tUcckZJmgDvH+tl8yciJjPR+2vsvEy
	 kNqwlf1JZuCDBWo2fCaB/pw+mCR3PD/vzNtNOMCMPMU2xXmXv5dEPIuprqBeISuwjrJ3b
	 K0KFJV35x84TXdNTLuoljpNhGTerm949RImgpQ2OWB0C/7954adT7YYE+LBe/5kW1SOQ9
	 lINNQiwl0sPijv8luLUq3tBZEca3rUyQXULSdZ01WX3x+9R5oWKBxifCeoOFtFqYTEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455425;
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
	bh=PYnDmppmICdP9SuhNxCTtzyXi3vLE38bKy1XCSPwB5c=;
	b=Y/QIDVpSIkijxoYxL6uZKsIdV6QgQNuTHqZCPM9zV5W1V0F0raw0TmEDH+1g1WcdC8rV
	 3AvkyoiA65X8cV9RYTrU94V3wCAWPRUofA/9vmL3ynHD7969GvXWbi4PLIsJ7sEQ/hGvQ
	 55MknejI2Ksbq6ooGcW4A7K7gr9yL+V1Qhn/UO5kFmSWfOZY/TpBvCGzmStUxSwI0UH4x
	 6cYiD4pnGeapYC8Zlev2U2W7/wHwy1PgmY2d0Uol5/ac0zyjOK9ZLQ6mtXqAhWl922zjm
	 Q1XpuDjLTql8dnmcnBQRDEVn5qo+bVwcVDhxapRXQEhoy6tNH2FdatPhtX+PwMGiQMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=p7geAIfz;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ifFI4JwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A317606A687;
	Mon, 28 Dec 2026 10:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A317606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=p7geAIfz;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ifFI4JwS
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MMI32527362;
	Mon, 28 Dec 2026 04:57:02 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=PYnDmppmICdP9SuhNxCTtzyXi3vLE38bKy1XCSPwB
	5c=; b=p7geAIfzt1teYA5RhREsEOEs7rZnzf6d4KUh/CB+p+ipVWkPwXVfRbdYz
	sPZwDwkt5+5Bijy8BGs6nkl/2Tt8yoH1egmDTlQke9+IjqtWj9UOixhjntpOLm3j
	qpG3k9ru7TAFWDz6ZOqAATtoS1aglgCA1lrjQBYKHczGBeCW2JMeckem8fdGnMQz
	hH443jswurS7IyeA3gF3WLt0re0XsQXySPTGedq8aoQjpfIl9HJXFlHa6TaQ1048
	e22KsptjsEvqWMAtlaAS0NMjf+DEYWCep2OoGkyI5WXSZwJPd7fGl20PSmVLMVOj
	NDtzOw5yGRZO7UtGMjCTsuQnIvUOA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012038.outbound.protection.outlook.com [52.101.53.38])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbg5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:02 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YIBHaJ8OarzLXtS0fVCDYCK3MmPEBDDhKUphHkbpp+515wXvb5e82ikNkXcDLBcZuVO0ijvtzneiu6zSc5LmbL7YWIqE+1RJ+Za94GOEeFjJHzrHDO/WvyFX9325CnHW3090HfPduR1haE+/bosQ6/kSLTaXrxF9hPAzC5n5YfHJan5CiyMlD61KPmYl5u/it7DpIZcYanN2ZlkKHmREyJ2Gzm4EU6p96Gk7/fQGKTUoGvUPykRfsils8ULB6i6+Z+pERdeRo7FXfO1l5Y7ruSlyysztz8YJHWiN5e/76SFuNLX8jk26QkppW3CRTZFpoD4DL/JXoLWC2Zo3h6T3AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PYnDmppmICdP9SuhNxCTtzyXi3vLE38bKy1XCSPwB5c=;
 b=G3/uR1QD81MqhStJ1X/UEe2PJxlKV7vLQuh1GZJIIVQ0HzEum2ct9A5INUbMn3MRSXAdWf4pZ1ZB9revGI3oeF+duj1ekROQtWVhUcx9vKRQSVxtHjR0JlESj73/mOJ/mgniDlolX4EQCfnfwRrWk8fQ0O8by4XPZJ6ewoW0biWe0Et7KLKiGUIDG+hY8bjSwYcEMpz8x4ZleSbic0Uk4xjLUCvXqmsUL+qVs+ht1SgKaH4ZC3pyNlApwM5iFtFkclSs1MH9jKO09RTeHSHO1ZKJ6Ko3t2F/OarYBY7Iu5g+kQQwuvAzvpAvU1R8F9MV2seU3jIiklKX2Ac03cBw5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PYnDmppmICdP9SuhNxCTtzyXi3vLE38bKy1XCSPwB5c=;
 b=ifFI4JwSpBPvFWaLfybDrpBVoAiFoA6mH19F5VZDyUEyVwStiz6NTxl/ufd5181Ep4LGO+lE/Y9+40EDuznTBI+DPzngZ6MgGACCKLDgw4Uz2xwrLoc/MdmTXUYojk/FsqVSpqUXd5peC442ilhuy225VEcomPyL5zuVbgUszZ8=
Received: from MW4PR04CA0331.namprd04.prod.outlook.com (2603:10b6:303:8a::6)
 by IA1PR10MB6685.namprd10.prod.outlook.com (2603:10b6:208:41b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:58 +0000
Received: from PH7PEPF00000007.namprd04.prod.outlook.com
 (2603:10b6:303:8a:cafe::33) by MW4PR04CA0331.outlook.office365.com
 (2603:10b6:303:8a::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF00000007.mail.protection.outlook.com (10.167.243.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:58 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:37 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:37 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:37 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVd2787198;
	Mon, 28 Dec 2026 04:56:34 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:47 +0530
Subject: [PATCH v3 16/25] crypto: sa2ul - use software fallbacks for empty
 requests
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-16-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=3024;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=AAyPaurF3iNtGx9uXBRjAF6pDf938NJh3OUGN6b22uw=;
 b=jXw3f1M3FRErXpki0YJwPnUFz3PSOOZCyWDaWaPQno8rjefcWAPPMxAYZrMiXUrxFVP4DpRAq
 weUhQ8zTT/mB9f791VuOnhF7VEnH4l6sYdkv/vT0Zc1zOewrsPh0pKY
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000007:EE_|IA1PR10MB6685:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d8b2ac4-ef7a-4d77-8ded-08df64d14b50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|261223233116899003|82310400026|18002099003|22082099003|10067099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|261022105027099003|261022113327099003|261022075727099003|261028144727099003|261021121427099003|261021133027099003|261021123027099003|261021135927099003|261021130227099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	6uFwsktsgMi4c8M8EaGI63AbIwwX+ucjWQRKwP3bnIor9J70SZldwEXh3/aop43vc7TPdBjFa2Y5W3wY2yvaaSuLRD5RTcI9MlQg4aBbK5KVrbV1VgRjJbz3UqhRTtjILoyfzXsbYGMsKi2pcb4FUtVhzj3rT4olH/2xbFpWa/ewgUjDTPOPYVdjD+PiLOxtkXaQ8J4WqLIJrYfXbKYROu/wzl3ErE/pTnw4i81XReZzBBabf5tZzzf9zuYZv08ZP4ot6xB/OnF19G1b1FrGXAT8vVuYDSpIn2E9n6G6e0HuSOVD+GukfIQWVCwSNzGPlBSWAr3QFPq4ZZMjDjWRlhGHA1UzB00DX2skOwu2bzzkxI7QPeqAlBEU692Z86yH7rkR0weOLFqis8oPqxbpxG0IkYiX50b4D0DuhhDWw2V4EqDq/eQaIf9BnySzYJKu86cf0Nh6/l3wJp8DSf7FG8i7sIeOKq2eFNnH4YysRp8IAcFtMeCetRXSCZ0mqa/Uf7TlqkxvWDVuPHApS2vkaaQDlIq5pgWgjzk6R7gHURmFbr11+oGQ9BDowFi+7mV9kzjNuFXtMhS0VdSQTg9yo1dcBWGRCQ892yTfSqQNYQPNQEnm0qJPFqRSkwrt/4N+KmykNlVwHIcX3eJEMiEzS9K5f1VsRT0lSMRe7TCH0BEZ4tgeTKnX9FjUcRXTptMiVPhGkjJDC5wnKfAPTG/vKQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(261223233116899003)(82310400026)(18002099003)(22082099003)(10067099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(261022105027099003)(261022113327099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021135927099003)(261021130227099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JRoT9bR0/BIourX7VuFE+oBiwsngsfmwL7q5NCXYkH51JEs/4X1Nw84TK+42qcPL0sPxgHap1cH23M5lmsHpMSQ8UgAb/4Yl2LwF1fVLrfuN8GAK/EjdQv3/kMttgTrm23G5POqPgUNrEvfPCvYeRJGhAwiBK8A4HAGml7pWevInqPHxD5YguRXnwOiPgXC7rUtTLSIE9F4de5vBpnakIp8iYLcFf4+/eObqBJ2eJL9dJgGyGJC3Pku8yCcQU3WHbu8dfGB1mEL/jYcds5/z4A2LX1EYy1VKFO7uE6EUT0Hb9q3tMzXvz8PlkiIFSbg+pSKg0dRgUS7rkaEWu0ZVa5GXvxI0ikmlrgG6EG/wS8qSfAi8e5agH32wSVFvTzMz9X6F54eZuPH1UaihYdFkoI6uf9EhYjRhFGGa+nEnJACR8YFWNw9QxiQ7uGq8mPpy
X-Exchange-RoutingPolicyChecked:
	BaaiUT80CVS9cSp2vn6BRIDw16BY8b/nft7+w/9IZAI1eW7qt6eG2PRxmnF+mPMBl0PIa1xsKLFzIv9j8BC/zTOn4MBUZ3/09xxy24tN4qbP9KxDdIEKfnryG/rQPXaTSbm0fmu8MnSNTtzfmy1/lLHxTiTW2FqL+gpv56Aa46OAEcdMCyBk5Yvsup5Y6mHWsUq443P6hGKLugqD0E0lq2D74w/O7xI/x1uZAp/t0wgh6vEwbNtZfPWSAnvwQuhELwqOUHVsMG7egzKGC2L3xkeE+DzRchnjO5pNfHV4qFGBIvpvaAR+pINQcQk3M1qkRUW1FOvXPct76rwA44ROPw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:58.3394
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d8b2ac4-ef7a-4d77-8ded-08df64d14b50
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000007.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6685
X-Proofpoint-ORIG-GUID: oTm3WSnsytPJsImvYGz_71ySwNWTDhed
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXyRFvlrDMQDRD
 6utZv5vdVmVVLJZZ1Xh4Ux+0V7yWTVkesZ15D4kcRO+gxUsrsj8mnz2mq0gIZfwaiH2s1BJyIXw
 em+GN/NfUmZO1EYqGor3sxKKbqb/8z4=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b32407e cx=c_pps
 a=EbvyHBp0GqBzY/XWR/wUiw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=EmpfQGyPnwHbklcvdZ8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: oTm3WSnsytPJsImvYGz_71ySwNWTDhed
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5zyXUX0ZDHcr
 12Dt40pWubHhkHx+gPKzufbVaRKTaQvJ43y7hiLrXlVBW11gyYThTl0yEIWhqamrriUIEnq+NEE
 E6JwvQjBQFUMKuUXnoi2W60S30Sq6q4Yx6FEALJSLsKfyKFAmA7yW3pfxxacLQoJuAmOuYLR1mI
 SmADxaO0AChf1choM2cxFhHG4B2MYcpq6C7FYTbYCFuF93zgf3mz6JdcA1rMr3btc+5y0WqWKXU
 9+PxUcDBo70JPyI8xsHQLmDT8IZ9bPb9fp0tSle/G3x5fcR/obiwoPxrLXh8iidPALldmYQxsfZ
 sqN0GQnj6oyktUl00xtezHjfIICSWO+t8nwNzVr/W1aW6MOttvQpOjkg5dBmUY00YGQv7I/Dqz+
 QnKspUSVfcNQ+YujLDUHKPzNIEPS1JybaclVVq0u66c6nd/ECiZmiiZAPlyyyHyiANA9TNqsBDI
 Ek+lHc1qC4gd4GewOCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Empty AEAD requests with no associated data or payload reach DMA setup
with no data to map. This affects encryption of an empty message and
decryption of a tag-only message.

Route those requests through the existing software fallback. Use the
same approach for empty skcipher and SHA requests, replacing the special
zero-length cipher return and precomputed empty-message hash helper.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 35 ++++-------------------------------
 1 file changed, 4 insertions(+), 31 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 5e342f1442ed..205a67a1f761 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -1218,14 +1218,11 @@ static int sa_cipher_run(struct skcipher_request *req, u8 *iv, int enc)
 	struct crypto_alg *alg = req->base.tfm->__crt_alg;
 	struct sa_req sa_req = { 0 };
 
-	if (!req->cryptlen)
-		return 0;
-
 	if (req->cryptlen % alg->cra_blocksize)
 		return -EINVAL;
 
 	/* Use SW fallback if the data size is not supported */
-	if (req->cryptlen > SA_MAX_DATA_SZ ||
+	if (!req->cryptlen || req->cryptlen > SA_MAX_DATA_SZ ||
 	    (req->cryptlen >= SA_UNSAFE_DATA_SZ_MIN &&
 	     req->cryptlen <= SA_UNSAFE_DATA_SZ_MAX)) {
 		struct skcipher_request *subreq = skcipher_request_ctx(req);
@@ -1294,28 +1291,6 @@ static void sa_sha_dma_in_callback(void *data)
 	ahash_request_complete(req, 0);
 }
 
-static int zero_message_process(struct ahash_request *req)
-{
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	int sa_digest_size = crypto_ahash_digestsize(tfm);
-
-	switch (sa_digest_size) {
-	case SHA1_DIGEST_SIZE:
-		memcpy(req->result, sha1_zero_message_hash, sa_digest_size);
-		break;
-	case SHA256_DIGEST_SIZE:
-		memcpy(req->result, sha256_zero_message_hash, sa_digest_size);
-		break;
-	case SHA512_DIGEST_SIZE:
-		memcpy(req->result, sha512_zero_message_hash, sa_digest_size);
-		break;
-	default:
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
 static int sa_sha_run(struct ahash_request *req)
 {
 	struct sa_tfm_ctx *ctx = crypto_ahash_ctx(crypto_ahash_reqtfm(req));
@@ -1325,10 +1300,7 @@ static int sa_sha_run(struct ahash_request *req)
 
 	auth_len = req->nbytes;
 
-	if (!auth_len)
-		return zero_message_process(req);
-
-	if (auth_len > SA_MAX_DATA_SZ ||
+	if (!auth_len || auth_len > SA_MAX_DATA_SZ ||
 	    (auth_len >= SA_UNSAFE_DATA_SZ_MIN &&
 	     auth_len <= SA_UNSAFE_DATA_SZ_MAX)) {
 		struct ahash_request *subreq = &rctx->fallback_req;
@@ -1796,7 +1768,8 @@ static int sa_aead_run(struct aead_request *req, u8 *iv, int enc)
 		auth_size -= crypto_aead_authsize(tfm);
 	}
 
-	if (req->assoclen > U8_MAX || auth_size > SA_MAX_DATA_SZ ||
+	if (!auth_size || req->assoclen > U8_MAX ||
+	    auth_size > SA_MAX_DATA_SZ ||
 	    (auth_size >= SA_UNSAFE_DATA_SZ_MIN &&
 	     auth_size <= SA_UNSAFE_DATA_SZ_MAX)) {
 		struct aead_request *subreq = aead_request_ctx(req);

-- 
2.43.0

