Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455415;
	b=yW56giC26gIIZa4N9Nz1tF6Hqtu5VxVnyb6W3Cu1fT1riJxEO3bLqHg4h2l8146A2Ii9
	 +g7tduEt3IJnYVV8T+YgftptJZrzij10cjxx0YwdeDFYHUE0WvJgizKiKPHr7FFhYpkgD
	 DRwl8zeF8Q824eN8WBCUxWodWqvDAQc228ywU8aInOIs9WraAybw/1LlQw116w+lwD1Oh
	 AQ79XYd8wGROVUK1wCyHiQJHOb7QYROIHWMcHNplqid/AnNF3KN/Bt4NGgKLfnYBJJidq
	 dqk5aHJeXA7RQ06GYxXpgc8ol4DQ0waSyCpM2JhjHpigZEpgoMREXRIzcYJVY6hSrDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455415;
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
	bh=NobOZtzXpuEuDWvbOk2V6XO9BwUj/0kPNWyYe/sB9Uc=;
	b=qTssQIteQxRvzMrAlDHolR1U4lLtW0WzVvPRODYaOlGhdYxYs39LTdU5lJNPxFSAjpau
	 ca3PFhXhy7On4QpN8fVLZH8Ej+qlXiyQ3ew0KbSNe1G9PL1CLg/DjjC8xELVrN2/HfiOQ
	 QNwmQu29jegEJZsAGNR5MdqS5xllRGc7AdSWrRjiLkjdcEh1/JvsEEQLiJhqhcUClOjKS
	 9Q+6kZIcxDSoO4npU1snYTcsXyPujUtgmbbazPonHVjmeOD26YDhntGTDoogAE90WTyQs
	 /5O4/632y1DT1SswrR2kVB5KrNgg1SIV7yWUFI/JNpUKrtsNx76zukjrHL2R98Ldj2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RkUvbpJs;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IsY4bA5L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DC6606A682;
	Mon, 28 Dec 2026 10:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DC6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RkUvbpJs;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IsY4bA5L
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MKMl2527341;
	Mon, 28 Dec 2026 04:56:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=NobOZtzXpuEuDWvbOk2V6XO9BwUj/0kPNWyYe/sB9
	Uc=; b=RkUvbpJsOY3k1PWF0YA7lUohX7+SdmxCWqikJdXsLZjkp56IaM04TKon/
	p9iyOupL4LSKHc2W73zi5NAfQ0wSZesH5WIlQKuX+VnNGxOHgpmVu0dn+hpAvswC
	et457emu1VlgsYlNrqvV/b9dGhrlEgsZ884Teht+Q4qlN0Rfg8pCKD8AnJFP+jrm
	XL7PgUxoIIIVJ9ftDRz6J3PkzDLct5mTRc3PJERl8Qyk+yfyKH+j+nwN/VqmD/3u
	Wm5IjtzWqe3gyQPbisPICqt/RzSK1hjkPeXqTYG+zSyjf3oCa9tGmIP3rL9f5Erc
	+XyePZEGbC1vT+j9otZlc/2RaIffw==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010026.outbound.protection.outlook.com [52.101.56.26])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbf0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pw0Iuprrv45aP6Zi3iHEJPwL0tn3bCU+6JFE+KFkSPczdSNnFrXAPdOJg02bwKb0RJUDkiAFRrmou/tQdcAJqWl2bVj/LW3Oq55JqUrFzbyENNrk9HAZa2eu/5Vw+mb1pZ01XcsBmwsqI/cQ4zVqpFh+tFbvuk82jjIW7nGt2ZsiZapIuVHdPehOQ6BaXFRuaYt4N3h+Ikb70g5l1IO9msxHPY1htJjeG0TrwJ1RpemtQsa/IIGN2THIHAdJnOve77zqTNucVghzOhOHv9kz8LXvOLG888x3vYdwJfnZn8rHjZWSJesXCISapVAs14nr6u42tLNy1DT9QUWA9UB7rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NobOZtzXpuEuDWvbOk2V6XO9BwUj/0kPNWyYe/sB9Uc=;
 b=x/U749I1R9+i2gZc4NsyfSpFwyBnXcptQBewpdh1Jg7yl6MccwK/9vXZOloEB3N3iRsW27ZFZqUF9cbPcnAl1kXeQdc7XYdcPoEtYzxPHWRyJdshJP87Iq1ujlcfeZl2E09hxNO+eJ87CkqqAI8z1fECiXWrtEcTJ5suU8BiWP8BKcFR8zV3mgWhrCkZ6vHWF9qmDvGGXPXxKavEFn98i8tlf6FXS4ta5oo+8jd0xCLal24btLtCzo3Os8D0jjoPqxKhRnC94X3rMqyK7e9q6pVa6x9kL1JS7M1rSOYnQBR1FSEiTUwRPBHDo9ySH/8UEedRITk1SNteDItoxUWFYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NobOZtzXpuEuDWvbOk2V6XO9BwUj/0kPNWyYe/sB9Uc=;
 b=IsY4bA5Lf8wG43UA1JntLmjEyeMHCroUE6Ce4sfQeufszW8eEd+qMX5pqNE6jXS9yVQJiQiw/qYC6TTkNWsyeqQUW3h+fI5A+K8DOByPhJAmqH2125GLfk6R9h70zu6gDCyBJIAnR3c5IbXUVkdLM7QpoR5GCqFrFtFN7Hf1Gd8=
