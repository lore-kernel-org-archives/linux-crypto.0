Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455379;
	b=o99nPDVekoQryBoIE/IbqAMZWxejLhvYMvZOrKcfvyFElivBxHrqfahk/darA8KYOES9
	 jtIL7iuY2SNbrlHE2GgjEMGEXzTYwPpk986KTXehASoLqCbV7Gea6aPQvDZRFN3nmTuic
	 ZS+WbETxTuQuSeYX497mlOVBd4Zcjee2x8SIJeZGdOEnSX/N3moK7sWIqmjvqPRtTC8JS
	 Wj31n3T3de2O3vJZxHgzoEB0kupM7UALObxFWAP4HvCvP+o4yHUm9ppNQQY48AozeFY6F
	 97PBrH5Uf6YPYdaZK5TvIEKdQuszaDPHERIuKwkvhR+g0YHHMOdeKJaEn8MPWXRveLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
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
	bh=Uvu1JsL0vJcswq/gB9A+wLKTqfk3f8SXwlqGiwZ8QJ8=;
	b=CC/WPZ5z+j9Z21Y4TPCIKlWZWqMHmkCJQILfgpVbRCHSOGYn85ESwwycxXeFPwcPkZXZ
	 22gxfwoBcRa4ljK9gW9RNPoR5dILyuEV2PED2FYVwgiAgujYxHtxzVTBBYM0TuNDkCE8q
	 s8VqYMh7tYIGDZScb36Zc2ooUJRalBvkAJMocLKH0ZNmcdDyafu2I5FCRB6RpakJ3ueLC
	 S4bsHiB/65OIWUJtagNpsT+uLPNZFY9uvpHraVJXdrhemV1xb/OXNlh0KVOOUJOGrvaDU
	 cO+G/gG5NpsyOMY8/AMVyTo8BFVG9zdxpZO6f/RUwoZTQoDDjpm+zUl0jlj4KiQ1agw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=HFr5D1XX;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=AS1oS9lH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EA2606A68C;
	Mon, 28 Dec 2026 10:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EA2606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=HFr5D1XX;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=AS1oS9lH
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oY5x4054510;
	Mon, 28 Dec 2026 04:56:06 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=Uvu1JsL0vJcsw
	q/gB9A+wLKTqfk3f8SXwlqGiwZ8QJ8=; b=HFr5D1XXENlU2pmVJcvcRAuEmHF/T
	4JaUXYiNFOgVnK5PTL6IV8s2Qx+4WaUhFekF1Kn6GxXmFbQli6WDi4itUBW6gXrl
	nDpf0xCoamL5FcHbFK/ID9U9WieM7l2ODSyR1J157RX6nBiRG6HyLRy0a4Uxpv3P
	nFoNLyfxX8H8xB3pdwrkCXH3lwGm6+yj0ea0gBisWkRDd2K0OWcdq1Hl8AqyTSPz
	MNoJNJB9vc7yZRmNy7DFOoenyiI5KU3B0nbvcYes1GQt+I68HDfhFmx2ZcrfN3VP
	Bsy9BRrpcWOBAVxRk76VeuzCtYzEOH0Bpswg5FL6LbL+mlRJZBMKDLf3A==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013070.outbound.protection.outlook.com [40.93.196.70])
	by m0384305.ppops.net (PPS) with ESMTPS id 4ju0dscet5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xiFfgYAvyY73Le8G7Xng13OQOBrekSFpAzcCpyWBAGP9BMLoPzEW0TlXlUh2WyuVcuatOZDfY83Vye5XwJCDHeo0LWRJr4J+fd3B4uDWslw7ZOhZlIFjlxyVz/mb9XK2J0oIxV/dsWLj61z1pOMUqQsSpmEAAhvlxXVQbCKMzPr2wr4Cz2XW8Do2LRA69KA8xchS2eIR/kfkAOepZM4Pda7ILY9WVaSewLH9OHg1CcE7eENmjCxUmoS+pGy+TcnSzvjYI3MVaH0md7uvYw0XZFavc8RJElvDvINAav+aCNAu9KlHCbguBV9fa+wSFXpkv8PDhkKn1YRQnemX68lGOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Uvu1JsL0vJcswq/gB9A+wLKTqfk3f8SXwlqGiwZ8QJ8=;
 b=xnHLXLE4zv0AGpZNKXDUmAhepcXXofS+twBb3JqUXX427+Zr8bjJpX3iuuFHWxgkCWbLW1Y0BihEi4RimA46Vb25OpXHs/G/MrhcNdUnA5lIANTu7JpeUJZgxDW6+H6cqott/g+DHi3PuUWJeD+O9T/dGM3lpCu4wtnOa8zg0n33Cu71yvdQPKgyuUe5OmSlLpKsU2HLeLimQ8nXIGCpcrEctHbmueKy9tcE9wM/gAEjGKn7KfKxb1n9ynASvLCCj13VsZDhy6W59nc3lNsUZ8iL3Obyh+A4//6ES74EuXWeAbAgLt9t/VL67atFV5HM24816z9nkCd9Q1MtC1kRjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uvu1JsL0vJcswq/gB9A+wLKTqfk3f8SXwlqGiwZ8QJ8=;
 b=AS1oS9lHfuSDyLoxMixrqRcTHnJuigCSMaJSfCDX8lD8U++Btvem73mKaATDaX605lRw8CNkX/NM8QugK67qAcALhwhgNMXz3KFt/Mwo9cn/DEG/iXSvO3uBk68hesFHZq/c6bTPs3XiHe/jSTQ8byTs8xAqhLkgfpJVAtsjK+w=
