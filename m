Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455469;
	b=A1ypUJd5Zb9yu6i3q21giQkWU8OQQ0PPDq8bNVxIzicWKAv020OCN3xhncej4wyu8Itp
	 +GPfDkrhnzf8l3S/qWjTo7rVbHv0sT6tfKBf5p/6zVtuZLtWBzuyNiY75eZdm4RRi4vFy
	 wK5gOPC9bAGECJFsJIgJAOwf2UrsNsMAiwf8z9cqoCLBHEVHQDu6489YOqRSQ7wfpi5+k
	 BOdRjVvTHtaYDsWuwE50qIS0dR6g7OVDUuNwy7bnb0Q0/bGi4Gz4clxHgrcGkHw1Aql5l
	 yUZqbdCeuWz48iVeLowSXnkGtFsO4PEKCY02BoF96IAa8MlG6SwuO7d76zO/7+R1D7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455469;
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
	bh=aXxOns/VAPk0ERFkWS7uBrfmGrm1/ZEvx6Br05MEWBk=;
	b=mysIxru7trQYFbLzADDxyMCPICkSZeKYa5Xp/09vf0MJgFsX9qpGQ1V2+WFa63kabISn
	 0dfQfzKLiMe8btYVfcpbDzw/aDlOh0cvGi1FMX96hKvx4P9uqs73TCd5T07Q1Q0oA5qqb
	 EEHnixZiHpuGT49kZJ4VQYKZR83R92hxYBbdPN4VPPfIjtJSRxiSz5+eOVfvFSIZe+RLI
	 4vJMANbmvSMylWOsSW1ZvogAR8sUlIeehfm2J2GeFjYh9oY30sW5KwYYgCCCR8YpgtJvo
	 gvgbZZWwuqMd3gf5UkbtX30vaOp0OBER1F7mRVUlralrSUu3vxLipafJ/8veZAYg57g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Hhe3+gtj;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=bwNTfYtO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB946606A68A;
	Mon, 28 Dec 2026 10:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB946606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Hhe3+gtj;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=bwNTfYtO
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oWoD4054474;
	Mon, 28 Dec 2026 04:57:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=aXxOns/VAPk0ERFkWS7uBrfmGrm1/ZEvx6Br05MEW
	Bk=; b=Hhe3+gtjqWSJzkyNgTDpvHt/mrx8/87WSvgLedG47uDVc3g76UVYsrgEz
	SpSF7TIzL5M0MB73g/fEStMFHAVusC06ycZWGlk0qnUHhOu0+d4uysgshPCN/bGw
	9UidnGNFRb4GaIPTVKHOpz3bZhC8VV2ANlwqfMNjwTh5rs2aZufHerw/k9bN0rll
	TfbbjedR4z+DYtPVbaqAhDbcV9QO9AD/ch9A+oCGyV8Kw6vEYT68C3r6/q6lVqkZ
	RM/f93eOJOstnuyxB3Yk0FDbr/BtYMmfOqPE/FSNq8xeKT2F/SfAt+Efc61zBRX0
	m0+8Y+MnhPy453X/6v7KkFCjpmKvQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010011.outbound.protection.outlook.com [52.101.201.11])
	by m0384305.ppops.net (PPS) with ESMTPS id 4ju0dscf0p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:45 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m5ngCoRAEq3etHLBdAMDaOL5x0gaoZcCN0WuH9xP9c4VZVvQhBpNSwaOK9133WUyfd3ba508Edt7OnFXBKXkWiZ0NjAR7bK7locSeuylCbQ9k9JVKafUDK3QXqMYI4WQc/o+2HvV4hPg2+H/yPaNVaB/pyZnXVUIDzh7vQJw2vLW2y5baXs6nq+t+ETxfICZpYYQWHeBiUbpSwFuy+zaY3DiUYXMFEToa9LyHqpB+JDA7Djvmt+Ey0FpXaBHBa6L6W6OQ07R6i24PSM50zoGd4thVW+mX0miH7iZWF4jlSMUDl9uWmDi8wsaRbRWslkUOJRqMdIawh/W7VUMzvZwRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aXxOns/VAPk0ERFkWS7uBrfmGrm1/ZEvx6Br05MEWBk=;
 b=a3R9t+scfebUc7rXVz1DM63HejPe+4v9tABpHBhNFrAkaNfrkfcrVyU1QNyNSDB5rw+RlQFuXjUBL2HVuJNQuU/oiDkTyWjPZSe/iSFPKCC2xwDMhpsRuLsoiLi6IyUBTdH/SULVg/f6xizLQ2keQqnsWlyOEHO9AXhGNxGTYy+3xQ8xskGY1Jtxn3DRlCkGoAde1nFLJqQruPpbfFlmLXgRj7LoEy0AzitnACr+wFK9RsyJdoFOCSG3jSy6+u2vMNZzYXIhyB2YpnhP35x8zaGuReZafdMLLilppgIkO4gRRKKgXR6o16boSG+qB44zuTF4h7LJ0cOgU2iDBUyXfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aXxOns/VAPk0ERFkWS7uBrfmGrm1/ZEvx6Br05MEWBk=;
 b=bwNTfYtOEfr2OUt2MY+LSjw6GNR+9n0aT0Xxw2frY4P1FVn+hU2BO68UEB0wq1xdnNyl4A2Dv5Zswb3HU7nDrQZB1kC61kZeNnhs1lEQSFejyvl2rUpR1S0Cw6GY3LbBzbe1LkCPRlWp7SHGAQDPGmlBdWryzmOo59hNisX5tW8=
