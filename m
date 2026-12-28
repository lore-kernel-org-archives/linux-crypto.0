Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455462;
	b=2SXI1+whESZUCn1oamvql1rZtDrm70G4MNedIqvjmCq+KzdKJzytzZqg0fXuphm+YYEc
	 JOM82oXVcg3xDEiY8bZZnAXeKLDG02RjhTAIybIEeS5h2qtputu30MWvWwMQh+df5tIXe
	 zsSODcuGTAbDzxMr7jaqb/NBlPJUtTJR+HA/YFZGr5zqW2dE1gupMRZFtAu8KuKxhvXJB
	 ccqouxGJ6mV3u9zq1I6jjkaMYK0N57nzpveFVNXCyXEPX1eHFCuzZ5wEgA2eySh7xNYKh
	 HypVEXGsxikh9hJb7OiMeVirqbYoLxwFHGBmRFs6DgORAVky/GZSe/JSa92vcn+hJjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455462;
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
	bh=bdTVOcz9Y93ijePsPIyb7/PU5udPUg3fE7AGcuRQ39o=;
	b=XujLKjhIrFe64qeMuioIoxFZ3mi/4zmSVizFmTMFviKgnuC0t53196/rqMAC1NyqtS3d
	 a9pUWFEQPy+4/LlD1DdxATc9300OJOfIO3V2/8DraS1Kay/4je0/fBUoj1kHseLnEjqyQ
	 g2Zi9TjDwaj6twZq+C5SASvVluBWi21+ao5gwhJdAFOzkvyjruQq1ZOd0qzASLKuoZvvf
	 257j19Y0x8Qq5E1O1B+LNq7TNfRTebgEW30AAlEXVswZdx5fl9hkwCq1oedNfahyVg1ry
	 pH3E55meCNRwWMeZIbn62HM6fSQgKuRVqaszdQNruHMGuHVHreszTfA7ErEUab9oMew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=HtmS5mga;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XhOyt7KI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4B2606A683;
	Mon, 28 Dec 2026 10:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE4B2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=HtmS5mga;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XhOyt7KI
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oVAw4054458;
	Mon, 28 Dec 2026 04:57:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=bdTVOcz9Y93ijePsPIyb7/PU5udPUg3fE7AGcuRQ3
	9o=; b=HtmS5mgaS7YDEZfE86mHrIdUPv4QKjicOjkYdZGf8S6jaz7rG0rj982qm
	XQkNW/+3jcT5xrd+SNZOBicKgSJRrM53yPy/y9b4MuJWUetl1225a0DlQwUfCdRq
	Dhrw5cw7Rin9bloxmDnpOvegvI9vjqc4U3rXRkJUSpkxKGq5XjqGW7paiz7NtGM7
	ZcLPEPT8UTEd1sp5khU7eEbjXgE3zRpnKMLkOTSuG+FfXEIEJ99YJv5AEyAxqoc4
	5EoMDhyfqJajtI0rE2oiEJCeSegs4F1poUjaQMV+wusefHojsUidBmNQYiGayr7z
	oq/Dh0sPwyXdKyVaudjlBaaDjbtLw==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012048.outbound.protection.outlook.com [40.107.209.48])
	by m0384305.ppops.net (PPS) with ESMTPS id 4ju0dscf07-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ns4WhQ8GhHJjLDTkn/ZdsizPDyjhGYmvbH4OHrDNfjFN9TBnhrJmOhtUH9GQ7pNROYniEa9b+6mAtaHrmE1oCsBw1erYM271DVGT3oriTNuZAZNQUQN1ya8nzbLEuhtLsiWZl46xkuG+f8omTlCm47vsNuXC6AgJkAth9bQ7mAb+FYYyMpumoFhBzV+4V+VEhiwDEy8oe+v5XJgVlxT9Df8RGlSuWvKkznAIz2xTWcMTOzkM+WEdPTA/Jg7LwnkEz1aO9Vz8SbVZhH9WGLRARenL8+aFwWyX2BBsAQXqui6V+s3zrYKyHpU79NtGJAGQqYHa/7EQxSo3VURMuK5rSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bdTVOcz9Y93ijePsPIyb7/PU5udPUg3fE7AGcuRQ39o=;
 b=TNDsyvKcnOICRhZlCUriaTZvRVJ/esBOAPd4Y1L7casemptZ2OxoQDSSziL73jd7EL/d8fnFiiiAwKOuLcCraaQ3iWVFbltEirDeUrMN3m1ctCd3r8nd/I8p7IXPAPmumumQEg+oeEOR3OMvvdEm3YCNDVwrm8CvHtAsarTm0Si0VdAkCAP7gSgYrsxD9Nuc3oPe1Ji6rzvuYI+STrzDNq+umSyYKAQQyGVOlMas0uGMHRo2FD77jsNc61i7LXcsVO4TIN7m60mAlZHA9TbluLVJrE6MAezLgIfxr+a2Rc+UoETQVv0Rv92QHIyD0ulV2fZNprYGqcwnjBc3B4W9Sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bdTVOcz9Y93ijePsPIyb7/PU5udPUg3fE7AGcuRQ39o=;
 b=XhOyt7KIrKiVmWPZbHdLvG6n8/f9PAZSVGaZp73XM1SpENuUVr3vNs/oZ3hY7ebUC9but9tqj/SJw35HWefq6kJP+IZV1sxG+mFYuavJgPSn6rEthBH7pwKO3ynU5hbMWt45iQpRrugDbGFMs6accI9F/4c5WWZb+g2a0FV+ZOY=
