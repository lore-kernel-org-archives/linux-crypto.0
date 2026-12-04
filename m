Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402664;
	b=4azkxb/T9lwFWAzKKRT4vwlWgwjrfww8Phy6/uO74Qegu6pxivxkYn0sUbR8sEycHiLI
	 qW4ENRbUYVftYOovo9yw3cpOaLnD52mp/PIuSLT6JiLQBaxT1KCV8q0frpY5cuoh4N1QW
	 XMPKl2l7uA8i2CC/MLFWI03EsmP70xwsNP//9IgKdXoHRInIuBgT0auh06DZP3AGRn3qJ
	 XX1EUpmqzfdNt5Gt96lVKEi/D8aynL2SHktYQLVY6IE/GHnbYXTfqONPQaosnF/1Puwmm
	 F7c/XzmWswQZ2zeLQ5SRjN6Xvelj91ne4Hy/GRdmpPAIbHVd+5t2RgSwGNakkGjRKag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=ivVks2p5NXylr1pIMaP55IanH2TNl4e+osDBcIDZ7V0=;
	b=vWb3Wrn6i5ETKSuKVfAHGDvLnI+v5K5bmqwNIPuJXnIvDAg3xrM0dxCq7s0LLsvKagef
	 FHtuDa/xipqRC2ifHetGM2/lTJ0MTK0WeKacBVd2CsMUplpsexE/W+I5nkVVoq3FUr3sC
	 JEkbhNZkONbOzyZFho0gzUtsuBfpzvXiev+Du1aSgjCqzN4XOUFldIWr+0GMuwHMUBouK
	 q04x5ivyBndMC+4XlvUxD/0YLHo2+7umNr4fxpkKgKAsFag/5zeZm26G4IyK1X7EdJZcP
	 IMU640uklzDeyLDfSSasompjLDM2s+jeglzX2rt5NvH439XPGHtcvsOmEM1IJNUBiCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=oVrqX4mJ;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=da8S+cs8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5245B606A32C;
	Fri,  4 Dec 2026 16:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5245B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=oVrqX4mJ;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=da8S+cs8
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ERwx7954945;
	Fri, 4 Dec 2026 10:44:18 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ivVks2p5NXylr1pIMaP55IanH2TNl4e+osDBcIDZ7
	V0=; b=oVrqX4mJNQ9ZwYV/8f0WSI5eiHsqEQg5Ewah/Q2KLTcJxZ505nUhr9EeQ
	tx0X9FS7PMW/mxI+Qb8GHBhVspsBfDYighTdyvQC7QbB0Aj6jVu70heDkM91FrZL
	KPbzh3n7HBD6q157kSA3dlbIX1wtUt6LY5DXHHe03a5lPvmnVRcCsENaCqGVtnQ1
	00XpxEI7YEfd7bXOr5+PzGD1XV9Zvne/J50jHd0tZXudtUI+hoylW2VHgDqwj7nO
	/rbJL+VI3xqcSU5rqbqYYVfgIsAdA0a9ZJLbtEHVgubCxur0e4Pss2uXhgV3Sllp
	yQo8sOazObf4LtGRW7+WBLUir7xjg==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012004.outbound.protection.outlook.com [40.93.195.4])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jbq9sbb3k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:44:18 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WJi/pLPBJey9/xKlANdqpz3VGqKScTBmRr2dy+TAqlDgqdGwZm+3RHzqRBV33gLHYB72sN5r5Pong7zK/j0g/viKCusoWWU5FHN3+ch0/AIgf8fKeJgKyOk+PmjvkZ7osOHe4JYxKdg+6Bg1ZfTDUSK8rmhYy76keF7i8KBMxsgG0s1JyvysZDzWtlkvZrQ0h6tVmCj9M67NoOjqhjhf6KBiMtA41i1xxRqrBe1Eq7Dkur1CcNX9+QT7noVLajnA9B8v92xIyh7hWZImGXGyjm1595vbUO5PcjebfvDfEQWAEWcIwL9mG5cROLd6RwkJYqULRNiliy2UNcsdXVfLsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ivVks2p5NXylr1pIMaP55IanH2TNl4e+osDBcIDZ7V0=;
 b=xNjbFw/Dvwjj6r9BpkXNIdAorV1Jh/rK6+2p+HiBLhqwuYAcqd0g/ssS86vPkK09utB5nN4p1So72JwdS/p3psyTo1dXKhvCO1lYRwvA0t2UnpxwjjlkzjnYevaze/8PD07Vje9q5LnFcU8otn3RyrQEAMbHFdaGgsqBZuTXurI1KqmV7qnuriTyG8dmTZjdzWz1wiZT1enPpJB4CoL0ZGzY7owxRc8Oe2v4jDHHz0eqNl5KrL4QJZaK86cuqq7EVwj+TKUoP7nRDXQ/UjAx2m8rhIexnEMMweSBjj0MlVEQMntQOdE3y72Z/vuNcZwch9GpFFVP8PjplDueoofUXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=gondor.apana.org.au smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ivVks2p5NXylr1pIMaP55IanH2TNl4e+osDBcIDZ7V0=;
 b=da8S+cs8nMP1EcTOvEb9CPpo0JfJSzmzWsPmWDqJqN4tW6D2Olfe13t6jwI6apfldl0jPt8nfbBo+oYwN/hQGKKF44nPJHzschI/aiDtmLX+T+AkU2MdCQ3bP3WPJ2ts/IJl9CAlQwoZGQxUcmxZV2Mfgj1Gz1zMimNH5LiZ86U=
