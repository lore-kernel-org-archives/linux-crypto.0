Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329216;
	b=zoqQLvN6kbN0LEuwFFY0UiTp9o7nPytn9uwQC4YJLbX6E3tN9yEGWH1vkb2xnzZR36en
	 A5dI3gSg6CMyq4u3rQAH7s+5z0zatj5aCM8+9U4Y0zWC/kxibT6lsZ7isRVyuI5taEHvX
	 y3n3PjfmUh46HOOxtsHxhPSRXtcqY2t+HLDJo4vDFmuRSMq0P/rdJ4TC9jGmzpQcYNxrj
	 ENZaOGyQHBkieWHLMwA2eLDgjo/FZMXlWu2Jtdq3zmqYh81i8ojCya7EVPsdt40ZFQOxE
	 +S9X/7fQUEQ+uBFp9864SDtUw40qOpUNbSPnkR9LfKKgC1hAzaolHyD89ivksaK4Dwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329216;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xFg2YY4R1FKf6ZxybifcvLxrvfxrl/pMjd4626rqi6Q=;
	b=cBAPryErG8XmjvDKJyZ2VUNpuEZXStR2+CF6AdK2NigqXet1kjaEEjDffQ8nf2O13mb1
	 7xzmPhU8xUl9OYqWOLUR1PGPwLg1/pi9/PkHSt7uPHdS8qm9FgGPzBZrUWu8/l2nRHJK+
	 XbMol+9j1IiFWtBJhvaULyoggCkQP5gTWo7qkTbXK2Lvm5Iu/Oa7qwh5oOZk9CMwd7IwQ
	 z3TOo+uzU1c6ZTqmpw/1m4q7+W0A4Hqy/wiGaAm/kKWgmJ+xRljPbE/jYF2u3OFWR6WHH
	 J+I0npj3nwO31Oenkqnrm7h1daYd7Rh10/VQ+qIHsYB9ikUyR9FYNobQZprEXcMKntw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XHZowQr8;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nFNBiEKl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24AD4606A31D;
	Tue, 15 Dec 2026 10:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24AD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XHZowQr8;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nFNBiEKl
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BF8waZ4677244;
	Tue, 15 Dec 2026 04:06:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=xFg2YY4R1FKf6
	ZxybifcvLxrvfxrl/pMjd4626rqi6Q=; b=XHZowQr87yJPCkbSj22fQuJwrdraL
	t2aR2OEuxq96u7jioILXkGsv9WAkdMZTS+N1Xv+abEj9kGHI7EVFZ9sJPKek+Qw7
	AgzivwrhbEeZWefwZ941hkz00UPeqBnnGEuqX/tF+Wf2D7MwjR0b7+7BpE/fzaY5
	Xkje502DQVNuI/71X0scuHwbZoBR43ZFp7t7nMM29x4ydV1aKKT1uI+Ejy2om1S3
	HkuuVdqeF7pVBKvsnrygg05ExhViXiIaZ37/QQgRb1P43n31ARhaWTa5/QXj/mi4
	iCGZi3R+AOdRXoUdNFeU5y0oUJBPz5wiN6KKQ7sg1Gzc+5hr/a4rwdW2A==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011049.outbound.protection.outlook.com [40.93.194.49])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jk2gxgagd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 04:06:53 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cKanQHI76lE5Fqt8nKBj4uoDs8orpIcho25bQHhPJb1E75XmTgu+byh58yoFwnUxS6sBWfq0jNyxOFdmdi1pu0oWK87sWT8L2cuvSvU+xuTi+Q6xw/M6zRpSb8Tk7cZFSWUvGtG/kZFtlkmz091R9AIJ/Nh9KZf4vw8MFmxCfbTi1AwJQACRwVwXRwlCiCBXTH/PVgb/u9DJ2KyEL5GiMj3oizwkBnGz0HgIHZ6lP99FJ/Efx9IIc6Ag0//6DhATYAed+m0QhrAmarm9B9b4CT/VPdbIZZYUjCwKmg2C6S3kX9JRjKzf9Mf7sSzD1+jCY0NIY6QxksHWXnT5M37dsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xFg2YY4R1FKf6ZxybifcvLxrvfxrl/pMjd4626rqi6Q=;
 b=c6Zytd3DD+NX8y0Vh5T6O/jWWRj+JTmwOQOYE+BkjP3TXBCuYYMcJAWiXchW3yFWbk1PClFQaJtw7Iu2jkT614jjOVogsihebD5bd+Gb2x+cM82+7xXEgjqizJjrhoBOL+D6/AsCU9NvmPhJCm8liBQRhGx0bw2LXAx38xP9+m74nF8py6KsbN//AXpH0kj0oRBtE9zmiBsrvI9kZfcrRCa91CXBY9KMn7jC3vtzJWmdolrWtYXSjHgybjhN1bYiRm8vzta/E0BrN5WGTEJ8ijCVD8DYUcYUddAFp9J/j3/dVK5jc7HnaKMINbPtcwK00fORCeWg0os+Gm5avtwCVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=gondor.apana.org.au smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xFg2YY4R1FKf6ZxybifcvLxrvfxrl/pMjd4626rqi6Q=;
 b=nFNBiEKlCR2GInqI8hHPDCbXI3tIDaRGDf4wFQZ2Ehu/NUPgb4PSbirMpwMkKUsgt0IzF7kNxYiGLCgfbVGZMYtv6onT4POBuoK8m1OZZoVZPLDDMbmXog6qwNNQDqIQqVG1qqxQhBt0m73cin+hRpCwopUBIfW5sKOrBG9VLQY=