Received: from CY5PR04CA0011.namprd04.prod.outlook.com (2603:10b6:930:1e::24)
 by DM4PR10MB6207.namprd10.prod.outlook.com (2603:10b6:8:8c::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 10:56:00 +0000
Received: from CY7PEPF000000F2.namprd05.prod.outlook.com
 (2603:10b6:930:1e:cafe::a4) by CY5PR04CA0011.outlook.office365.com
 (2603:10b6:930:1e::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY7PEPF000000F2.mail.protection.outlook.com (10.167.247.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:55:59 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:55:44 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:55:44 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:55:44 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVN2787198;
	Mon, 28 Dec 2026 04:55:41 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Subject: [PATCH v3 00/25] Clean and improve SA2UL driver
Date: Mon, 28 Dec 2026 16:25:31 +0530
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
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
X-B4-Tracking: v=1; b=H4sIACNAMmsC/33OSw6DIBCA4asY1p0GEFS66j2aLgDHSuIroKSN8
 e5FF+3O5T/JfDMrCegdBnLLVuIxuuDGIUV+yYht9fBCcHVqwimXjNECjIBlCrNH3UPQfOnAdqi
 HZQKLlawFtSWaiqT9yWPj3of9eKZuXZhH/zlORbZPd7WgiskTNTKgIEttcoGqZAW/z+5qx57sZ
 OQ/Jj0nzhieGCa1UdTkjbJ/Ztu2L7nbFOIGAQAA
X-Change-ID: 20251106-b4-upstream-sa2ul-cleanup-ce85d40c7eb8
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
 Chawdhry" <m-chawdhry@ti.com>,
        Thorsten Blum <blum@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=2984;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=v5yEVWUM7vTKHKIjH3G9xKqMzud/ROtTnYWLTsFnm9g=;
 b=zAP6TeIwlW9LOrUzJpV4t7YCX7rE24BOHH+iCyk32qn2Ni12yahlqswq/2MWWzKWHUGikIr4o
 DU9tm2VSA1SAXEJBoSkdylgaB139rpOaJIHJrPh9imwY22fe4pbI2Gj
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F2:EE_|DM4PR10MB6207:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f6f5c89-a2a8-4e84-8191-08df64d1285f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|261223233116899003|82310400026|18002099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	h+ymipyJMCBqoI3GJAKqYDRfYGaXAE9lPldySElVZg10XOe0BtkkvYNBCgDJfaBhOAxhIk3/NyRVfVpfXyVAPW1lt10di++IA263xmkZ4lXfMg6ZYDQSS3s1XCUY6D3peDshwA+w7rm+pO4GOPRXvROFcxmkmv/L3RKkFMqNDLXlqcgY0ZiXJEvD8phhQRpwk0LpX7zWqIWxlxKJwhOX6c2E4SYF7SvMJzt7uhlGJcxRsYTfvmTLlf/qLTaS2p1HVXwI8IEg/HupepzVaHh2+uVP1N56uMhrdUAr9IjjO0qp8/RP6Ez4C/zP5CCByNtw5x7LehuLczKNwji/qQp7GEW5z1WvQdfXnH+kzDATAGkF3a+/kYHHniihyzYdbLpRulH819+ZnMSwijtKNczQazU/zDj4eDaxkjkw+/szO7NtYD7yRmbLjXl/WW1lf7V0KLf17gh8AykXLz0B+tQgU3C7Uos0bl7EBZOKY8pPMi2N0PG2DARpW74BVDEXowj4dK9yhLYod8qbUAIGg1dW3M4yTYoNskp9034G2lHL0Lz6h+CrAyDNkN+NDNk8D3ZBKsl0nFuILwvGcGyVJkxJBuvpY5YxKO9Pug8GuXyRdcf6sN9+Hp0JVa321VDvYe2RdYswy5suGCZthL2GML6zqQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(261223233116899003)(82310400026)(18002099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Q3sB8NJGdv2m3VDaV8DXVvW/VLDcdTPsorVLLfRPTCcBTyqNxsEqDo6iMLinbCB0dd+FdlPs2jKI6VcuMFc9cElaJGeukOtNA5h/wrVWpeAag0TvyXP80WNXodPoGeV9GReBrkEmIfw0c5Jot8naHGh6NO405PDmgjeFnxuUsdDVCMRW07emuc2Dw27CJ6tcbRlgb9iKjv71wORhaaEa7W1eGkMFuCitarZoDgngIKT4WalariOPKQ6ZOULvr0zCYtJoR6/N9y2enSOlijwvKarJS92d7Xs8ez2uc3X52f9kiBIpoKZYaq17OFAMdWOxX04yZt+NmxmfS5ZeqPF7gun2+bdIyJYVKx0fc8OTeqKfrcZ2nY7xuVIE70twmma3OY9L3cRZgziQmil6mX1/LBo3WrL0knUm8fWbGWsUUzaHTfRFyz0TbhSD7BTl9Nwh
X-Exchange-RoutingPolicyChecked:
	EODGN4DbnChJkAxvVo68alEgzxMpc51N4t1jj64K569FkNJPueqfAJpWT27Q8ewtTI4rbq1CdIMJ4nddVGuhUkDmNfx9/76MNMZQeTtkpOEo7a12CYY0mBI8dheIMHZ9lKipSBCSibZfJOO7wTlCn5kVwcZa6dGhumnV9xUcwkOVhdKziZG6J4q4z7HXjkAv5Owiy40Dfboooj3U85HpZN9t6p/cCvQWEe9808oTcWt6icBqbEn07zzKFlPasDA+zYTDFrZw6iq8uNBKerlw+iA4sX5Mmgpg9mhvQMjZG2iKRBsd5ybf/o2M3oUQMYrgSx2prK3P9XWT+/1RdlGGXw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:55:59.7348
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f6f5c89-a2a8-4e84-8191-08df64d1285f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6207
X-Proofpoint-ORIG-GUID: 2PeqkXJ7zc_VOENIF44C3VLVe2uxgt4m
X-Proofpoint-GUID: 2PeqkXJ7zc_VOENIF44C3VLVe2uxgt4m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX+q6WHcUX/qUh
 F8ZaaHUwDTGnKg9spHyliw9B11NDKLYnFCy7DfARTRAwDFJz3G21YGS7581NfIAbWO8FMhibbYj
 JLMGzdou3hZ4uPuDyq64vwmmMFz23xk=
X-Authority-Analysis: v=2.4 cv=JcEpPkKV c=1 sm=1 tr=0 ts=6b324046 cx=c_pps
 a=gDBu5PZszbgJPyH+JdeeiQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=NEAV23lmAAAA:8
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=RkZLsH5sJEqvke5u-vkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5nemDXD/02mO
 AiTlWVNOF4VQ/cszTRxgLq9KsqqQvWlcVyCB7SGIwKwAe7gcT9cLlq2r9zLr7rp0JupFphMAOm1
 JRSELSpAxzbelJE5B4BZy1N2axjauPewkpAfPvtKlAEJVaX66Hb9gVW+zyNgKXEylDXWxn07aXI
 WmuH3yASc1BeuxUCDwn86O8gaRVk2mTcvxqtiVGuUZX+NBYHQSHScn1tXFPIhVdOqnW1RzSQTjK
 mAEqRoFWiazycqCKvRqUrfQRhiCtEdZMqGSpwX5YYcsi0zU2GIByCE1s2ylToFH8L+S5Pb9YWXq
 Kx8+aFm1J/qAje3QHN3dGnudKZ/IXrlAsEnoda5e0YCVhMDFKWjHBqMVXfvojlselA/30MGw3zl
 mHiF5y0zWbL3p6sXZJtXto2EpbrVFFx10VIt2Wpm7aFmpn/uoATnEkSOv9SU2IbyN3IswFMq2cv
 bB+xg1txiFpWoAd0Z5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

The following series focuses on some cleanups to the sa2ul driver, it
starts with very trivial cleanups then goes to fix some bigger cleanups
and migration to crypto_engine which help fix the broader race condition
problems with the driver, thereafter it adds the support for AES CM as
per SAxUL 3.1 IP. KASAN is also run alongside to fix the issues caught
by them.

https://gist.github.com/manorit2001/4080bfca6c64216ab49d14958ff63e90

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
Changes in v3:
* Sashiko v2 review
- Remove unused sa_req.cmdl and update the commit message
- Use software fallback for empty packets
- Drop unused enc_size calculations from AEAD request admission
- Document the AES-CM hardware flag

* Pratham
- Remove the forward declaration.

* Self
- Split empty-request fallback handling into a separate patch
- Rebase onto linux-next and drop six patches already applied

- Link to v2: https://lore.kernel.org/all/20261104-b4-upstream-sa2ul-cleanup-v2-0-15ab90b3f9c2@ti.com

---
Manorit Chawdhry (25):
      crypto: sa2ul - remove unused includes, defines and struct fields
      crypto: sa2ul - remove unused line
      crypto: sa2ul - remove redundant sa_sha_digest() wrapper
      crypto: sa2ul - fix struct documentation for match_data
      crypto: sa2ul - keep the probe register mapping local
      crypto: sa2ul - zero out security context on free
      crypto: sa2ul - preserve full authentication key lengths
      crypto: sa2ul - validate AES key sizes before indexing
      crypto: sa2ul - remove unused SC ID range tracking
      crypto: sa2ul - copy command-label inputs locally
      crypto: sa2ul - consolidate encryption offset definitions
      crypto: sa2ul - handle unaligned IV buffers
      crypto: sa2ul - remove redundant algorithm ID fields
      crypto: sa2ul - handle transform initialization failures
      crypto: sa2ul - reject exhausted context IDs
      crypto: sa2ul - use software fallbacks for empty requests
      crypto: sa2ul - validate scatterlist setup and unwind DMA mappings
      crypto: sa2ul - propagate DMA transfer errors
      crypto: sa2ul - calculate DMA metadata length from the command label
      crypto: sa2ul - correct scatterlist DMA ownership transitions
      crypto: sa2ul - use a mempool for security contexts
      crypto: sa2ul - use synchronous fallbacks and fixed request sizes
      crypto: sa2ul - route requests through crypto_engine
      crypto: sa2ul - report SA engine hardware revision
      crypto: sa2ul - add SA3UL_CM AES support

 drivers/crypto/Kconfig |    1 +
 drivers/crypto/sa2ul.c | 1285 +++++++++++++++++++++++++++++++-----------------
 drivers/crypto/sa2ul.h |  123 ++---
 3 files changed, 866 insertions(+), 543 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20251106-b4-upstream-sa2ul-cleanup-ce85d40c7eb8

Best regards,
--  
Manorit Chawdhry <m-chawdhry@ti.com>

