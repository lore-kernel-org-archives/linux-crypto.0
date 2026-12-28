Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455420;
	b=4llPEBEHUfsQ/n8CP/OmVxs12vowVcBuRbL4Idk0OhSQAEXb8c+QsM5RpzGLbopGrm5C
	 rkQZW4euYexcwbRyC0bt+PBO14n8J80fpKYZpBoZ3LVCEUUgt1jWKiwzpTqEb3bbBRjeU
	 x55OEb9obGvR/a0I7oz7NEZh3nY90acCgApIk1VBqK3IjjLf8q4sUreQdSy5FQbItKRAn
	 oHPoCkDT387cvAFd09oniADTzCobetLvtS/cRD/bLQwK49eG4fe3FwvdCkOBA9ZUJE0+o
	 KPeblGLwc7ZL3Ca1NBiK1YpLcUyZJqOVs5Uxd+5owYgl1tij3xQp9ROEZwHf6B9z9Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455420;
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
	bh=VuHsfFVb/TV2N2+ctR9Yx8el0tbltNJVRReDveEnDYs=;
	b=yaCbHdwVVhTbNsbJvWFWHAeQXjDe2HVMC8eztJsJAlgjBEO1wD1tdWHAL7KRpZ6VXtrQ
	 qMLFkxxgrmLNFao/0OJHPRTY3dVPHBqdHcjKepUL/we9aSu9/pdDlQWGzW8HiU0m2RLGI
	 R+ZKCL6HR0LZnRM7mP+kUp4N3B/zMlCDnsfpBVzw6Wq9txpGXnmcnBSJPPk/J4GpG1932
	 3MZfU+4tmXiIQDQTNxf/2875i1SN9rdzJSWl8h4DUFyU6fBrVzIktqq15mXAm7+DF/rIo
	 aGZxSwApZPvc4pCoJsLIs+JuXte5yNyO5kDzCFtJiOBg7N7R/Iy4mHeuwKlurEZnwMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DR69K5ak;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WXqHzPOF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A4B606A6A3;
	Mon, 28 Dec 2026 10:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A4B606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DR69K5ak;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WXqHzPOF
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MHsd2527280;
	Mon, 28 Dec 2026 04:56:57 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=VuHsfFVb/TV2N2+ctR9Yx8el0tbltNJVRReDveEnD
	Ys=; b=DR69K5akbGHq3KYalQGAiQaaEzaOPWFJFgVdSu9/76kA0ZGtpeKTJQX6j
	lu6SlBLWV21Nna7+eJWlZhIc3zBJgCDnIq/N5XQ4ciWAOpDTZNzYaFdKVktwCPPL
	v+0KpgWpCiOUIIgIoaT/vSkvUVsH0bYcvnwaS5nTdCpm77qLz9l4V5AvuERGYdyz
	SMc4mZfvS9aMK2qd2QGqoat0L/l0wMM03D4NkAu74TI+PxoZtfxuTabKc+2V/tUI
	kBYlLitCkMERxi+z8J127V+rm0sejhbW51fHPl8oBnF9eUpmkwKvkpwyC0HOR7aG
	jl5Baob1yFkFT0pR+BISqC+XheiGw==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11011049.outbound.protection.outlook.com [52.101.62.49])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbf8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:57 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kbx1rzpVDHuUR5wZm/iSctwRRjvEhSkp0bwphU7B0MAvDAvgWf4/ukPZ/Nwp/E0EL31eoKWgDk831lgPUB4bPcrTyZ7LN4pnfl7Br001KGm+mNNyeBt6KGafN+Dz7yxXNwmtFSjAVi4/NNd59V4nQUZjESsWqBlNo9iiOLZVYVFfzOeXRIXachi/KkjJdhU1lYXV/8ocO9Ph+6ep//WggtSk6vEOlcquC6reNXlX8QYJ1ZYGm1x8258mjqSrIawJxKK2h8u7DLDM6BSrlPob40tcruTmiEeIfXVhm17dBqnryCOExq8O9WNlH/EU7zUswvQ+PvGu1xkwkceP/u46aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VuHsfFVb/TV2N2+ctR9Yx8el0tbltNJVRReDveEnDYs=;
 b=gYGrqY0zviwU6H4CkMVXooig8IKfez21ijTYyKeHMdonjYVP+RpgZ3AjOFuPhMADFizipsATTOqYcG384hdDtrHlRCYpepZRprrSNPqMtz/UGzmIkCYU5oMKkUoVaZgX13fISmmq9lWlxiFRI5bMuPwZZJuVeaGTYRczcpjF3YSgDVjEVL3WXB4hz2Qu8DIGgXW1D/nci3HuQSxbvaHisCmZ85LjprY3X/IrJyV4+HGiMp/9JU8c+hVWMIo96zFojFr+YlS7ole+oxVbIwZS615UCRrEzCS3a7C8T5ux7PAOeFcj4iA5geNsUfrO9twgrsTxU30p30ras73MrGjrrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VuHsfFVb/TV2N2+ctR9Yx8el0tbltNJVRReDveEnDYs=;
 b=WXqHzPOFCNJVNrttU6Xe35/TwzDC/tRZ+qXH5z8rScUW+t6Xab/jad5wS+daZ71OCKC0mPUMfqNWonoKPA2oTa4mt07YUZRSDRmKzYyePygvRjVm89a0pmSG9d3TJ1rdO8ZlQwd5Tnwq1REJZPJ8j2C4XZ8Djn0MJEdoRQ/5e7s=
