Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455437;
	b=t2KQ0yKNWhVYJSInQrybraNBJSvLrF5dFcC9kE4ga9A9pZNKcE9nqT2BgELY5G7RAtmx
	 KfXVKxXoWS1wxaCLTcgqXNSVxxBcygzE4UhpuDlh8lsM4yvVesFMnMFirwBeAx4OrATb3
	 9/iXFCvZyw8dUYK+n5x9IcqYsTC1tI1XwsSpEeN5Hb61nSEsypT0Jqtz05JSoBoGEkyAr
	 vFb0dxbHrf/fiT496FNW+VQk1Jq7OLGyJcl1vHYNbShLN3MUFROawanY5sYANSlkSBx6l
	 FvqWtMjVCkCwE+HTR9vG45rj28gDyA6YUifeDQUS4Y28GpOT1H7/tqXq8Fc+ayUmnDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455437;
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
	bh=6a0aTGktosuwajpIMWY6JjXhcn+3pUm+beK61oYW5j0=;
	b=lsWqelal9NrDRMagpNme2mv912JUXRP4dyRi9THtxyeIRJF7OaUxn+VXCxOcHXU6FBRZ
	 8F845mTVo/fCxt9MBznD5l6VtWdzhhN1uhfPpc9Vkwjn3zbZlUrg2JFtqFloJ4ktHg+a/
	 Nyg2p2t9D3yr4HNuoBbRBG1ZUZ9u2fpANRPdduhAusHnYEtCq85/BaTUoe8PtCNEruLYQ
	 Tp4OKaP2r0mCVupsffLrEkCXIUYYmulMpfrcNiJ2oE9CpQ9zJC36bN1RHq2up47xoFmbr
	 L8i2OtNXh/eBzGhJJ8ptJRb6kxZV9jTYpRDSYXJAYDL3Xb1Q58OTZLpT9PRCK7CO5EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Hw1iERhq;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Yv0ycKpK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F305E606A687;
	Mon, 28 Dec 2026 10:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F305E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Hw1iERhq;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Yv0ycKpK
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7qJI61978584;
	Mon, 28 Dec 2026 04:57:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=6a0aTGktosuwajpIMWY6JjXhcn+3pUm+beK61oYW5
	j0=; b=Hw1iERhqtdEEGi4FqUSl6OXLFn42qqwSGPgK998ImuZuqheTJaO1MHENF
	E12/PMmdErCb6JkoIt5xK8uM7YnJYMs8eTT9hy5V8i0fx7xHgvtRLUjTqGLxsVZ/
	YyEpgmZaxhYncjf12zkULub5JvHUkA2T/+nYkf+tnYwM0qlb7g475OpxlIyWrXVU
	S+OwKi3AibUsNwMt6gDHwu1TO30OrexnVcIKNqYJY/IVMSf0zLn8Oy21xxUIEb6v
	fBcIGjG9sToQ0Ph0qj+3nJeMyx72dRrq0ZbL9eI9eZ3JD/D2NeFKLeMbQwYgHXf3
	lJ9qNSuTY8xtTiP8YYFDtLE04sR1Q==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010000.outbound.protection.outlook.com [40.93.198.0])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jtwksmrjf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:11 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AOZg0Hwtt/aydgFl31+5ReqwF8ca/Oddg6gTA0Ny1yCxgGsNseBhuPXmxHDlvBzeI3SAbGhQYA9ldp+oBZ9YORnDKbSlgp5QYfoWwOd1mxNj5SW8HiQ9uCZOOx/EwK66CMQdFXoVI29KIwG/GMuGJq/Sx9X/4rRQkTwV2lwLlXa4lJttUUvjWohJXgbMajt+aZ9KGwoIgGoC3jEyojUxlsfxMvFR2l6rYyTbMT1szpA0fzTT+cOmUGtCix3Izr9eHT3wEkZj97FWhErGsA/nF5XgKHkBbhFKtW/IGKP7GnZglJpHkUhK2+7XTIAfXU9Rm6Z6i3nR07Mv82swdsDfSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6a0aTGktosuwajpIMWY6JjXhcn+3pUm+beK61oYW5j0=;
 b=Dww81icEJ1O8fH3IEZ/7HHzdRi6R5PyIjiWL/QdY7GUp9m4lFKeW0pZgXmi79bLQ/rdyCUOsPiNkhW0N5pCSspLeXyXNyxkKQR984a9sgqI1K/exsEK/rxtHBVrLm6otWV3XEJXrhMFOFBMhctJhZsYd2tRbq0uRivllY3e1+/qekBsNtVUseXs97kEJ5B6ELbsZmNGp9aO58cn/FRqt8BpWSRwJAFjkIfY3qO8/LTY6cEW3WDmJaLvd5nztYESLBdgaLPX4Dbrg53sdnExconr1aVfLNNUc1NU20uzrG479gACIm/FaGGLuo/o908q+rGtSmrfaup1lTRh8j7kbeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6a0aTGktosuwajpIMWY6JjXhcn+3pUm+beK61oYW5j0=;
 b=Yv0ycKpKm5ZqvLHZ9WA0ravaqRTXxk6rHUB6OVJ877A2coJ24X/uRj7JdMe+8d4w6BaQBD1vDVCHYLi4oQvkSsrUNK7Oc/LOCL8FebcFqH681YfWCm1fAxISIYhyJns3WfAo2twMtlSIzCgOpvL1ieuOLDFFXKgjgKqKMv1LTGQ=
