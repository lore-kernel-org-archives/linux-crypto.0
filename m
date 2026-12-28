Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455424;
	b=3PgQRD3XxkqqT449OMRG2HQ5kUyzLgYNw+bYesY3KxN9S8IP2IuqDgBCAtTA0flTAwkM
	 AzdQj6u/B9XwZeUKwc3ebqhkigWLVfyqqXb12+4pz9T9bSsy6eKStL3+8juDCDF4Bjoaf
	 DaZ3sDU4knbHqR5bFG7uREFPJCgzVPNUrYQ+TnVSlrBfb8BF4R/FcRY5tc/NWxDkgmUpC
	 jvCIcrLwo2NyfJACdMKoISwbgy1y1pyrFNtWUo5sp3KovCbmgEE4NmYjOP1ToNIOKe4Qt
	 cO+PMUSIWbBfzs3R1SramXVn7JM2HJwfuYutjdyweiX9y1Vra/RxxF6lyrL3OUCcV5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455424;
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
	bh=yj6RN/r09e0NzFBPK2zUlbN75EjFdBW2AcTjUIVfTQ8=;
	b=lYhIhF71jnqS917H6HwOdR53MJzpsu0Hz8A6kd2SuSgOkLYHKG2/9q/Wn1Muz3ZEonwW
	 0KitlX1FM84aUwIhtJlMBFRTHTn5KNkqoMgvmuUiuJ2dequbFI+nd/88ROOBX9zGMBKTo
	 PutKczIkqM0iBQLbca7k9uqU7K3JqqY83Rtqlr9XfOvtFtFsLP1tL4tczq1bzjzU1XeLO
	 zoRFJGl+yAahLxj0DKtyDubmQJRgIC91c0iESEOt40JYWo/eBR5z3aD0xm4iVzR5vLSGz
	 bI8YNbxcjOScorbBTD2jjgmay1FtrOjhhc9hb36h7FpUKEGlLkQszxghASMPtk0A8+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=JaMTZYdg;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=sFdCQNYP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E117606A6B6;
	Mon, 28 Dec 2026 10:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E117606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=JaMTZYdg;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=sFdCQNYP
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7qKW21978632;
	Mon, 28 Dec 2026 04:56:57 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=yj6RN/r09e0NzFBPK2zUlbN75EjFdBW2AcTjUIVfT
	Q8=; b=JaMTZYdgLIyF04qDbmsAEC6pi7tNgp6OLxkgfCvioQP6H0OaSL+F9sm+V
	PIoxguxd1Cn03w01olC8lAiCu4Ytb3IO+Tpl7HtNNt8c6oc6D2uJhMAcvdEUpg+4
	QmBJdAH8e6ABdoQ03AfpC6BjnKngWo69cWgB4WgfBfH3rD7uFBR8FhO7u66+JXs9
	vFYTM42PIdUFG+Dz9lyACrooEVF7k0Zjca+gJdlfG2RyJ9fjE8NtZI2E55KEDN73
	mWhFrcx9jTAVVoI9HHtl0YavbX43/kh7QnMDbV+FwP6w7p8WODDpD1WMSWPO2WBd
	PcYe6fJHPcqKr6LREhDIg8F01sY9w==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010014.outbound.protection.outlook.com [52.101.61.14])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jtwksmrhq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:57 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d63pqZ6+Mc2eriQVJd0pfExFYO93tzSvAH/Bd6h0ZxTp2+9H79tS04i/iUe2J1eeXXwFCUspSsw8MqhgqTtkCWtkGZB4IxTd8cw/DlEwXcVUglXxs51ARYZOR8d05foe/F3o48tK2fICrWZVFYpQ1YMGhbEk4OziiviH4plDiYaMaxM4UxSCBxTMmdzyrEwgTXwL5MV1eI5epwpMP2CJVoWKaqzqt4cBdBeITgxoXYwDybydmXSs36G4j7lQHXOhEZhWJASK7j2whS+aVxVFqiv1oBIHY/Rm4MJ0INUiLq3R5YY4c17tyXT7NkcQxufJU9fXcOnO0ZDgQI+RUmjOxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yj6RN/r09e0NzFBPK2zUlbN75EjFdBW2AcTjUIVfTQ8=;
 b=MvV26VnvAe6f5GEIWvW+MZ92N+rWLKLf/d3EjPV9W97CBnbJ9pXdgJE1/ONmQ2BkGh2UoacS+bYIuGrmTRpZlFLfIRogMU8T0nUPxM1MsRGTyAMAEb6cfR9x64jRxr5VLctEXrJDGietKK/W52pXgFx1YNO+/NCBZ5S/KL9OqWlAVfS7lYCuztJig5D96f3iO5AVTrZDin09C5/BZiUzedKWs5t+YARIMHprCFSUDdPPHklgZzvRuXytmOT29LvCObVt50JI/QtmHRxloWvaeQ/aKEWYu65MYk1ON4mfH9ZZQdHtKBNQGZhHtK7trgiMvPKMkCGV64guiaVhiRIdvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yj6RN/r09e0NzFBPK2zUlbN75EjFdBW2AcTjUIVfTQ8=;
 b=sFdCQNYPkA4VpRwR9FHGLmM0RJCXTSr23OSxjKttMxJTPmAI4jfmaUKV2i9G67buJ++83pocNqr/18Oa15K2yb/051uOLccESRRTzuanwwLqpmxi5GPbgEMJlW7jZF4Yn07jwW63z/wZIFhvUrV4h2ufEWNMDFn+hMaTsoxUpME=