Received: from BN9PR03CA0436.namprd03.prod.outlook.com (2603:10b6:408:113::21)
 by DS0PR10MB8101.namprd10.prod.outlook.com (2603:10b6:8:203::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:55 +0000
Received: from BN3PEPF00022BC8.namprd05.prod.outlook.com
 (2603:10b6:408:113:cafe::21) by BN9PR03CA0436.outlook.office365.com
 (2603:10b6:408:113::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BC8.mail.protection.outlook.com (10.167.248.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:53 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:10 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:10 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:10 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVV2787198;
	Mon, 28 Dec 2026 04:56:07 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:39 +0530
Subject: [PATCH v3 08/25] crypto: sa2ul - validate AES key sizes before
 indexing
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-8-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=1925;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=iE4o/1s6vK84bptU4eNDfeybADErUEjaTpNbFdbEN10=;
 b=UHo3jACtkMYJlcEOT6YmFzQTuyHt47vhuXNArZX9VoSfd8rh+lNWnSBV+wYEoc+8NxwfN1uGj
 BBw0XGS2taTBJUKpzOGQklGI0WoyTBC+3j8SHM+oKors7oGLROMuBiI
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC8:EE_|DS0PR10MB8101:EE_
X-MS-Office365-Filtering-Correlation-Id: a871e63a-725c-4ee8-e755-08df64d14874
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|261223233116899003|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	XM70Y0rc027cW41JH6/RYfueC+UvvvA9Eu1EtU/MDPG+Pv/3DtDU2LYHoS6CpY7ydbr7uDLM1xfJCoXXG9GtcPUuCaZ85H/MF8awosPMMPL8UhoRPWfqqkv3m13yvMKioKq6/ZyoBUcgoOwdpO4lQJZXf6ul8VXJfESu/uCFxjelxJyPomZhQxsd+SpHUdEsI9Fy/wo0Z+l+gxDgGa3arB3KvK69PTj12SrfGlAGqH0Pk5ws3Nm0X7f4s/uHpomurWXuPd4N27aAtZIH/BX1C/a8L6AuD2zQ8BxK97gbv3xOJ8ODnae5iiJx2Hydq6tAwlSaHUA3OIJMS4IcflWtVpeaByCDYtcrgbvEoXJrMWbnyhNewax1tXL6GH9SuFJjhAF5fuIO/qo8QiK9EhQa85VPYumQzADc9T8AixD447QVDs7whbahEtAN0gZgzNsHHpvxgWxFFqoWKsGr5PMmYp28lYIfGQsjc+hM78CIVRCvJG5KKPCWNjbP6MVENAkjwWGz3HT9z167nbk2/x9EmlTbUhfOXYJlJDLKBI8W0LUE19S7OFE9PVe9X162JsuoBuNn4tzJF8VU3Sy+Eh3/ICGocUeijOjXpEaIdWdats02FUITVpX2vAI9980tDTmyoYmqdnzQPAsFWvj8oA94YYrADxRVEZtA8Ngu72LfvoV9rT3ouo5CdujZsU+cQx5o7JMISsShN6RxpE+fR9BxlA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(261223233116899003)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FMAqv1C85m8wTNI1sUiIsnSOQGs1i8YGblxNR/Rg9BQmhCy2kgL3m8mVEUCNBdjOn++Akvxrh61TZlZL8OjN4rCX36d7LpW4DiGKy8RNdvA3fO/ck5Fvw7AGN6www3PLgob1UcrsAcvlY+WmPfsG4OGeYo+axdoQ9V3XVYP8WgG+6ZyAJjypW6qFQEdRMJGSp6eJOBaFS7mhEzoos6TwX14sCmK090DOD07pYfVga4evzv5UDgE2tFkh7Lq9VUlagHX0gOnHqLUZ6iXP3bNIf5QZV4S8krVNZdL1rU6nq9dtzyHjvPJi5AfHO9xVv85F3NyiojWm3XuarCT/grUa9zQpX4gTYnbBQboEQmCHLG1JNipRHRcGCIBY/Mq1ByFXUnq5vySuxq+smQ/nvK2E/Dk3ZWk6gjCTqw+JlaWJ6FIvJJNwnGZyO9uUPbJuME9l
X-Exchange-RoutingPolicyChecked:
	i9VzF+Hy3Q700zoYvnY7gSWiH3BsIU77Bkl88WFuSt3gAdqeG4tR8uoA+5xN6JttOi/B4Hge1oGdujCTC68HiA6zrsZ7fufLvKVwtpsuHVWs0dWT9wD4pduXQKX+KlpWZ1GIV/VVNSm9YCRMnS51erwULmZSTdmcVxsR2tYHwTf36tPlY/dSOQ53P2RN1oTZr4GQHUoPqp73b9yMmjvn/dh1oyMVHSsC+nEXcLYFMZomnMCn48TT76iTPjoln+CtBrHHP7hWTyMhpGR6F8DrM9ivTSR/RgdAxAtn39RHD0V9/o/8wTyiv5LferACNpkFTE1v26+jWBGYy57VZYU+gg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:53.5231
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a871e63a-725c-4ee8-e755-08df64d14874
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB8101
X-Proofpoint-ORIG-GUID: C9d14ufLmFk_EGqdxDvdahstMvtxUzsD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXwc81Scq8tewE
 kFlai/qrpcmOvTqxM42SpPbpssBERzwiGMxAZ8nxXo7q9SJwPrW5LPeIuC6xiwexXn74/GR4YOi
 UrtkiW2HpDmRqWIU+hPVtNLrlUJ69Kg=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b324079 cx=c_pps
 a=M+4CHf8fKMkYOwSYEMZyZQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=Nig8YUdoIBuN8KjuR4oA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: C9d14ufLmFk_EGqdxDvdahstMvtxUzsD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX0ld1etzV0ZhR
 2HFtJ+vNQSU52YaHbgNRfTDCLAxpyAHaw4UigyhQI78ZS7T+rbxA5D6KGWGnb9ERDN5jFMZQAza
 EWJ8Qwmx03Zobl0ZOTSFyqZ3sqJOmE9aPG67XIY9zxvIOOEqltXp7QmouVHpNkS3hr6pOeB6YTw
 eJHZTyzKkmF8qXcvm4DnAq7B1jZArnRXWgMJ1DKy33Vl6FYWZDpVbrAh/tP8zugnzrFkGzroHMq
 8UB6GdpBbnjmKbYb8wpcBTSRO3MKJxV2DAhhNh+FOzByIwmBcjXCx8O2wgNsFS2T4nia+C0WF9u
 a35zywNSVVWzuqQzGw1JtmdBpaJ0EnrxAfRt7T4G93rqLTlf2WZ3wtRH0FBpvtDStmetsAcBY4I
 4O8fLFYXxU7V7P0Vd0h+2dIcN/uK92rlCkx0VDSh5jjpJI5Yy1CgFAlkt7opjO4fYHKDUTD7A1F
 F/4pgnFjtMjVhoxrB6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Short or malformed AES keys can produce a negative MCI table index. In
the AEAD path this access happens before the common late AES-key check,
so reject anything other than the supported AES key lengths before
selecting the mode-control instruction.

Fixes: 7694b6ca649f ("crypto: sa2ul - Add crypto driver")
Fixes: d2c8ac187fc9 ("crypto: sa2ul - Add AEAD algorithm support")
Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 9d927f085cfa..4b4c3c8f3953 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -854,7 +854,7 @@ static int sa_aes_cbc_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	/* Convert the key size (16/24/32) to the key size index (0/1/2) */
 	int key_idx = (keylen >> 3) - 2;
 
-	if (key_idx >= 3)
+	if (key_idx < 0 || key_idx >= 3)
 		return -EINVAL;
 
 	ad.mci_enc = mci_cbc_enc_array[key_idx];
@@ -874,7 +874,7 @@ static int sa_aes_ecb_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	/* Convert the key size (16/24/32) to the key size index (0/1/2) */
 	int key_idx = (keylen >> 3) - 2;
 
-	if (key_idx >= 3)
+	if (key_idx < 0 || key_idx >= 3)
 		return -EINVAL;
 
 	ad.mci_enc = mci_ecb_enc_array[key_idx];
@@ -1655,10 +1655,13 @@ static int sa_aead_setkey(struct crypto_aead *authenc,
 		return -EINVAL;
 
 	/* Convert the key size (16/24/32) to the key size index (0/1/2) */
-	key_idx = (keys.enckeylen >> 3) - 2;
-	if (key_idx >= 3)
+	if (keys.enckeylen != AES_KEYSIZE_128 &&
+	    keys.enckeylen != AES_KEYSIZE_192 &&
+	    keys.enckeylen != AES_KEYSIZE_256)
 		return -EINVAL;
 
+	key_idx = (keys.enckeylen >> 3) - 2;
+
 	ad->enc_eng.eng_id = SA_ENG_ID_EM1;
 	ad->enc_eng.sc_size = SA_CTX_ENC_TYPE1_SZ;
 	ad->auth_eng.eng_id = SA_ENG_ID_AM1;

-- 
2.43.0