Received: from MW4PR03CA0297.namprd03.prod.outlook.com (2603:10b6:303:b5::32)
 by FT1PR10MB985787.namprd10.prod.outlook.com (2603:10b6:170:1d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:57:35 +0000
Received: from EA8PEPF00000007.namprd05.prod.outlook.com
 (2603:10b6:303:b5:cafe::98) by MW4PR03CA0297.outlook.office365.com
 (2603:10b6:303:b5::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:57:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 EA8PEPF00000007.mail.protection.outlook.com (10.167.249.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:57:33 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:57:00 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:57:00 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:57:00 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVk2787198;
	Mon, 28 Dec 2026 04:56:57 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:54 +0530
Subject: [PATCH v3 23/25] crypto: sa2ul - route requests through
 crypto_engine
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-23-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=34088;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=nAjxrwdht+RTYfBKDTkQlRYUEYIH2WMSmLiIMTTlT38=;
 b=SsZ73a3CyYj8QgVSOz8lJnJCWnzH/JC06wd9pSY1k9Qk+Wl6ZzX2X6xTZuIXwNdKuhQ152GDm
 r9uiFi9kvHoAa8AYoyWNDyP016HpiCqBwRx7nWqaeKPJ4YYpuh06Ea0
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000007:EE_|FT1PR10MB985787:EE_
X-MS-Office365-Filtering-Correlation-Id: 97fe524b-be15-43f2-6db5-08df64d16027
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261102130727099003|261026121527099003|261026140227099003|261009223027099003|6133799003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	6yQNuQzz4ldi/ewIDpCeSmZQF0c/s5DF/11KfPGv/wLf5hS5ARchDtCYoT12+QG/NEbNEHLeVdXIRXBdISbIQM5pvu6TEVhhM0HAH9K4QGuUfb06J2898hMP2sHMMZdGHHz7jBosP5BSiL2QXWCOLhM65raFlOjc9S/66udO4GZJFQumiFUhPmwcVmT58rYNkX/kIcbarLwKXItMn5i9P8DMQOO3TI7bJsHVcGxmAUHcplAho7IsBWQKvlz86zvFTeKnHD7OOPYVcze0PUlqXUChwEQUNvbnjxS3rsdKHv7A3q62TV4lSwPkr+LJRvpcVkg8+MYlxnk4Phk1KsnTEmNVlV48uPyvBH3d1vA5wAK+Ym4J4pS/nUzFyIbmRVMEYTP/jflrtBuVt7Ki/AJuCH7e7O/sZHVeKnm9wt/ptquqdx3tXs2g0jXVC9Mln1IBhgiOUhSEqmWJY22cFeVNumsH9okcD+dH/ThwP9Sjjg6UhjKtsrCTgBtQKNgzaJw4VoZepAY82eUUqC8oOiLbj+tF07asAuQ+WVWBkF3QwTsFAso+gTPUrH6NK7BSlW/Uh5SrSR+MKV7tHtt3+Zs3usDdF9KCdOJBpUjK74vQSdDSmfj3Et8uqlQJmMan6ugv4GtUVP0T3o+XXTHFBS+NqMHGWBzVMYGJUfRXqXZqSeB05akaySmqF2fbFFWj0Xfu8p0QkwssF4L+Gq8e0GKMxA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102130727099003)(261026121527099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8rV+FnHpbgbaN6lNWMtqgOz1wgEqj9+fPIIXLMe68heQ8wrwhVvMMGFPuzGmHyWTu214O6/iWQSIBVsCoLvsg21Cd0gq+rzuOxIeqY4dGoKPVQ7tDi23AOgrUyAtzxXkA8hPN34OGF1hhRk1aG0d8l07n95FPKNtg6xC4Ztq17iOVg/pCN9lSxpcC0Gl4yGGZBZsCp5nJtCQ0gn2rkYo9RYiWJkUmmH1xgf6LrOiCSHG1lMT6G58SYVR20RTDczFeLrEU8Nlvvvs0Q9WpAObHcyP/p7kPiUIzsoO5Sa+/U071Cx8TQ7q8F7xUX8S6Ot9W9OJzxVv00HAroXa52P6L/SlmzDMqnCT5yKHaOW4zDrdAqxtsWAThE2oJjNx70eLGRQhPA3bpyWBFw0bp/OiBaSTRAtVtMqSSJzZoAnKi8mPUL6cHT5cn9lzm4msDrf6
X-Exchange-RoutingPolicyChecked:
	pTqI3JUmTIKkdnyYKOVQtBs7o1RPZT9Q4boD+ojLzLrOQ8woENrUi3ppewp3y2bPQL3e2vwv7o5+BCDKBsbY0nVtug9KsfEOv5XE6apP5D34kj1hLzU4mpgtUoqZKF8NdhS8xsz6KaUp7+sF9i81YUGV55ZmZjoKmdrK7bZZHNedsEaHWuYg6slwye/V1YvdVZBusjOzD8hrmnKpzO+lbaDRarQT9+Cs93BbO1677kYWGYhTb8f1XonyXsHrWU85wAwkUb4wnSjcSyICOMgkILYoGIA9qgdHU66c46bC2WZH1DvfYuwcvv7GFIXwFgv2bd/qwo7MwrtUzv0wnQUClQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:57:33.2744
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 97fe524b-be15-43f2-6db5-08df64d16027
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000007.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR10MB985787
X-Proofpoint-ORIG-GUID: pfVz7vq7q19nz2XUEN3LVtyfrqa6sz8N
X-Proofpoint-GUID: pfVz7vq7q19nz2XUEN3LVtyfrqa6sz8N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5xhy7syWN4Ud
 wA69gfp5kPBtSa3JlTZwfh/zjU+NheXGyNWCovLsUhqeMcsyhUJ58z94+4x9gakipRoCcdiV1sj
 9JZ45SolhRIorRczGeBqUHMMCILC/vU=
X-Authority-Analysis: v=2.4 cv=JcEpPkKV c=1 sm=1 tr=0 ts=6b3240a2 cx=c_pps
 a=L+VognwtS2MEOC44XfDnJQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=nLdIv6MJ7ZOJgqekQcgA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXzeu0/9dRI/O5
 BGJz4px5wwTEpM6WqZWc9Pv2ZgkC4Ar45moYOXBdcZPvLCGg+peE/uk5kPhqlhf1Q1lw5JCdPSn
 WmQ1leCiZhsC6fHFbcol0GHrVpcJZUxBCurThuWx8uALBDTNnBcamgJqwfVgk6EGkx8fIXK9Ah8
 BlhPmW1qM3OfS9VfZGCib5hc34EGsXg6lHvuqrXXz/RQXlvstxZcMsH5NMlw87dBPsdD6Fc5Y3p
 aqRMSeHytxvnA+Of1VWMrJCvmUR27GM6XemSJLSjOjBTQUu1ubyGgf2KPxUSioGLZT8lM24bo5V
 YclqXQFqiJ1F+91hllzoPKJxXOVI+56yQAseDYIonyZuD+zqH3Nkams+ecgLMVeL84cL1LER7DG
 NnWuC01e+LDGyqO07htN+q+1H50iQU08CP+Zf7OEDO2FjpForJtNcue/KEgrwg20ewf0l1zPf7r
 V8M8PeXUTF5Dol4f1HA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Use crypto_engine to queue skcipher, ahash and AEAD requests and
process them in a sleepable context. Keep the cipher and AEAD operation
direction in each request context until submission.

Allocate and start the engine during probe, and release it on teardown.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/Kconfig |   1 +
 drivers/crypto/sa2ul.c | 649 ++++++++++++++++++++++++++++++++-----------------
 drivers/crypto/sa2ul.h |  28 +++
 3 files changed, 454 insertions(+), 224 deletions(-)

diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
index 948d081b2dfd..5d3da2ad9325 100644
--- a/drivers/crypto/Kconfig
+++ b/drivers/crypto/Kconfig
@@ -779,6 +779,7 @@ config CRYPTO_DEV_SA2UL
 	select CRYPTO_ALGAPI
 	select CRYPTO_AUTHENC
 	select CRYPTO_DES
+	select CRYPTO_ENGINE
 	select CRYPTO_SHA1
 	select CRYPTO_SHA256
 	select CRYPTO_SHA512
diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 0867b53de49c..fb4d9ada7aa7 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -12,6 +12,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
 #include <linux/dmapool.h>
+#include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/mempool.h>
 #include <linux/module.h>
@@ -22,6 +23,7 @@
 #include <linux/pm_runtime.h>
 
 #include <crypto/aes.h>
+#include <crypto/algapi.h>
 #include <crypto/authenc.h>
 #include <crypto/utils.h>
 #include <crypto/des.h>
@@ -31,6 +33,7 @@
 #include <crypto/scatterwalk.h>
 #include <crypto/sha1.h>
 #include <crypto/sha2.h>
+#include <crypto/engine.h>
 
 #include "sa2ul.h"
 
@@ -143,9 +146,9 @@ struct algo_data {
 struct sa_alg_tmpl {
 	u32 type;		/* CRYPTO_ALG_TYPE from <linux/crypto.h> */
 	union {
-		struct skcipher_alg skcipher;
-		struct ahash_alg ahash;
-		struct aead_alg aead;
+		struct skcipher_engine_alg skcipher;
+		struct ahash_engine_alg ahash;
+		struct aead_engine_alg aead;
 	} alg;
 	bool registered;
 };
@@ -169,6 +172,7 @@ struct sa_mapped_sg {
  * struct sa_rx_data: RX Packet miscellaneous data place holder
  * @req: crypto request data pointer
  * @ddev: pointer to the DMA device
+ * @pdata: owning SA device
  * @tx_in: dma_async_tx_descriptor pointer for rx channel
  * @mapped_sg: Information on tx (0) and rx (1) scatterlist DMA mapping
  * @enc: Flag indicating either encryption or decryption
@@ -178,6 +182,7 @@ struct sa_mapped_sg {
 struct sa_rx_data {
 	void *req;
 	struct device *ddev;
+	struct sa_crypto_data *pdata;
 	struct dma_async_tx_descriptor *tx_in;
 	struct sa_mapped_sg mapped_sg[2];
 	u8 enc;
@@ -953,6 +958,8 @@ static void sa_free_sa_rx_data(struct sa_rx_data *rxd)
 {
 	int i;
 
+	rxd->pdata->rxd = NULL;
+
 	for (i = 0; i < ARRAY_SIZE(rxd->mapped_sg); i++) {
 		struct sa_mapped_sg *mapped_sg = &rxd->mapped_sg[i];
 
@@ -966,10 +973,29 @@ static void sa_free_sa_rx_data(struct sa_rx_data *rxd)
 	kfree(rxd);
 }
 
+static struct crypto_async_request *sa_cancel_dma(struct sa_crypto_data *data)
+{
+	struct crypto_async_request *req = NULL;
+
+	dmaengine_terminate_sync(data->dma_tx);
+	dmaengine_terminate_sync(data->dma_rx1);
+	dmaengine_terminate_sync(data->dma_rx2);
+
+	/* Termination does not invoke callbacks for the discarded descriptors. */
+	if (data->rxd) {
+		req = data->rxd->req;
+		sa_sync_from_device(data->rxd);
+		sa_free_sa_rx_data(data->rxd);
+	}
+
+	return req;
+}
+
 static void sa_aes_dma_in_callback(void *data,
 				   const struct dmaengine_result *dma_result)
 {
 	struct sa_rx_data *rxd = data;
+	struct sa_crypto_data *pdata = dev_get_drvdata(sa_k3_dev);
 	struct skcipher_request *req;
 	u8 *result;
 	__be32 *mdptr;
@@ -992,7 +1018,7 @@ static void sa_aes_dma_in_callback(void *data,
 
 	sa_free_sa_rx_data(rxd);
 
-	skcipher_request_complete(req, err);
+	crypto_finalize_skcipher_request(pdata->engine, req, err);
 }
 
 static int
@@ -1039,6 +1065,7 @@ static int sa_run(struct sa_req *req)
 	rxd = kzalloc_obj(*rxd, gfp_flags);
 	if (!rxd)
 		return -ENOMEM;
+	rxd->pdata = pdata;
 
 	if (req->src != req->dst) {
 		diff_dst = true;
@@ -1215,6 +1242,7 @@ static int sa_run(struct sa_req *req)
 	dmaengine_submit(tx_out);
 	dmaengine_submit(rxd->tx_in);
 
+	pdata->rxd = rxd;
 	dma_async_issue_pending(dma_rx);
 	dma_async_issue_pending(pdata->dma_tx);
 
@@ -1226,12 +1254,77 @@ static int sa_run(struct sa_req *req)
 	return ret;
 }
 
-static int sa_cipher_run(struct skcipher_request *req, u8 *iv, int enc)
+static void sa_complete_req(struct crypto_engine *engine,
+			    struct crypto_async_request *req, int err)
+{
+	struct skcipher_request *skreq;
+
+	local_bh_disable();
+	switch (crypto_tfm_alg_type(req->tfm)) {
+	case CRYPTO_ALG_TYPE_SKCIPHER:
+		skreq = container_of(req, struct skcipher_request, base);
+		crypto_finalize_skcipher_request(engine, skreq, err);
+		break;
+	case CRYPTO_ALG_TYPE_AHASH:
+		crypto_finalize_hash_request(engine,
+					     container_of(req, struct ahash_request, base),
+					     err);
+		break;
+	case CRYPTO_ALG_TYPE_AEAD:
+		crypto_finalize_aead_request(engine,
+					     container_of(req, struct aead_request, base),
+					     err);
+		break;
+	}
+	local_bh_enable();
+}
+
+static int sa_run_one(struct sa_req *req)
+{
+	struct sa_crypto_data *data = req->ctx->dev_data;
+	int ret;
+
+	mutex_lock(&data->dma_lock);
+	ret = READ_ONCE(data->stopping) ? -ESHUTDOWN : sa_run(req);
+	mutex_unlock(&data->dma_lock);
+	if (ret == -EINPROGRESS)
+		return 0;
+
+	/* Finalize setup failures here so the engine can dequeue another request. */
+	sa_complete_req(data->engine, req->base, ret);
+
+	/* The request was completed above; do not let the engine complete it again. */
+	return 0;
+}
+
+static void sa_stop_engine(struct sa_crypto_data *data)
+{
+	struct crypto_async_request *req;
+	unsigned long flags;
+
+	spin_lock_irqsave(&data->request_lock, flags);
+	WRITE_ONCE(data->stopping, true);
+	spin_unlock_irqrestore(&data->request_lock, flags);
+
+	/* Wait for setup, then stop DMA and synchronize its completion callbacks. */
+	mutex_lock(&data->dma_lock);
+	req = sa_cancel_dma(data);
+	mutex_unlock(&data->dma_lock);
+	if (req)
+		sa_complete_req(data->engine, req, -ESHUTDOWN);
+
+	/* Queued requests now fail in sa_run_one() without submitting DMA. */
+	crypto_engine_exit(data->engine);
+}
+
+static int sa_cipher_run(struct skcipher_request *req, int enc)
 {
 	struct sa_tfm_ctx *ctx =
 	    crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
 	struct crypto_alg *alg = req->base.tfm->__crt_alg;
-	struct sa_req sa_req = { 0 };
+	struct sa_cipher_req_ctx *rctx = skcipher_request_ctx(req);
+	unsigned long flags;
+	int ret;
 
 	if (req->cryptlen % alg->cra_blocksize)
 		return -EINVAL;
@@ -1252,34 +1345,51 @@ static int sa_cipher_run(struct skcipher_request *req, u8 *iv, int enc)
 		return ret;
 	}
 
+	rctx->enc = enc;
+
+	spin_lock_irqsave(&ctx->dev_data->request_lock, flags);
+	ret = ctx->dev_data->stopping ? -ESHUTDOWN :
+		crypto_transfer_skcipher_request_to_engine(ctx->dev_data->engine, req);
+	spin_unlock_irqrestore(&ctx->dev_data->request_lock, flags);
+	return ret;
+}
+
+static int sa_cipher_do_one_req(struct crypto_engine *engine, void *areq)
+{
+	struct skcipher_request *req = container_of(areq, struct skcipher_request, base);
+	struct sa_tfm_ctx *ctx = crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
+	struct sa_cipher_req_ctx *rctx = skcipher_request_ctx(req);
+	struct sa_req sa_req = { 0 };
+
 	sa_req.size = req->cryptlen;
 	sa_req.enc_size = req->cryptlen;
 	sa_req.src = req->src;
 	sa_req.dst = req->dst;
-	sa_req.enc_iv = iv;
+	sa_req.enc_iv = req->iv;
 	sa_req.type = CRYPTO_ALG_TYPE_SKCIPHER;
-	sa_req.enc = enc;
+	sa_req.enc = rctx->enc;
 	sa_req.callback = sa_aes_dma_in_callback;
 	sa_req.base = &req->base;
 	sa_req.ctx = ctx;
 
-	return sa_run(&sa_req);
+	return sa_run_one(&sa_req);
 }
 
 static int sa_encrypt(struct skcipher_request *req)
 {
-	return sa_cipher_run(req, req->iv, 1);
+	return sa_cipher_run(req, 1);
 }
 
 static int sa_decrypt(struct skcipher_request *req)
 {
-	return sa_cipher_run(req, req->iv, 0);
+	return sa_cipher_run(req, 0);
 }
 
 static void sa_sha_dma_in_callback(void *data,
 				   const struct dmaengine_result *dma_result)
 {
 	struct sa_rx_data *rxd = data;
+	struct sa_crypto_data *pdata = dev_get_drvdata(sa_k3_dev);
 	struct ahash_request *req;
 	struct crypto_ahash *tfm;
 	unsigned int authsize;
@@ -1305,15 +1415,16 @@ static void sa_sha_dma_in_callback(void *data,
 out:
 	sa_free_sa_rx_data(rxd);
 
-	ahash_request_complete(req, err);
+	crypto_finalize_hash_request(pdata->engine, req, err);
 }
 
 static int sa_sha_run(struct ahash_request *req)
 {
 	struct sa_tfm_ctx *ctx = crypto_ahash_ctx(crypto_ahash_reqtfm(req));
 	struct sa_sha_req_ctx *rctx = ahash_request_ctx(req);
-	struct sa_req sa_req = { 0 };
 	size_t auth_len;
+	unsigned long flags;
+	int ret;
 
 	auth_len = req->nbytes;
 
@@ -1332,8 +1443,21 @@ static int sa_sha_run(struct ahash_request *req)
 		return ret;
 	}
 
-	sa_req.size = auth_len;
-	sa_req.auth_size = auth_len;
+	spin_lock_irqsave(&ctx->dev_data->request_lock, flags);
+	ret = ctx->dev_data->stopping ? -ESHUTDOWN :
+		crypto_transfer_hash_request_to_engine(ctx->dev_data->engine, req);
+	spin_unlock_irqrestore(&ctx->dev_data->request_lock, flags);
+	return ret;
+}
+
+static int sa_sha_do_one_req(struct crypto_engine *engine, void *areq)
+{
+	struct ahash_request *req = container_of(areq, struct ahash_request, base);
+	struct sa_tfm_ctx *ctx = crypto_ahash_ctx(crypto_ahash_reqtfm(req));
+	struct sa_req sa_req = { 0 };
+
+	sa_req.size = req->nbytes;
+	sa_req.auth_size = req->nbytes;
 	sa_req.src = req->src;
 	sa_req.dst = req->src;
 	sa_req.enc = true;
@@ -1342,7 +1466,7 @@ static int sa_sha_run(struct ahash_request *req)
 	sa_req.ctx = ctx;
 	sa_req.base = &req->base;
 
-	return sa_run(&sa_req);
+	return sa_run_one(&sa_req);
 }
 
 static int sa_sha_setup(struct sa_tfm_ctx *ctx, struct  algo_data *ad)
@@ -1562,6 +1686,7 @@ static void sa_aead_dma_in_callback(void *data,
 				    const struct dmaengine_result *dma_result)
 {
 	struct sa_rx_data *rxd = data;
+	struct sa_crypto_data *pdata = dev_get_drvdata(sa_k3_dev);
 	struct aead_request *req;
 	struct crypto_aead *tfm;
 	unsigned int start;
@@ -1598,7 +1723,7 @@ static void sa_aead_dma_in_callback(void *data,
 out:
 	sa_free_sa_rx_data(rxd);
 
-	aead_request_complete(req, err);
+	crypto_finalize_aead_request(pdata->engine, req, err);
 }
 
 static int sa_aead_init_tfm(struct crypto_aead *tfm, const char *fallback)
@@ -1767,19 +1892,18 @@ static int sa_aead_cbc_sha256_setkey(struct crypto_aead *authenc,
 	return sa_aead_setkey(authenc, key, keylen, &ad);
 }
 
-static int sa_aead_run(struct aead_request *req, u8 *iv, int enc)
+static int sa_aead_run(struct aead_request *req, int enc)
 {
 	struct crypto_aead *tfm = crypto_aead_reqtfm(req);
 	struct sa_tfm_ctx *ctx = crypto_aead_ctx(tfm);
-	struct sa_req sa_req = { 0 };
+	struct sa_aead_req_ctx *rctx = aead_request_ctx(req);
 	u64 auth_size;
-	size_t enc_size;
+	unsigned long flags;
+	int ret;
 
-	enc_size = req->cryptlen;
 	auth_size = (u64)req->assoclen + req->cryptlen;
 
 	if (!enc) {
-		enc_size -= crypto_aead_authsize(tfm);
 		auth_size -= crypto_aead_authsize(tfm);
 	}
 
@@ -1802,271 +1926,330 @@ static int sa_aead_run(struct aead_request *req, u8 *iv, int enc)
 		return ret;
 	}
 
+	rctx->enc = enc;
+
+	spin_lock_irqsave(&ctx->dev_data->request_lock, flags);
+	ret = ctx->dev_data->stopping ? -ESHUTDOWN :
+		crypto_transfer_aead_request_to_engine(ctx->dev_data->engine, req);
+	spin_unlock_irqrestore(&ctx->dev_data->request_lock, flags);
+	return ret;
+}
+
+static int sa_aead_do_one_req(struct crypto_engine *engine, void *areq)
+{
+	struct aead_request *req = container_of(areq, struct aead_request, base);
+	struct crypto_aead *tfm = crypto_aead_reqtfm(req);
+	struct sa_tfm_ctx *ctx = crypto_aead_ctx(tfm);
+	struct sa_aead_req_ctx *rctx = aead_request_ctx(req);
+	struct sa_req sa_req = { 0 };
+	size_t auth_size, enc_size;
+
+	enc_size = req->cryptlen;
+	auth_size = req->assoclen + req->cryptlen;
+
+	if (!rctx->enc) {
+		enc_size -= crypto_aead_authsize(tfm);
+		auth_size -= crypto_aead_authsize(tfm);
+	}
+
 	sa_req.enc_offset = req->assoclen;
 	sa_req.enc_size = enc_size;
 	sa_req.auth_size = auth_size;
 	sa_req.size = auth_size;
-	sa_req.enc_iv = iv;
+	sa_req.enc_iv = req->iv;
 	sa_req.type = CRYPTO_ALG_TYPE_AEAD;
-	sa_req.enc = enc;
+	sa_req.enc = rctx->enc;
 	sa_req.callback = sa_aead_dma_in_callback;
 	sa_req.base = &req->base;
 	sa_req.ctx = ctx;
 	sa_req.src = req->src;
 	sa_req.dst = req->dst;
 
-	return sa_run(&sa_req);
+	return sa_run_one(&sa_req);
 }
 
 /* AEAD algorithm encrypt interface function */
 static int sa_aead_encrypt(struct aead_request *req)
 {
-	return sa_aead_run(req, req->iv, 1);
+	return sa_aead_run(req, 1);
 }
 
 /* AEAD algorithm decrypt interface function */
 static int sa_aead_decrypt(struct aead_request *req)
 {
-	return sa_aead_run(req, req->iv, 0);
+	return sa_aead_run(req, 0);
 }
 
 static struct sa_alg_tmpl sa_algs[] = {
 	[SA_ALG_CBC_AES] = {
 		.type = CRYPTO_ALG_TYPE_SKCIPHER,
 		.alg.skcipher = {
-			.base.cra_name		= "cbc(aes)",
-			.base.cra_driver_name	= "cbc-aes-sa2ul",
-			.base.cra_priority	= 30000,
-			.base.cra_flags		= CRYPTO_ALG_TYPE_SKCIPHER |
-						  CRYPTO_ALG_KERN_DRIVER_ONLY |
-						  CRYPTO_ALG_ASYNC |
-						  CRYPTO_ALG_NEED_FALLBACK,
-			.base.cra_blocksize	= AES_BLOCK_SIZE,
-			.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
-			.base.cra_module	= THIS_MODULE,
-			.init			= sa_cipher_init_tfm,
-			.exit			= sa_cipher_exit_tfm,
-			.min_keysize		= AES_MIN_KEY_SIZE,
-			.max_keysize		= AES_MAX_KEY_SIZE,
-			.ivsize			= AES_BLOCK_SIZE,
-			.setkey			= sa_aes_cbc_setkey,
-			.encrypt		= sa_encrypt,
-			.decrypt		= sa_decrypt,
+			.base = {
+				.base.cra_name		= "cbc(aes)",
+				.base.cra_driver_name	= "cbc-aes-sa2ul",
+				.base.cra_priority	= 30000,
+				.base.cra_flags		= CRYPTO_ALG_TYPE_SKCIPHER |
+							  CRYPTO_ALG_KERN_DRIVER_ONLY |
+							  CRYPTO_ALG_ASYNC |
+							  CRYPTO_ALG_NEED_FALLBACK,
+				.base.cra_blocksize	= AES_BLOCK_SIZE,
+				.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
+				.base.cra_reqsize	= sizeof(struct sa_cipher_req_ctx),
+				.base.cra_module	= THIS_MODULE,
+				.init			= sa_cipher_init_tfm,
+				.exit			= sa_cipher_exit_tfm,
+				.min_keysize		= AES_MIN_KEY_SIZE,
+				.max_keysize		= AES_MAX_KEY_SIZE,
+				.ivsize			= AES_BLOCK_SIZE,
+				.setkey			= sa_aes_cbc_setkey,
+				.encrypt		= sa_encrypt,
+				.decrypt		= sa_decrypt,
+			},
+			.op.do_one_request = sa_cipher_do_one_req,
 		}
 	},
 	[SA_ALG_EBC_AES] = {
 		.type = CRYPTO_ALG_TYPE_SKCIPHER,
 		.alg.skcipher = {
-			.base.cra_name		= "ecb(aes)",
-			.base.cra_driver_name	= "ecb-aes-sa2ul",
-			.base.cra_priority	= 30000,
-			.base.cra_flags		= CRYPTO_ALG_TYPE_SKCIPHER |
-						  CRYPTO_ALG_KERN_DRIVER_ONLY |
-						  CRYPTO_ALG_ASYNC |
-						  CRYPTO_ALG_NEED_FALLBACK,
-			.base.cra_blocksize	= AES_BLOCK_SIZE,
-			.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
-			.base.cra_module	= THIS_MODULE,
-			.init			= sa_cipher_init_tfm,
-			.exit			= sa_cipher_exit_tfm,
-			.min_keysize		= AES_MIN_KEY_SIZE,
-			.max_keysize		= AES_MAX_KEY_SIZE,
-			.setkey			= sa_aes_ecb_setkey,
-			.encrypt		= sa_encrypt,
-			.decrypt		= sa_decrypt,
+			.base = {
+				.base.cra_name		= "ecb(aes)",
+				.base.cra_driver_name	= "ecb-aes-sa2ul",
+				.base.cra_priority	= 30000,
+				.base.cra_flags		= CRYPTO_ALG_TYPE_SKCIPHER |
+							  CRYPTO_ALG_KERN_DRIVER_ONLY |
+							  CRYPTO_ALG_ASYNC |
+							  CRYPTO_ALG_NEED_FALLBACK,
+				.base.cra_blocksize	= AES_BLOCK_SIZE,
+				.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
+				.base.cra_reqsize	= sizeof(struct sa_cipher_req_ctx),
+				.base.cra_module	= THIS_MODULE,
+				.init			= sa_cipher_init_tfm,
+				.exit			= sa_cipher_exit_tfm,
+				.min_keysize		= AES_MIN_KEY_SIZE,
+				.max_keysize		= AES_MAX_KEY_SIZE,
+				.setkey			= sa_aes_ecb_setkey,
+				.encrypt		= sa_encrypt,
+				.decrypt		= sa_decrypt,
+			},
+			.op.do_one_request = sa_cipher_do_one_req,
 		}
 	},
 	[SA_ALG_CBC_DES3] = {
 		.type = CRYPTO_ALG_TYPE_SKCIPHER,
 		.alg.skcipher = {
-			.base.cra_name		= "cbc(des3_ede)",
-			.base.cra_driver_name	= "cbc-des3-sa2ul",
-			.base.cra_priority	= 30000,
-			.base.cra_flags		= CRYPTO_ALG_TYPE_SKCIPHER |
-						  CRYPTO_ALG_KERN_DRIVER_ONLY |
-						  CRYPTO_ALG_ASYNC |
-						  CRYPTO_ALG_NEED_FALLBACK,
-			.base.cra_blocksize	= DES_BLOCK_SIZE,
-			.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
-			.base.cra_module	= THIS_MODULE,
-			.init			= sa_cipher_init_tfm,
-			.exit			= sa_cipher_exit_tfm,
-			.min_keysize		= 3 * DES_KEY_SIZE,
-			.max_keysize		= 3 * DES_KEY_SIZE,
-			.ivsize			= DES_BLOCK_SIZE,
-			.setkey			= sa_3des_cbc_setkey,
-			.encrypt		= sa_encrypt,
-			.decrypt		= sa_decrypt,
+			.base = {
+				.base.cra_name		= "cbc(des3_ede)",
+				.base.cra_driver_name	= "cbc-des3-sa2ul",
+				.base.cra_priority	= 30000,
+				.base.cra_flags		= CRYPTO_ALG_TYPE_SKCIPHER |
+							  CRYPTO_ALG_KERN_DRIVER_ONLY |
+							  CRYPTO_ALG_ASYNC |
+							  CRYPTO_ALG_NEED_FALLBACK,
+				.base.cra_blocksize	= DES_BLOCK_SIZE,
+				.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
+				.base.cra_reqsize	= sizeof(struct sa_cipher_req_ctx),
+				.base.cra_module	= THIS_MODULE,
+				.init			= sa_cipher_init_tfm,
+				.exit			= sa_cipher_exit_tfm,
+				.min_keysize		= 3 * DES_KEY_SIZE,
+				.max_keysize		= 3 * DES_KEY_SIZE,
+				.ivsize			= DES_BLOCK_SIZE,
+				.setkey			= sa_3des_cbc_setkey,
+				.encrypt		= sa_encrypt,
+				.decrypt		= sa_decrypt,
+			},
+			.op.do_one_request = sa_cipher_do_one_req,
 		}
 	},
 	[SA_ALG_ECB_DES3] = {
 		.type = CRYPTO_ALG_TYPE_SKCIPHER,
 		.alg.skcipher = {
-			.base.cra_name		= "ecb(des3_ede)",
-			.base.cra_driver_name	= "ecb-des3-sa2ul",
-			.base.cra_priority	= 30000,
-			.base.cra_flags		= CRYPTO_ALG_TYPE_SKCIPHER |
-						  CRYPTO_ALG_KERN_DRIVER_ONLY |
-						  CRYPTO_ALG_ASYNC |
-						  CRYPTO_ALG_NEED_FALLBACK,
-			.base.cra_blocksize	= DES_BLOCK_SIZE,
-			.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
-			.base.cra_module	= THIS_MODULE,
-			.init			= sa_cipher_init_tfm,
-			.exit			= sa_cipher_exit_tfm,
-			.min_keysize		= 3 * DES_KEY_SIZE,
-			.max_keysize		= 3 * DES_KEY_SIZE,
-			.setkey			= sa_3des_ecb_setkey,
-			.encrypt		= sa_encrypt,
-			.decrypt		= sa_decrypt,
+			.base = {
+				.base.cra_name		= "ecb(des3_ede)",
+				.base.cra_driver_name	= "ecb-des3-sa2ul",
+				.base.cra_priority	= 30000,
+				.base.cra_flags		= CRYPTO_ALG_TYPE_SKCIPHER |
+							  CRYPTO_ALG_KERN_DRIVER_ONLY |
+							  CRYPTO_ALG_ASYNC |
+							  CRYPTO_ALG_NEED_FALLBACK,
+				.base.cra_blocksize	= DES_BLOCK_SIZE,
+				.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
+				.base.cra_reqsize	= sizeof(struct sa_cipher_req_ctx),
+				.base.cra_module	= THIS_MODULE,
+				.init			= sa_cipher_init_tfm,
+				.exit			= sa_cipher_exit_tfm,
+				.min_keysize		= 3 * DES_KEY_SIZE,
+				.max_keysize		= 3 * DES_KEY_SIZE,
+				.setkey			= sa_3des_ecb_setkey,
+				.encrypt		= sa_encrypt,
+				.decrypt		= sa_decrypt,
+			},
+			.op.do_one_request = sa_cipher_do_one_req,
 		}
 	},
 	[SA_ALG_SHA1] = {
 		.type = CRYPTO_ALG_TYPE_AHASH,
 		.alg.ahash = {
-			.halg.base = {
-				.cra_name	= "sha1",
-				.cra_driver_name	= "sha1-sa2ul",
-				.cra_priority	= 400,
-				.cra_flags	= CRYPTO_ALG_TYPE_AHASH |
-						  CRYPTO_ALG_ASYNC |
-						  CRYPTO_ALG_KERN_DRIVER_ONLY |
-						  CRYPTO_ALG_NEED_FALLBACK,
-				.cra_blocksize	= SHA1_BLOCK_SIZE,
-				.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
-				.cra_reqsize	= sizeof(struct sa_sha_req_ctx) +
-						  MAX_SYNC_HASH_REQSIZE,
-				.cra_module	= THIS_MODULE,
+			.base = {
+				.halg.base = {
+					.cra_name	= "sha1",
+					.cra_driver_name	= "sha1-sa2ul",
+					.cra_priority	= 400,
+					.cra_flags	= CRYPTO_ALG_TYPE_AHASH |
+							  CRYPTO_ALG_ASYNC |
+							  CRYPTO_ALG_KERN_DRIVER_ONLY |
+							  CRYPTO_ALG_NEED_FALLBACK,
+					.cra_blocksize	= SHA1_BLOCK_SIZE,
+					.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
+					.cra_reqsize	= sizeof(struct sa_sha_req_ctx) +
+							  MAX_SYNC_HASH_REQSIZE,
+					.cra_module	= THIS_MODULE,
+				},
+				.halg.digestsize	= SHA1_DIGEST_SIZE,
+				.halg.statesize		= sizeof(struct sa_sha_req_ctx) +
+							  sizeof(struct sha1_state),
+				.init_tfm		= sa_sha1_init_tfm,
+				.exit_tfm		= sa_sha_exit_tfm,
+				.init			= sa_sha_init,
+				.update			= sa_sha_update,
+				.final			= sa_sha_final,
+				.finup			= sa_sha_finup,
+				.digest			= sa_sha_run,
+				.export			= sa_sha_export,
+				.import			= sa_sha_import,
 			},
-			.halg.digestsize	= SHA1_DIGEST_SIZE,
-			.halg.statesize		= sizeof(struct sa_sha_req_ctx) +
-						  sizeof(struct sha1_state),
-			.init_tfm		= sa_sha1_init_tfm,
-			.exit_tfm		= sa_sha_exit_tfm,
-			.init			= sa_sha_init,
-			.update			= sa_sha_update,
-			.final			= sa_sha_final,
-			.finup			= sa_sha_finup,
-			.digest			= sa_sha_run,
-			.export			= sa_sha_export,
-			.import			= sa_sha_import,
+			.op.do_one_request = sa_sha_do_one_req,
 		},
 	},
 	[SA_ALG_SHA256] = {
 		.type = CRYPTO_ALG_TYPE_AHASH,
 		.alg.ahash = {
-			.halg.base = {
-				.cra_name	= "sha256",
-				.cra_driver_name	= "sha256-sa2ul",
-				.cra_priority	= 400,
-				.cra_flags	= CRYPTO_ALG_TYPE_AHASH |
-						  CRYPTO_ALG_ASYNC |
-						  CRYPTO_ALG_KERN_DRIVER_ONLY |
-						  CRYPTO_ALG_NEED_FALLBACK,
-				.cra_blocksize	= SHA256_BLOCK_SIZE,
-				.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
-				.cra_reqsize	= sizeof(struct sa_sha_req_ctx) +
-						  MAX_SYNC_HASH_REQSIZE,
-				.cra_module	= THIS_MODULE,
+			.base = {
+				.halg.base = {
+					.cra_name	= "sha256",
+					.cra_driver_name	= "sha256-sa2ul",
+					.cra_priority	= 400,
+					.cra_flags	= CRYPTO_ALG_TYPE_AHASH |
+							  CRYPTO_ALG_ASYNC |
+							  CRYPTO_ALG_KERN_DRIVER_ONLY |
+							  CRYPTO_ALG_NEED_FALLBACK,
+					.cra_blocksize	= SHA256_BLOCK_SIZE,
+					.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
+					.cra_reqsize	= sizeof(struct sa_sha_req_ctx) +
+							  MAX_SYNC_HASH_REQSIZE,
+					.cra_module	= THIS_MODULE,
+				},
+				.halg.digestsize	= SHA256_DIGEST_SIZE,
+				.halg.statesize		= sizeof(struct sa_sha_req_ctx) +
+							  sizeof(struct sha256_state),
+				.init_tfm		= sa_sha256_init_tfm,
+				.exit_tfm		= sa_sha_exit_tfm,
+				.init			= sa_sha_init,
+				.update			= sa_sha_update,
+				.final			= sa_sha_final,
+				.finup			= sa_sha_finup,
+				.digest			= sa_sha_run,
+				.export			= sa_sha_export,
+				.import			= sa_sha_import,
 			},
-			.halg.digestsize	= SHA256_DIGEST_SIZE,
-			.halg.statesize		= sizeof(struct sa_sha_req_ctx) +
-						  sizeof(struct sha256_state),
-			.init_tfm		= sa_sha256_init_tfm,
-			.exit_tfm		= sa_sha_exit_tfm,
-			.init			= sa_sha_init,
-			.update			= sa_sha_update,
-			.final			= sa_sha_final,
-			.finup			= sa_sha_finup,
-			.digest			= sa_sha_run,
-			.export			= sa_sha_export,
-			.import			= sa_sha_import,
+			.op.do_one_request = sa_sha_do_one_req,
 		},
 	},
 	[SA_ALG_SHA512] = {
 		.type = CRYPTO_ALG_TYPE_AHASH,
 		.alg.ahash = {
-			.halg.base = {
-				.cra_name	= "sha512",
-				.cra_driver_name	= "sha512-sa2ul",
-				.cra_priority	= 400,
-				.cra_flags	= CRYPTO_ALG_TYPE_AHASH |
-						  CRYPTO_ALG_ASYNC |
-						  CRYPTO_ALG_KERN_DRIVER_ONLY |
-						  CRYPTO_ALG_NEED_FALLBACK,
-				.cra_blocksize	= SHA512_BLOCK_SIZE,
-				.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
-				.cra_reqsize	= sizeof(struct sa_sha_req_ctx) +
-						  MAX_SYNC_HASH_REQSIZE,
-				.cra_module	= THIS_MODULE,
+			.base = {
+				.halg.base = {
+					.cra_name	= "sha512",
+					.cra_driver_name	= "sha512-sa2ul",
+					.cra_priority	= 400,
+					.cra_flags	= CRYPTO_ALG_TYPE_AHASH |
+							  CRYPTO_ALG_ASYNC |
+							  CRYPTO_ALG_KERN_DRIVER_ONLY |
+							  CRYPTO_ALG_NEED_FALLBACK,
+					.cra_blocksize	= SHA512_BLOCK_SIZE,
+					.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
+					.cra_reqsize	= sizeof(struct sa_sha_req_ctx) +
+							  MAX_SYNC_HASH_REQSIZE,
+					.cra_module	= THIS_MODULE,
+				},
+				.halg.digestsize	= SHA512_DIGEST_SIZE,
+				.halg.statesize		= sizeof(struct sa_sha_req_ctx) +
+							  sizeof(struct sha512_state),
+				.init_tfm		= sa_sha512_init_tfm,
+				.exit_tfm		= sa_sha_exit_tfm,
+				.init			= sa_sha_init,
+				.update			= sa_sha_update,
+				.final			= sa_sha_final,
+				.finup			= sa_sha_finup,
+				.digest			= sa_sha_run,
+				.export			= sa_sha_export,
+				.import			= sa_sha_import,
 			},
-			.halg.digestsize	= SHA512_DIGEST_SIZE,
-			.halg.statesize		= sizeof(struct sa_sha_req_ctx) +
-						  sizeof(struct sha512_state),
-			.init_tfm		= sa_sha512_init_tfm,
-			.exit_tfm		= sa_sha_exit_tfm,
-			.init			= sa_sha_init,
-			.update			= sa_sha_update,
-			.final			= sa_sha_final,
-			.finup			= sa_sha_finup,
-			.digest			= sa_sha_run,
-			.export			= sa_sha_export,
-			.import			= sa_sha_import,
+			.op.do_one_request = sa_sha_do_one_req,
 		},
 	},
 	[SA_ALG_AUTHENC_SHA1_AES] = {
 		.type	= CRYPTO_ALG_TYPE_AEAD,
 		.alg.aead = {
 			.base = {
-				.cra_name = "authenc(hmac(sha1),cbc(aes))",
-				.cra_driver_name =
-					"authenc(hmac(sha1),cbc(aes))-sa2ul",
-				.cra_blocksize = AES_BLOCK_SIZE,
-				.cra_flags = CRYPTO_ALG_TYPE_AEAD |
-					CRYPTO_ALG_KERN_DRIVER_ONLY |
-					CRYPTO_ALG_ASYNC |
-					CRYPTO_ALG_NEED_FALLBACK,
-				.cra_ctxsize = sizeof(struct sa_tfm_ctx),
-				.cra_module = THIS_MODULE,
-				.cra_priority = 3000,
+				.base = {
+					.cra_name = "authenc(hmac(sha1),cbc(aes))",
+					.cra_driver_name =
+						"authenc(hmac(sha1),cbc(aes))-sa2ul",
+					.cra_blocksize = AES_BLOCK_SIZE,
+					.cra_flags = CRYPTO_ALG_TYPE_AEAD |
+						CRYPTO_ALG_KERN_DRIVER_ONLY |
+						CRYPTO_ALG_ASYNC |
+						CRYPTO_ALG_NEED_FALLBACK,
+					.cra_ctxsize = sizeof(struct sa_tfm_ctx),
+					.cra_reqsize = sizeof(struct sa_aead_req_ctx),
+					.cra_module = THIS_MODULE,
+					.cra_priority = 3000,
+				},
+				.ivsize = AES_BLOCK_SIZE,
+				.maxauthsize = SHA1_DIGEST_SIZE,
+
+				.init = sa_aead_sha1_init_tfm,
+				.exit = sa_aead_exit_tfm,
+				.setkey = sa_aead_cbc_sha1_setkey,
+				.setauthsize = sa_aead_setauthsize,
+				.encrypt = sa_aead_encrypt,
+				.decrypt = sa_aead_decrypt,
 			},
-			.ivsize = AES_BLOCK_SIZE,
-			.maxauthsize = SHA1_DIGEST_SIZE,
-
-			.init = sa_aead_sha1_init_tfm,
-			.exit = sa_aead_exit_tfm,
-			.setkey = sa_aead_cbc_sha1_setkey,
-			.setauthsize = sa_aead_setauthsize,
-			.encrypt = sa_aead_encrypt,
-			.decrypt = sa_aead_decrypt,
+			.op.do_one_request = sa_aead_do_one_req,
 		},
 	},
 	[SA_ALG_AUTHENC_SHA256_AES] = {
 		.type	= CRYPTO_ALG_TYPE_AEAD,
 		.alg.aead = {
 			.base = {
-				.cra_name = "authenc(hmac(sha256),cbc(aes))",
-				.cra_driver_name =
-					"authenc(hmac(sha256),cbc(aes))-sa2ul",
-				.cra_blocksize = AES_BLOCK_SIZE,
-				.cra_flags = CRYPTO_ALG_TYPE_AEAD |
-					CRYPTO_ALG_KERN_DRIVER_ONLY |
-					CRYPTO_ALG_ASYNC |
-					CRYPTO_ALG_NEED_FALLBACK,
-				.cra_ctxsize = sizeof(struct sa_tfm_ctx),
-				.cra_module = THIS_MODULE,
-				.cra_alignmask = 0,
-				.cra_priority = 3000,
+				.base = {
+					.cra_name = "authenc(hmac(sha256),cbc(aes))",
+					.cra_driver_name =
+						"authenc(hmac(sha256),cbc(aes))-sa2ul",
+					.cra_blocksize = AES_BLOCK_SIZE,
+					.cra_flags = CRYPTO_ALG_TYPE_AEAD |
+						CRYPTO_ALG_KERN_DRIVER_ONLY |
+						CRYPTO_ALG_ASYNC |
+						CRYPTO_ALG_NEED_FALLBACK,
+					.cra_ctxsize = sizeof(struct sa_tfm_ctx),
+					.cra_reqsize = sizeof(struct sa_aead_req_ctx),
+					.cra_module = THIS_MODULE,
+					.cra_alignmask = 0,
+					.cra_priority = 3000,
+				},
+				.ivsize = AES_BLOCK_SIZE,
+				.maxauthsize = SHA256_DIGEST_SIZE,
+
+				.init = sa_aead_sha256_init_tfm,
+				.exit = sa_aead_exit_tfm,
+				.setkey = sa_aead_cbc_sha256_setkey,
+				.setauthsize = sa_aead_setauthsize,
+				.encrypt = sa_aead_encrypt,
+				.decrypt = sa_aead_decrypt,
 			},
-			.ivsize = AES_BLOCK_SIZE,
-			.maxauthsize = SHA256_DIGEST_SIZE,
-
-			.init = sa_aead_sha256_init_tfm,
-			.exit = sa_aead_exit_tfm,
-			.setkey = sa_aead_cbc_sha256_setkey,
-			.setauthsize = sa_aead_setauthsize,
-			.encrypt = sa_aead_encrypt,
-			.decrypt = sa_aead_decrypt,
+			.op.do_one_request = sa_aead_do_one_req,
 		},
 	},
 };
@@ -2087,14 +2270,14 @@ static void sa_register_algos(struct sa_crypto_data *dev_data)
 
 		type = sa_algs[i].type;
 		if (type == CRYPTO_ALG_TYPE_SKCIPHER) {
-			alg_name = sa_algs[i].alg.skcipher.base.cra_name;
-			err = crypto_register_skcipher(&sa_algs[i].alg.skcipher);
+			alg_name = sa_algs[i].alg.skcipher.base.base.cra_name;
+			err = crypto_engine_register_skcipher(&sa_algs[i].alg.skcipher);
 		} else if (type == CRYPTO_ALG_TYPE_AHASH) {
-			alg_name = sa_algs[i].alg.ahash.halg.base.cra_name;
-			err = crypto_register_ahash(&sa_algs[i].alg.ahash);
+			alg_name = sa_algs[i].alg.ahash.base.halg.base.cra_name;
+			err = crypto_engine_register_ahash(&sa_algs[i].alg.ahash);
 		} else if (type == CRYPTO_ALG_TYPE_AEAD) {
-			alg_name = sa_algs[i].alg.aead.base.cra_name;
-			err = crypto_register_aead(&sa_algs[i].alg.aead);
+			alg_name = sa_algs[i].alg.aead.base.base.cra_name;
+			err = crypto_engine_register_aead(&sa_algs[i].alg.aead);
 		} else {
 			dev_err(dev,
 				"un-supported crypto algorithm (%d)",
@@ -2120,11 +2303,11 @@ static void sa_unregister_algos(const struct device *dev)
 		if (!sa_algs[i].registered)
 			continue;
 		if (type == CRYPTO_ALG_TYPE_SKCIPHER)
-			crypto_unregister_skcipher(&sa_algs[i].alg.skcipher);
+			crypto_engine_unregister_skcipher(&sa_algs[i].alg.skcipher);
 		else if (type == CRYPTO_ALG_TYPE_AHASH)
-			crypto_unregister_ahash(&sa_algs[i].alg.ahash);
+			crypto_engine_unregister_ahash(&sa_algs[i].alg.ahash);
 		else if (type == CRYPTO_ALG_TYPE_AEAD)
-			crypto_unregister_aead(&sa_algs[i].alg.aead);
+			crypto_engine_unregister_aead(&sa_algs[i].alg.aead);
 
 		sa_algs[i].registered = false;
 	}
@@ -2300,6 +2483,18 @@ static int sa_ul_probe(struct platform_device *pdev)
 	if (ret)
 		goto destroy_dma_pool;
 
+	spin_lock_init(&dev_data->request_lock);
+	mutex_init(&dev_data->dma_lock);
+	dev_data->engine = crypto_engine_alloc_init(dev, 0);
+	if (!dev_data->engine) {
+		ret = -ENOMEM;
+		goto release_dma;
+	}
+
+	ret = crypto_engine_start(dev_data->engine);
+	if (ret)
+		goto free_engine;
+
 	spin_lock_init(&dev_data->scid_lock);
 
 	val = SA_EEC_ENCSS_EN | SA_EEC_AUTHSS_EN | SA_EEC_CTXCACH_EN |
@@ -2314,15 +2509,19 @@ static int sa_ul_probe(struct platform_device *pdev)
 
 	ret = of_platform_populate(node, NULL, NULL, dev);
 	if (ret)
-		goto release_dma;
+		goto unregister_algos;
 
 	device_for_each_child(dev, dev, sa_link_child);
 
 	return 0;
 
-release_dma:
+unregister_algos:
 	sa_unregister_algos(dev);
 
+free_engine:
+	sa_stop_engine(dev_data);
+
+release_dma:
 	dma_release_channel(dev_data->dma_rx2);
 	dma_release_channel(dev_data->dma_rx1);
 	dma_release_channel(dev_data->dma_tx);
@@ -2345,6 +2544,8 @@ static void sa_ul_remove(struct platform_device *pdev)
 
 	sa_unregister_algos(&pdev->dev);
 
+	sa_stop_engine(dev_data);
+
 	dma_release_channel(dev_data->dma_rx2);
 	dma_release_channel(dev_data->dma_rx1);
 	dma_release_channel(dev_data->dma_tx);
diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index 7a5ba53ce3e0..0fd23dd3d0b3 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -15,6 +15,7 @@
 #include <crypto/aes.h>
 #include <crypto/sha1.h>
 #include <crypto/sha2.h>
+#include <linux/mutex.h>
 
 #define SA_ENGINE_STATUS		0x0008
 #define SA_ENGINE_ENABLE_CONTROL	0x1000
@@ -145,6 +146,7 @@
 #define SA_UNSAFE_DATA_SZ_MAX	255
 
 struct sa_match_data;
+struct sa_rx_data;
 
 /**
  * struct sa_crypto_data - Crypto driver instance data
@@ -158,6 +160,11 @@ struct sa_match_data;
  * @dma_rx1: Pointer to DMA rx channel for sizes < 256 Bytes
  * @dma_rx2: Pointer to DMA rx channel for sizes > 256 Bytes
  * @dma_tx: Pointer to DMA TX channel
+ * @engine: crypto_engine instance for this device
+ * @rxd: DMA state for the active engine request
+ * @request_lock: protects request admission against teardown
+ * @dma_lock: serializes DMA setup against cancellation
+ * @stopping: reject hardware requests during teardown
  */
 struct sa_crypto_data {
 	const struct sa_match_data *match_data;
@@ -172,6 +179,11 @@ struct sa_crypto_data {
 	struct dma_chan		*dma_rx1;
 	struct dma_chan		*dma_rx2;
 	struct dma_chan		*dma_tx;
+	struct crypto_engine	*engine;
+	struct sa_rx_data	*rxd;
+	spinlock_t		request_lock; /* request admission */
+	struct mutex		dma_lock; /* DMA setup and cancellation */
+	bool			stopping;
 };
 
 /**
@@ -255,6 +267,22 @@ struct sa_sha_req_ctx {
 	struct ahash_request	fallback_req;
 };
 
+/**
+ * struct sa_cipher_req_ctx: Structure used for skcipher request
+ * @enc: True if this request is an encrypt operation
+ */
+struct sa_cipher_req_ctx {
+	bool enc;
+};
+
+/**
+ * struct sa_aead_req_ctx: Structure used for aead request
+ * @enc: True if this request is an encrypt operation
+ */
+struct sa_aead_req_ctx {
+	bool enc;
+};
+
 /**
  * struct sa_eng_info: Security accelerator engine info
  * @eng_id: Engine ID

-- 
2.43.0

