Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455402;
	b=S/8XdKGOtdXzVKvKa9nlfM/00KqKcRkmQei3Np1eIEzSFKIsiGfv0ThUzbUb/HNxGVQC
	 XvtDxoiSnYRizVgyu5vlgprAK+3QXq3oA1S68TdtfTvAbjRuBYLkuNw/b1ZV2fG+alIVZ
	 AyoBdUvfnmb2+yGhDZdoQp4i6AX+JY5obzUNgMevjKBs+TD/MAdmSFm13mUnwOQIgiNlb
	 H7PRZ8aslvsitkVzgvwX8g7SlEgfAX5MGxwQmI8vvAUCeGN+cjgUQpVSceE2+V83+yT5n
	 R7GYDzL3mzOluJH7eRgdq2GN6Yu177+Amn7ikvnHFm0GImLGAvOC1NrGYVzzRHlonIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455402;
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
	bh=jFjigwdvbY4h3GwPG2u5Op5qhp639emrGd5YPeQ2H+U=;
	b=Fj/N4NLtVO/lyHjGKE6+fkziWuptZKQQy12wQd+H5g0mkPs133yT5LrpMHJH/sKqSPwl
	 56M7+PB5pSvNIGsPwtfiJR5xHSKyWDvAGwbC1d9PXralOo7Q4kXl0KVnFh0T1woRyLbVe
	 Qq2zVbjOYOW/g8UkpzIAnvl2Bq2rbfptuP6r75rF4wKHPrmdyYkvzeScYkuPLD09o4umH
	 M7RwCqozguktg7UsN7MlVwaMfn1SHGAzzRyQrsj6/txqZc4lyUhiHhJX759ZwwcBAtuqn
	 Z24mf8prBsXFCRBI0MYUpFRNc61/xqMCdTEXKVgcyQybo4DELk9wcr2oESwke/inbLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=IsFaz1rX;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WF0+dWbv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E95606A68B;
	Mon, 28 Dec 2026 10:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11E95606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=IsFaz1rX;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WF0+dWbv
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oWB14054465;
	Mon, 28 Dec 2026 04:56:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=jFjigwdvbY4h3GwPG2u5Op5qhp639emrGd5YPeQ2H
	+U=; b=IsFaz1rXu/vQkLpInKHNv2TaIN/Okfb6a7f1/UVdIdkQDm7RdRnIQT6Qe
	J2Kadk9H6N/abAR/2/Uzu0+uykpbKcS9q6Gw3/Tm1h+1ps0+ILcFwD2OphM9TyDl
	nXzQ84nigtQ1d+NznmV2ehsKo+OCBUTyrUtOEhx5ZV2Beqwk/ZTYvW6L82WwgLAa
	kJigFecqyrsjvDvxQdahyymsc3ve6fOol2kjsL4cEql4s+rpN/oqYB3yA8zaDPLS
	HKOdUdUrTKqVIL7Y3A6KTm3OoWNBYhRvW9vcZMIOb1AQdvoHWvrk7v5/VYp+EJ5E
	dnn5pJfZdB/UpuLPzReKHQVm56XGQ==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012048.outbound.protection.outlook.com [52.101.48.48])
	by m0384305.ppops.net (PPS) with ESMTPS id 4ju0dscev2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:39 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mr9pSapU/pmFNJGUb+sylvpcYW4wCk1JGQwLNCuP60nr94Ojn5a5ziNfZiO5Y/6mNnRlMqn52PKMTJxBm8F3rlFpXZVaS65ZyljFJdwkLT+14KdC5BjmexGqG9XhH1larHVvfSmSJ99c9IK6UrTE6M3YAFFdwXAwH6UMvSviIpwztPCTLsMFtdZvKjFnD/nCZe8zELa2KcV1GxCcSsqDcpiQyAIeta6VADcoFK0nBKjHgd6mYRyHhhrKk8LZAwGaPqr24mHpLItiSPu8zu8aGzJOD6O9PiGJKDKYLwMYOYXs/97QLck9dmgVlmprJlrpC/qzTVRPNUKrPVPalv1UWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jFjigwdvbY4h3GwPG2u5Op5qhp639emrGd5YPeQ2H+U=;
 b=mgi8amvtjZWUKPlYAF9li5Inw1EHNchfvJNlOVVJZfmM/M9g4YlImD7g+QzLdyZROE+x92v2JhD3XCCEjqRNq/w3dTXhesjdLjnr3Okv3kGhd6+CAGZJ5GVdDAN5awRuAsaHXQGRg4LIPEG4gml/v3yKW1rec211ZzxwLJFVnvKHBfUpchAU5bqvB1MKizQgTFWwI9ynbuHuyE+JtT8TXbE9w3PPwQeq1MFBIKE16Il/U0gKignosqY2a9MQ/oquCMN2wRw4uD+Aj9/1uxdotcAL3Fe7xKLbrpe8Sz0YgR4RWANmTOVcXw2sCJvhGsGbUaRZQsiSI7/FtvqgITGXPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jFjigwdvbY4h3GwPG2u5Op5qhp639emrGd5YPeQ2H+U=;
 b=WF0+dWbvC4WSJK9l3cgehxU92bBYIfLFdvW4gpnHGvTHd26lpBZ5HPT1D/4rAoEoNlgcIsZp7SlDqtJcRGrOz7oIfkb5nco76gAWyfQphJ/32CQywQEVKSJ+OSmYa2bMunfkEGhqO87Z+w0TyV3ya/sCga8u0dwto+GGewkgBr4=