Received: from CYZPR14CA0033.namprd14.prod.outlook.com (2603:10b6:930:a0::20)
 by MN7PR10MB430393.namprd10.prod.outlook.com (2603:10b6:208:639::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:57:43 +0000
Received: from EA8PEPF00000008.namprd05.prod.outlook.com
 (2603:10b6:930:a0:cafe::92) by CYZPR14CA0033.outlook.office365.com
 (2603:10b6:930:a0::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:57:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 EA8PEPF00000008.mail.protection.outlook.com (10.167.249.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:57:41 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:57:03 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:57:03 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:57:03 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVl2787198;
	Mon, 28 Dec 2026 04:57:00 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:55 +0530
Subject: [PATCH v3 24/25] crypto: sa2ul - report SA engine hardware
 revision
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-24-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=2325;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=zF8PX5N30soniWNq60PG6xEYagEIlSVReJ/gDwjYLX0=;
 b=4jQ7ZUdtPn7kTEUKECDt9T38jxyFRsWQyIqSj8oOjfOEOB9Q8LZH1hlg+OljUa/KR6COK44Ep
 Rt/EB1IGY88COGFxbEiJ3EJ8ksAk9o6cSZxJ6lzHXashjyx35ekwsMc
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000008:EE_|MN7PR10MB430393:EE_
X-MS-Office365-Filtering-Correlation-Id: 2510aa10-329e-4d46-28ec-08df64d164f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|261223233116899003|82310400026|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	uaE38MsJ7XT7R9/mbQpLD1wbuXce4oDmHFMmzhR/dhuIzpPjwrLC18BPx0alR+vLK83DaoQvbLMZhp0reK+R6qNesgDRYvilPDutn6fOR7g/Cf9mg0zTVPfmJamj8Ga+RW53v6hiq2UtGitqSR976EKXUAiCcqc6AHt5Ocj7u3iY4uB5aJpoC3uduhN/g/SuPSdDvWS6fMR3QQ5zWEcaCPPq1U+N5sbqjDMrm+XZLi+ssZqC+L/6y6xMx8MD4DPO3n7N952yPYYINkf8BaCs5u0XPK0WJH5E18jazY+/aFI4VrY52MQuB+YjE+MQT97KBclEhFNcS5QYZ2564/RRJuyAkkaQ8k4f2fnGwCqvn6u1XY3VpNzj6tEYikMs8I+O3pMp6tWtGy0ooiprzekGSNRzbB+3FezEChmlzkrBMZqRFF2me18axrWvmLsu/W0WE417/YqgtA5jnE2wDNLg2mJb/SQOUHH3gsbaC00IbstsixUC2rx5NBodRc+DwO8iZPVX8f5e40B00p8CVrHHRQkyyMtKg7uPbbujYRVwIMISHXoh8iXUVRLUwyztV5kko2SFv33ny6v1LvrONIPo16pwb30EmgFKVYyFI5AN+2avgRMGR6YRCqipG/9pEdMIMmEqwSrAPk46+TBLB6jtsbh0IvP+UvIAK+lBTQm2TFzq+LiZs8g1GZYQoUKv41gBJs1gRSoFairJzIeh+UPZsQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(261223233116899003)(82310400026)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	e68Mnbt+xNBxvXcXgGd0sWsgFWv0CRS00XwmQxAzRzTsW7f5Wt3J9DMRteR+pgdXKBy0+ZGVv3l5cl1BPJfD5rXUI2ggmoR8mMxQdw7Bhw85D2CZrB8c6ObDrgNG79Hk1U4+Gn91YMF+nNKK+CIBhejpb6vc9ahGHwlAc7wFKe+GUiSHYK6jb1YusuxGqeSFeLGX+DeOZR1wsK4XFJUK02h0I6BvHwQlKU/uhW0Jk+qzEFNEeuzIoOm7r58+PvG7HrT5le1jhPDhEaVf0GnALFUMiTpWWD8A5X0FaTCaoNTfQghAsgzQyjYlHzKEGgEqZab+lQng69/gQ6Up56F69Z03wEbNf0iy3t6J646FyHShezBYTlbKeP+PFiDts4lXWsLAzMuHx19mvGTdVOa/8E54Nx8PhIQl7sybsseqX8A64fn9bSueyhfj3G/Zb9SJ
X-Exchange-RoutingPolicyChecked:
	ofIfzq5qGszYfZlQQoKkHrZ5ubXsEbk04nEofR7xIrBDPaoLODgBzilWCvDpHFvMPczeyE73yjq+lujSyXI6fTjFfmvGxAC18PEeV9yhorfb12J3aIcC/zzvLLQDSDcvTyqdnQhtp/XeoO82CeZ8rlQkeyMvXD1lnpPQO6axyrDzeVC0H4X9OLrU2aZjyaQrWrwvhnXu40N6oZWwZ1kAZfXppMbPIueTbaEz9mq1iEQEmGZmt4zkdXQTloZ2VK/6Q8myn3g9WGA2Avb6lozkmxJGCtgCqQqbrVloEmmIO3Iqyf9h6mIN+i0y86zKGaQQ9zA1SZ3M1inxp5+jzaVDfw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:57:41.3533
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2510aa10-329e-4d46-28ec-08df64d164f8
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000008.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR10MB430393
X-Proofpoint-ORIG-GUID: 4xZdCp2_YhhXRhoAjO2WwKDUD3x_ylDe
X-Proofpoint-GUID: 4xZdCp2_YhhXRhoAjO2WwKDUD3x_ylDe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXxy8deRkRBXOG
 H2l5uyq1mbmU0byqTSOOLp17ajWYlirhU14lJoSC5YmYU6aujjYEMoH9UQl6xKBmyEMKjg+KFoM
 zftIDfylXk3U6cctPPQFzrT2JCexy6U=
X-Authority-Analysis: v=2.4 cv=JcEpPkKV c=1 sm=1 tr=0 ts=6b3240a9 cx=c_pps
 a=WfYMUjdTTdEkkNza/pHfSQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=LnI6Yo263kNF2zJdUusA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX+LkAttVyG60W
 2e3TiWubS6J1U1WTt9C2AgAEtP05yx9VL89sUZIqunj/35CCTJXUZWL5PVlTE7rsUmOIj/rMEs8
 QiJoiizbbQR6/B3H34Z0/3vbLVVXx8iLuMjyOsqvDga8C0pdxn0KEdpBWN0Vw78A5tGZcrcrh5S
 KyIYIM1cTHVICeAgv1UQWvECp6iIVNd4HBnq6RamW8dymz3VWvqExDJ3s+4rKyIPjWe0+0UM6kO
 dMg35mAF+6aqHYyS/f0PyYsujDYjULDO+8GkyjhZAFkY3An9igAJFXcDiooug7S80opmW4Y82HR
 VSdGvmm0PBwMLMgWitfj1gL1RdtXIcwae902bXQD62lQKRZJw4GLjaMomXyScq8Xh9BesFTvOqf
 SnVRpOVudbuC5GFPPgLH2UUdb8cVFz1wgg91d10KtupzCBnbcY90KlANIp3jdJZDiUMTdhecRFe
 DpblhRXXFSXVsylEbJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

The SA2UL/SA3UL crypto engine exposes a REVISION register at offset
0x0 that encodes the major/minor hardware version (major == 2 for
SA2_UL, major == 3 and minor == 0 for SA3_UL, major == 3 and minor == 1
for SA3_UL_CM). This version information is needed to detect the AES-CM
(SA3UL_CM) variant so the driver can enable the extra TRNG-priming
and AES key-expansion workarounds it requires.

Add the SA_REVISION register offset and its major/minor field masks,
read the register during probe, and log the decoded version via
dev_info() for diagnostics.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 8 +++++++-
 drivers/crypto/sa2ul.h | 9 +++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index fb4d9ada7aa7..484c1c722881 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -2446,7 +2446,8 @@ static int sa_ul_probe(struct platform_device *pdev)
 	struct device_node *node = dev->of_node;
 	void __iomem *saul_base;
 	struct sa_crypto_data *dev_data;
-	u32 status, val;
+	u32 status, val, rev;
+	unsigned int major, minor;
 	int ret;
 
 	dev_data = devm_kzalloc_obj(dev, *dev_data);
@@ -2475,6 +2476,11 @@ static int sa_ul_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	rev = readl_relaxed(saul_base + SA_REVISION);
+	major = FIELD_GET(SA_REVISION_MAJOR_MASK, rev);
+	minor = FIELD_GET(SA_REVISION_MINOR_MASK, rev);
+	dev_info(dev, "SAxUL_VERSION: %u.%u\n", major, minor);
+
 	ret = sa_init_mem(dev_data);
 	if (ret)
 		goto disable_pm;
diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index 0fd23dd3d0b3..a727e81bbf1b 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -17,9 +17,18 @@
 #include <crypto/sha2.h>
 #include <linux/mutex.h>
 
+#define SA_REVISION			0x0000
 #define SA_ENGINE_STATUS		0x0008
 #define SA_ENGINE_ENABLE_CONTROL	0x1000
 
+/*
+ * SA_REVISION register fields (see REVISION Register, offset 0x0)
+ * major == 2: SA2_UL, major == 3: SA3_UL (minor 0 == SA3_UL, minor 1 ==
+ * SA3_UL_CM aka SA3_UL v3.1)
+ */
+#define SA_REVISION_MAJOR_MASK		GENMASK(10, 8)
+#define SA_REVISION_MINOR_MASK		GENMASK(5, 0)
+
 /*
  * SA_ENGINE_ENABLE_CONTROL register bits
  */

-- 
2.43.0