Received: from PH8P223CA0023.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::11)
 by PH8PR10MB6477.namprd10.prod.outlook.com (2603:10b6:510:22f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:57:08 +0000
Received: from PH7PEPF00000009.namprd04.prod.outlook.com
 (2603:10b6:510:2db:cafe::79) by PH8P223CA0023.outlook.office365.com
 (2603:10b6:510:2db::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:57:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF00000009.mail.protection.outlook.com (10.167.243.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:57:07 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:47 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:47 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:47 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVg2787198;
	Mon, 28 Dec 2026 04:56:44 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:50 +0530
Subject: [PATCH v3 19/25] crypto: sa2ul - calculate DMA metadata length
 from the command label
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-19-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=4811;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=uzlMSj/TTeMH4bg1a0kym3Av+c0oS5e7hrZn1ItWi3I=;
 b=7DkmAo2wsn5UbdhF9P7Yn/QOUdBEmkpt1/JSs0eQtW9ktmo/e+rkg2yoSF03q4vbKykL+95/v
 50SEZ781cJeDXOXefa45ySwocvC10/+enXgFsxbsDaszJ+igH0uRwEc
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000009:EE_|PH8PR10MB6477:EE_
X-MS-Office365-Filtering-Correlation-Id: 858f0851-2127-4052-1105-08df64d1510d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|261223233116899003|23010399003|36860700016|1800799024|56012099006|261009223027099003|3023799007|18002099003|22082099003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9GTSa/57O+ZlUwE1l7NiOSlpvg2/rv08JysBVNDekA13igXLGPdzefcaodeWMmoYfHvw0HAxKFju7t4eCtDmNz6NxDQByeqCnXCKw6obOddz7bTSX8G6iEdoa8X0fgmsK8xiZX6OfaFwVFrAjSeMuwT7aqurGIGdsup/c1XXX/I44n1mTxBOKMu7hy3cOZQW8KFkgIv7KHdNoeUXqb0c9HvCShvT1vsy0JSkLR8lm4CKdNAmM4+zKav1brjBln1etCb/CoaJoGPIrChsHHrFLjHfPXWDWsbQMKUhWsVOX0TNVgRxdtZAl2gJL/1PUmI1LnYyKbnyYAkS526uKGthej61vzgYfXTJs+cdsBPydCSSUv95EJmQtxc7QUjIn45WUUXiQ5OR/3MrcFKHq1YYXyJZI61iJd2sArA4kzLO8l21DSx88elXhlv8ywO/s/DI6KZK2W9JO828uJwGjqPKrPgNOGn+MOdhKM17tsjZqDxf9Ldtf/k15mm5DWORyucGQ/lZvG+tKpKt9v3gv9QctGLoJlEyNaPkEbe07qNZegUxyls5d1Ezm2btAx+zVL/hxFdLmPHWCkHhImWwX5Ai3HgX8N8B2HqFQV8Wwre59ZBxGbwIE99ChWKLhE9wyEpsbch0Mc5QHZMp3m09zsnzb6iEA7e3EXdne6M7jb71Fqu1+VKzZV3tifdp1DE6cZL92F1iBoNuyv8gfUjm8Sp2MA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(23010399003)(36860700016)(1800799024)(56012099006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AqF0scGPmF+USFeCEbv+Hx57vJQSj0E4RK+t/lZyqX9eas74/SQC66H/v+Azks2iI7C+j1VXadQktTfDXWjP7Nn1GjPHlRyu7ORSrQYbE30JOHTrZ76rQ5epoV9kEDEODXmjCEZzPwdJJlpwp5YHDYqYs1NeeYxJ+w66O+kVE6LVOPLVSroDlDgpXwfz1P13noAWJTHl7pHEKUuhhPLMzCCOIgczHTtd5lTCq/9eKxKYSSVgXkYs1FNomO36rYYkdEathZOsQ4xbfCKfgVlzXtiVFKXHVq/a2zjK1bwtaeQnJxhOLBlCaKB74+Bzt0TnLOsCJjjC5/i/l6vTav+gbDlP1nVI14qxyluTHmO+Y6rSPF4FirK6tDkM2W/ungTr1wi642Hjr0MtaOMWIJbQZ6qXyhiHd0t/XLXCVrSQWQ8KanJToahAMvO9AsyXkoRX
X-Exchange-RoutingPolicyChecked:
	PX87860ABz7VsT5hzxlCZrQ4cyVaVO/QwggBbRtiARj6uk5zURn8kUBiIU6HgQ3HjaFR/NdvJ33Otol5OYSu/l6+11MvVu9smPmPd2rNdiSBXUeA8wZbodKnmP/0AWSd2SgpDNoyWv0QD8Gim8+QSsOShc8dOPjni6yX9nAuLQKYP19bKNvvswK6tgBth4pL34xvsClSdYgtVGzp0w2XMxKYQUoJRTLkFXBH++VQnSbu1oxyoLF3L+XHFnvHipMuUlgnQuxNUFepKNJHaObg3UAJIRtsbCGq/oXjOds+X8sFrKcGju0WT3TFSgZ4siXFAj9SgjWtkdisYZcjRVm95A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:57:07.9596
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 858f0851-2127-4052-1105-08df64d1510d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000009.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB6477
X-Authority-Analysis: v=2.4 cv=P7KvFSAu c=1 sm=1 tr=0 ts=6b324087 cx=c_pps
 a=1KNXh0H2uH8UbroYoe6UKA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8
 a=iV7YQO2jEIXJtVvt9CkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: rN15QlS9ValH9Rr-IGBax8l1c49kFrfw
X-Proofpoint-GUID: rN15QlS9ValH9Rr-IGBax8l1c49kFrfw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXyks5pDXHUptr
 2QrcoF3e1ECeBg372GFiHdGO2rSdvApTmSg8C8PwnvwNL+CIs0HCpP4sXgHtuIAkZVa8iStr8vY
 BjHxxyyynuuFi31vgh2BXWzzvciINKLJfpj3kH6CR5iirdZl7c5W1m6QhnXEMO7d00UNQA5ZGR4
 MUn3xKwu7cY9MhHYYhBE7LsbYjciqBgBHTZ/tcQ6JWIB1bcMrkCR2lhO1eUlV4p3vt61ydDTceh
 GLeDxyQEm3VAAuxrhfGsMCOMUhDOVZPJU2+nQY4KPnaEjmBXUGyGiVzr955l2w5SVPOcJ0Mu5pW
 VZcbPMzQNo7Fu5OEOxKzIfl6tGDX8eytF/jJkS/XlSc93BB0IQ7MYH+vlz5uuo0FkRa/bhKC2pZ
 b728Egc8ZuzOxH9PDDUEIUAZibEU5pjWUF06uRRLN00k+dDYNPR3gc/flqxnJaxL4+G1UdJiLZZ
 ANICQmiWoOSjp63orww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX06d8H7MJMGX4
 xJDJwvkEdWmd7zeRL9U/4yBoN4v7XSbeRgAXbKtCzDMEK2nTc1yfTV1ngeEPeAW6QtOzOUf0pck
 UwP/sO6OwS6ixvBVpsGeIy0xwQpsjp8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 bulkscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Request type and subtype are software bookkeeping, not command-label
data. Remove that trailer and calculate the DMA metadata length from
the EPIB, protocol-specific header and actual command-label size.

With those extra bytes no longer sent through DMA, update the 3DES
IV index from 6 to 4 to match the new offsets.

Fixes: 7694b6ca649f ("crypto: sa2ul - Add crypto driver")
Fixes: d2c8ac187fc9 ("crypto: sa2ul - Add AEAD algorithm support")
Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 25 +++++++------------------
 drivers/crypto/sa2ul.h | 23 +----------------------
 2 files changed, 8 insertions(+), 40 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index e479c499074b..2bd1251f2337 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -903,7 +903,7 @@ static int sa_3des_cbc_setkey(struct crypto_skcipher *tfm, const u8 *key,
 
 	ad.mci_enc = mci_cbc_3des_enc_array;
 	ad.mci_dec = mci_cbc_3des_dec_array;
-	ad.iv_idx = 6;
+	ad.iv_idx = 4;
 	ad.iv_out_size = 8;
 
 	return sa_cipher_setkey(tfm, key, keylen, &ad);
@@ -978,7 +978,7 @@ static void sa_aes_dma_in_callback(void *data,
 	skcipher_request_complete(req, err);
 }
 
-static void
+static int
 sa_prepare_tx_desc(u32 *mdptr, u32 pslen, u32 *psdata, u32 epiblen, u32 *epib)
 {
 	u32 *out, *in;
@@ -991,6 +991,8 @@ sa_prepare_tx_desc(u32 *mdptr, u32 pslen, u32 *psdata, u32 epiblen, u32 *epib)
 	for (out = &mdptr[5], in = psdata, i = 0;
 	     i < pslen / sizeof(u32); i++)
 		*out++ = *in++;
+
+	return epiblen + sizeof(u32) + pslen;
 }
 
 static int sa_run(struct sa_req *req)
@@ -1052,16 +1054,6 @@ static int sa_run(struct sa_req *req)
 
 	sa_update_cmdl(req, cmdl, &cmdl_upd_info);
 
-	if (req->type != CRYPTO_ALG_TYPE_AHASH) {
-		if (req->enc)
-			req->type |=
-				(SA_REQ_SUBTYPE_ENC << SA_REQ_SUBTYPE_SHIFT);
-		else
-			req->type |=
-				(SA_REQ_SUBTYPE_DEC << SA_REQ_SUBTYPE_SHIFT);
-	}
-
-	cmdl[sa_ctx->cmdl_size / sizeof(u32)] = req->type;
 
 	/*
 	 * Map the packets, first we check if the data fits into a single
@@ -1197,9 +1189,9 @@ static int sa_run(struct sa_req *req)
 	 */
 	mdptr = (u32 *)dmaengine_desc_get_metadata_ptr(tx_out, &pl, &ml);
 
-	sa_prepare_tx_desc(mdptr, (sa_ctx->cmdl_size + (SA_PSDATA_CTX_WORDS *
-				   sizeof(u32))), cmdl, sizeof(sa_ctx->epib),
-			   sa_ctx->epib);
+	req->mdata_size = sa_prepare_tx_desc(mdptr, cmdl_size,
+					     cmdl, sizeof(sa_ctx->epib),
+					     sa_ctx->epib);
 
 	dmaengine_desc_set_metadata_len(tx_out, req->mdata_size);
 
@@ -1253,7 +1245,6 @@ static int sa_cipher_run(struct skcipher_request *req, u8 *iv, int enc)
 	sa_req.type = CRYPTO_ALG_TYPE_SKCIPHER;
 	sa_req.enc = enc;
 	sa_req.callback = sa_aes_dma_in_callback;
-	sa_req.mdata_size = 44;
 	sa_req.base = &req->base;
 	sa_req.ctx = ctx;
 
@@ -1333,7 +1324,6 @@ static int sa_sha_run(struct ahash_request *req)
 	sa_req.enc = true;
 	sa_req.type = CRYPTO_ALG_TYPE_AHASH;
 	sa_req.callback = sa_sha_dma_in_callback;
-	sa_req.mdata_size = 28;
 	sa_req.ctx = ctx;
 	sa_req.base = &req->base;
 
@@ -1810,7 +1800,6 @@ static int sa_aead_run(struct aead_request *req, u8 *iv, int enc)
 	sa_req.type = CRYPTO_ALG_TYPE_AEAD;
 	sa_req.enc = enc;
 	sa_req.callback = sa_aead_dma_in_callback;
-	sa_req.mdata_size = 52;
 	sa_req.base = &req->base;
 	sa_req.ctx = ctx;
 	sa_req.src = req->src;
diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index c2c51b441a19..55efe63a13bb 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -30,22 +30,9 @@
 #define SA_EEC_CPPI_PORT_IN_EN		0x00000200
 #define SA_EEC_CPPI_PORT_OUT_EN		0x00000800
 
-/*
- * Encoding used to identify the typo of crypto operation
- * performed on the packet when the packet is returned
- * by SA
- */
-#define SA_REQ_SUBTYPE_ENC	0x0001
-#define SA_REQ_SUBTYPE_DEC	0x0002
-#define SA_REQ_SUBTYPE_SHIFT	16
-#define SA_REQ_SUBTYPE_MASK	0xffff
-
 /* Number of 32 bit words in EPIB  */
 #define SA_DMA_NUM_EPIB_WORDS   4
 
-/* Number of 32 bit words in PS data  */
-#define SA_DMA_NUM_PS_WORDS     16
-
 /*
  * Maximum number of simultaeneous security contexts
  * supported by the driver
@@ -215,16 +202,8 @@ struct sa_cmdl_upd_info {
 	struct sa_cmdl_param_info	auth_offset;
 };
 
-/*
- * Number of 32bit words appended after the command label
- * in PSDATA to identify the crypto request context.
- * word-0: Request type
- * word-1: pointer to request
- */
-#define SA_PSDATA_CTX_WORDS 4
-
 /* Maximum size of Command label in 32 words */
-#define SA_MAX_CMDL_WORDS (SA_DMA_NUM_PS_WORDS - SA_PSDATA_CTX_WORDS)
+#define SA_MAX_CMDL_WORDS 24
 
 /**
  * struct sa_ctx_info: SA context information

-- 
2.43.0