Received: from BN0PR07CA0009.namprd07.prod.outlook.com (2603:10b6:408:141::8)
 by DM6PR10MB4219.namprd10.prod.outlook.com (2603:10b6:5:216::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 10:06:49 +0000
Received: from LV8PEPF0000006A.namprd03.prod.outlook.com
 (2603:10b6:408:141:cafe::b) by BN0PR07CA0009.outlook.office365.com
 (2603:10b6:408:141::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 10:06:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 LV8PEPF0000006A.mail.protection.outlook.com (10.167.248.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:06:46 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 04:06:02 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 04:06:02 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 04:06:02 -0600
Received: from pratham-Workstation-PC (pratham-workstation-pc.dhcp.ti.com [10.24.53.205])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFA61il1266559;
	Tue, 15 Dec 2026 04:06:01 -0600
From: T Pratham <t-pratham@ti.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller"
	<davem@davemloft.net>
CC: T Pratham <t-pratham@ti.com>, <linux-crypto@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Sebin Francis <sebin.francis@ti.com>,
        "Manorit Chawdhry" <m-chawdhry@ti.com>,
        Vishal Mahaveer <vishalm@ti.com>, "Praneeth Bajjuri" <praneeth@ti.com>
Subject: [PATCH v12 0/2] Add support for hashing algorithms in TI DTHE V2
Date: Tue, 15 Dec 2026 15:35:52 +0530
Message-ID: <20261215100554.3865990-1-t-pratham@ti.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006A:EE_|DM6PR10MB4219:EE_
X-MS-Office365-Filtering-Correlation-Id: b0b1b95c-47e3-43fe-3ca4-08df5a9320e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|261009221227099003|6133799003|261009223027099003|3023799007|13003099007|18002099003|261021121427099003|261102123227099003|261102130727099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IAogV1jOmHhNbmqpo9QcLOHqINlVYueVrye6szorIU2cAF/c4k0UMp4O9I2V3WuID/4n+KSe9vCWjSXGM8FwtP8wbJCp1BaewuKuRcfDWmg+5eIuqmgwG3kxO2+g8gZ+c/e25CHoA2tLNIk3ns5PUq+IKIbu5yZyLvuf1S2hi9vti5L3qosCtSpw/VNAm8CQBz1Th3epZ6NCTQR/Lvn7vAYcVx30pbYqz6t4Jca956mZJw/RY1pbC56ThE6+k4gcc3oK9YSmui8SoldbAnZYtn3mZJIps8yUnDiuUy9JY9wLmHbcae+Fb2f2jy2MFy5+twIWVW+usg3aL5TAU8paZ0hv9mejXIHFe1+KUrpdn2a3pNSAEXJizWh/awPcKK44Tqij9vBVusL0Ur0PP8s9Lz2TfHxbw7DVMs7viLJYDzbgZ/KAiRSGdO6hBBoT7wlSeiEPrdlFpUktP0fjlt6Z+8ESu77h4O8F5e1Qm3e7ZcgiWgLRU1In+wIwWVil1BONu3dQvDXpC1wPzRENsxwy7/1U08pVg+83LXB1dyzh3ynNtcVhUetDjHcVLnGomr/SoY4g7cQC7gJhrH9idSmcE5POhe7QJ0BgSaBtLwSNphmdzkNBkN/NZRfu7Xunu+UCvP9IbNvx16D9Ot58RWXZFA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(261009221227099003)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(261021121427099003)(261102123227099003)(261102130727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Im3cwipIAr2/kt3gAo13bwYvRdXca4FFASP9LmbRpBlRvo0GvSHNkrnvahr7wFPnxlgyXLFR31JSbcugrHTPFiyZh0MJqdI4GGLvE/90hRP0fum968kD1TzwHqQvfnZ/pfEISgPSS/5w0maCIa4Ls7T5cAP3ulPOLe8kSKLZTQy6yWBi92NcuBSHFsus/ZQIwWmWusUOCHZa0my6yiKU8lV1NjZvU2iXCQYZeUfk7LbV+1zFNRO3Ioupb7Y8yp6wUkSr3ZRqMqMSrs3yrIXUmKwQD79cl2i8lZNADYMhofNGLmZynI9eXkOr2LGQHqbpeG9CE6A/j3aiGC5PJHT/RM4966Y6y6mzsdpeozTXLGNUIqDliQf+sFSgdHNXf8HxxYAePr/n32xBRppUXc7f8baRGqNOBawu5PS5buvwL7+vwlJwka+i92fmMt6iexvO
X-Exchange-RoutingPolicyChecked:
	SJg1JuErVcNWpEqVrj+PgCntBNNZIWzTZdalxf/aKr6bx9NcJARTY3JpA79/xNIdlIX+UH2MMzYARW36Y2eZSzpbtDik6VfiJDz7whKwSvvI4P9Q6dtFe/hFxav7BZ6iPJAYbfUqOw/39IWrI0Usbz9PIL9C0NXmdbuYDhbj1NvMEVY7spNDggGcyf1vSGAfD/c/ye7pMzuYR/GWGS0n+1BJU/r6qdTSD2YNbMA6+PI39HX7jQQ7OkCmoDt/nuFh14k07JAPdFtozvNCkiUBQWWl7vAbTs9lz82qYNJMzUtxlCzIK4bMQXPQKg539STllfz2mHxPMipTMuRaZbIo4w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:06:46.7361
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b0b1b95c-47e3-43fe-3ca4-08df5a9320e6
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000006A.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4219
X-Proofpoint-ORIG-GUID: P_eB-uNbt3-c_pDKK-19J2APdTk3A-le
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX8dMk893oN5oS
 NYt8UovPTBqnNxorUCsYTrmZZ8Q6KUVwPuZPE4NJV6DHstR5jwlymH+B0N03h7TtHSYjoAbPAbl
 QGXQecHKa0Esw7fPTf1YFxREgSvSTlWmb0i4OtKCZVgm5ljZZoLsAEAVeJE9nzG5F2zOOmD3RpP
 Y2b2KwGF/0fhxwGMHNNxVIwX/xoyau8Ott0dT7rf/dOIfQs/Yi85amw4ft9zdQoi3gOY5QWw1zH
 Z1hHYigJUMmBHDxz9+2RpdGgkfKCR9Nc3oO8ZxJUCJPPdA4rwE9UNNIqoPnb4yWbzciiE0zjydq
 Yerqcp8DUG4hspb65vCVRNGpY7OEXBLDvGqgx+iJgo2Tp1i+KNu5oPLnRbCfLk3taStIRU/gPV9
 XMhkb0FA8GIiswv1tW3iA53ErRTYIg==
X-Authority-Analysis: v=2.4 cv=M/jYuCws c=1 sm=1 tr=0 ts=6b21113d cx=c_pps
 a=LWr4lAA3g636x20Wckjs+g==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=NEAV23lmAAAA:8 a=snZgaE2kzfIizjYEWR0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX/IgaQ9NTZPFU
 vklGQKqtB4MjP+LrVxw+cdfUHf5lzCWRRPeN3h8iAGbnc7vXBTmpbsIx8FUh5Sa6MCZTgNdavie
 R+n594ZoTLzxpHPYxwan4JM9qmZ+osc=
X-Proofpoint-GUID: P_eB-uNbt3-c_pDKK-19J2APdTk3A-le
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0 phishscore=0
 malwarescore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150040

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
v12:
 - Added fallback on digestcnt > U32_MAX
 - Changed kzalloc_objs to sg_table_alloc and related functions to use
   sg_table
 - Added small non-zero sleep in readl_relaxed_poll_timeout
 - Removed OPTIONAL_KEY in SHA algorithms
 - Added config register configurations in key preprocess
 - Skipped reading into key when key preprocess fails with timeout.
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
 - Removed CRYPTO_AHASH_ALG_FINAL_NON_ZERO and FINUP_MAX.  Implemented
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
v11:
https://lore.kernel.org/all/20261204164236.489112-1-t-pratham@ti.com/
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
 drivers/crypto/ti/dthev2-hash.c   | 1153 +++++++++++++++++++++++++++++
 6 files changed, 1304 insertions(+), 49 deletions(-)
 create mode 100644 drivers/crypto/ti/dthev2-hash.c

-- 
2.34.1

