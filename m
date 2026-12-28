Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455423;
	b=Z38Slcvhe9wppkM+o6buUdKl0VYl5TO+T/4CtgW3kX2Rkk+eqYlx5HsR2bgMXLXEboTg
	 u6f7WDDm5ZJuJn0lHd2zTab5qCKk0hrNElONj+96Kugeh3lgN6TsrbA+oDFSrLFdUhj1d
	 JA44YOu7U37abf646AlHc5ACU6bKrZrgZPkus2s10WGqhIxRiaznmoVJlkiOxudq0diSc
	 gXSsDfhcZBSGWG0NWMBX2ZUJzd2WoZZMiyWjRLA6dxKb0SiN+K3835H9F9lkl00916Wza
	 K6VXPSq9jJjiz8D0zqCZGwOH3KXbFlFBNwIAnJ0104JA2xzzcYv2M9h4Xg9zWP8hHcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455423;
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
	bh=Cy+GDgIHeDtpd58GsfLJHBbWtcSvauHU14HyOgerbXM=;
	b=Q2j8Sxry/ogOaEBpMm36w/9rayApX7blcGbWUNL8njNDH2wDD5FW+7l07OjvWbNbRN+R
	 4gIs+EG2hUfFxPr7EeJDda2UhSh6BdfpQPARQ5wE7Mh7kAULwsmpKNeNujACNOKA9BCL+
	 ggM1ZrPDp6TRIVKjQ5uXHO+lmXf8tuXMIuty7LGE5C4I+lPH+iRkwQ8Bcx5GJCdBHf8O9
	 S4GvchPPzS9E2LQZROkbVMOEi9zpByeHU+7p8vczCtmcl0/Z5RdFkU0pX/4qmhI17Fi8+
	 IqiMQkhvBEh3ZfjTEk+D8589N27D8TeTmY3/cs3MH5u7XzFvn8IeMMQxLifaFqGawsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=L6otB162;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="kz/1R65E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C8660A260D;
	Mon, 28 Dec 2026 10:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C8660A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=L6otB162;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=kz/1R65E
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MKMn2527341;
	Mon, 28 Dec 2026 04:57:00 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Cy+GDgIHeDtpd58GsfLJHBbWtcSvauHU14HyOgerb
	XM=; b=L6otB162P7N1YMvPNtJevhLxWNsJG0bHQxzYmpsLPDb/LCofDi5Yb1cU+
	rS/3F9ZZgrR0h0zZ2M4mXaj46OCBJBd6vGB4v/IsgvJK70M4f+TnWe9vZ46gqeG3
	AOIl8xI98JlfRg6EV0yPBQAqMB7deOc7rUiTVxQmZwOV4etUDOasilAHSGpoCmNw
	94iOixx3fvj0CgJV1CyrP+qRRw3yAxjpDDPo6dE38vfTMEwrXOc/k559eiKUF9WA
	8oqqpHV/wRp/hS/hU1EL7ZZaPGguOZxAj3H0XyoCyMTeO8q4LLBsSYbTOENz1AV+
	L4RTH6AMz4s27Eu2XXzRFLiePzAUA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011071.outbound.protection.outlook.com [40.93.194.71])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbfy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:00 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fOpCyc3exeSOWH9pIh9dzioQEAr332UwITqaneYQD3VwyuLlSRALrhd4EKC2IIvX1HVV5EQtEmjh49rn90OjdkShASaibu0n8qXVMqIFhDuqiKoWYAChzcxtENk49PYZ7XKvSiQAQMcQTRmPP4pAq7h9goabcy96dBq4jSpcnEmZwEfnTdUMyuXHqrDN5xBMVF8BxiQLN3p5yz8ApreNeEb+JRHf4fJB2YidSRt8nYoCeKn6fQ94neXFNJhsaOqm9UWvsl5PNHWXsak7tDi5i+TgJb6QXzCTIngcwBXVPl4ki2YIHGscSUjAFoNKRjEE4VkY25wlPNvBCXXxiCo5lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cy+GDgIHeDtpd58GsfLJHBbWtcSvauHU14HyOgerbXM=;
 b=BSLlTQw4GRE9Adpcms9mROjRPMx/YqMrCdFxWPn+ry/CmDzRvCsY6Sjqq/nCX/lfgziSZVad8jty2kKia8MHTlDBjqLR5Q/f3ji2PJzo1VeCyyIN/Fn592tPBY2VpEzyU92KxCQDZ9gjYpWj6S0sq4UJ8z9Ji3jWWne+92rexA3RQU7gEPvqmUk3eZptU3pLIcTBbg0zbcMq6h2P4dQViKxZI68+6hqeMTTyGAiCP0re597W5xnjm0XmHPIUBWHYYMIQCq+5ZfN3CsQDPds3mDrf4dz6yxpd+6uquO2DCkW5f2/xpADiCITMEP+3s5ojCMgIPgnzoEs9+zB6n8ubew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cy+GDgIHeDtpd58GsfLJHBbWtcSvauHU14HyOgerbXM=;
 b=kz/1R65EVwhwWjEbD5I7f4C8ejMF/S9+7ZekyKnpchZXZdEzayb1WFy3WrVGqbXc9IONKLN82MjrHKRfC2elRQtQCEXV+BaAVkyB8XXYdFotpGmq6tv1j02pkStl9QRhxcEI6uLxOr31GTKOAt07DYggzTs7HvQQyfI7mWAPLXY=
