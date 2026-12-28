Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798455475;
	b=edWMw/x3axd93zROTLFvQ7GQ4jNWpdiRxLIyzdc01i1b283vk4Zmb4Her7kR/v/qfuq+
	 uLJJPz0conYZEas8SlK7+yqbVif9JigKiKvlDRPejk05TXRF9uH8gSZxeedOeuounbk9S
	 FcnKhDWLeiCE50tfaDi684zMBxTBJsScNxtKR013/TbXSuf37vGQgzAArL7bEKH64Dv//
	 fVcv+UHTnCtkx30dMNY4732G9gnbXcekDD5/Qi0Pn8z7DUqAXHttjxNY1ij0S4O6oCO2x
	 angwYUW65k4mkpEwzWR/+XVt3c8U6pCB+tVwx7XIfgwDrAC2f2XAXrQaz/BNsOL4A2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455475;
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
	bh=aTkg0NPXx7igbVx3myAdfunlPRL0VW31TQIc9hucWbE=;
	b=dBSv276JAk9zJttwTHESX0cGixcmxmUHIf5eVgmv+vrjWx/0rbctiWGoYlFi7iZWxTy3
	 W6Jh6OpEUdUURTsf3S8cZO7VDJeBV4xpY6xaK9GWLc0pD3tqY9CLYgYTy8XUtg0LQeG/l
	 aMfZu1oYo28aw+LdG1XRS7hE7OPvthqbhb95C8xC3AFAFbR32thtVvsHon3lOpFNUlzXL
	 aG0+GyEjPaFlTZoc5/C2C2EgfAjp3YVMvGWXATpHI2fbRgTQV42V+4+07CCgw+vN29KJn
	 YvCYkxQXK+jde5eyHQEj3Xxy6sa+Ta86RIcvhUyjNDFd8ru93R0nuZOABtdHfRuhCQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=qFhHJ3xK;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IgF46qgw;
	arc=fail smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4DC606A682;
	Mon, 28 Dec 2026 10:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4DC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=qFhHJ3xK;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IgF46qgw
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MMIC2527362;
	Mon, 28 Dec 2026 04:57:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=aTkg0NPXx7igbVx3myAdfunlPRL0VW31TQIc9hucW
	bE=; b=qFhHJ3xKnNhV1UelI052oC47ppyFPZN5HAVQgZgUmETVbqOE9JY9bwxI8
	4OTtszV8THZMvggUaK5+RGj+TltLF7GEfSJvKTsPszs8np0KKxrrtBB5jE67MGCO
	sj1QtToywFhWDPKbg2iHtKAIgA9tP8D9K/uuKpwxSDHXivcIKxAHJRQ7NMtDjyuB
	qiD+CU5FNCN9onv1hZ8P+acYvICZyWIe9Z5fMqiVLeYBBBd7tjQcy54dpJmECKF9
	OvG1aAAYJkswxlisWa4mx0TM3z2WufKqOHRkmmhM4f/LUc+x6Ys8BkBXkvTIGcG3
	qEoYR3Kr8liGZLUw+003Y+giyGrYA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012012.outbound.protection.outlook.com [40.107.209.12])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbk2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:51 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xcJsVURPmNXrKfrhc7gpubeBGqZuYiCgDfih8KimtHRV4ffTLktz+lXPthXmvQ9njoU/Q8DY8Bq5CENGLJSxtZYY6oePHYOVP3hnoE3kH0UgUyxPkLZxYCMsw2LGFnhkjdZvJWCkAy8o6GIrto3Wn8y/15yuotTiiOBJia05s+1YFlHtCrBDTD4QWxl6Q/uCoZoweZyOK+bgWnbmtuShhkvW19XP61FAziT2pReGPgtMLAAZONs1f4aHofGa64+uWWY0XfoCOXwOEShAs5Sg+4jCgNq+tGA4fgXFjVdMkYl/LNZu+vEEGIsjwZAMrMFxhdzIA1h35xxKmirXix7GOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aTkg0NPXx7igbVx3myAdfunlPRL0VW31TQIc9hucWbE=;
 b=sYTzzGTaKq9zEC1kRkfyqEaRMFE8/8nh+0A7idVF5GWChv3qbYFYbi+uQdpr0a0LYH4h/8mNTZcJKSg3eaOBT4lTVb5LmmiGWfoC57AQ8SMx/k3RcdyjnAQTEaEoMvAun0Kb70W4vvB/6m6nm7zE+OFjbl3k2ps2R5D7rCgERxyn4Az5wu7ntxRPVC1KrAM7I0pCg2lxOxA/g/zN1P8McTANDjGYo9LrNI7uhlfTMCOYEpi/8PM8YEEXT4JSigMpwhGhMr1URL618GitDAZYEQq42s0g7pARsh8krW1o5FRwJB+6uT4he3HiqMPbEv6W4ezdfuVQWOc7BlWXbvGuJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aTkg0NPXx7igbVx3myAdfunlPRL0VW31TQIc9hucWbE=;
 b=IgF46qgw4LY3Fooj0SWEP9EKTOwVC3l7DvfzU0xnmcNP+l8Oa/VqnzGMmHi3uiVSr16bggW0dIuZUKWJRgsc8wka0EaCdPxFCaCYTeJkyAlAdKby0RLw8eSt3zQLwx08vXMp2musaZMpW5BpVKlpqSIS9XfDBW5TFzObfTAfFUA=
