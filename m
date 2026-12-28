Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455403;
	b=0r65p2cjMiRGl91C36Kvl3mMs9f3ThMCMSbWyEnMJZdnr3PRpfrL59CjCpQrWDpaLWD5
	 BV2hwNpF9wUtZEKqfguAmjg1h1waMAMe2uvOVpZNA+dEWY+dQuui/RCakQRgTwd9uiUAx
	 RnfrEvBVXjsc8HGrv9ElPuOkzgXQPyiScWAiqM3q7tboyVM4+DmawWZWxPB9LGkfPbKlz
	 hCxuKgG0YkVaFayjEeHK/iu2U5y0MWK+mzNr6C7WKWVETD/9kwGKi2dmsFxEYf1zP6/5P
	 ubnGdkS+OCB1exNBlCykwDz3yN1JUlVhQNJUXI0d+mmMl0UckGfsHd4djA+MmHt6UBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455403;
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
	bh=SwGnkDnKSLzfiv1twyqjzXmYUt7rNpB5TGbRlteNHGE=;
	b=35Y2NKPZZCXJMnONBzMXuRh7TxJSiqBL9L1kKOZcP+YX4ubXc+PxvXvqr9j/sN9i5uTe
	 nXbxLph0mBxMb708h40kC6TEGf3dQILTT7oLot18reD5sP75XIW94mmlh6+4t2zfB8hWf
	 qFWyWIADYr/i1CDlSbW7LDN7ETEz8zMjaeTD43SAZy5Np2HNdpZEqhznnw5MMYjICWdfT
	 RAwpei6YeRhlOFub1FR5usYZz4dN+PMORmcvOoBHY/FcpaIyfOJ/bnZ1/qjiHkDlEqvFy
	 6rIrkkvwpUnP4eGIi5NuHoTLnqqwBWEVyYKY1pzNxFYoGyd/MdPKTNsX1IMaz5bVjrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="Lkz/Ysz0";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=F2pAMKUZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256DF606A6A9;
	Mon, 28 Dec 2026 10:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 256DF606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Lkz/Ysz0;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=F2pAMKUZ
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MMHw2527362;
	Mon, 28 Dec 2026 04:56:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=SwGnkDnKSLzfiv1twyqjzXmYUt7rNpB5TGbRlteNH
	GE=; b=Lkz/Ysz0P3lZCFt7dXgNmWDtkh3JeKud8f0gCyWJilN2IZLsLHsSEk/hd
	1zrBRRcyPfP0xaXuZyfdAhCpl3U2ITVglf2ZIwwYjDMGEWvSmXR1EscYqD0be8n+
	KoJye0wYACe4ETkTDTUpLAMDrEUdVNNH+0cmHBA8ozg8JMVBGnjxAFvJgll/EwX1
	Mk94adY3gvTOLHV5dI9COv56snL7AjWudIzrt+adaVLdeG3jlJFxJdc/u1pxZIw2
	d8k2O1mMwkYq3nMztIAYu05AAYe3KhXFbtAU7FgNi0Vzh4vzY4Q3UaeCPpeOwb4r
	9j62f61EHEvjsINxYb43JsTAMwj0g==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11011052.outbound.protection.outlook.com [52.101.62.52])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbee-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:40 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rpGxEy6LBlwvwOrhh2nYZ1HzYBXI1dQxM1AoWzNYhAVkmLGeo+tklY+VFj4DdVHw2HYkisTp7zmE7QWw0wuJ/VXyK3vmDACV1VAdQ6/oDDJgAS410QU9X7lsNve/Qw2tM5xosxbq+gT/pSAew4Yg5H5B8LifRMmOp2Y/4xBo4PdeJ9mOoPMc6n+3h2txXjWdZ3dulnewiSsBN9eMfDGIQ7XJe0DhGwsapYpRndufKB3dottQHodhexdO/cPyJ5As1t6JGtsiur/XMVcF01OUSVILsPG5trKHd0YaWwjyUY3BCN4ceUOOCx9mtTEBS5LP1Mc3x5RmBpi9ZVwqR93Zkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SwGnkDnKSLzfiv1twyqjzXmYUt7rNpB5TGbRlteNHGE=;
 b=sXIINgW0C6gllTBtH7NurHT0djmQ9YkKdf3U67J4CDrterqrdhFMjG5RyeYUaqOnYfnRPMsVUueSBpEq2tMmz3eEajjs8m3thXQBkd8veF092NZISstu/7A6MTMStPlB+7M57GbZmjUd8/x7bOwsm15yTm2FUkZlSlTnaaeZS5UMCX/c14tscpsc29gOYOXdbq9Ot/X2LPiTV8YqrPvXpLBHZ3osTOGud1/z3+dQv63xJ6uPfr2Th0CHtLP9m5qnwtGHmGsdO9QX205gDtnEJfjw/TMsWibMmfczw5+7qo9IfxsTnpmrOxCsJlpAGJFH/c3zc1+fJ7VRjHZnTyjelA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SwGnkDnKSLzfiv1twyqjzXmYUt7rNpB5TGbRlteNHGE=;
 b=F2pAMKUZW9O5mWLlsp2JoTL5Qw4+6DuR11s8e1+C/mmhAaCHVfTNIZtVlM9eHtpiwqM4WnDqzjjS21GkLMz/y7fpqnMnM6X2JcMGadyZtx57ZY4YRIsm7UEp5lD4l3Y4S5sue9BgcrSCIDPtvROjyf7d8jdpCmzhXciEWQnSIpI=
