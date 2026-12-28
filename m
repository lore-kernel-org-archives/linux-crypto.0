Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455401;
	b=q5+FyYF/LThlYBDgQJefimfeo/FSSyEE+vxcOVYmWiistbrj5o0tx3mOqHs0At7OTpCR
	 jjeWKSJrySvOjMThmf1vFhopkLgeKDRqgbcXG6Uu5D63AzkLN2O8u7vlQDtrgBew9SWP6
	 sRTeAVJx7LBBhisvCh99CTD706+jQ3CCBK4mCkGEfDYB3EMfrf1/UVMHqpJISf4UKqOZ+
	 fTB1c/UmPcOpJ/zpeIHkofE9FrJsG9irKBfEQ+A/OPnrO7UIf2FVqMYFaFGIKdUdeSG6e
	 k0mHsIgkGFZhbWUQdeaKbHNXrjZGZ1gDWsua2huXjRAGbdQy1uE5pB75NN/cMAGLHqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455401;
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
	bh=kWE7wGdIh25fwUGkRYvet7vCSduhmyNXUGGQZ++ZGAw=;
	b=QflXBKpLI+HKygkZmWpGdeuR9b6OcX50nPIeLBhM14/Bk4XlpAER4uLEYG7ak6UrbM59
	 82wnCVdvtQhBVdrqf9cOC0CrdqIbBigrPwHWBknUHaYv9XK1FyE+4bSu3tl01TzUk2k+e
	 9wH+oooMRjZfJuhsNxMFv6E4cDGB755aB7b6V9S94U4zyzbUmgYRuz0iktc6QdVJM+m8G
	 84GvDMo41VP0PFRjd717/vkGflQYMLWuM/HeFYk4rAGd1AsFO9YXRiew1h9TVlbuAhlvY
	 dwy2T8+TMSVPa6b+SedEKOMumHUM8FWqkSb7Ys8UN9F6cThl9kMb76F4n6b38nSur+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ktctDwaa;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=EeH0r0oM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861A7606A682;
	Mon, 28 Dec 2026 10:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 861A7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ktctDwaa;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=EeH0r0oM
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7qJXc1978585;
	Mon, 28 Dec 2026 04:56:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=kWE7wGdIh25fwUGkRYvet7vCSduhmyNXUGGQZ++ZG
	Aw=; b=ktctDwaaV/ILmN3OntXTHLvKletQKBQz32AHnAwpv2UgvDqfdJULWiFAg
	S5tBSGzTgzmH7jHf/1pZSaVtDa2m/2JaJaHk49za1VhXUIBmFTevHLhPPLOMnPsU
	nLJigGnIRssTFvc6US0rkQdKa3AirThptGn0cFCfbPHfh1YzklN6FpVscplJ4ZmX
	pLMgF6xI7BIulRoqIj+p/RZ+Yc8gIJFelVF7OEy2XUlNPVqF//0xpOk8ztgWfStM
	HNkPBoY3/w7kTT6sNMXiNHBbn9DpGEdp6abJEw6Y48roZ03JvU/SwU1YoFUBMgMb
	2jrNjt/evgoncPFtdfLotRer1PC9A==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010028.outbound.protection.outlook.com [40.93.198.28])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jtwksmrgv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EGe5UqnaDtUdJ1/6PS+VdSh72OpAVZFSFKybt2Hr0L9HuYb08mLstZdWZuSvy3i6UniEhCONfLS7AcyYpmY3JchZ+Rc20M8aO1+E6tR9yhkZ57Xvv0ynzoYYKF3I1KpWtnT0WJHFXx2jfBF1P9KRQg+SEFzduXVo/I8AlDbgoaEhd+BnxD8FUIZ7I4cXzzscYhu+bp70Emacn3R0rqtQhMnDB43Nzl6pLLhDwVMP2FUYt71XwxwiKaWngVYeCEO6fFizpsT4Yt2TwjCH8N/10EREH++1g/d2WXpSQ0psNLUeFVvwP/ZLVz4RMYYNliynu8u53x719Y3F0dpnEnn3cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kWE7wGdIh25fwUGkRYvet7vCSduhmyNXUGGQZ++ZGAw=;
 b=IK+iGoQ+MUsyt7+u1b/Li8cIfOrtDzs2I9fjnamJQvT/M9Nm5cq3O6I+YiUmVuAfp3oIQt2bXDS8kvcYfRIyTiSt0lnM4h42U0X4nSeehwSul6VmcEGwFJJGLsyTEJutYHteU0+yuChasCkbxo6pLeGsy3DpCodfRWdVm71LVmv9LZ3ERYzSiN6HYYAh/NuqMnvM4LN2i/Nqjk//OXEBFFS/EEUeuenE3hXkL84c0mKG/pixXoRs3inNXNHEhWGc+oic6VH7ZD/awkCpXQZF/aNcsx9AQHYE9jWfCn7DUxzQGNtYDtrzBWHv5NTpFswyE/wziCkWn2u2bzxY5pC8zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kWE7wGdIh25fwUGkRYvet7vCSduhmyNXUGGQZ++ZGAw=;
 b=EeH0r0oMyhbcsWA7jrXhbVnz5hWX5s92Lcv2XIQ8YmEDRmru84P8hWnsuebM752KfXanV3kjOo3Kac6pv5o3rdw4tfrYG8fCR5EhmjIn1idDFY5ByWqn4xA/pIcDuLaNQQRVMvYt+pbiphZK/wFJmLkji1ddZLjyttaMjLNydXk=
