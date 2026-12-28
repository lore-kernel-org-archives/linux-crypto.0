Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455451;
	b=1ADVNMde/wdfvRfgAhBItYwECl1kOvxoIGpExiPSn+ATcARbccJc9TWGjPwNfWCZ4NqM
	 Qkg7tJSL/TxOMM3GvpJY5KksD5viwL7WiGaEbyKMWCA/8aZebci21+jjpu8w+8AWP2vb7
	 X6JfBiPGPOMdI8dAAmDoMwpH7Aeixn0st8Sko+G5a69pPrYO2KRa3CMfKemuOB6JQlsWb
	 Dd7fHHx6DkoFJFth3+7u+htBWdcVHIP/d7D54i3U5Kc176MyYti+Xo/o83OCRCRregKkb
	 TgMbqJyp+Jw024B299DMZvCipCtyuWLYsSz6UUAdEeS7xE1HQkf90nYar9NJDjQF9Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455451;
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
	bh=+Uuy3eTOwLkp5kJ9BBSrb9GNaOfG+5RxwYhHYFxRcu4=;
	b=Tv/8E8/KtPv8OEgeGmt+rTnSK8SgqDhNNAEs6h5sxbnN71AFbDiKd6GYeey+Ovjg0x53
	 p1vH32ToPqOf2xZ2qcdwXuxyrlTaBBAn88tjZTznsjqFq20Tt7A8zDLLSM+cTgOhBuc9h
	 08PBfuOpqzkyBfSj5uuXwmrmwJPqCnhTtgbSpEb4/DFuJNtohvyXkC5KGHEMEL5+dKcWd
	 MRPwGxsFqiPKZyRyjXde6I+JVJgjeNgpgeSUEPAwXXOvPrUtNz+l47Z4YZ6JN4JNKu9mA
	 1nylr4lcMKvh52tlyrRYIRck1vITMo0pOipCOl+9pgkN/NLkq0d4q1mHuMSTnb4Yo5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=U4cGvDWK;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=eQZETOmw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42455606A68F;
	Mon, 28 Dec 2026 10:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42455606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=U4cGvDWK;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=eQZETOmw
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MHj42527284;
	Mon, 28 Dec 2026 04:57:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=+Uuy3eTOwLkp5kJ9BBSrb9GNaOfG+5RxwYhHYFxRc
	u4=; b=U4cGvDWKLcXVHa7dQkiGWJlHLcftNwsDWB0oAWrkTAnt9ozWagTdeFVC0
	hSeRJCdp4xCDLKQ9A8J7wZkkG7y82AMkjD2eXquYdXfO/tDA3j+ggp/jno2991CV
	w8nIZ2+FdZY0eXKs5oBtpRXwAkIUcWXZN1vFakwIQ3tqusfHBEZcl0ZmSAXMogd5
	Z+SYzb+RGWqiA1dQy5Uf0eoh021zxLuhNeFtWSX3D67auNmCQcfO32nSaiVe3Auh
	w4c87GPT1M0Bd4OyPcrSEKCQjASZvwxYkqAF9TSBmLDpf7gB2QdCROvOnXoaIbEG
	tOCG6yTZs3fiygfsWlDESpv0OJkTg==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012045.outbound.protection.outlook.com [52.101.48.45])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbhn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ljcXc1BeZDqgDSmnX6f7m3uzC3eFXSYfXpy/ziX2onTBgSagYKEQUW2LpeRNz63otPe1zwyJ9XUThm5o6SLD3mVAPtfBYyT5a/2AmY+EdseZ6sP2NywthTYBRfaZuh9dLrPsTWeq3As/K86pmNOy3/Iq6cv1vdTRdhQnuCEiLEiO+XZ/SLki/U28bmNFrae7Kpjz7sRkhqitPKbrX5QjpeJcbKVskFqbG57QQSgjv9vZN9/F19OkgaE+PPP4mNn2XI3nOs5ZP25WoGULF57EASiDDiEg23gJvtidPHv2zGlPGjMeIu+HeruGzAuN118IC4G3siWnUtrErSfRTwv4zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Uuy3eTOwLkp5kJ9BBSrb9GNaOfG+5RxwYhHYFxRcu4=;
 b=wUmLvcTqFISFC/MqUSirVo2WekQlsnwtKNcRAfBh3vj4u8mjKFPzYF1ua0w0SEWuYYPS3qESUzeu0gA8bhtvFMWL+6Ofb2WVoITaph9N3ULq8f5M4msH+8dovSt/DlQkxlb9TlzjNwd8xHjfPVBtIKHWY4QO5VfEw1rOnPIEROSjxRCLNXcsTs0NpAcgnS64g6LWuEquIc9gMZUHeFEv5Li+w9RnYXxtaa5Aq4wcZY1MrgNIndKbcRqGx5ohN4/YvO1BG0w75lC4YZ3mMg9qHVJgx7aLOjCZwm6/JK4XWYkON6hU4W6uA5J3WlGhNvITcmNnDQpU4UnlS3ULAh+V7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+Uuy3eTOwLkp5kJ9BBSrb9GNaOfG+5RxwYhHYFxRcu4=;
 b=eQZETOmwXIERvaU2BKIoJw6HHqpTnP0/PI+wFknbjIYnoHnMZg2+AM6XOvVjqZZIR4Ti3dtdbNDaqC3nSF+ZyQ8AIXxUj9HeLICAeHKMfUMesuk3fwzE2UKzyglZF95gfk/pjfPiSUGvSFKDmGTmVhu2Nr2pTLH0EHHf1U8qKNA=