Received: from BY3PR03CA0013.namprd03.prod.outlook.com (2603:10b6:a03:39a::18)
 by BLAPR10MB4882.namprd10.prod.outlook.com (2603:10b6:208:30d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 16:44:13 +0000
Received: from MWH0EPF000C6190.namprd02.prod.outlook.com
 (2603:10b6:a03:39a:cafe::12) by BY3PR03CA0013.outlook.office365.com
 (2603:10b6:a03:39a::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Fri, 4
 Dec 2026 16:44:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MWH0EPF000C6190.mail.protection.outlook.com (10.167.249.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:44:11 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:43:02 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:43:02 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 10:43:02 -0600
Received: from pratham-Workstation-PC (pratham-workstation-pc.dhcp.ti.com [10.24.53.205])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4Gh1kW938998;
	Fri, 4 Dec 2026 10:43:01 -0600
From: T Pratham <t-pratham@ti.com>
To: T Pratham <t-pratham@ti.com>, Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>
CC: Sebin Francis <sebin.francis@ti.com>,
        Manorit Chawdhry
	<m-chawdhry@ti.com>,
        Vishal Mahaveer <vishalm@ti.com>, Praneeth Bajjuri
	<praneeth@ti.com>,
        <linux-crypto@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v11 2/2] crypto: ti - Add support for HMAC in DTHEv2 driver
Date: Fri, 4 Dec 2026 22:12:35 +0530
Message-ID: <20261204164236.489112-3-t-pratham@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204164236.489112-1-t-pratham@ti.com>
References: <20261204164236.489112-1-t-pratham@ti.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6190:EE_|BLAPR10MB4882:EE_
X-MS-Office365-Filtering-Correlation-Id: b2a5d1cc-c406-42ca-d0f8-08df5225d2d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261022115727099003|261021133027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261026130827099003|261102130727099003|261021130227099003|261026135527099003|261021135927099003|261022113327099003|261009221227099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	tOSadnnFfyB0/wdO/IBgARsf5onGVLHn1ica0NNPvCnJYqLiUl/Qg4rH9K+W9ma+eWMiq/lcPuhk17YnFcnml8zIujrb+uTXijjChagUtOHdXFs61PKapaJBPi7BV4q3oBOy87E2J2LMppAaCNMQiUK/yQA/WCZ44cin1j3ApxFgq/oE7dWhoOGTO7CRcgKcncmmgfecd8a9FMk4SKemnwhdJ+2G+kwqCuqxmGznw6WjpI7kzlUYUKymqasI7Br2aSd5/gTHH7Y7Ss2p5tTkPcn8mhvZMXtCWcsChxbmcHd5/m9LKpNn/Ln6Bv0XwNyxdGkUM8J9QqXhLsGfVt/65ok6oQuTtjKuSyRxmwlbJ10TX8f7T0SFKWg/N5a0JzFDBCaRx/Eqo1EqJUXB8/gzZb/1S6knoRX321xLheLeEm1qbSKWaJtnNtC8FRflkvo7eEqMnkNoMZaq8wTJHTEaaTMGLz/xzIN+7VRy2Z6eOCU05ZzyTHXW1eZpdv9rpaLaVUvdUkK5CawAd40iR3FDBOjnMnkVjB/6PG5bYEhb7mzwfyy0Mxh08AmtmzzUd4QItcqXkTyVeiUrSYm4gYBe7Py2df+/x72irhRjXqg/C18B+mH1lVg4GQTU4qiAwyrVSq7kl0aHKzCHCFZVEqV6FaGkvMgFDHVk5w38z60NcSeZolnXo+/7FrOpRtkqiF3bay/FbofHhsMgmW5R0YU2rA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261022115727099003)(261021133027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261026130827099003)(261102130727099003)(261021130227099003)(261026135527099003)(261021135927099003)(261022113327099003)(261009221227099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NM7K1NWxqTZrl4QWsN7BvLvucjIclH+KVYOEaYHuVnt5nNP2e8vRpmvYzAYFV+wxz2YP/D4891NXY8IrRn8210PT1iZgIhT6LDMQ7++2OUEJC18jnFjFaPOxYNOr07pCsgD38/SLIIJpQ7qrIeoo2Vj2h7EBDVPW+uOxHBUKzujcYZemNM3a85/3D1zjOO2thtiWLTGvoe2I31Pw4rxIUA2Yek0taz8m26ZP7Dv0iuPOpZjde9mo7lzOfDvQgs7C0XFlAP97spYQqOE8hYmOkbbm6vQPNoQxB+gPxx4RBMhbssqNlYpMqBGM7shHpKFBcYOsgar9r+CD2AmagWhtfmQ1JDDlYLxg8b7B70QXf/dBdM28L/vxVVHSp3SwFOQd9woWQJriMdXCWnhw1Lketp/24SsIqXezQVYEHHrgR4QtKw6LlIO+78M+Mu5asLVZ
X-Exchange-RoutingPolicyChecked:
	aAH6SIIE4VmWBbDW+y43yI1LdiXYMeDLQff++7Le2e37WDWGMRJOuy7/4QhOqyVs4xsqw/3k9qgSTueDYzaGCZoaU20scEdS2j+THMWahsWCcmJn+3teRkfHd4UPUEHSd5JAo4g6e0wxuhGTSRnzTruA7sojFAG9hZUoS5jfYbL7TbKVGl+7OHT5UNgI4K4oBpAh2Qc7BWYXSHpeJmL6HsVg+SVdpz4FfZ3c/IxERhZe5xXolfkYSC32X2UGnRsIjN3QluZlHfCr9b1ZEJyzHHUqegVVoD/88yiOFPtYqSmSg3fwNOun1BW/k8hqVm/2LvyOOVQzFYRzGcou3FFjFw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:44:11.2894
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b2a5d1cc-c406-42ca-d0f8-08df5225d2d4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C6190.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4882
X-Authority-Analysis: v=2.4 cv=Velir1p9 c=1 sm=1 tr=0 ts=6b12ede2 cx=c_pps
 a=eN70jGNn7EKSdYhrfilGAg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=YuhAVw7QXeWjlvxe1GkA:9
X-Proofpoint-ORIG-GUID: Fh0e1WBXLJl_N7vBohKsurR987sAuo3j
X-Proofpoint-GUID: Fh0e1WBXLJl_N7vBohKsurR987sAuo3j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX2pXY6TQ1ouOj
 gS3laaPB3DTuvx6p8v4BVZocxZF/MBQO3YkPVysHXG9RGrLOS7Z+X7J3bdy7Y45we41hfl78M4J
 RpeskjNBCbmhKDjKJSgivHusLoNZTDnEAklhKznhywbDVShuaIzacbGtUOo2qa7N20LzYpxcI6P
 zBcYW3TnQyNzcciiaFZ6WtKBuVNuOVkANaKAlZjD8eh0Vp40xlN+VyxNY5qlYDxPP/NgwfKS2fU
 o2WqyNAMzj08klRaKMC+kwpjJg8xFit49x19khWz/egqTQq0LjF9J/m2NJjROcgBfZW4/SBcW67
 MnjDa35IvEeVB8inpx0fQEls8g4AruhFhjF4TBq+6woIOmjQNi6HWhp1+tUmpBB1L/REvwD2yBz
 G6J5ovjjLuILLFcgqq/lZyW6iOFqkagDaiMruP4UvIjbMJ8ijCuEmEnR3gpxrePOPX2oOboy+5y
 Z5976kkyNbHPKgN3d2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX8t+Jf35vZffR
 Tfvk4XLKx2fFzwg1JYLYjezU+hSSSjxOQj5t0qPK6/ZWQTm4d1lh0JQLbRCVLklfMgBd/KQ7T+E
 W8UP7G0itFNxNbMi//RgIy38gE/D06g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 spamscore=0
 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040066

Add support for HMAC-SHA512/384/256/224 algorithms in the hashing engine
driver of the DTHEv2 hardware cryptographic engine.

Signed-off-by: T Pratham <t-pratham@ti.com>
---
 drivers/crypto/ti/Kconfig         |   1 +
 drivers/crypto/ti/dthev2-common.h |  23 +-
 drivers/crypto/ti/dthev2-hash.c   | 344 +++++++++++++++++++++++++++++-
 3 files changed, 359 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/ti/Kconfig b/drivers/crypto/ti/Kconfig
index 90af2c7cb1c55..200728b919fca 100644
--- a/drivers/crypto/ti/Kconfig
+++ b/drivers/crypto/ti/Kconfig
@@ -12,6 +12,7 @@ config CRYPTO_DEV_TI_DTHEV2
 	select CRYPTO_CCM
 	select CRYPTO_SHA256
 	select CRYPTO_SHA512
+	select CRYPTO_HMAC
 	select SG_SPLIT
 	help
 	  This enables support for the TI DTHE V2 hw cryptography engine
diff --git a/drivers/crypto/ti/dthev2-common.h b/drivers/crypto/ti/dthev2-common.h
index ec067da996fb9..8aed29dd26c71 100644
--- a/drivers/crypto/ti/dthev2-common.h
+++ b/drivers/crypto/ti/dthev2-common.h
@@ -32,10 +32,15 @@
 #define DTHE_DMA_TIMEOUT_MS	2000
 #define DTHE_POLL_TIMEOUT_INTERVAL	(10 * USEC_PER_MSEC)
 /*
- * Size of largest possible key (of all algorithms) to be stored in dthe_aes_tfm_ctx
+ * Size of largest possible AES key to be stored in dthe_aes_tfm_ctx
  * This is currently the keysize of XTS-AES-256 which is 512 bits (64 bytes)
  */
-#define DTHE_MAX_KEYSIZE	(AES_MAX_KEY_SIZE * 2)
+#define DTHE_MAX_AES_KEYSIZE	(AES_MAX_KEY_SIZE * 2)
+/*
+ * Size of largest possible HMAC key to be stored in dthe_hash_tfm_ctx
+ * This is currently the keysize of HMAC-SHA512 which is 1024 bits (128 bytes)
+ */
+#define DTHE_MAX_HMAC_KEYSIZE	(SHA512_BLOCK_SIZE)
 
 enum dthe_hash_alg_sel {
 	DTHE_HASH_MD5		= 0,
@@ -112,7 +117,7 @@ struct dthe_aes_tfm_ctx {
 	struct device *dev;
 	unsigned int keylen;
 	unsigned int authsize;
-	u32 key[DTHE_MAX_KEYSIZE / sizeof(u32)];
+	u32 key[DTHE_MAX_AES_KEYSIZE / sizeof(u32)];
 	enum dthe_aes_mode aes_mode;
 	union {
 		struct crypto_sync_aead *aead_fb;
@@ -147,11 +152,23 @@ struct dthe_aes_req_ctx {
  * @dev: Device this transform is bound to.
  * @hash_mode: Hashing Engine mode
  * @idigest_size: intermediate digest size in bytes of the hash algorithm selected
+ * @keylen: Key length for HMAC algorithms
+ * @key: Buffer storing the raw HMAC key
+ * @istate: buffer to store the HMAC inner digest/ipad, in hardware register format
+ * @ostate: buffer to store the HMAC outer digest/opad, in hardware register
  */
 struct dthe_hash_tfm_ctx {
 	struct device *dev;
 	enum dthe_hash_alg_sel hash_mode;
 	unsigned int idigest_size;
+	unsigned int keylen;
+	union {
+		u32 key[DTHE_MAX_HMAC_KEYSIZE / sizeof(u32)];
+		struct {
+			u32 istate[SHA512_DIGEST_SIZE / sizeof(u32)];
+			u32 ostate[SHA512_DIGEST_SIZE / sizeof(u32)];
+		};
+	};
 };
 
 /**
diff --git a/drivers/crypto/ti/dthev2-hash.c b/drivers/crypto/ti/dthev2-hash.c
index bc5931de55378..12cfebf251628 100644
--- a/drivers/crypto/ti/dthev2-hash.c
+++ b/drivers/crypto/ti/dthev2-hash.c
@@ -23,6 +23,7 @@
 /* Registers */
 
 #define DTHE_P_HASH_BASE		0x5000
+#define DTHE_P_HASH512_ODIGEST_A	0x0200
 #define DTHE_P_HASH512_IDIGEST_A	0x0240
 #define DTHE_P_HASH512_DIGEST_COUNT	0x0280
 #define DTHE_P_HASH512_MODE		0x0284
@@ -45,6 +46,12 @@
 
 #define DTHE_HASH_MODE_USE_ALG_CONST		BIT(3)
 #define DTHE_HASH_MODE_CLOSE_HASH		BIT(4)
+#define DTHE_HASH_MODE_HMAC_KEY_PROCESSING	BIT(5)
+#define DTHE_HASH_MODE_HMAC_OUTER_HASH		BIT(7)
+
+/* Misc */
+#define DTHE_HMAC_SHA512_MAX_KEYSIZE		(SHA512_BLOCK_SIZE)
+#define DTHE_HMAC_SHA256_MAX_KEYSIZE		(SHA256_BLOCK_SIZE)
 
 /* Size of the exported state: hash state + byte count. */
 #define DTHE_SHA256_STATESIZE	(SHA256_DIGEST_SIZE + sizeof(u64))
@@ -54,12 +61,13 @@ static_assert(offsetof(struct __sha256_ctx, buf) == DTHE_SHA256_STATESIZE);
 static_assert(offsetof(struct __sha512_ctx, buf) == DTHE_SHA512_STATESIZE);
 
 /* rctx flag bitfields */
-#define DTHE_HASH_FLAG_OP		BIT(0)
-#define DTHE_HASH_FLAG_IDIGEST_AVAIL	BIT(1)
+#define DTHE_HASH_FLAG_OP		GENMASK(1, 0)
+#define DTHE_HASH_FLAG_IDIGEST_AVAIL	BIT(2)
 
 enum dthe_hash_op {
 	DTHE_HASH_OP_UPDATE = 0,
 	DTHE_HASH_OP_FINUP  = 1,
+	DTHE_HASH_OP_KEY_PREPROCESS = 2,
 };
 
 static inline bool dthe_hash_has_flag(struct dthe_hash_req_ctx *rctx, u8 flag)
@@ -236,6 +244,7 @@ static int dthe_hash_run_dma(struct ahash_request *req, struct scatterlist *src,
 	enum dma_data_direction src_dir = DMA_TO_DEVICE;
 	u32 hash_mode;
 	int ds = crypto_ahash_digestsize(tfm);
+	bool is_hmac = (ctx->keylen > 0);
 	int ret = 0;
 	u32 *dst;
 	u32 dst_len;
@@ -281,8 +290,17 @@ static int dthe_hash_run_dma(struct ahash_request *req, struct scatterlist *src,
 
 	hash_mode = ctx->hash_mode;
 
-	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_FINUP))
+	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_FINUP)) {
 		hash_mode |= DTHE_HASH_MODE_CLOSE_HASH;
+		if (is_hmac) {
+			hash_mode |= DTHE_HASH_MODE_HMAC_OUTER_HASH;
+			for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
+				writel_relaxed(ctx->ostate[i],
+					       sha_base_reg +
+					       DTHE_P_HASH512_ODIGEST_A +
+					       (DTHE_REG_SIZE * i));
+		}
+	}
 
 	if (dthe_hash_has_flag(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL)) {
 		for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
@@ -293,6 +311,14 @@ static int dthe_hash_run_dma(struct ahash_request *req, struct scatterlist *src,
 
 		writel_relaxed(rctx->digestcnt,
 			       sha_base_reg + DTHE_P_HASH512_DIGEST_COUNT);
+	} else if (is_hmac) {
+		for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
+			writel_relaxed(ctx->istate[i],
+				       sha_base_reg +
+				       DTHE_P_HASH512_IDIGEST_A +
+				       (DTHE_REG_SIZE * i));
+		writel_relaxed(rctx->digestcnt,
+			       sha_base_reg + DTHE_P_HASH512_DIGEST_COUNT);
 	} else {
 		hash_mode |= DTHE_HASH_MODE_USE_ALG_CONST;
 	}
@@ -349,6 +375,47 @@ static int dthe_hash_run_dma(struct ahash_request *req, struct scatterlist *src,
 	return ret;
 }
 
+static int dthe_hmac_run_key_preprocess(struct crypto_ahash *tfm, struct dthe_hash_req_ctx *rctx)
+{
+	struct dthe_data *dev_data = rctx->dev_data;
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	u32 hash_mode = ctx->hash_mode | DTHE_HASH_MODE_HMAC_KEY_PROCESSING;
+	void __iomem *sha_base_reg = dev_data->regs + DTHE_P_HASH_BASE;
+	u32 _status;
+	int ret;
+
+	for (int i = 0; i < (ctx->keylen / 2) / sizeof(u32); ++i)
+		writel_relaxed(ctx->key[i], sha_base_reg +
+			       DTHE_P_HASH512_ODIGEST_A +
+			       (DTHE_REG_SIZE * i));
+	for (int i = 0; i < (ctx->keylen / 2) / sizeof(u32); ++i)
+		writel_relaxed(ctx->key[i + (ctx->keylen / 2) / sizeof(u32)],
+			       sha_base_reg +
+			       DTHE_P_HASH512_IDIGEST_A +
+			       (DTHE_REG_SIZE * i));
+	writel_relaxed(hash_mode, sha_base_reg + DTHE_P_HASH512_MODE);
+	writel_relaxed(0, sha_base_reg + DTHE_P_HASH512_LENGTH);
+
+	ret = readl_relaxed_poll_timeout(sha_base_reg + DTHE_P_HASH_IRQSTATUS, _status,
+					 (_status & DTHE_HASH_IRQSTATUS_OP_READY),
+					 0, DTHE_POLL_TIMEOUT_INTERVAL);
+
+	for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
+		ctx->istate[i] = readl_relaxed(sha_base_reg +
+					       DTHE_P_HASH512_IDIGEST_A +
+					       (DTHE_REG_SIZE * i));
+
+	for (int i = 0; i < ctx->idigest_size / sizeof(u32); ++i)
+		ctx->ostate[i] = readl_relaxed(sha_base_reg +
+					       DTHE_P_HASH512_ODIGEST_A +
+					       (DTHE_REG_SIZE * i));
+
+	/* Need to read this to trigger completion */
+	rctx->digestcnt = readl_relaxed(sha_base_reg + DTHE_P_HASH512_DIGEST_COUNT);
+
+	return ret;
+}
+
 static int dthe_hash_run(struct crypto_engine *engine, void *areq)
 {
 	struct ahash_request *req = container_of(areq, struct ahash_request, base);
@@ -366,6 +433,11 @@ static int dthe_hash_run(struct crypto_engine *engine, void *areq)
 	u8 *pad_buf = rctx->padding;
 	int ret = 0;
 
+	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_KEY_PREPROCESS)) {
+		ret = dthe_hmac_run_key_preprocess(tfm, rctx);
+		goto hash_buf_all;
+	}
+
 	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_UPDATE)) {
 		len_to_buffer = tot_len % bs;
 		len_to_process = tot_len - len_to_buffer;
@@ -520,6 +592,8 @@ static int dthe_hash_export(struct ahash_request *req, void *out)
 
 	if (dthe_hash_has_flag(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL))
 		dthe_hash_state_to_sw(ctx, rctx->idigest, out);
+	else if (ctx->keylen > 0)
+		dthe_hash_state_to_sw(ctx, ctx->istate, out);
 	else
 		memcpy(out, dthe_hash_get_init_state(ctx), ctx->idigest_size);
 
@@ -538,6 +612,7 @@ static int dthe_hash_import(struct ahash_request *req, const void *in)
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	unsigned int bs = crypto_ahash_blocksize(tfm);
+	unsigned int freshcnt = ctx->keylen > 0 ? bs : 0;
 	union {
 		const u8 *u8;
 		const u64 *u64;
@@ -552,14 +627,20 @@ static int dthe_hash_import(struct ahash_request *req, const void *in)
 		return -EOVERFLOW;
 	if (bytecnt > U32_MAX)
 		return -EOVERFLOW;
-	if (bytecnt % bs)
+	if (bytecnt < freshcnt || bytecnt % bs)
 		return -EINVAL;
 
 	rctx->flags = 0;
 	rctx->digestcnt = bytecnt;
 
-	if (bytecnt == 0)
+	if (bytecnt == freshcnt) {
+		if (ctx->keylen > 0) {
+			dthe_hash_state_from_sw(ctx, in, rctx->idigest);
+			if (memcmp(rctx->idigest, ctx->istate, ctx->idigest_size))
+				return -EINVAL;
+		}
 		return 0;
+	}
 
 	dthe_hash_state_from_sw(ctx, in, rctx->idigest);
 	dthe_hash_flag_set(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL);
@@ -569,10 +650,12 @@ static int dthe_hash_import(struct ahash_request *req, const void *in)
 
 static int dthe_hash_init(struct ahash_request *req)
 {
+	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct dthe_hash_req_ctx *rctx = ahash_request_ctx_dma(req);
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 
 	rctx->flags = 0;
-	rctx->digestcnt = 0;
+	rctx->digestcnt = (ctx->keylen > 0) ? crypto_ahash_blocksize(tfm) : 0;
 
 	return 0;
 }
@@ -638,6 +721,123 @@ static int dthe_hash_digest(struct ahash_request *req)
 	return dthe_hash_finup(req);
 }
 
+static int dthe_hmac_preparekey_hw(struct crypto_ahash *tfm)
+{
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	struct dthe_hash_req_ctx *rctx;
+	struct ahash_request *req;
+	DECLARE_CRYPTO_WAIT(wait);
+	int ret;
+
+	might_sleep();
+
+	/* Send key preprocessing to hardware through a dummy request */
+	req = ahash_request_alloc(tfm, GFP_KERNEL);
+	if (!req)
+		return -ENOMEM;
+
+	ahash_request_set_callback(req, CRYPTO_TFM_REQ_MAY_BACKLOG |
+				   CRYPTO_TFM_REQ_MAY_SLEEP,
+				   crypto_req_done, &wait);
+	ahash_request_set_crypt(req, NULL, NULL, 0);
+
+	rctx = ahash_request_ctx_dma(req);
+	rctx->flags = 0;
+	rctx->digestcnt = 0;
+	dthe_hash_flag_set_op(rctx, DTHE_HASH_OP_KEY_PREPROCESS);
+
+	ret = dthe_hash_transfer_to_engine(ctx, req);
+	ret = crypto_wait_req(ret, &wait);
+
+	ahash_request_free(req);
+	return ret;
+}
+
+static void dthe_hmac_preparekey_sw(struct dthe_hash_tfm_ctx *ctx)
+{
+	const u8 *key = (const u8 *)ctx->key;
+	union {
+		struct hmac_sha224_key sha224;
+		struct hmac_sha256_key sha256;
+		struct hmac_sha384_key sha384;
+		struct hmac_sha512_key sha512;
+	} k;
+	const void *istate = NULL;
+	const void *ostate = NULL;
+
+	switch (ctx->hash_mode) {
+	case DTHE_HASH_SHA224:
+		hmac_sha224_preparekey(&k.sha224, key, ctx->keylen);
+		istate = &k.sha224.key.istate;
+		ostate = &k.sha224.key.ostate;
+		break;
+	case DTHE_HASH_SHA256:
+		hmac_sha256_preparekey(&k.sha256, key, ctx->keylen);
+		istate = &k.sha256.key.istate;
+		ostate = &k.sha256.key.ostate;
+		break;
+	case DTHE_HASH_SHA384:
+		hmac_sha384_preparekey(&k.sha384, key, ctx->keylen);
+		istate = &k.sha384.key.istate;
+		ostate = &k.sha384.key.ostate;
+		break;
+	case DTHE_HASH_SHA512:
+		hmac_sha512_preparekey(&k.sha512, key, ctx->keylen);
+		istate = &k.sha512.key.istate;
+		ostate = &k.sha512.key.ostate;
+		break;
+	default:
+		break;
+	}
+
+	dthe_hash_state_from_sw(ctx, istate, ctx->istate);
+	dthe_hash_state_from_sw(ctx, ostate, ctx->ostate);
+
+	memzero_explicit(&k, sizeof(k));
+}
+
+static int dthe_hmac_setkey(struct crypto_ahash *tfm, const u8 *key,
+			    unsigned int keylen)
+{
+	struct dthe_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
+	u8 *k = (u8 *)ctx->key;
+	unsigned int max_keysize;
+
+	memzero_explicit(ctx->key, sizeof(ctx->key));
+	ctx->keylen = 0;
+
+	switch (ctx->hash_mode) {
+	case DTHE_HASH_SHA512:
+	case DTHE_HASH_SHA384:
+		max_keysize = DTHE_HMAC_SHA512_MAX_KEYSIZE;
+		break;
+	case DTHE_HASH_SHA256:
+	case DTHE_HASH_SHA224:
+		max_keysize = DTHE_HMAC_SHA256_MAX_KEYSIZE;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (keylen <= max_keysize)
+		memcpy(k, key, keylen);
+	else if (ctx->hash_mode == DTHE_HASH_SHA512)
+		sha512(key, keylen, k);
+	else if (ctx->hash_mode == DTHE_HASH_SHA384)
+		sha384(key, keylen, k);
+	else if (ctx->hash_mode == DTHE_HASH_SHA256)
+		sha256(key, keylen, k);
+	else
+		sha224(key, keylen, k);
+
+	ctx->keylen = max_keysize;
+
+	if (dthe_hmac_preparekey_hw(tfm))
+		dthe_hmac_preparekey_sw(ctx);
+
+	return 0;
+}
+
 static struct ahash_engine_alg hash_algs[] = {
 	{
 		.base.init_tfm	= dthe_hash_init_tfm,
@@ -767,6 +967,138 @@ static struct ahash_engine_alg hash_algs[] = {
 		},
 		.op.do_one_request = dthe_hash_run,
 	},
+	{
+		.base.init_tfm	= dthe_hash_init_tfm,
+		.base.exit_tfm	= dthe_hash_exit_tfm,
+		.base.init	= dthe_hash_init,
+		.base.update	= dthe_hash_update,
+		.base.final	= dthe_hash_final,
+		.base.finup	= dthe_hash_finup,
+		.base.digest	= dthe_hash_digest,
+		.base.export	= dthe_hash_export,
+		.base.import	= dthe_hash_import,
+		.base.setkey	= dthe_hmac_setkey,
+		.base.halg	= {
+			.digestsize = SHA512_DIGEST_SIZE,
+			.statesize = DTHE_SHA512_STATESIZE,
+			.base = {
+				.cra_name	 = "hmac(sha512)",
+				.cra_driver_name = "hmac-sha512-dthev2",
+				.cra_priority	 = 299,
+				.cra_flags	 = CRYPTO_ALG_TYPE_AHASH |
+						   CRYPTO_ALG_ASYNC |
+						   CRYPTO_ALG_NEED_FALLBACK |
+						   CRYPTO_ALG_KERN_DRIVER_ONLY |
+						   CRYPTO_ALG_ALLOCATES_MEMORY |
+						   CRYPTO_AHASH_ALG_BLOCK_ONLY,
+				.cra_blocksize	 = SHA512_BLOCK_SIZE,
+				.cra_ctxsize	 = sizeof(struct dthe_hash_tfm_ctx),
+				.cra_reqsize	 = sizeof(struct dthe_hash_req_ctx) +
+						   CRYPTO_DMA_PADDING,
+				.cra_module	 = THIS_MODULE,
+			}
+		},
+		.op.do_one_request = dthe_hash_run,
+	},
+	{
+		.base.init_tfm	= dthe_hash_init_tfm,
+		.base.exit_tfm	= dthe_hash_exit_tfm,
+		.base.init	= dthe_hash_init,
+		.base.update	= dthe_hash_update,
+		.base.final	= dthe_hash_final,
+		.base.finup	= dthe_hash_finup,
+		.base.digest	= dthe_hash_digest,
+		.base.export	= dthe_hash_export,
+		.base.import	= dthe_hash_import,
+		.base.setkey	= dthe_hmac_setkey,
+		.base.halg	= {
+			.digestsize = SHA384_DIGEST_SIZE,
+			.statesize = DTHE_SHA512_STATESIZE,
+			.base = {
+				.cra_name	 = "hmac(sha384)",
+				.cra_driver_name = "hmac-sha384-dthev2",
+				.cra_priority	 = 299,
+				.cra_flags	 = CRYPTO_ALG_TYPE_AHASH |
+						   CRYPTO_ALG_ASYNC |
+						   CRYPTO_ALG_NEED_FALLBACK |
+						   CRYPTO_ALG_KERN_DRIVER_ONLY |
+						   CRYPTO_ALG_ALLOCATES_MEMORY |
+						   CRYPTO_AHASH_ALG_BLOCK_ONLY,
+				.cra_blocksize	 = SHA384_BLOCK_SIZE,
+				.cra_ctxsize	 = sizeof(struct dthe_hash_tfm_ctx),
+				.cra_reqsize	 = sizeof(struct dthe_hash_req_ctx) +
+						   CRYPTO_DMA_PADDING,
+				.cra_module	 = THIS_MODULE,
+			}
+		},
+		.op.do_one_request = dthe_hash_run,
+	},
+	{
+		.base.init_tfm	= dthe_hash_init_tfm,
+		.base.exit_tfm	= dthe_hash_exit_tfm,
+		.base.init	= dthe_hash_init,
+		.base.update	= dthe_hash_update,
+		.base.final	= dthe_hash_final,
+		.base.finup	= dthe_hash_finup,
+		.base.digest	= dthe_hash_digest,
+		.base.export	= dthe_hash_export,
+		.base.import	= dthe_hash_import,
+		.base.setkey	= dthe_hmac_setkey,
+		.base.halg	= {
+			.digestsize = SHA256_DIGEST_SIZE,
+			.statesize = DTHE_SHA256_STATESIZE,
+			.base = {
+				.cra_name	 = "hmac(sha256)",
+				.cra_driver_name = "hmac-sha256-dthev2",
+				.cra_priority	 = 299,
+				.cra_flags	 = CRYPTO_ALG_TYPE_AHASH |
+						   CRYPTO_ALG_ASYNC |
+						   CRYPTO_ALG_NEED_FALLBACK |
+						   CRYPTO_ALG_KERN_DRIVER_ONLY |
+						   CRYPTO_ALG_ALLOCATES_MEMORY |
+						   CRYPTO_AHASH_ALG_BLOCK_ONLY,
+				.cra_blocksize	 = SHA256_BLOCK_SIZE,
+				.cra_ctxsize	 = sizeof(struct dthe_hash_tfm_ctx),
+				.cra_reqsize	 = sizeof(struct dthe_hash_req_ctx) +
+						   CRYPTO_DMA_PADDING,
+				.cra_module	 = THIS_MODULE,
+			}
+		},
+		.op.do_one_request = dthe_hash_run,
+	},
+	{
+		.base.init_tfm	= dthe_hash_init_tfm,
+		.base.exit_tfm	= dthe_hash_exit_tfm,
+		.base.init	= dthe_hash_init,
+		.base.update	= dthe_hash_update,
+		.base.final	= dthe_hash_final,
+		.base.finup	= dthe_hash_finup,
+		.base.digest	= dthe_hash_digest,
+		.base.export	= dthe_hash_export,
+		.base.import	= dthe_hash_import,
+		.base.setkey	= dthe_hmac_setkey,
+		.base.halg	= {
+			.digestsize = SHA224_DIGEST_SIZE,
+			.statesize = DTHE_SHA256_STATESIZE,
+			.base = {
+				.cra_name	 = "hmac(sha224)",
+				.cra_driver_name = "hmac-sha224-dthev2",
+				.cra_priority	 = 299,
+				.cra_flags	 = CRYPTO_ALG_TYPE_AHASH |
+						   CRYPTO_ALG_ASYNC |
+						   CRYPTO_ALG_NEED_FALLBACK |
+						   CRYPTO_ALG_KERN_DRIVER_ONLY |
+						   CRYPTO_ALG_ALLOCATES_MEMORY |
+						   CRYPTO_AHASH_ALG_BLOCK_ONLY,
+				.cra_blocksize	 = SHA224_BLOCK_SIZE,
+				.cra_ctxsize	 = sizeof(struct dthe_hash_tfm_ctx),
+				.cra_reqsize	 = sizeof(struct dthe_hash_req_ctx) +
+						   CRYPTO_DMA_PADDING,
+				.cra_module	 = THIS_MODULE,
+			}
+		},
+		.op.do_one_request = dthe_hash_run,
+	},
 };
 
 int dthe_register_hash_algs(void)
-- 
2.34.1