Received: from PH0PR07CA0018.namprd07.prod.outlook.com (2603:10b6:510:5::23)
 by CHBPR10MB447142.namprd10.prod.outlook.com (2603:10b6:610:401::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 10:56:34 +0000
Received: from PH7PEPF00000008.namprd04.prod.outlook.com
 (2603:10b6:510:5:cafe::8e) by PH0PR07CA0018.outlook.office365.com
 (2603:10b6:510:5::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF00000008.mail.protection.outlook.com (10.167.243.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:33 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:17 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:17 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:17 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVX2787198;
	Mon, 28 Dec 2026 04:56:14 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:41 +0530
Subject: [PATCH v3 10/25] crypto: sa2ul - copy command-label inputs locally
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-10-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=1691;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=CeDeZPbZwZwUXNo9fE+AAfYHQw8r1F45GSOIeSBt/ds=;
 b=P9rxAvBgYBeqpVTO+8PcjaIyEL9wGAGclUH9MfyPfsnkgiVpUttuskHspFudlpInHH7X6P9Uy
 NFuBfjAXYXNCpFMoJQj7fO2M3j8jnN1gGzMRcXs+TVt6rAl+zONARRb
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000008:EE_|CHBPR10MB447142:EE_
X-MS-Office365-Filtering-Correlation-Id: 12c97d8d-ee8b-4848-e14a-08df64d13cad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|23010399003|261223233116899003|1800799024|56012099006|22082099003|18002099003|261026135527099003|261102123227099003|261026121527099003|261021123027099003|261021133027099003|261021135927099003|261022115727099003|261021121427099003|261022113327099003|261022105027099003|261021130227099003|261028144727099003|261009223027099003|261022075727099003|261026130827099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+hcylrAGFkut/79F4gQ3B1Or0YCl2g0CJ3k4QxqzZuHJ6M2S0jdbhu++p4soKiGzqY0KUMaN2RdzPe761CdyrkLmHWMZjoJApcdAjg9Z+/+OzBcpaHcmXAcvRjeDK/PKLlaKAtEVBoeCAq8HSS0WuEpBFOI5AyosaynvofPOYAkaVjUv1giVqVvn1EUOuQXo/5EFiBOWMg4kKlbGBOEX6/b/RCAc/lpKpHpczoaDuLjT84w1qy4LJV7PVvegpygx3qLy0WjeSZey5zJMtgKNscDUIDIdIdAJR/BQNpc4o8Uskg4YjqtD29rjka4wRbj7Iyx0ojFL6FaD0B+Y5QwhWCQyKt8v7bcI6lx4fIc41TgbNRbLBSWuift2fDguGlReLak7Kz+IcuLCgN3MfZkCNJzrLSv24dgPdPtqljRfXtaDnen65+mvFh29iKpxJosjq5tgfIRIskmicRr/94tTh3laoXPuVpQsQXN309eQx3/1CFn8TuAtVm0ZcpImnJrTptN5hwR4wnevhtZm7jc7qsI+/so5KS0/O+l0o/qa/2Bw+D9//L89I0/zlOePq2/7cQiP28VEDg2cf+hFtj5g5XAheBAHoAGPimflwKXdrcumZKXQf53TnOu9E3y1u4vJNvddhMlEGMxUyXOdb7dD4tEfuNPEPmLoft2ewBsqDWBv+pyLfDZanruPQv45/NNliMLB1wq6HdKyHFrpjz7sgA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(261223233116899003)(1800799024)(56012099006)(22082099003)(18002099003)(261026135527099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021133027099003)(261021135927099003)(261022115727099003)(261021121427099003)(261022113327099003)(261022105027099003)(261021130227099003)(261028144727099003)(261009223027099003)(261022075727099003)(261026130827099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	biHPgXT7DYWkBU7UMLN6pdF9NzQyZFjScw0IHFcNViLVh74NphAS8ywEADJNYj7E0pOikYpSmNVlRBfhU/12e60vw31GWwDJyglGtVEc/k7k45pEZiasjPPgYFM7U9ZP36ynCB3scBcqwMFG002dr4+os6VLKnxztSXu76g6Uazb7vofJbAh7MC0+IvrfVKsM81XP2DY68fwrqvDHfRk1vqwhUoaVOuPBcWFXTgR5GW4LMub3o3qkQu6ZwWokgJlTmz9xyusu6afIgsOyXW/CEA7bkTx3AlY7ENP86dH5TBB3AzZ9vslRcrqBdeYlJxoztqe7vqMa+kc7tJpy2FOsZvVeksZk8A5FGNgEfAthUCIegKdYHce0vPzVBHxIWZ//vKADMKh+92tJ5qdfdRp6V4Xecq+mP46L9jRWr7UCVwB+lhDomi4JGVL7CcrTmcm
X-Exchange-RoutingPolicyChecked:
	bOO2V9ZlZWTV4M7+Oz26jmtNBQL4ppbQzaAUVhfAb8UeDYftsgj+Ip1kc7fda9QXX40hWwcBGkkDA8A1s0Zgip4Rdpg6gMD7AS6dm7iIkNwOnbZomNtudgQjUfTPt/H+lwYjwIgRQRB8tyjGZ/6tqdWzLc2G536xII1I9A3wWvR22CE6k3ZuVvNv1fg6mjgVYvVQqmkEOwkIChbHGf8jjjiZcDlKDmssU6m2FXQPU37GGh82NOY3KYQMaS3f/caktikZZdBQQGY73489Gh1D97Em4x6w6WsJ3FFm0jG736D+qgBTnffXu4V7WVgN8ISz6sq5QjCNp05ZSBfXndshUQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:33.7814
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 12c97d8d-ee8b-4848-e14a-08df64d13cad
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000008.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR10MB447142
X-Authority-Analysis: v=2.4 cv=P7KvFSAu c=1 sm=1 tr=0 ts=6b324064 cx=c_pps
 a=W+OgQPQm/Pc/5TU0+uq6wA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8
 a=KAkdBlQi1t1qdpQly1EA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: iQG_pIdzQoAlKZy_Ljh8pVnf889-ItLj
X-Proofpoint-GUID: iQG_pIdzQoAlKZy_Ljh8pVnf889-ItLj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXz2cAySjMunFC
 UdjdcErfkZe6Q/C018K+S0fEHJ3F9y+XRQyebnzzTeHj+QmPUKKFPZXYMxF9iUUSdTayXLoMOKs
 wrR2OjrP8YyZ54t+QURLPXAEeqh1opGqnb/Pe88qtDrRXsM6kd7OdvtbXiWCmYXxGW+8gGF1kXd
 aLjAzKzkAxc0iJsB4Lx/BP5xGdIG877fmG5UDEv3mOk/wP2N0cfO3Z+WCug2puqP7AlpnfLfsNi
 MbQurDQpZ41CHt6Np6/5vVxtgtimz9F66uYOwKUtCbI0nb7CxlxxEznDijvG555yKXVywH/F17l
 2fkPtAYkQK/OClCOhnvm7InZLTSdXqKp7ahNtIAelTnw3xiZ4KLdvDUxoPVYIGVr2fd0ttfbMwa
 v+T9yWUBXAH7EHgBKTF7GTyI40dF+ambCdSfpk8vBjIxsXRwtGsatbfih7rogjgSdRdFlQV7CMu
 lN0++2d+5+zfGqN7MdQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXxd4ule6o6MAL
 3drvCAOr+9LRsaLR5XZxyF5LQLye2mIzlxY9j12G+cJCUNUgax9NQjV93pAw2hffxLEa3KBP4A5
 565VtnkYQrdlMD3dGCgPhq+Tvz+O04g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 bulkscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Keep the command-label size and update information alongside the
request-local template while formatting DMA metadata.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 06fb2a5cb24d..4a80bafcc1c8 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -985,6 +985,8 @@ static int sa_run(struct sa_req *req)
 	struct sa_rx_data *rxd;
 	gfp_t gfp_flags;
 	u32 cmdl[SA_MAX_CMDL_WORDS];
+	u16 cmdl_size;
+	struct sa_cmdl_upd_info cmdl_upd_info;
 	struct sa_crypto_data *pdata = dev_get_drvdata(sa_k3_dev);
 	struct device *ddev;
 	struct dma_chan *dma_rx;
@@ -1030,9 +1032,12 @@ static int sa_run(struct sa_req *req)
 	ddev = dmaengine_get_dma_device(pdata->dma_tx);
 	rxd->ddev = ddev;
 
-	memcpy(cmdl, sa_ctx->cmdl, sa_ctx->cmdl_size);
+	/* Keep command-label formatting inputs in local storage. */
+	cmdl_size = sa_ctx->cmdl_size;
+	cmdl_upd_info = sa_ctx->cmdl_upd_info;
+	memcpy(cmdl, sa_ctx->cmdl, cmdl_size);
 
-	sa_update_cmdl(req, cmdl, &sa_ctx->cmdl_upd_info);
+	sa_update_cmdl(req, cmdl, &cmdl_upd_info);
 
 	if (req->type != CRYPTO_ALG_TYPE_AHASH) {
 		if (req->enc)
@@ -1156,7 +1161,7 @@ static int sa_run(struct sa_req *req)
 	rxd->req = (void *)req->base;
 	rxd->enc = req->enc;
 	rxd->iv_idx = req->ctx->iv_idx;
-	rxd->enc_iv_size = sa_ctx->cmdl_upd_info.enc_iv.size;
+	rxd->enc_iv_size = cmdl_upd_info.enc_iv.size;
 	dmaengine_desc_set_callback(rxd->tx_in, req->callback, NULL, rxd);
 
 	tx_out = dmaengine_prep_slave_sg(pdata->dma_tx, src,

-- 
2.43.0