Received: from CY3P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:fb::9) by
 PH7PR10MB6353.namprd10.prod.outlook.com (2603:10b6:510:1b4::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 10:57:20 +0000
Received: from EA8PEPF0000000C.namprd05.prod.outlook.com
 (2603:10b6:930:fb:cafe::91) by CY3P220CA0007.outlook.office365.com
 (2603:10b6:930:fb::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 28 Dec 2026 10:57:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 EA8PEPF0000000C.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:57:17 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:40 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:40 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:40 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVe2787198;
	Mon, 28 Dec 2026 04:56:37 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:48 +0530
Subject: [PATCH v3 17/25] crypto: sa2ul - validate scatterlist setup and
 unwind DMA mappings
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-17-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=2701;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=zWxyf/nqf2CkJYyirEweF0rQshhOlmc1Zl784BxOcfA=;
 b=v7AmodFk/js+FPQoG+BmNyKhVp/m9YscbPV9FaE941rHs4PFQLdWkh8/UVzDaXWhtSjItuDKQ
 17WXOc25yD2A593HVDm7WJkwcqmeJUgH1VI7BPduyZ8pOs/w1piuGvZ
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000C:EE_|PH7PR10MB6353:EE_
X-MS-Office365-Filtering-Correlation-Id: b825cfdb-4ecf-4cfb-cc7b-08df64d156dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|56012099006|261009223027099003|22082099003|18002099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	M3YEqDr8N+NEdm0Rudqpkv+X/p0xoS9eNJ0cV+l7Rl75vu370crbzN1cCyggPLFtsTgJkHkUIcqK1yTaQAsIzOHZgnuHbso5p/jURCQBb016AsWQfeQS+BsvC7szi0A/rK3g46exNk4XG2M5YlE2VY0Pzcyp6GUJbuomHBDdyRqqCzeyUf37tvkX3N/+NYmzkTjP/gHBsEuK6Fu34B4CtChYWvB/ZcvKT1GZjbEvj3PWMf8m6GAtJV5WSUaT4O1cbd7vSaVUOkuMrwjnx47g+WiT8BgQ0q1AEiNP4BpYTlSrsFkvbCw/I3Gc3syGnu9U/dWXZB1ua0ihI+eKeACg8vx9vjmPzbO4SqvtEDOGx0T6MT4+An23+gRntInJw/MYmMI3csBPOFdogVneYeMQd11I3DeerBSERV0Y051BGARoMSsXyjQj0FFPaRCgcLzD+PiDINk9+U3C68bMGaFPssCH4eh6KZq02DOS+W8E+mJcJ2wScR3nykdM3D6IasRZHXIAY/J1YuEKZ3zzdDL/4ig0llAdiVfJi381jqyOkCy41gQ3Vzt7f2nrNVlZA2EPyftseGJiXlB9BaZ5WAIIVPSBBzjbifp5e62P9b/ijMIyt8nizbby7dlKWWMSPOzd6FtxFooZAoM/FEQ6i78UbnaMWuRVvaBFhiMrc1WiEvyGYgdZwbEeQPxn+6VERa3Ciz80gSmTQ2/90Mp76Wn4dQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aegNPZ1vnskL5+txhoGo7A1lqV00kIqHazKKAKiQmYxw+46PmseLa0wHf0eAKhzDF8TNC/mRlxoLo6gnDECRlueLIXE7KVMqzNY1QfOfCJItFfUklq+OOGfAydeQ9BSlbQTYzz5GVQ+7WHH0Ccg3H+zLg8/6Wumb1UYE1JrtBTk3Eb2KxChadxeVbBLQBngkzPB73DL7fIBzHNzWHTSanDXfWBiXba94ppQxU6KMeiQswKzLcV5FkCRjB71lOrOVq6i9iN0GwGKxMfEEbLpfZUiiiWfiQ4b0VtP/eRpYxu9S+EIAGmYoAtz3zJ7+3GDwRvqimDUAq9iwMTl2J2qAg6dbA0awrKkpb5oJMngosPFKwSdiecrNdP6R6wGMlv961f6Da2USr2JzodscGP8iWFKZNK6TppPyUO9g9jeYKWiC7BBDJPfMNzOaIprTtCpQ
X-Exchange-RoutingPolicyChecked:
	OKrHhij6z+3vfhJD08lh6xqtV85/SwFnimFKVHn6Cz/d96hwlm9uzGMtw32vkt1+RyC3xkeyTlfJbNFOPZPOPHen86PC4Kd6kHLDB4bCIBLqYJDoH5XWVXQ/OVSUN5fj6f9XUL3D3BjE47vyL55T/gmbik7+l5Y2DtBmfPmpueTXVX+aRHJAkojl29B2s0LwR5aCdV/P9Hr8WfQFNSLa8QaQIruHxJoDcjpAwHvf7ip9ZKwEd1OXJiYRqGxxPSSdomyLoFz/C47kH3PUZljKExZ8C3ydVZx6PY2o7i8JDJ8+IkS2lBPNwQE2NUmXjo00NRe5/opU84SfRLsRPxC7iQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:57:17.6842
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b825cfdb-4ecf-4cfb-cc7b-08df64d156dd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF0000000C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6353
X-Proofpoint-ORIG-GUID: 67NLdNOh8uDrmBxBBhJiTxBZ7zU2QqCT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX4E4g5DEZyZfO
 +nhzQNpCCn5RXG+AfBVQgOAwOvNyRETcRmqdFmr3UGlwqd6TGYuD6ufFkqyzmV3XXYQD4WzkTFA
 4bcM1XIH5V8l81W3staRG9mNqGRZkVw=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b324098 cx=c_pps
 a=klJJBKWT8dzIbr5yswcz1A==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=TRi9WvQs3auZSyPd90oA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 67NLdNOh8uDrmBxBBhJiTxBZ7zU2QqCT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX0XELjm84N6Kq
 Chc7WXWMYbsxqCeEif2VDPVHe3nUZS6Bqm999P+GUgNZZWDV3EvSIBpZrEITIu9MJ2UQKmSHZd/
 hIx1zYCDzJfz8+MJY1yLWkAuqZHA7grGD9VEX0CmkJugVQ14fh07kF+1Bswl9BpVu9fa64w9CrJ
 qusv1nzp5nZhE/hl7QCGV07g3d83AkVqxd8i7qHGTVJCvQqvNBRVGeKHQ9Iva1C+IqbZTBRCoPr
 LbbMbC+twOlbHx6lZfspS+hDkQoxy6cmzrvO3XmZeLvG+KEOhQTI+Mo5R0bJgjBiEPVleyqpXg8
 1QT8WylAOlckuqcuJY+Lk5McgxyNid2IQLtOWX3GY4zL8qSuhK8h2tutDcBrA5KD1jKOCiPW84R
 OgAQ5dtKmAGq7yU8Mj7Hj1AqpEE9Y6c81+IzIqWEx8loxxIRhC4cUAfC3FznB8nBPyzjTUxDqRx
 OKStHwBLWOvKvq/uXXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Do not continue with an unsplit scatterlist or pass invalid entry counts
to the DMA API when request preparation fails. Check source and
destination lengths before mapping, stop on split failures, and route
partial setup through common cleanup so all mappings and split lists are
released before returning an error.

Fixes: 7694b6ca649f ("crypto: sa2ul - Add crypto driver")
Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 205a67a1f761..bdc55e90819e 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -1069,6 +1069,10 @@ static int sa_run(struct sa_req *req)
 	 */
 	src = req->src;
 	sg_nents = sg_nents_for_len(src, req->size);
+	if (sg_nents < 0) {
+		ret = sg_nents;
+		goto err_cleanup;
+	}
 
 	split_size = req->size;
 
@@ -1084,7 +1088,7 @@ static int sa_run(struct sa_req *req)
 		mapped_sg->sgt.orig_nents = src_nents;
 		ret = dma_map_sgtable(ddev, &mapped_sg->sgt, dir_src, 0);
 		if (ret) {
-			kfree(rxd);
+			sa_free_sa_rx_data(rxd);
 			return ret;
 		}
 
@@ -1095,7 +1099,7 @@ static int sa_run(struct sa_req *req)
 		mapped_sg->sgt.orig_nents = sg_nents;
 		ret = dma_map_sgtable(ddev, &mapped_sg->sgt, dir_src, 0);
 		if (ret) {
-			kfree(rxd);
+			sa_free_sa_rx_data(rxd);
 			return ret;
 		}
 
@@ -1104,12 +1108,10 @@ static int sa_run(struct sa_req *req)
 
 		ret = sg_split(mapped_sg->sgt.sgl, mapped_sg->sgt.nents, 0, 1,
 			       &split_size, &src, &src_nents, gfp_flags);
-		if (ret) {
-			src_nents = mapped_sg->sgt.nents;
-			src = mapped_sg->sgt.sgl;
-		} else {
-			mapped_sg->split_sg = src;
-		}
+		if (ret)
+			goto err_cleanup;
+
+		mapped_sg->split_sg = src;
 	}
 
 	dma_sync_sgtable_for_device(ddev, &mapped_sg->sgt, DMA_TO_DEVICE);
@@ -1119,6 +1121,10 @@ static int sa_run(struct sa_req *req)
 		dst = src;
 	} else {
 		dst_nents = sg_nents_for_len(req->dst, req->size);
+		if (dst_nents < 0) {
+			ret = dst_nents;
+			goto err_cleanup;
+		}
 		mapped_sg = &rxd->mapped_sg[1];
 
 		if (dst_nents == 1 && split_size <= req->dst->length) {
@@ -1151,12 +1157,10 @@ static int sa_run(struct sa_req *req)
 			ret = sg_split(mapped_sg->sgt.sgl, mapped_sg->sgt.nents,
 				       0, 1, &split_size, &dst, &dst_nents,
 				       gfp_flags);
-			if (ret) {
-				dst_nents = mapped_sg->sgt.nents;
-				dst = mapped_sg->sgt.sgl;
-			} else {
-				mapped_sg->split_sg = dst;
-			}
+			if (ret)
+				goto err_cleanup;
+
+			mapped_sg->split_sg = dst;
 		}
 	}
 

-- 
2.43.0