Received: from PH8P220CA0031.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::14)
 by CH0PR10MB5066.namprd10.prod.outlook.com (2603:10b6:610:c4::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:36 +0000
Received: from PH7PEPF00000006.namprd04.prod.outlook.com
 (2603:10b6:510:348:cafe::a0) by PH8P220CA0031.outlook.office365.com
 (2603:10b6:510:348::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF00000006.mail.protection.outlook.com (10.167.243.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:36 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:20 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:20 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:20 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVY2787198;
	Mon, 28 Dec 2026 04:56:17 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:42 +0530
Subject: [PATCH v3 11/25] crypto: sa2ul - consolidate encryption offset
 definitions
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-11-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=7292;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=uo/rg5H520QaSRg+zl9WIZeqEs/S+eb4SzgdnOYLpPM=;
 b=5RTU5kGoyCcRn+1W8pXYfyrwzHfQMZaoXTzc6lkplTpj3jVg0f4jxt4IwuX1Tme5FOPdDc0Pu
 vodic5Jw4I6AHcvWCfKJ94J2z9HozJOVSzae9A7LLvueakhV80vQ6wg
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000006:EE_|CH0PR10MB5066:EE_
X-MS-Office365-Filtering-Correlation-Id: 24b7df26-fe60-4bb5-b6c1-08df64d13e54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|36860700016|23010399003|82310400026|376014|18092099006|18002099003|22082099003|261022115727099003|10067099003|261021123027099003|261021130227099003|261021133027099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|261026135527099003|261026121527099003|261026130827099003|261022113327099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	L601Wtb6HvJclxBVzShzfIG3LX89YXH97mkC7ttYgphd+ZN+9u90O3phpkJtNZlgfLkWj3DS4B6K8tMEZ7eOnnzvg/xCHXPDIBJm/28Y2e6kxnNo8hF44TguHxvYIf3SmOHszrx8sfKTB9h7vD4EneDGvmhsE06z4zNpicBfAsIqHT55OHtBbV1ejsYLuzDC3cIO3RNV9M3floq9ffMDCwYY3cRg1Ix7Dr16koSeoDGasodW//hy46QEO0XCUwIIXPWQDXKTv4WbbMh0sWmd4qSmdH00pO5ejj4jfzRHPUf7LzO2MHXtG14DslE/cewahKlLiyMjXd4LKDtNWIWNEX6wLPH/3U0WF4jHkLCRwgiU8+bJTXTS04jyrJToaR6+shbjxgNHqiptSwTASmS159MTJe0njbMBcZhlvl7PdQXrNnys+lXYJ9/9o4K2L4DMy3Y7ceWKI0rSkdHxGTVesbCTu2Q4fsF1/jZWntm1j8mVi60ZoTezsooiVbMjTSXZy2u1AZQ2p+PQTCkagrSuPpX+55F0+O5YMhjQ6dX6BpQKuYw4WuAd/f35RfE66pZJU+2b5F0AXJ9KuNEjPiVPueBWgrQCne5/hwoNERAXW05VXaYiFe03eFZp+soHXpVwIkmbhxLDxFDfumdC3MEqIcmzbAv0Bko/59VvHn+z7HQcE6Vg8md2awmoWkXbtqTOqJ2bzDeMoc2JbANGZIaG+Q==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18092099006)(18002099003)(22082099003)(261022115727099003)(10067099003)(261021123027099003)(261021130227099003)(261021133027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(261026135527099003)(261026121527099003)(261026130827099003)(261022113327099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0ctGzwHLFdNqsUNOQ+++7dMcQQ3K526r1HQN4RpeUssHzcxnRii3JPRgQRaPI7Dm2rNTjOOf+Bs/2Rn7Ohv4P6jLrmrYbxUdq9IRmuPXJXTjFdflOB2JayDmWqn6ESVftHT1+9ZlBNSR7MhD9gnZYCBzMS+trs/x7ZzPm/5zu8LDn5Xwvui5mkaSllA3bHzzCZproHGMAyBG0p/uQJKBMehi49Bxe5FPooAiKJ2ISEPz4p4RrWwHTt8iWYyy16OrlHXCgy1U3PAlmYAD7wGS6Aj1pOPIFPHc8RSJ9IqilKZPBP2B+LboiXLqofqOU3gnWDUcC3r8BVUy9FpRfYyHR7VyQWltrH6BWOGU8veQMBcU97d3XPkjNvkOeUWwsABwvrdYXKbiy2wkq69xBW8QwnZffSjcMfVYskReGOfZECE3WnXPFCWm2jAXFWKO7gMe
X-Exchange-RoutingPolicyChecked:
	VZCJmSnDZnjfvvck3xxskD1DQS3gU0tj3sQ+cylc1LR29qaWgce/tIao1P+ilofSMX36iWPf8MnYPxQu1oorO6LR5gZ3I1l3ZhGuFqTcx/agNH6iH7q4jIa5Rghj+L+H/zQpGmd4Uo9tPJo3R3r3cqdZAmv2tpWTit3jFcJ1oAhusgjrT7sMyQV8jGBwPrMwYYtpaG+8+0Zs7DLOXP9a7N8zQfcvLDm2m6KzeZ8LJuRRkPkjtvZ5IpP28WiOOxoJenHK+bZXaq0EP1XvAV8nAEiZCPpvLg9TNHFkeFsOPT5pp6A9C4mLWxmboGW3pDGEhg0YcpCwaD7QFa9NN5KF6Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:36.5635
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24b7df26-fe60-4bb5-b6c1-08df64d13e54
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000006.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5066
X-Proofpoint-ORIG-GUID: --rs4ZMRUeyzJVQ6eeHb8A6uP-SudRrh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX6BG3dVYrubYC
 RFCRv1GNYF/fpJhqCUPb/u6Vuxwx+jay1TNfY0wDfZ5vBDcP3QgGYrF0hc8baq3p1bNz1gO9xWw
 Yg14/ZUx4unBVHMHIyc9KUdB3tT9ARU=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b324068 cx=c_pps
 a=9kClBOisnrQnHM/oUG6sgA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=RgySm-bBugox-jiFxkYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: --rs4ZMRUeyzJVQ6eeHb8A6uP-SudRrh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXxRuIkbYY5gUY
 1WPTQYY/9qOW/ZIpJqV9txg0Uhz2WYWinURX+HeUQfCelODeVQQxfZj35ZyMOy/lguQy9UwEFUl
 TQ9/EdeLefYsaW3YNuwcBuPOIWe/EUsEv3YMzyQlOCs1RftiiKil029SWUaH69/eS1QZtYg5foJ
 FFoc7uIb6/S9Anvstr0JBpiG8nH8IRv3CyRowDjLFl2a/7Jda+hd5Ml4izL6gifhyQrQzPqbALx
 josjC2/hFmjo0l9ZRnZB37vgG3ozcu+uTiZcEA3a86ydezI3BW4fQK6DcG1brW2uA523Kr0YqVw
 d5JXco92AurxvGi3oPc98NqDkrEDFcnw2jE+xQVD9hWgaL/BsnCWc86gj7FaUubrOch3k1S7FyE
 nAiFKKo3zWySFuviYZAY3bi10n0wS5/k0W0wJZ1hn9roPJ9z6VpuZ5iybWG8Ph9XoerTZhTnd0c
 5coIlOT/gxfqbrPdYIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Move all SA2UL encryption offset macro definitions to a single
location for better maintainability. No functional change.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 44 ++++++++++++++++++++++++++++----------------
 drivers/crypto/sa2ul.h | 13 -------------
 2 files changed, 28 insertions(+), 29 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 4a80bafcc1c8..a22c0dabace1 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -32,10 +32,23 @@
 
 #include "sa2ul.h"
 
-/* Byte offset for key in encryption security context */
-#define SC_ENC_KEY_OFFSET (1 + 27 + 4)
-/* Byte offset for Aux-1 in encryption security context */
-#define SC_ENC_AUX1_OFFSET (1 + 27 + 4 + 32)
+#define SC_ENC_MODESEL_OFFSET (0)
+#define SC_ENC_MODESEL_SIZE (1)
+
+#define SC_ENC_MCI_OFFSET (SC_ENC_MODESEL_SIZE)
+#define SC_ENC_MCI_SIZE (27)
+
+#define SC_ENC_KEY_OFFSET (SC_ENC_MCI_OFFSET + SC_ENC_MCI_SIZE + 4)
+#define SC_ENC_KEY_SIZE 32
+
+#define SC_ENC_AUX1_OFFSET (SC_ENC_KEY_OFFSET + SC_ENC_KEY_SIZE)
+#define SC_ENC_AUX1_SIZE 32
+
+#define SC_ENC_AUX2_OFFSET (SC_ENC_AUX1_OFFSET + SC_ENC_AUX1_SIZE)
+#define SC_ENC_AUX2_SIZE 16
+
+#define SC_ENC_AUX3_OFFSET (SC_ENC_AUX2_OFFSET + SC_ENC_AUX2_SIZE)
+#define SC_ENC_AUX3_SIZE 16
 
 #define SA_CMDL_UPD_ENC         0x0001
 #define SA_CMDL_UPD_AUTH        0x0002
@@ -44,7 +57,6 @@
 #define SA_CMDL_PAYLOAD_LENGTH_MASK	0xFFFF
 #define SA_CMDL_SOP_BYPASS_LEN_MASK	0xFF000000
 
-#define MODE_CONTROL_BYTES	27
 #define SA_HASH_PROCESSING	0
 #define SA_CRYPTO_PROCESSING	0
 #define SA_UPLOAD_HASH_TO_TLR	BIT(6)
@@ -215,7 +227,7 @@ struct sa_req {
  * Mode Control Instructions for various Key lengths 128, 192, 256
  * For CBC (Cipher Block Chaining) mode for encryption
  */
-static u8 mci_cbc_enc_array[3][MODE_CONTROL_BYTES] = {
+static u8 mci_cbc_enc_array[3][SC_ENC_MCI_SIZE] = {
 	{	0x61, 0x00, 0x00, 0x18, 0x88, 0x0a, 0xaa, 0x4b, 0x7e, 0x00,
 		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00	},
@@ -231,7 +243,7 @@ static u8 mci_cbc_enc_array[3][MODE_CONTROL_BYTES] = {
  * Mode Control Instructions for various Key lengths 128, 192, 256
  * For CBC (Cipher Block Chaining) mode for decryption
  */
-static u8 mci_cbc_dec_array[3][MODE_CONTROL_BYTES] = {
+static u8 mci_cbc_dec_array[3][SC_ENC_MCI_SIZE] = {
 	{	0x71, 0x00, 0x00, 0x80, 0x8a, 0xca, 0x98, 0xf4, 0x40, 0xc0,
 		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00	},
@@ -247,7 +259,7 @@ static u8 mci_cbc_dec_array[3][MODE_CONTROL_BYTES] = {
  * Mode Control Instructions for various Key lengths 128, 192, 256
  * For CBC (Cipher Block Chaining) mode for encryption
  */
-static u8 mci_cbc_enc_no_iv_array[3][MODE_CONTROL_BYTES] = {
+static u8 mci_cbc_enc_no_iv_array[3][SC_ENC_MCI_SIZE] = {
 	{	0x21, 0x00, 0x00, 0x18, 0x88, 0x0a, 0xaa, 0x4b, 0x7e, 0x00,
 		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00	},
@@ -263,7 +275,7 @@ static u8 mci_cbc_enc_no_iv_array[3][MODE_CONTROL_BYTES] = {
  * Mode Control Instructions for various Key lengths 128, 192, 256
  * For CBC (Cipher Block Chaining) mode for decryption
  */
-static u8 mci_cbc_dec_no_iv_array[3][MODE_CONTROL_BYTES] = {
+static u8 mci_cbc_dec_no_iv_array[3][SC_ENC_MCI_SIZE] = {
 	{	0x31, 0x00, 0x00, 0x80, 0x8a, 0xca, 0x98, 0xf4, 0x40, 0xc0,
 		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 		0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00	},
@@ -312,25 +324,25 @@ static u8 mci_ecb_dec_array[3][27] = {
  * For CBC (Cipher Block Chaining) mode and ECB mode
  * encryption and for decryption respectively
  */
-static u8 mci_cbc_3des_enc_array[MODE_CONTROL_BYTES] = {
+static u8 mci_cbc_3des_enc_array[SC_ENC_MCI_SIZE] = {
 	0x60, 0x00, 0x00, 0x18, 0x88, 0x52, 0xaa, 0x4b, 0x7e, 0x00, 0x00, 0x00,
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 	0x00, 0x00, 0x00,
 };
 
-static u8 mci_cbc_3des_dec_array[MODE_CONTROL_BYTES] = {
+static u8 mci_cbc_3des_dec_array[SC_ENC_MCI_SIZE] = {
 	0x70, 0x00, 0x00, 0x85, 0x0a, 0xca, 0x98, 0xf4, 0x40, 0xc0, 0x00, 0x00,
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 	0x00, 0x00, 0x00,
 };
 
-static u8 mci_ecb_3des_enc_array[MODE_CONTROL_BYTES] = {
+static u8 mci_ecb_3des_enc_array[SC_ENC_MCI_SIZE] = {
 	0x20, 0x00, 0x00, 0x85, 0x0a, 0x04, 0xb7, 0x90, 0x00, 0x00, 0x00, 0x00,
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 	0x00, 0x00, 0x00,
 };
 
-static u8 mci_ecb_3des_dec_array[MODE_CONTROL_BYTES] = {
+static u8 mci_ecb_3des_dec_array[SC_ENC_MCI_SIZE] = {
 	0x30, 0x00, 0x00, 0x85, 0x0a, 0x04, 0xb7, 0x90, 0x00, 0x00, 0x00, 0x00,
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
 	0x00, 0x00, 0x00,
@@ -430,7 +442,7 @@ static int sa_set_sc_enc(struct algo_data *ad, const u8 *key, u16 key_sz,
 	const u8 *mci = NULL;
 
 	/* Set Encryption mode selector to crypto processing */
-	sc_buf[0] = SA_CRYPTO_PROCESSING;
+	sc_buf[SC_ENC_MODESEL_OFFSET] = SA_CRYPTO_PROCESSING;
 
 	if (enc)
 		mci = ad->mci_enc;
@@ -438,7 +450,7 @@ static int sa_set_sc_enc(struct algo_data *ad, const u8 *key, u16 key_sz,
 		mci = ad->mci_dec;
 	/* Set the mode control instructions in security context */
 	if (mci)
-		memcpy(&sc_buf[1], mci, MODE_CONTROL_BYTES);
+		memcpy(&sc_buf[SC_ENC_MCI_OFFSET], mci, SC_ENC_MCI_SIZE);
 
 	/* For AES-CBC decryption get the inverse key */
 	if (ad->inv_key && !enc) {
@@ -521,7 +533,7 @@ static int sa_format_cmdl_gen(struct sa_cmdl_cfg *cfg, u8 *cmdl,
 				SA_CMDL_HEADER_SIZE_BYTES + cfg->iv_size;
 
 			cmdl[enc_offset + SA_CMDL_OFFSET_OPTION_CTRL1] =
-				(SA_CTX_ENC_AUX2_OFFSET | (cfg->iv_size >> 3));
+				(SC_ENC_AUX2_OFFSET | (cfg->iv_size >> 3));
 			total += SA_CMDL_HEADER_SIZE_BYTES + cfg->iv_size;
 		} else {
 			cmdl[enc_offset + SA_CMDL_OFFSET_LABEL_LEN] =
diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index e6094e685601..3086c3759a6f 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -45,7 +45,6 @@
 
 /* Number of 32 bit words in PS data  */
 #define SA_DMA_NUM_PS_WORDS     16
-#define MCI_SZ			27
 
 /*
  * Maximum number of simultaeneous security contexts
@@ -59,12 +58,6 @@
 #define SA_CTX_SIZE_TO_DMA_SIZE(ctx_sz) \
 		((ctx_sz) ? ((ctx_sz) / 32 - 1) : 0)
 
-#define SA_CTX_ENC_KEY_OFFSET   32
-#define SA_CTX_ENC_AUX1_OFFSET  64
-#define SA_CTX_ENC_AUX2_OFFSET  96
-#define SA_CTX_ENC_AUX3_OFFSET  112
-#define SA_CTX_ENC_AUX4_OFFSET  128
-
 /* Next Engine Select code in CP_ACE */
 #define SA_ENG_ID_EM1   2       /* Enc/Dec engine with AES/DEC core */
 #define SA_ENG_ID_EM2   3       /* Encryption/Decryption enginefor pass 2 */
@@ -141,12 +134,6 @@
  */
 #define SA_CTX_SCCTL_OWNER_OFFSET 0
 
-#define SA_CTX_ENC_KEY_OFFSET   32
-#define SA_CTX_ENC_AUX1_OFFSET  64
-#define SA_CTX_ENC_AUX2_OFFSET  96
-#define SA_CTX_ENC_AUX3_OFFSET  112
-#define SA_CTX_ENC_AUX4_OFFSET  128
-
 #define SA_SCCTL_FE_AUTH_ENC	0x65
 #define SA_SCCTL_FE_ENC		0x8D
 

-- 
2.43.0