Received: from MW4PR03CA0205.namprd03.prod.outlook.com (2603:10b6:303:b8::30)
 by DS4PPF3E4368C94.namprd10.prod.outlook.com (2603:10b6:f:fc00::d18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:50 +0000
Received: from PH1PEPF00062F31.namprd03.prod.outlook.com
 (2603:10b6:303:b8:cafe::6) by MW4PR03CA0205.outlook.office365.com
 (2603:10b6:303:b8::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 PH1PEPF00062F31.mail.protection.outlook.com (10.167.243.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:47 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:07 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:07 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:07 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVU2787198;
	Mon, 28 Dec 2026 04:56:04 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:38 +0530
Subject: [PATCH v3 07/25] crypto: sa2ul - preserve full authentication key
 lengths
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-7-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=1913;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=/wijrVBC12CjzpA1UPZsgfFGcElP6wRemRfobhgZiTA=;
 b=pCOz6+72MgdmvYbKtOVq/5Nju52P/5zkBOFJjC1U0HKr0NytuIZGy05ksJITGrSt6m5mLY53a
 bEjS1aPAKIuBTU3Pg7h9rL0aYb7+8Rfk5FqrRvFu6DQuFBZi9pAL+IQ
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F31:EE_|DS4PPF3E4368C94:EE_
X-MS-Office365-Filtering-Correlation-Id: ed97de74-7305-42b3-bea8-08df64d14510
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261021123027099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Lpgc20AiOeKpplSMzLE610/eQSi0BnoxerBfMXN/4DVuxpxZsqmyKHmKq0yvCtW8W5hkIPY0F0leSgRyi6V1LiRqptkoYm2Jk5rC+sh42qkJ15ceGmtphawErFpfn6SVqfA/o7GpuIaRz1hCtyO0i902BHB0j6WXUNhDVk+Xtj8JuMjxX+24uxRcqB97awooEeK6hjoO22DdkTbXxUL6PIEsVvSVjQc3QVSm6rrlkJUP8u0U9TKRx7C6mAnJH6Zry+b84itfcaezBR1LsyIOnDXhS8pRc/n5N8S1khP4hVVxYLD6pMJSoUasM19WDNeTiwiQVDmjGFeDzFaMKhq1rrhSVK2YuKk5n9RHMG6jsf7uWQIA1fyzOlBjT6VWR7Oam845T3SIb+bRRfaY4OTfGUXds4BCdrO/zCIFdUBlwPKjrSgXQeAhhwyhwn2VF5ZdF2pq3jlmilZiGmAWXRIWUOmaE79mZOOjShS5BrnazMJAIZnNrkA2CUghpLiAr9C0o490XO4zm63DHkNv6Zwu2qU0Elu3iy9l8FaQ2elGTXfUqNbqgG0iOAncj2c0sPPFghpHapdvPfc4UY/EZH+l5/pxLszHyj3ScDfxq718MfYCBDVtPeeNOvvqmp9ERJbzYzUbv6kw31Ga2ysdR3t6asozLFgklDwqtcyN4XEN+uUmMPTNJ5uz+2bwwhTSYQ/z5/FDFEJ0BdUK7SxDyvhuag==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021123027099003)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Lms3/E6+UOhD71ME4teykGvy8spz2xf6gOxXPc4ajgmOGpVvc9nWrDnJTBEidyidhzEtTOcz8hI2IMqgEnJFOauuZQ5WODr//qqEWAX8UopBKuAKTRX5nSQnKTnhd9evmf42JwSDUOT4AajsA5mHnxn2WiKe+TCd2m4SgkM0jS5mmks7xhwa4zAjHLUblb9HfDpzon4kdrVV71x+z1VxGeBwteki6tI5wwe+U8UIWoAqInOfCPQY1d2gEe9soNS3lBk5CqMHN9VotqVIV1Fne+8ZZSMhTufpWVr4QjRldLsmHjgEb5TQnHslRvJV98M0pjm64F2V7zPntXtnOkPn+I271+jCmn8Q4H9o2GUUFke5+7bSJPLdCfBHyrpNYLXX+8VUusJOx7YgDh7uQCUom9vTUNdD5RIL6TVf4WTswzyEoNHL1EfVEoX+gK1OdUVw
X-Exchange-RoutingPolicyChecked:
	mIvbZDPCIAEzQDrzR3+CbdFM+VfcBM/KG0qODE+W+EjVI52wfAudHw9kVXBnZqWeHD+KymUaoVnvshz3ZF6QGUOV2bHl29JNk3/Iw0zPby2ewydfe+F9LkTQWwA8SlxyHp92fGlVYuf1n34xvU0LUjXmEsyrtjLUTDGYQ4k/3S6DWM7xQ+uJRXspsQsIBIaaYAUrGBc+hYl7i4xCEqznweA099C0vEiEy8X2wg8ct5Xv2olN3E3TK4CG7n/qw9RP2DjUwl9DEmpwwFKgfjgIvGzi42MxqaNsJEAZ2sLFfXJI6pm8hLyq8NIA0s/3n7lz0yYfyRWLhAwKGyUKgkm3Kg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:47.8563
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ed97de74-7305-42b3-bea8-08df64d14510
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F31.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF3E4368C94
X-Proofpoint-ORIG-GUID: KfZdGAzCZ11gvinuO7NWO7MtNJGnqd3R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXzd8/nOB5+FnI
 qhgxqhLQwZrrQB0dKwMp4Rf+jiO5n2jzLXiCJaFe+OjRQU6p+29ClXjMi7DsozBbb4Y6YhDIO4H
 1UYecZXYVngiQedFkVub/yzgLyw1U3Q=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b324074 cx=c_pps
 a=zHP1L1ZDY46t+2XtVYLmoA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=veDwBS7oRki6qJhGZCEA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: KfZdGAzCZ11gvinuO7NWO7MtNJGnqd3R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXxDRxBnx7h/ho
 3RGVbxe+KJP3rTv0IYOUGwqCJfKp3Q7wZ1yGGhdRPpFQ+3pgma2T2pfKbPXTUuBcUWjgO0qJD+h
 p0TAvWArAFJPgth9KT4BRssu+/OrX23Ex1wgqzmr4DNqY7BVigjRZSVxCkuOUUkKqDLKZDW5d7m
 KapnHWyqeNQQjPjg33SBhTL7aUdrEchSotC6qefwlkkEr/fEJ0nf3PXyZlbTSPcCXiBM5gq9XxY
 cyy5gwszRyH10e2L+Iwni1eHPlI42jtZV8EBSbWwEwiq14i2Xp/D29Qmq4neE1GqOP2Cqskwy7+
 iTCF0OCwRGlAYIIwS4/7h0OyYKSeB5E9/DDAw2cRh2fQoiIZXuZ8O9zUj4C/gro+mPSO9TD/T5s
 AGcWJICKRdwP0FnqH/lQYXhJNn9eNvE7VX20XHIVmuSj9juTAJh1LRtEkrBbLiBcm/VsMOI0h9Z
 +xULsC0u1YHoYIB4xGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Authentication keys come from the Crypto API with an unsigned-int length,
but narrowing that length to u16 before HMAC preparation silently changes
keys longer than 65535 bytes. Carry the full length through security
context setup and ipad/opad preparation so long keys are hashed intact.

Fixes: d2c8ac187fc9 ("crypto: sa2ul - Add AEAD algorithm support")
Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index ab56eb671737..9d927f085cfa 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -354,8 +354,8 @@ static void sa_swiz_128(u8 *in, u16 len)
 	}
 }
 
