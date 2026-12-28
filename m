Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798455378;
	b=KuDOKlVm0NQdeumLg7hbrkg1/A9M/KYloP4l2K0u+6ARCulXCF793cSO4n1mvvsz2+2D
	 PSiPzJTvP/eX2kbnHQvN2e0XEfqWEMSPF5W8rpr4RpUD5FN3VkhY89orcomwrDH5oahnI
	 WspOt0PfLz7B++Q0ZST9TaBqfG5aNBR195G7/psg/wO8528m5zMXAkjdfHjLrn6gtGibO
	 rjlAyvwj3SWSqE27ubSJggP81Ez7J36m5W9ccttTtlD5JztHT8RGP+3wTR40eAXZauqOn
	 6mDh04oJD/DJu6oq1xHP0SIJDmQFmDo54Oy82FIE0U4HBLqDS6c3zVYzWbmur82TsNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455378;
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
	bh=k9TmaYmaaLwk7aw9cey3h7LDEzQ63UzC2pdW+OsmoLg=;
	b=fAbTeItS1PntPXTxMRj/g3ICIcXJtnzKCgmdYTZG/BrUj4SC1zixIP3F8RkdjRDaHP5s
	 NsCt6RIEZxo/G/KFXoKpotq+igPm4GzI4+ta4vMTRWugjYpYQPYdurQJndyhfQv9pz0MB
	 hXSj6deMtqL6pTZs9RENVZyJcdI0cyaAbg0gfNDMM49aTTaAkQBY+JnrzNbPT7khryu3H
	 dEoZPOUgKgClgoeLRFJi2/p1+fKyhoh2sA+J3t26aHN+b7hFgLuJ5jLVXml3MxZy/T3vz
	 MVEk885MgOczImTOjxoAMv3cKW4t/Uu8pt5G+nrsUB5sKkTrV+/tnlvUKTg8hXHonig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LiO9gGMw;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mcyqjMXR;
	arc=fail smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A093606A682;
	Mon, 28 Dec 2026 10:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A093606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LiO9gGMw;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mcyqjMXR
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9Mjvu2527652;
	Mon, 28 Dec 2026 04:56:10 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=k9TmaYmaaLwk7aw9cey3h7LDEzQ63UzC2pdW+Osmo
	Lg=; b=LiO9gGMwo6SphR/DzhASRrQmZKjeGzrxftRCCu4TJmBL7Nx7ill1i4EGn
	U1W0pnG7gcPoZj9X4qFeAq9TPVRx14uDvEdoQvHG/aw7xr9XUi8/eL4FVz7Dc++N
	dyhfSznK3UAw2KLQ3zOmhPtwocB86dXfGFvgFiumB+0vmHZ+YUBkFS8qw/lhjRgS
	L9tZxRtUGj7DwVILNnrAlbvnRDCGE9hSOP2R8RpwsVgb57TRAbPz4HC2MfrR52C5
	QIK2LdJPV27n325u9Rv2oWz+MlKyLgMU4vWCh2R0mpXN91WtWIA0N88BJ9jPHfn8
	aPtBR+o5O4lDs66rJykq+vuvWNpdA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011029.outbound.protection.outlook.com [40.93.194.29])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbcn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:09 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GPX9EBPF0KIBHmXPVPy3t40qUaJc+3s1si2+q4TVt5TKfHzbdA9jf1PAkz+611hechVGFAXs/Zzp1TtUzck8x9HaAjE/rAXj64RauTRJGSEJmBMah9BsUQuc9tpMxz5/MfNfLofINXEejJbxSasX9G10DY8XRvRikF+hQLz63ArpLimn5RnWwTMi2qQ5EvH5eQaCrDDEqsgUQ9nO7tsu9rAkhJAa5uNY0PwhqaPUOpiJ+QamEEZoHV/O4yanCEgyyCHnSavxSExQ/VXndj0945HhQZmBgoQl0QNHT6/Cb3CIzf0447WZZ2Sk0f+yk7l3E5HxCXD28wPe/7nB5O8j6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k9TmaYmaaLwk7aw9cey3h7LDEzQ63UzC2pdW+OsmoLg=;
 b=UOoeHoJ4QpLZJsgCeXcFb2/pFHBKUR4p6jBKxS7NpTg3i2Gn2XS/sxWzRNNFPvYMqPspGlNZVM07DYpBOpTEJrjZtIfIqtOyfhvq+bQxvloSI8u1PE/NBN/W922p8BISsLAK8B0yqVBs67J6pX0XoHmbjozPCRdHUJV/6WVOx7hvrwlEjP7AAFGUDIdDf78fHeOOetSXID1AjgW0vyK8tQnzwazK7vU7f1cg+r0vz1iQsC+TuJ2KRBr53s5JbqibLKrwAtHc7IYs6tVql0pk0RvALTZE5rzhBIFBMuPPBZYheZvSR4DOzbCW0cxOufX5ZzdqiWymFnqLAOA5cYnXlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k9TmaYmaaLwk7aw9cey3h7LDEzQ63UzC2pdW+OsmoLg=;
 b=mcyqjMXRbtxshUrQ8NRU875ZZ9p77r9RGNquvVN9pD/ZmfXbvKEdHy1F3YTwklq+PCMa9YOmhOzFkpscNWaOv7d5cgDPrlYxi9Lehq6Q+7blkRKBr/MJiyNfRDglvX9h1Vn76lGNlZ2yPpQziUZGw7/XNOm+V9ueimhVqI2RbBs=