Received: from MW4PR04CA0270.namprd04.prod.outlook.com (2603:10b6:303:88::35)
 by SA1PR10MB7754.namprd10.prod.outlook.com (2603:10b6:806:3a7::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:57 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::24) by MW4PR04CA0270.outlook.office365.com
 (2603:10b6:303:88::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:55 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:14 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:14 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:14 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVW2787198;
	Mon, 28 Dec 2026 04:56:11 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:40 +0530
Subject: [PATCH v3 09/25] crypto: sa2ul - remove unused SC ID range
 tracking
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-9-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=1894;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=Ml2lKFYAfqC1x7VIoK124cDFu50JSY6wLQ9hpfPIsZ4=;
 b=QDWBVDH4tybg9BwNx/Zp6mTDESHmwDqB9ej8OvzdGBD4qEPSfEJeezelhstaOQPbnoY6KqN4k
 gVddz1J69VwBRTxJfpOZpRW5rWL80D7Uw5zo1eMuBlYGQT8Fcb+fcWb
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|SA1PR10MB7754:EE_
X-MS-Office365-Filtering-Correlation-Id: e078c0cc-8d3a-4ea7-c0d0-08df64d149ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|376014|1800799024|82310400026|36860700016|56012099006|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4MP+Dvn6+MpysPq32V3CapqvMeMliIvNs5qAW+fC/fpRKmuEELSRY26MKrWPSv43hWcTDhkbZoDO055eZjc5HFX2gHPiTPGtowekDUTZMhc//Ife/UlXWdwvOy7FNMAcraSV250IWU/dltagrO9tX2j9hqEBMTP9/uEd1LkECszNQDaNoq066ze0Bri3TcukhhyuSTz0f79Dhl9SvejA58RM20lFzAR3XRUWrTjuqn3CbRjofpvYK8QBbCFWvkjBsqok0k1XksLwa/2CIsTK5qzCZknI7VDNMZffnXeKtoVZsFlxD4J6tT8CHBbwsNh5LwVDohl6XMpvD9PNvX5n+rKhN9aU2ml+BqdarBJNEUNLTzXnJJ0+N1mwYWifrUrCTSc8dgxU+qBUYZ9xSDWigAQRl3AEhnagjaU08JMMB7xppX+4BB10s4fYKgTgzcX1JHAG/wkwqBJ+ryBAT3dFfAnGrp+cfeq5UzoSXd7nwlyKDMAN4CBhZe4lriUsPZqH5s6heSSOQupAP/tpPMsbajGz2ke6y5BR93e+4KhKDsBNXY1+pDru4JpiSNoa1v+y6u+yTYnWr6qU01RSW9LugNWOuAGY5/X6oSq8D8Pybp8sK2pp1UmmTMiAX9ZimGX+dp/AavZM/bRU9WyjlYMXiVkzun2S6EiCVe5gC0UyQIId91CDtyLQWe+A6HXwHE1Vb7DKl2hYbnUiclfR3kdzrg==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(376014)(1800799024)(82310400026)(36860700016)(56012099006)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bQRxUhbav/ZTWcJhJtITGXG7zB9CJNPu3K8yXHBEoRg/F5OhhTRRZgb3CytxAAhyvCzq0FvPO89u5cvEgrTTr1fLvd2RFmDoh1Ak8+x6LNFXD5a8gdZWfArJcRzx+03Qqp55gXUQREMq3P946Jz4IGvdtXlEIza8//c6SZLcfZBYKgND+rYMxoN+SGgZRbFtn+5yLxl5GGY15Wjpf781EUA5Ns9qJX8a2lJVuaZ/nEK2kT8v+OgCB0hhepk0H8sLfhMZe6rZ5QMZ5ioP55kM4u6tyaTqhKoGy1OsJ/rN9GtL3a+PyMtMci9AUrrJx4na8PCbOucBiLIjji64a+1sueOwxUzJIZe8yiA2vu0CQuKhPzj2iI/ZS1nLQzp3vxhW25XscJxXW5TD7hH7jS7/6vtXi75NjCE+/Rv6RuC66nVtlU3GsOox3d9fMQyrGXRS
X-Exchange-RoutingPolicyChecked:
	PWL6NlnWVOEvnxgGtmZ/UohIiZgkaaPFp6LE8RS3oUV3AZ1f+YznCS9Nen7BEGfTTNYVzxin9e2B38V5RKnIprr38hBnpEErE36+GupqvQqnYM8RjfNxDQbOmo0S3R9m5a9OQ4k7zeUAVlzroGutcFXZe808A1R0SoNilUVpwK3ylO5CoHCyNNF2dNBEaf8teo0f65KjXwVaLmWacI+Cq9uZqeltYBGPgFym0iFtT+HZzx+R1g/QAIIrKep1XT7m2VkLFB3AFQej1D58Vp/SJVsKZd54++JuWvKspmjRoZISi0XGcsgYQ5KphanHYLNTq2FZdVuJMJCuQthYu6wazw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:55.5703
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e078c0cc-8d3a-4ea7-c0d0-08df64d149ad
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7754
X-Proofpoint-ORIG-GUID: QhXv5Il3h4N6OLOefWtYyDV-m4A1PYtD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXxvf4ChfVGy1i
 Z8YD8YyMCdddghvn0L6gnWtYg0oU2ac1Pz4VLEb0qtKRoP+FoYUGX3We+CUfJl8zRTesZPMuRlQ
 ztJzzWj7nqlzVgkmai+pPnqy3aIegH0=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b32407c cx=c_pps
 a=ojhc/3A0J58/V7uwnPnIuw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=TZd5T8kqcK8ENkXl4jYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: QhXv5Il3h4N6OLOefWtYyDV-m4A1PYtD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX7bfZXyUTnFPR
 spzYiI1qjga4Rf/QknUjYtCMG3pE8QJEjQky2hNlr4XRv9nQnbPKFyzjYMan45tnI2B425arL9w
 QTlUy/nB+5aEeMSeqaoMVaanXTjoADWIpaS5zI2FsUPselnc51/gCDgw654JoEZ90TCZw3hk+EJ
 yGFoMu1Mmqk74uLoQo/VKHKQZISPzIk7qPXoVPXcy+/DJYSzf8NcIyUYonsRd4FYhn6fE7ZROFa
 53ClJu2NSIUr3iW+5dfKfv5sIbnqC61m99xNQMzI7LHMITVeFvpYCdV0mCebzoXQ6FNuXHtUgS9
 7Lanyweh2Q/IHVrG7r5+4GuLkyQxFt5zzn4O3eecGuKWXgHwiU7ZMOmsizwuFhc6D32GIV/3qZ0
 DOnOXMm7Nqi7usB3JpG1pT9ZvjcIwfULu6SSJywoWI0x5V623tPyWL+SL2ghnKbaRFMyjVlV12F
 fMiwhdpaKy61eB+JqKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Remove unused sc_id_start and sc_id_end fields from sa_dev_data.
These were intended for security context ID management but were
never used in the driver.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 4 ++--
 drivers/crypto/sa2ul.h | 4 ----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 4b4c3c8f3953..06fb2a5cb24d 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -688,7 +688,7 @@ static void sa_free_ctx_info(struct sa_ctx_info *ctx,
 {
 	unsigned long bn;
 
-	bn = ctx->sc_id - data->sc_id_start;
+	bn = ctx->sc_id;
 	spin_lock(&data->scid_lock);
 	__clear_bit(bn, data->ctx_bm);
 	data->sc_id--;
@@ -713,7 +713,7 @@ static int sa_init_ctx_info(struct sa_ctx_info *ctx,
 	data->sc_id++;
 	spin_unlock(&data->scid_lock);
 
-	ctx->sc_id = (u16)(data->sc_id_start + bn);
+	ctx->sc_id = (u16)bn;
 
 	ctx->sc = dma_pool_alloc(data->sc_pool, GFP_KERNEL, &ctx->sc_phys);
 	if (!ctx->sc) {
diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index 9e58963cad22..e6094e685601 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -179,8 +179,6 @@ struct sa_match_data;
  * @sc_pool: security context pool
  * @dev: Device pointer
  * @scid_lock: secure context ID lock
- * @sc_id_start: starting index for SC ID
- * @sc_id_end: Ending index for SC ID
  * @sc_id: Security Context ID
  * @ctx_bm: Bitmap to keep track of Security context ID's
  * @dma_rx1: Pointer to DMA rx channel for sizes < 256 Bytes
@@ -194,8 +192,6 @@ struct sa_crypto_data {
 	struct device *dev;
 	spinlock_t	scid_lock; /* lock for SC-ID allocation */
 	/* Security context data */
-	u16		sc_id_start;
-	u16		sc_id_end;
 	u16		sc_id;
 	unsigned long	ctx_bm[DIV_ROUND_UP(SA_MAX_NUM_CTX,
 				BITS_PER_LONG)];

-- 
2.43.0