Received: from BYAPR05CA0076.namprd05.prod.outlook.com (2603:10b6:a03:e0::42)
 by DM6PR10MB4266.namprd10.prod.outlook.com (2603:10b6:5:210::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Mon, 28 Dec
 2026 10:56:55 +0000
Received: from PH7PEPF00000006.namprd04.prod.outlook.com
 (2603:10b6:a03:e0:cafe::52) by BYAPR05CA0076.outlook.office365.com
 (2603:10b6:a03:e0::42) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Mon, 28
 Dec 2026 10:56:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF00000006.mail.protection.outlook.com (10.167.243.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:54 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:34 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:34 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:34 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVc2787198;
	Mon, 28 Dec 2026 04:56:30 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:46 +0530
Subject: [PATCH v3 15/25] crypto: sa2ul - reject exhausted context IDs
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-15-851e10a43d67@ti.com>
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
 Chawdhry" <m-chawdhry@ti.com>,
        Thorsten Blum <blum@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=1019;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=e+sR6y1o3ITdGqMTl7aPPVL9VIsgezGzdhEVZfHsw7M=;
 b=/edj9stj+GwEQSG9A4uW0G+6xrOycsR9Zcp3kvM50EqnE6kMud7f92GLYtkmyBSgs/FmsE2qi
 j96AF/rjiH3DFsDEVf2gpfoqGWgq8ZKNmXBbt0//QJw3W8ZBXcsAWf8
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000006:EE_|DM6PR10MB4266:EE_
X-MS-Office365-Filtering-Correlation-Id: 052f7c69-9ded-4296-9238-08df64d14929
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|36860700016|23010399003|376014|1800799024|56012099006|22082099003|18002099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+XqyONmE8ILFokykhM2kFKL/CLNPEdWouDAikfUB+0qKQ4/25zqlFcJZSW+/A8f5Sz0tzn3o1y7f33ZqUjUdsfKSMUjgAwlhUIgeKZP8u0M+aHYTDULzKPp78XcM0szBAPT25VK9rllx/rhzw3/R+KwzdWT8s60s83DLMKun94cZo++Ehez5rUzcYP4qEqCb+YVfTUKkCnaVcAxLky+nQzIxW6GlQ0M4K//yI64B7BBV7edoO9nfJd+JAABPGru95/8N+yC9Ocskm2CkvPvOcyyuIaLpi9JK4VvPOni446Kr2mdAVhaKs//6vCafa6gKAdUkBqdEilK3AyiYFS7bwHML7WM1L6K1XxDXnA0bqB1zKheZdwWUOSw8vsj5eWCOtSi0pUelYTZz6cYG/3ZgW9tySiVSXyIDt6H06kKx+xXiwNtr50tBfAo+Vv/OejbKZ1gqImmgsvaR9o5CJYD91DgoT2cYKYY4hjOSGevQbnfHxktzDUVtJ3YN/dulLyyL2ZUtgpuyMbM8iLhPZ1ILptm69JWJx3JFw15UQTUEGMuhogb/+ETzj1fYLk1OJBbSW/DH2oNShk+ilrjVmoHxkkicYCr7/T4ayn2pmivmT/6JYm7r7OFMtxiQIoKV4BiYa2wTpZtYJmacqA3j12Y7njpkvFhHitWqHk3b9SnoiVgVyQ0rLwE0OVCm/hAcZ2n1KVyOmiHmbGoV7WZaFXnQQw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	f1HlcsYwQYOgfmITYy5wE6asu2TjMqOHTgLOiaRdNTTqrjf7MMGAYuoAio1xiioRLiVi6ZkjZiZl7fpTrBcDGz3a3X9QEnWfnPWC6lm2WmFziJKHXBvz3iUDrp3d/C2LqgfyWmy4J9Rcqs8y9yWJ+zYwXv+QsTF7UtECrAshR5uQVVtJHmelGC1impAI5m7mLwP64YCjgu3LGVOpwr8mipXvKSO56ModPIWZNziHlxlfa+bONdgXueBRSnKXAnH7pUH/CZQZn+aHufEE0GMU7ek/z3CnV5j2aJQFyDaESQCcpRx34fcioqZchRslFM8sZX0JeedIF4nD6fbYyQP7rpsWmVLUyZgJnu2m3eHymZnW3fxi+5K3XBvdNxH9AnqHLFUJHa9ZDOgAaRHyqxlFGtcSdojopb45tpay9wnAnBuT390Q0uU406CPQkGIt9Uq
X-Exchange-RoutingPolicyChecked:
	TNA8PXT7aZ/uYJaxG1JQQ3/UW8YuNmgHGb0ndPnFML6THJ8/ZVSozyDhM+ZCnTYED1RKY2dyqLxvAK2Xu1MyGGmDVcP/xHMfkGEV1e2NlGp3LMl2WslAXEkP2uZW84w8BKEqo846lnC/BoUVFZ7aNBdIeqjGu/3YqCMtkWrCbXAAnAAHVQEANZ+JwAQrWImmhsudD7fSYmnUxSzso9NflvqitmPmzTlLO28pfq4mMiPLXYplm4w91Rpdoy8bzU3UYVYPo+DijTVpHh4qFOnUmv9qkCtk4swRuDJmKfgTpNXisN+A7b8jYNVuITfx9VBOaMvHZAo+8fS+W+/osZY4WQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:54.7307
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 052f7c69-9ded-4296-9238-08df64d14929
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000006.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4266
X-Authority-Analysis: v=2.4 cv=P7KvFSAu c=1 sm=1 tr=0 ts=6b324079 cx=c_pps
 a=cMwMxZTj1NM3F6QoWJDe6Q==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=lBXPsmTavv2EAntjX_YA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
X-Proofpoint-ORIG-GUID: -PWk48x0mok2K_YtDfMHwLVFUwCj2pCo
X-Proofpoint-GUID: -PWk48x0mok2K_YtDfMHwLVFUwCj2pCo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX+jQzhsUIn/0s
 ygI3cMdhqKByWWiiBiycrejDG+MlPq6iaH6HuNQ50+gA7e/aEttKWXbP+/zHlhk9D443a0A4Py5
 cCH+OX8YTy8Xi8BNN9aJYBhmjhoir6M8XqSPFe6jMnpKOrtErt/tfK+munrFqxqqNhEit51VbGo
 lsY/3gC4supwkzr6yOfX18lvNT5TKybO2v5RiC4Au9WFpzb/FWBXuG2MnB6TnPVyz5HrqCI/nrT
 wjSqngtDFRBrjJl+moOTBwr0HFttsPMPzReWyS+FmooPRgyy5e8TjsFF7eNe7gwDYJ5LCayIMLL
 UOzLNgxWkk4g+3Tp4wNW65rDZ7CtTbLd4RgkbBD5B+XA33uOvpfcVHK4nkZ10vpDm/cDqg9Bh7T
 h3gDBnhUNb5Eissw1usB4em/S3/O96Wp7HWNOOZFG64I1jdSVG/qUAzwrY5wLghg7agoKmMBfV8
 ahPU8g4XlUQirdtrhSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXxBXuNOZGEpuK
 595JGHBeAGCwMb5R2Uf7lZEjevqojfiGZV8F/OG/eSySloDuZCOeYkQofuEXdxrl8iZM7GVFn/z
 CA7Ytrt35hYU27lAeytKkHWP7EBQLtE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 bulkscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

When every security-context ID is allocated, the bitmap search returns
SA_MAX_NUM_CTX. Setting that out-of-range bit can corrupt adjacent state
in the device structure. Reject allocation while still holding the lock
so no bitmap or context count is changed.

Fixes: 7694b6ca649f ("crypto: sa2ul - Add crypto driver")
Reviewed-by: Thorsten Blum <blum@kernel.org>
Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 3ee1b7c3d633..5e342f1442ed 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -715,6 +715,10 @@ static int sa_init_ctx_info(struct sa_ctx_info *ctx,
 
 	spin_lock(&data->scid_lock);
 	bn = find_first_zero_bit(data->ctx_bm, SA_MAX_NUM_CTX);
+	if (bn >= SA_MAX_NUM_CTX) {
+		spin_unlock(&data->scid_lock);
+		return -ENOSPC;
+	}
 	__set_bit(bn, data->ctx_bm);
 	data->sc_id++;
 	spin_unlock(&data->scid_lock);

-- 
2.43.0