Received: from CY3P220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:fb::14)
 by DS0PR10MB8077.namprd10.prod.outlook.com (2603:10b6:8:1f9::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 10:57:48 +0000
Received: from EA8PEPF0000000C.namprd05.prod.outlook.com
 (2603:10b6:930:fb:cafe::c) by CY3P220CA0009.outlook.office365.com
 (2603:10b6:930:fb::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 28 Dec 2026 10:57:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 EA8PEPF0000000C.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:57:46 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:57:07 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:57:06 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:57:06 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVm2787198;
	Mon, 28 Dec 2026 04:57:03 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:56 +0530
Subject: [PATCH v3 25/25] crypto: sa2ul - add SA3UL_CM AES support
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-25-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=8637;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=okp0AzMwzY5PTwEgiafUVZGifu9bsOlUNme6+k4zMQ4=;
 b=kEw33Hk+n0hg6u79b+sORGeOrM7yzgMTAG7WHSO7WvkuWCOpnw908eJ91VxWygq9KBlrXRFw3
 Vj2vuuwiGvsC1pdbJh7XX+jkkLVK4zyvJmhDAmWPx9lceMKE42/W2i9
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000C:EE_|DS0PR10MB8077:EE_
X-MS-Office365-Filtering-Correlation-Id: f552808f-125b-48ba-6dcb-08df64d16808
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|261223233116899003|10067099003|18002099003|22082099003|261009223027099003|261022113327099003|261021133027099003|261022075727099003|261026140227099003|261026121527099003|261021135927099003|261021130227099003|261026135527099003|261021121427099003|261021123027099003|261022105027099003|261026130827099003|261022115727099003|56012099006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	q5qHLeeTCMcCvlKqIQhvivFQmhhQc1NOgX7V//X+9zSoYrjeXOZhDkCDYvYOZ1e3OyYhdZVtlOYy82ZBjdK/Iip5fcwtG1zmrQTCWuCodL03ba6Lnb0Ois8kAUkgu0nVmi7M+3+r3aUe9+qlElAG3b+sY7QfqI6jAp1HNSgbfq29Hkh4F+1VuR5UcvbYJ0O4hJx6wF03YzIUIsygcjU8GWm/LTh1MYROHvGXvVJK8/tWuGY7yPDLQBNGuS17s+CaESB3306PZ0A19fHdMQMj1jfpelRdsWYPDpkWuyyxnXtDTyRARM+FABMlnX44kdqwwQlvL38nJaw9DGcrgjoGNicb+O01zNDRAUDho2fhGudr517bCfWFENRp8IYGNCferKXybLChsCF1/85CeylxwYXQTlZrEz5lpEGB386uGGV0J/0DJLCMkb2UODp8U+sda2T9JqlSFYN2L3aNHDg/t1dkkS64Fzxw02eGDFxuFACwGAdyaG7UHw0qtPMezEC1+gHLQ4wq91SD2krPgdkvGfZsKrW+Do6ZtObkkyZXaDSnPIFgxdgUWzZNNokRtEHlXn9UVVfsTHZAJmrwjiSjpbYCCmHa7yYOCs1M3ppqHCimrS74C/+0KLGOqYDSlYlbkWyyNRu0ZUl6ctEEoWFV4ysVZbEBnFZfbDosPTs8W5pUcKiBWzpMMSRfvNuCr9IfMitY3dVP87IdsDxCO+zzxQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(261223233116899003)(10067099003)(18002099003)(22082099003)(261009223027099003)(261022113327099003)(261021133027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021130227099003)(261026135527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026130827099003)(261022115727099003)(56012099006)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Z3J0577d8ca3ktVLNBaPC4yFp5CQCrG+UkANUXj2p2EYK5XBsyPjmM1KQpLy1qEwDwUR7vuA1cv2WosVCQvuLPZ2dcuX8KPnPXboA7LtOXibDtrkF1Eqk8PjXcT3lDeAnec+jDaadkC9DvvEJzlRJRQZLKVr7vGdN5IMwZOri1+9FgCQR5oO/WQBO+XVsETDNNwzpyxVssmSOyxtYTO0AAtWFkxpqoLEM/QmMMeEvkSVFS+4edFtduz2BcQQcuubrcJnHNNGXMdELx5kaUsm6pe/5y5xBxl4IRG5i8j1dP74VaSHx16CwwW7ErvYwLvSmnalT2eEzfOEzGcqLFPnK3gkAgjeT1b+i4TonrCJoCC0akVzIgsxLcs+kpU7NiB7/JHcKc4gBoGuFQEa8eT0r7WJgCTIcyvv85BaFi2akZLbeQhNOj+JP65ftydu9zJV
X-Exchange-RoutingPolicyChecked:
	UJ88hOyotdyTyJlIAA5xTzsY2aRU0WRAtRZijBqiupdqDDSHc39EpX4Ww41+or6jjyf2tbfY6HS8bR3cPchhOEco2MLpsNoJ8NfUk4K3qsmCKTLhIGBj4I8F4t6RbYYiACLaf9lgClRqpRDRsyIiUOnu6vC44AQeX0RJoJfIcOsUaH9gCLOSSuUbFeq2MOOO22DZIDyBuNQH1/KP318h9Ywg8W3SL+u+cOU0soF57y81L1tpzuhyBcGDulBIAp+mTtYfKrUYhtyef1mto4JvfqQyq51cXV6dCIIo39BjS/FfK45Evumx0PB2LAcz5UMHC5jIS7lm07oocEpwnDsybA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:57:46.4966
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f552808f-125b-48ba-6dcb-08df64d16808
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF0000000C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB8077
X-Proofpoint-ORIG-GUID: o_SaI12KkUVH1HZdmmoLWHQSDPSXWBUd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXwh5aLfp2ia6K
 dHgp4H9uykxrNr6iSeHVgTqZCP3OUY2aHr+UYEDjZkjd1xPUvjyg+3ac5NIsa5zfqIlUhJgfYw6
 sauV8n74EvBbgkmWNGG8M68/NzpK/wU=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b3240af cx=c_pps
 a=ul7AMzggcqKAecwK2qVOCw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=3T_XwJiAtBnqFbxq5rgA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: o_SaI12KkUVH1HZdmmoLWHQSDPSXWBUd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXweddSDpLuOyI
 B9VwgwDSYeL0IIdxM1khs4JdNlFCGjPTXrzWk7jYP9EqmiIpSdnbj07lY8lNibwFLoW69OuP2V2
 4nZqIII6ONqW0+CIL7+oizTkpqP5a8dUnxxsppnQy+4kWhTT8hk6VHWisbXhpdaHY0BPZoRfSZ4
 7wHUqn6kn4Xsu2+v4odLLMSduTzqCxYqBkbit3ydOpKN1fJFAtuSyMn0lPsnCLxAFJ3s4gXkTVS
 2DyHgOYSGwtSSUfy5qGo+iy5cDC3EDNFpeGqcOfZ+KbAWzvJclyoQpccvVVpAx/wMnyhqGvG5df
 1Q0opiu19i57cKNyoFxnWrSCuQnguiCgE+UwidqKh+pbQA6XKz9OJGIsK4Sz0vAjkMY9qjySVWG
 OTW2OYvuJHMukgnClNu6raldI1rUgqQ/X6qEXlbTcXkBMTnJ7dfw8VBbdOTFEVLecUdikznEX6Q
 nb9CnkfL809DSFDTLPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

SA3UL_CM revision 3.1 needs an extra key-schedule round for AES-256
decryption and a random AES-ECB operation after power-up to activate
its side-channel countermeasures.

Derive round 15 in a separate temporary and wipe it after copying,
rather than overflowing the expanded-key array.

Prime the hardware through sa_run() before registering algorithms,
so self-tests cannot precede the random operation. Use a temporary
context and a callback that releases DMA state and wakes the waiter.
Use a DMA result callback so an aborted or short transfer fails probe
instead of being treated as successful priming. Bound the wait to ten
seconds and terminate DMA synchronously on timeout before releasing
the temporary context, buffers and stack-backed completion state.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 156 ++++++++++++++++++++++++++++++++++++++++++++++++-
 drivers/crypto/sa2ul.h |   3 +
 2 files changed, 157 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 484c1c722881..2a68874aa424 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -13,6 +13,7 @@
 #include <linux/dmaengine.h>
 #include <linux/dmapool.h>
 #include <linux/interrupt.h>
+#include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/mempool.h>
 #include <linux/module.h>
@@ -21,6 +22,8 @@
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/random.h>
+#include <linux/slab.h>
 
 #include <crypto/aes.h>
 #include <crypto/algapi.h>
@@ -399,11 +402,22 @@ static void sa_prepare_iopads(struct algo_data *data, const u8 *key,
 	memzero_explicit(&k, sizeof(k));
 }
 
+/* SubWord using kernel AES S-box */
+static inline u32 sa_aes_subword(u32 w)
+{
+	return (u32)crypto_aes_sbox[w & 0xff] |
+	       ((u32)crypto_aes_sbox[(w >> 8) & 0xff] << 8) |
+	       ((u32)crypto_aes_sbox[(w >> 16) & 0xff] << 16) |
+	       ((u32)crypto_aes_sbox[(w >> 24) & 0xff] << 24);
+}
+
 /* Derive the inverse key used in AES-CBC decryption operation */
-static inline int sa_aes_inv_key(u8 *inv_key, const u8 *key, u16 key_sz)
+static inline int sa_aes_inv_key(u8 *inv_key, const u8 *key, u16 key_sz,
+				 bool aes_cm)
 {
 	struct crypto_aes_ctx ctx __cleanup(aes_zeroize_ctx);
 	int key_pos;
+	u32 round15[4];
 
 	if (aes_expandkey(&ctx, key, key_sz)) {
 		dev_err(sa_k3_dev, "%s: bad key len(%d)\n", __func__, key_sz);
@@ -416,6 +430,24 @@ static inline int sa_aes_inv_key(u8 *inv_key, const u8 *key, u16 key_sz)
 		ctx.key_enc[53] = ctx.key_enc[52] ^ ctx.key_enc[47];
 	}
 
+	/*
+	 * SA3UL CM hardware variant needs an extra round 15 for AES-256.
+	 * ctx.key_enc[] only holds 60 words (rounds 0-14), so round 15 is
+	 * computed into a local array.
+	 */
+	if (key_sz == AES_KEYSIZE_256 && aes_cm) {
+		round15[0] = sa_aes_subword(ctx.key_enc[59]) ^ ctx.key_enc[52];
+		round15[1] = round15[0] ^ ctx.key_enc[53];
+		round15[2] = round15[1] ^ ctx.key_enc[54];
+		round15[3] = round15[2] ^ ctx.key_enc[55];
+
+		/* Decrypt key = round14 || round15 */
+		memcpy(inv_key, &ctx.key_enc[56], 16);
+		memcpy(inv_key + 16, round15, 16);
+		memzero_explicit(round15, sizeof(round15));
+		return 0;
+	}
+
 	/* Based crypto_aes_expand_key logic */
 	switch (key_sz) {
 	case AES_KEYSIZE_128:
@@ -455,7 +487,10 @@ static int sa_set_sc_enc(struct algo_data *ad, const u8 *key, u16 key_sz,
 
 	/* For AES-CBC decryption get the inverse key */
 	if (ad->inv_key && !enc) {
-		if (sa_aes_inv_key(&sc_buf[SC_ENC_KEY_OFFSET], key, key_sz))
+		struct sa_crypto_data *dev_data = dev_get_drvdata(sa_k3_dev);
+		bool aes_cm = dev_data ? dev_data->aes_cm : false;
+
+		if (sa_aes_inv_key(&sc_buf[SC_ENC_KEY_OFFSET], key, key_sz, aes_cm))
 			return -EINVAL;
 	/* For all other cases: key is used */
 	} else {
@@ -2440,6 +2475,114 @@ static const struct of_device_id of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, of_match);
 
+/*
+ * SA3UL_CM (aes_cm) requires a one-time TRNG-seeded AES-ECB priming
+ * operation after every power-up/reset before its side-channel
+ * countermeasures are considered active.
+ */
+static void sa_aes_cm_trng_prime_callback(void *data,
+					  const struct dmaengine_result *result)
+{
+	struct sa_rx_data *rxd = data;
+	struct crypto_async_request *base = rxd->req;
+	int err = result->result == DMA_TRANS_NOERROR && !result->residue ? 0 : -EIO;
+
+	/* sa_run() bypasses crypto_engine, so complete the wait directly. */
+	sa_sync_from_device(rxd);
+	sa_free_sa_rx_data(rxd);
+	crypto_req_done(base->data, err);
+}
+
+static int sa_aes_cm_trng_prime(struct sa_crypto_data *dev_data)
+{
+	struct sa_tfm_ctx *ctx;
+	struct algo_data ad = { 0 };
+	struct sa_cmdl_cfg cfg = { 0 };
+	struct crypto_async_request base = { 0 };
+	struct crypto_wait wait;
+	struct sa_req req = { 0 };
+	struct scatterlist sg;
+	u8 key[AES_KEYSIZE_128] = { 0 };
+	u8 *pt = NULL;
+	bool ctx_ready = false;
+	int cmdl_len;
+	int ret;
+
+	ctx = kzalloc_obj(*ctx, GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+
+	ctx->dev_data = dev_data;
+	ret = sa_init_ctx_info(&ctx->enc, dev_data);
+	if (ret)
+		goto out;
+	ctx_ready = true;
+
+	ad.enc_eng.eng_id = SA_ENG_ID_EM1;
+	ad.enc_eng.sc_size = SA_CTX_ENC_TYPE1_SZ;
+	ad.mci_enc = mci_ecb_enc_array[0];
+
+	get_random_bytes(key, sizeof(key));
+	pt = kmalloc(AES_BLOCK_SIZE, GFP_KERNEL);
+	if (!pt) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	get_random_bytes(pt, AES_BLOCK_SIZE);
+
+	ret = sa_init_sc(&ctx->enc, dev_data->match_data, key, sizeof(key),
+			 NULL, 0, &ad, 1, &ctx->enc.epib[1]);
+	if (ret)
+		goto out;
+
+	cfg.enc = true;
+	cfg.enc_eng_id = ad.enc_eng.eng_id;
+	cfg.iv_size = 0;
+	cmdl_len = sa_format_cmdl_gen(&cfg, (u8 *)ctx->enc.cmdl,
+				      &ctx->enc.cmdl_upd_info);
+	if (cmdl_len <= 0 || cmdl_len > SA_MAX_CMDL_WORDS * sizeof(u32)) {
+		ret = -EINVAL;
+		goto out;
+	}
+	ctx->enc.cmdl_size = cmdl_len;
+
+	sg_init_one(&sg, pt, AES_BLOCK_SIZE);
+	crypto_init_wait(&wait);
+	base.flags = CRYPTO_TFM_REQ_MAY_SLEEP;
+	base.complete = crypto_req_done;
+	base.data = &wait;
+
+	req.size = AES_BLOCK_SIZE;
+	req.enc_size = AES_BLOCK_SIZE;
+	req.type = CRYPTO_ALG_TYPE_SKCIPHER;
+	req.base = &base;
+	req.ctx = ctx;
+	req.enc = true;
+	req.src = &sg;
+	req.dst = &sg;
+	req.callback = sa_aes_cm_trng_prime_callback;
+
+	ret = sa_run(&req);
+	if (ret == -EINPROGRESS) {
+		if (!wait_for_completion_timeout(&wait.completion,
+						 msecs_to_jiffies(10000))) {
+			/* Stop DMA and late callbacks before releasing the stack wait. */
+			sa_cancel_dma(dev_data);
+			ret = -ETIMEDOUT;
+		} else {
+			ret = wait.err;
+		}
+	}
+
+out:
+	if (ctx_ready)
+		sa_free_ctx_info(&ctx->enc, dev_data);
+	memzero_explicit(key, sizeof(key));
+	kfree_sensitive(pt);
+	kfree_sensitive(ctx);
+	return ret;
+}
+
 static int sa_ul_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -2480,6 +2623,7 @@ static int sa_ul_probe(struct platform_device *pdev)
 	major = FIELD_GET(SA_REVISION_MAJOR_MASK, rev);
 	minor = FIELD_GET(SA_REVISION_MINOR_MASK, rev);
 	dev_info(dev, "SAxUL_VERSION: %u.%u\n", major, minor);
+	dev_data->aes_cm = (major == 3 && minor == 1);
 
 	ret = sa_init_mem(dev_data);
 	if (ret)
@@ -2511,6 +2655,14 @@ static int sa_ul_probe(struct platform_device *pdev)
 	if (val & ~status)
 		writel_relaxed(val, saul_base + SA_ENGINE_ENABLE_CONTROL);
 
+	if (dev_data->aes_cm) {
+		ret = sa_aes_cm_trng_prime(dev_data);
+		if (ret) {
+			dev_err_probe(dev, ret, "SA3UL CM TRNG priming failed\n");
+			goto free_engine;
+		}
+	}
+
 	sa_register_algos(dev_data);
 
 	ret = of_platform_populate(node, NULL, NULL, dev);
diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index a727e81bbf1b..c50daa134805 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -174,6 +174,7 @@ struct sa_rx_data;
  * @request_lock: protects request admission against teardown
  * @dma_lock: serializes DMA setup against cancellation
  * @stopping: reject hardware requests during teardown
+ * @aes_cm: True if the hardware is SA3UL_CM
  */
 struct sa_crypto_data {
 	const struct sa_match_data *match_data;
@@ -193,6 +194,8 @@ struct sa_crypto_data {
 	spinlock_t		request_lock; /* request admission */
 	struct mutex		dma_lock; /* DMA setup and cancellation */
 	bool			stopping;
+	/* true if HW is SA3UL_CM (SA_REVISION major=3 minor=1) */
+	bool aes_cm;
 };
 
 /**

-- 
2.43.0