-static void sa_prepare_iopads(struct algo_data *data, const u8 *key, u16 key_sz,
-			      __be32 *ipad, __be32 *opad)
+static void sa_prepare_iopads(struct algo_data *data, const u8 *key,
+			      unsigned int key_sz, __be32 *ipad, __be32 *opad)
 {
 	union {
 		struct hmac_sha1_key sha1;
@@ -453,8 +453,8 @@ static int sa_set_sc_enc(struct algo_data *ad, const u8 *key, u16 key_sz,
 }
 
 /* Set Security context for the authentication engine */
-static void sa_set_sc_auth(struct algo_data *ad, const u8 *key, u16 key_sz,
-			   u8 *sc_buf)
+static void sa_set_sc_auth(struct algo_data *ad, const u8 *key,
+			   unsigned int key_sz, u8 *sc_buf)
 {
 	__be32 *ipad = (void *)(sc_buf + 32);
 	__be32 *opad = (void *)(sc_buf + 64);
@@ -617,7 +617,7 @@ static void sa_dump_sc(u8 *buf, dma_addr_t dma_addr)
 static
 int sa_init_sc(struct sa_ctx_info *ctx, const struct sa_match_data *match_data,
 	       const u8 *enc_key, u16 enc_key_sz,
-	       const u8 *auth_key, u16 auth_key_sz,
+	       const u8 *auth_key, unsigned int auth_key_sz,
 	       struct algo_data *ad, u8 enc, u32 *swinfo)
 {
 	int enc_sc_offset = 0;

-- 
2.43.0