Received: from CY5PR04CA0015.namprd04.prod.outlook.com (2603:10b6:930:1e::9)
 by SAEPR10MB936126.namprd10.prod.outlook.com (2603:10b6:802:203::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:35 +0000
Received: from CY7PEPF000000F2.namprd05.prod.outlook.com
 (2603:10b6:930:1e:cafe::33) by CY5PR04CA0015.outlook.office365.com
 (2603:10b6:930:1e::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY7PEPF000000F2.mail.protection.outlook.com (10.167.247.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:35 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:24 -0600
Received: from DLEE204.ent.ti.com (157.170.170.84) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:23 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:23 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVZ2787198;
	Mon, 28 Dec 2026 04:56:20 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:43 +0530
Subject: [PATCH v3 12/25] crypto: sa2ul - handle unaligned IV buffers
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-12-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=2070;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=M2oU0nTUX747ZpXRMxj23m1GSY45XnAogukvU/AtrWg=;
 b=rfyJ0JQuC6TKETX62Rm2FLx5bATgKfEIT2mwFzDzNQAQlXAEqMlro9K2preGrIG4keugrreDf
 Qfk20CQvAMmDK1A7b6PAqXwZ3ac9YNKkkYmJ5e8+RWIJ8OlCu+OJYSM
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F2:EE_|SAEPR10MB936126:EE_
X-MS-Office365-Filtering-Correlation-Id: 47afc3ae-3dc0-40a0-e759-08df64d13dbc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	a2/l7mh2Y9JTv58vdoLzmGm6Bano1pfN72CsBwWenp6l7/Uxp+/LGU/BzrFywBvQep70aa6p+YeiO/A+MoCT6z/OZy+lS1AGwWuUX9D8B4OM/LI64KSUl0m4ohvdBVHGdP9qNlVwwXmuMjluOMOc7+zVDhAGu7bND6uMdmUGaNVSev2SitVDD2oBJEHv9HLs94WiPtU/FYyFwPw7VNij+JI0lYwyB7c9W2XLvP6eBP9waiZleX2Nu+PgoUffg6upVFbGA4nt/aIU8SDkyx+CwzgJCb5eHXprI1XugWk+pxPn5t1aVW5pzi0mjU+c+nkT0dJEgvWVNtbFzYLr9okYJdvWd8Qy9ZtdUJxwercWLtS6Qd8+x0tXr0x/Hompg2X7VklTeH/lDXZiYvPNbAKT45Tom7jT28UCjIwOIzQinsW344dMrfXorVmxknjur9SSNXo/d15na7KU3j+8zEufoKD9JjWGH0eHNgCmRJ7Hbc2HROCFyEIPaKgJhOMtutOONBHgIbMEPZZKCZ2SUXy0U3TIvbxaCr+KWHZmp3pm5hz+XvhBJ0xYRiJSw1AGgqWEZvc9W6C4S5TzN3tbQBUwwzyHBpVvIHqa0189qepW3dOkK8+6JSVpULSd/C77GMv67vf3NhIIgfw9Lqvm2hmiLh9Qifd/5Wt6FSVQJJ8yHknjkY6N6jmV10dRZdzsoxXFN4N3lO15ctebEhZ17WLg/w==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yNbd4QLuHh1MaV7c8jM77RUGESx6cY8ZbpDNKHzhPBAgYHcMQVkFgpxTDQn+3D42btLRwHAkwQbz7nxNL4xFBnADfY6VjaidgUUQs8Bm7+JP1TLc0LP4WAz/dehiYgf0ggohRcz/TFzKm2TVVD6yI1537+/I37FnpUA8xVHrnZzzf+lMPT/DUZbahcf+JyOnDJa+zfrZ/tZ4Lf6jctJaWAUCwkaoiPG20qTbkUh7+8EJpfvsy/bZXvo7MxGVZW8oEG7p5NafcKbMHacCHbDKrgXa9Pt2t+Hzp1p3iYBjAUfrTWbQU6Ak0uYcQzuWldfjz12drw3TrnKHPLf4Psk1oNJs5VtWdirKyaHNrbja5W8yUaN9O8a9ZXrAdbPIyaH5sGpUXJh1bdtfNRtCxF4gj35x1C54HpfOth2n3d3sQnuBg6cpxD5/pZhiUi26+Hkc
X-Exchange-RoutingPolicyChecked:
	M+2v2bQ7IpCve/0WnOL1lJJO6r67el6E9KYvkMTJJRPBDlEZtrPwERLhkXRF4Gbtgc3+nZMFZ6ROYSjOR+M3z/YV8+bgaSVTIt/YUB14RmQ3LFoZOvOcDe4AVE6SgFzjfHKpfwvV3nYgQsg3JFgxPbss0/f2OiygCa36SXIr5Gy0qcsFslTESrbyB9T0z7L8I6Des9eNqIQ51vizK93c80gfaCuUnIlt/FliNff7BNqcIjQTFZetTjZ9/YItf22md7fUlPOi7djO2q0m49JWEutkkgpojwii8f77YqI0k3OythLnNSIqcDI8PBLVBZx25dyE2HLWNr8+ZGTZRnaPzQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:35.5804
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47afc3ae-3dc0-40a0-e759-08df64d13dbc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR10MB936126
X-Proofpoint-ORIG-GUID: PDsm8cS8FvsZpbUPkcuNO5-sIFhoXWlm
X-Proofpoint-GUID: PDsm8cS8FvsZpbUPkcuNO5-sIFhoXWlm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5t/ukl3sCAM7
 YuVU3VkEprB3CMLHBBi4kb4r9NMqWGYWxSV982isss4PUG6Xv41Iv+XecZFPyxB/NpHGesnHFwk
 Fj2lq/ZslIrDX25Fj5eCfGU6g17i8tk=
X-Authority-Analysis: v=2.4 cv=JcEpPkKV c=1 sm=1 tr=0 ts=6b324067 cx=c_pps
 a=51LUNg6eRAGyxmNGkw1ZTQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8
 a=EUCicXn60Vb949Nj52kA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX9Nd69VDcus9a
 vza5YafeWR7InHDjq1wFo08RjOi84/+qf5UrZFvXcNY0SJAFzP4o1YOuM4cWs3vdXhENfhL9nm9
 DnYwwL55OST+3GUBgbU9I9YWKLIfQpN0ZNsNuawKvXw1adVHo3eaUNEXo2E0BDi6Be3gUlLWx7p
 c98FhqrxuF2gFwVw/jtZYhKYf/zY4FlSlbqWq16QUpx9bq50jc0uG4L3SXCPirB2oHM98C4tkPa
 QbNQfwyuiLceUYJKNL5SPp/WjQG9pGRHIEciN5RpDYfI5/vp7vieNAPsMBoLd+2ydUNaDpVAtGv
 P82IJMwURj782IQBsCbgK+b+/US4ohrZbPAfLlrvZ7bBsEYkfuFMOw7MzuF2wHSQf9ySi/B7nrS
 B77p2bvymoxU4PYaHYbDYs4i6ITYo3KYos90jMyNj4Hc4db/4nIYYM6m2wR8rUaa/ycruW10aKZ
 1fCAHp/FRT8oMzqgSeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Request IV buffers need not be word aligned. Use unaligned accesses
when formatting and returning IV words, preserving their byte order
without risking alignment faults.

Fixes: 7694b6ca649f ("crypto: sa2ul - Add crypto driver")
Fixes: d2c8ac187fc9 ("crypto: sa2ul - Add AEAD algorithm support")
Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index a22c0dabace1..63bd5c7a9bd9 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -14,6 +14,7 @@
 #include <linux/dmapool.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/unaligned.h>
 #include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
@@ -577,11 +578,11 @@ static inline void sa_update_cmdl(struct sa_req *req, u32 *cmdl,
 
 		if (likely(upd_info->flags & SA_CMDL_UPD_ENC_IV)) {
 			__be32 *data = (__be32 *)&cmdl[upd_info->enc_iv.index];
-			u32 *enc_iv = (u32 *)req->enc_iv;
+			const u8 *enc_iv = req->enc_iv;
 
 			for (j = 0; i < upd_info->enc_iv.size; i += 4, j++) {
-				data[j] = cpu_to_be32(*enc_iv);
-				enc_iv++;
+				data[j] = cpu_to_be32(get_unaligned((const u32 *)enc_iv));
+				enc_iv += sizeof(u32);
 			}
 		}
 	}
@@ -955,7 +956,7 @@ static void sa_aes_dma_in_callback(void *data)
 {
 	struct sa_rx_data *rxd = data;
 	struct skcipher_request *req;
-	u32 *result;
+	u8 *result;
 	__be32 *mdptr;
 	size_t ml, pl;
 	int i;
@@ -966,10 +967,11 @@ static void sa_aes_dma_in_callback(void *data)
 	if (req->iv) {
 		mdptr = (__be32 *)dmaengine_desc_get_metadata_ptr(rxd->tx_in, &pl,
 							       &ml);
-		result = (u32 *)req->iv;
+		result = req->iv;
 
 		for (i = 0; i < (rxd->enc_iv_size / 4); i++)
-			result[i] = be32_to_cpu(mdptr[i + rxd->iv_idx]);
+			put_unaligned(be32_to_cpu(mdptr[i + rxd->iv_idx]),
+				      (u32 *)(result + i * sizeof(u32)));
 	}
 
 	sa_free_sa_rx_data(rxd);

-- 
2.43.0