Received: from PH7PR02CA0018.namprd02.prod.outlook.com (2603:10b6:510:33d::19)
 by LV0PR10MB528721.namprd10.prod.outlook.com (2603:10b6:408:3fa::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:07 +0000
Received: from PH7PEPF00000005.namprd04.prod.outlook.com
 (2603:10b6:510:33d:cafe::8a) by PH7PR02CA0018.outlook.office365.com
 (2603:10b6:510:33d::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF00000005.mail.protection.outlook.com (10.167.243.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:06 +0000
Received: from DLEE208.ent.ti.com (157.170.170.97) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:55:51 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:55:51 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:55:51 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVP2787198;
	Mon, 28 Dec 2026 04:55:48 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:33 +0530
Subject: [PATCH v3 02/25] crypto: sa2ul - remove unused line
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-2-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=640;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=q0OaPC4eKJu+fMarDnYLLjiSNpoGDL//xw82hJUbKs4=;
 b=MZl3gOL3jFGRLIZDBxcza+uyRlfIcq2MoAt7U2QToL0ll1mKiwHrlgEdlVLG7vPjK7TM5NgNB
 1dXj70trHPVByJGmlSHinJQmvWBtUikqPGD7CWhohUsA2CLXBSRHYK4
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000005:EE_|LV0PR10MB528721:EE_
X-MS-Office365-Filtering-Correlation-Id: 68b46ebc-deb1-4b43-a67e-08df64d12c9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|261223233116899003|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	uXQhfjXQBWQx1G+L8DUDvAZq7Znd1lzupM4WywjLP+6Z561MUMojQQua5Di6QjgoRkVGH/rx0lA/nMsx/BBNpzE7ZaW3TUrip5wrTGR1FW0EQKJ4ZUr9iolXyphMzKkrANX86jPK6bV6qiehha0iK4QdKf4zlONuBKVm9qFjIoSUYYQp/hcy/oJPiaFhEwI86RlPKnrk9x70Qx7Tp1GM9B9pc6Vy532pQsbG9I1tPvTfsJALQ3x6yjxGkXjlzcKqWfm/Ueka4ZAS0J5eIR7jjt8vhB2zjHSpBDyF4qPFyT3RTT0xIB3fuP8UwA0JPA1hHsVfxkZqr34prQH4Ey+YOxxhkZikQVXklTQKnDY9SkeYOLBTWYDe2mbrGxgS5gPMf+YyK5/PjbKJXnBgrLvHKJs5bjQ62Xe+krMTO93NDYfBXwrSK5HUeY0ox1gx38dBPfosclj21ymoZW1uGUAwxTVyribKsg5Z44eFnOAkbwTtauGmS7x7x5IljJQWsjxyhPLXczCsw9swHLRJAHpySOmwvecduMmo2SPxSR+cnx1xnD4oKKrScAEdf85r4xvKJZX9zdjLIFMD34gyncbexa8gZSPJXs4G0eWB3KiOKvmxi1wODTiRR9YxYMDbVSzUa6hXuLy5G4sYkKOmeFJpYiFh0jMNcOdW4kVMgSHgrjMlUIEALtf3JxgLbGoOxXkWASNaTvQiGRXletabKyz+bw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(261223233116899003)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	njoXIa6bB0zWo9w5jFUsT2krqQhkNdwf8iBOA2JcuVdnk/CXX/RNSqP0/+SPCwFTiaOPbF9vjSOemvOYJR/QnlQOZNY3c4hPRD31dUaqBBWWc8Pe3ORbPsStj3NnkkmLu8p9rkwleNmqFU9VRAgpoeMZB18A5WqO5ix4uB/4l7Hag2d/XzmdHJ/jTPMOXxnYN4511YcH3phv+vPzc0yAdY5NywOGRqyZ/18bSOYo8Ot9BIsUAHK4/sZED2HfQ7nR9fU14d19dle3FRz7Mne16ByhXnHcHlEXE8/ELNq8vGkBcoFZzIqqTANwe8KwIYloQJUr0/TJ5VLCK1GLNMFvRp/AxA8JSFkTW477RfbEgenx9U1b+r1LZkClvA53z7mjXKpEJwQU4KKuepheiFcvg3urY2jq7jQL/dcthMcr6wg8yfYjtNV5PgngoZxKLvcq
X-Exchange-RoutingPolicyChecked:
	etLPHROtMVUGetupwuBdBMo/T5KiMfUxiIxM/tA1R29DXltFe03bHOYNBqhnJsQTF9rFumsZTn6YRYfVwrTpdrDCJKO5Rgn2Wr+6vufVbYNHEOWo5encBzFtEZ7R1AECWe28pcW+rvIOAS/eeqYXtSx3/+TycWkQ+Jubx+xCzcme+U7nOOuioov9BLuxZkLTP43lyWzdoSJDydfvUfmpn9PhBEN+J/Wk2129JYmPuvcq+k6IvWavwnzOnCblM26Xufh//z1J6uvXQKSsbJHcKMjaV4gfACBVv+ZwJSyLRodKvt/dT9Vhp3jD883WWec0yyCjCfGHmhOjviX867evjQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:06.8276
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 68b46ebc-deb1-4b43-a67e-08df64d12c9c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000005.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR10MB528721
X-Proofpoint-ORIG-GUID: rJSQbZPhNeQbUcB0XXvOFbgOAUM_m-fO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5hcdTz+O3Mr8
 dG8OZak+HfMC2FGeO1Q93LMQKT8HpdsAOnXDpLIVknDAXO69mUEslL3y8yv61BE5o/gG4UzKBMF
 POL06j7Z0oCxxPyLkwSIWJn2W7GdDak=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b324049 cx=c_pps
 a=Y+Of8T+w2jezINbWzwznEQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=WtUFsMVVOofDexeOzSgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: rJSQbZPhNeQbUcB0XXvOFbgOAUM_m-fO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX/Jgd/Ps8LFox
 Q168/QKSPyxK22X1QrW61olpNEsqGpdRH+SsP4eZS5zNco1umxaTY6dpwzXo3r+nQUeVboBLwFs
 ryOUW3zajbx/ZT9UAjCqh6Gr6AIQE+uKfFU/MwdZM3iyAbx828BbDoW2PvZYrKJozuSr9TILsa3
 nxwq8ke3wcJZOXJ2z9AmsVpLzGSRoAeOjr1Wzs8mR07l0KHWnlh1El9ydqCcR09czeaWjrniB9v
 Hc2bVqdve+r5H4H28Ol5oA5H0c29x7bjonyhRzTxW4/Ynjt5Eh2+ksAfxntpPUdjhwj+8U3v/9d
 VxUJk85KfPV6C+muQjZpNTT5Oi52k/OTgq4NBQQteruec5LTliNGcur4/m6d6l2B65YwaQPWMzS
 jvq661cFxhtUfT+Jre9wymmTTqxSEmuayXVW0Uo4AfCLDR5T0KLcYBerJo/e+GmJVBKhnpDCuhR
 9uuQmklxbcPiUsDxuTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Remove an unused line from the driver.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 5b034ff2469d..438c77d3ba06 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -1178,7 +1178,6 @@ static int sa_run(struct sa_req *req)
 				   sizeof(u32))), cmdl, sizeof(sa_ctx->epib),
 			   sa_ctx->epib);
 
-	ml = sa_ctx->cmdl_size + (SA_PSDATA_CTX_WORDS * sizeof(u32));
 	dmaengine_desc_set_metadata_len(tx_out, req->mdata_size);
 
 	dmaengine_submit(tx_out);

-- 
2.43.0

