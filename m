Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455463;
	b=G/3GQe78dLuY+KrqtQ0AC2FCIoq97p76y9tZTMAtxmjv6g4mzK23BaUR+wMhU++4Bav2
	 sEQYjo8AWUJtqd5qhAivpAEIph/5JjZmVUATzwvNCiiNF18C2iTzsMmTaau6HyyHifnx3
	 sJ124HsanoSy4TfcDrgk2N7rrtU2DJrQeapVydzl/kZwrdwlP0YahCJnQfQz1KdNWjDYb
	 PaD0johtltVnkqAl75MTSy6vavaQNg5s4go+g/zH043ObFNPPMLy09YepMUd6sMRkRlYI
	 DBB2x+GFJUSSVE/KpuFlNNNNjqvOWHgwJuxlbP9mER3Ivkeh6ZAr9bCFSYEVm+zQ7LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455463;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=szDBTh1KzuBwLihghFurr4XJrTrAihwhUOdt7UEdVJo=;
	b=tQAbjugtJf1QseVJlVaYoQWYxpI5mgt8yU8diLOdexaX6S95VIsD4qDTI4Aw4LWQvmj3
	 DDc7drnjHi5E6f8VNTzABw1VCV1ts7fbolALqHwUKey/TOhVM43H9w8cmUzgVGVrRyZt5
	 WeE3+/PYYq5YrA70Tqrby2Z0rQAMF8CSgaEWvIy6Xh/8p6ajj9jtEgfQHofVVsqXwu1pD
	 JOsLIGcUWe+/8KAAXVW5oGmxO0PYgvlOcPtQR1gmqxFyKXk6LTnXqibOddIEzb+mOKZa2
	 LgxqYJXSQPWcUfi7ea8LENddOpqBNHo45wRx6oA+AdGdqJ5u5Lt0K2WiAiR6qKaZr/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WI0kH7Zg;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=k7pPKIkF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EC0606A689;
	Mon, 28 Dec 2026 10:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2EC0606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WI0kH7Zg;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=k7pPKIkF
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7odWG2788850;
	Mon, 28 Dec 2026 04:57:38 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=szDBTh1KzuBwLihghFurr4XJrTrAihwhUOdt7UEdV
	Jo=; b=WI0kH7ZgAEjmDlqW7JyfwnvbLemwkq7gVKWYlf/f5YmSmhd1pm7K3rPfF
	LWTBnW6+scQzhUtSYq5OD3zXtkbG2/tq5m+NEsqy8MrudFpHfFr01ayRlBlZW7e/
	qwym8QuBcTgJRx3Rpq+LdOpzijfdhqzqEbX0ptICkeAI9XDxrIXAXfxGr5Mvmp69
	M8foRDwGbMW9wdhW5RNE9tjxo4hmUm4OtOhKBfbYKk0Omhho2DimyPmJzSz7XMzq
	aitD6D18OL5PA/ATb9PFGxdG/hFG0FW1BKVBH++PqhY74/noDBFJaACPJyLDl+gj
	fxEeMQBSlMBSTP5zLLOFoO9NyH6cg==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013009.outbound.protection.outlook.com [40.93.201.9])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jtwu9crd4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p48rq9C5AAOWbB+sSt+NOyWeSgSRzSKOYViW3A5KUejn2QoQLvkihfj+d3aiAVtTIlWnwqYOeAJSYaVKDY2u+eSdJKnup5GIpM6GL5a34OoqvmvRRsUvGw13veewcJ1nj4YClnLiwcAzv5BoJ5zgLtUq1H/pcxzpPKZw5c3uAXiOjGUVIGFaWa0Da5xVD5ZjpKB90JiziWhuD1MATbV17f8FgHtlg9DEpBwWZ7V3Zrq9dRqQ4AjiFnq8A+44C/p5f6YjmqiOzb9yv3wwJZEMkBXq5D9ZnZMafPEGC4pCmfxxW+NS+7tQpFd65ohNQVJH7uCnzfkAMmQ1fgXHo8mThg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=szDBTh1KzuBwLihghFurr4XJrTrAihwhUOdt7UEdVJo=;
 b=DXo7qUsEov0HMWOkSSB6wybtUf4i0XKCdXEjS5PrxDX5dDxItgfTr+ypMLyG79z7HPzcBSVQ3a99Zu/bUGCldlawN5Gi38N33ttyxFaNCblO+MzJA7KDG+EnoZQu5i3xpkFU+VtT6TSzcg4YKnEvOpsBDWZxDboWEk+97mM5RFRhFzcgAg7o7NI9xh3ysd7SAe7t4wvYS0t88C3Ac1UXEAbqnNFTD3g7WE+/1OrNdT4E5oKvc64xa1rmgzjR6hyQroY7vQ/boVxJsiqnaEl20F8Y9pJacs/QeMUfZo1r54B8QzvzmWb6CiR8MVHnndEDjs3llfcHeG9pMUqbL0LCPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=szDBTh1KzuBwLihghFurr4XJrTrAihwhUOdt7UEdVJo=;
 b=k7pPKIkFc/eTQ+LmR7YEaX654IL9ZfBb2SlkUv8lx7i9bDyR9QaHOM/8lNJlWUcXS5ucqBHaZoQVeGuQaesYnI0++4n8SEBBh+z39YYHTqCGDYxpXdCS4YbaxcrMciCe63jxTYpz1X+BBJa+4Vj2zPbg9VUsbuYlXs8uKC8aGH0=
Received: from BN9PR03CA0703.namprd03.prod.outlook.com (2603:10b6:408:ef::18)
 by MW6PR10MB7589.namprd10.prod.outlook.com (2603:10b6:303:23b::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:57:36 +0000
Received: from BN3PEPF00022BC5.namprd05.prod.outlook.com
 (2603:10b6:408:ef:cafe::96) by BN9PR03CA0703.outlook.office365.com
 (2603:10b6:408:ef::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:57:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BC5.mail.protection.outlook.com (10.167.248.217) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:57:34 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:53 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:53 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:53 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVi2787198;
	Mon, 28 Dec 2026 04:56:50 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:52 +0530
Subject: [PATCH v3 21/25] crypto: sa2ul - use a mempool for security
 contexts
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-21-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=5523;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=JnEjFuU32AaRhsZhu6E7hY77kbr2n0BEL6xcPB14EZ0=;
 b=gtginBu81XOUMxbRvp16so5L8t+jdObq2quBlrdSYgiHmeHBmqYmk0uZGhZDRHw4Eb//vxg8c
 P0SU7anbJmyCr0+vafti7Do6Vio9+wtP9xgjmpl3n0doHwRgJQkPjsX
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC5:EE_|MW6PR10MB7589:EE_
X-MS-Office365-Filtering-Correlation-Id: edfc40d1-d26c-4960-e005-08df64d160cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|261223233116899003|376014|1800799024|36860700016|56012099006|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	hfmKb8UYK2UfpbZ+vvCWxInZklFz1RoCu+AFK64v0jZiehlxekb7Gis20D2kv/cg1mplNmOvjzylieqaEfKXSZbA/EDHdGne6CJmTcVbU5avOcwJ/qiwPHgOgFerIWoB6V3a82ra4qpEoIS+c1njDf+dJtI9EZ7rEsbkGrjHjyAtl+ePqPjjqgqzpieBHDLTKr6M1s6X3F1d30qM/yEPfmV4EwTj05fVe9BgTCU8lXcb/tAd2gU2ENR77vn+b3U29PX1FCS9HWlayiHulxyPXkDl8vSCnbPenbl2rR4pxbl+mx0OihjK+MwIVNi7IClUM6yB+j3K+vVceDI4u3oBhYIW4VH/tt3rgBLMBIsyN6G9YCvGfiUIcLO6jOrv9GdpEmPY2VkpTZfvWojeEPFxljkh7DB8vYZB2HIgrE2YzMt3SZUUiG38NKf0Mh4A1nbDHuUzJc037zpHmVNd2mdhiPudohxaH+8JO/p6dntVwpPrU0dEr3z2fGDKxhNuzdji/3tCCbgU2cxAsPqWhUUFtlcX0I6GPwuHCWJNfo1d7e/9tzVUOZaBc05wAK8x54VocO/5udPkJUY0irZYp49vESmOCBIsw+oZTelYlsP+8NYoChzQVjHQsz996IW4BkNJHnO4YWCOcjGbOK1sHOdbXiv2YikqgJfC627XA35kVOo04VScJ8S5+g41Lm15hK6N6MvwXYp7U/93Y//lRJoe4A==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(261223233116899003)(376014)(1800799024)(36860700016)(56012099006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HcjBAeMsmDZj/nUXp9dWhv0jM5aQHlBvOvFGi+JAhCS9DZ1WSo9n7F3FH5f9+bLFTpKkficTgDKqOoCzhFpF+3ikCX0flK6Usdl7t6+KI+EKZrUyDUsx1vWTSTRZgT8hYH1MrOb9SvUkoYPvk4rDMd3OkeBQceVdxjF3y4fbCm5+6UGy6/68ziWqLotebqU94uCGyU6F8UsmyGCWB/i8cyddwGydC54/kJpAB4r9maRsEHTnB7WP3bMOSj5ERkbdFDU2E6KR1L6mktiMVJ4ybOwfDT2TnyVvZXf40gBIIBQM+06okj7ufVj01BpsrN2unSSSF33RTwVedS/jkr+jLVnmGTp32TqsrGvYFqIOmxZmbThSLAu4XqOjEVvhXcJ6pde8d8XGJanLhThhEnCtUAxtHdvlwrOh/gRRvWHEv9kwJsTx6P4HhbguZ3Lr58B9
X-Exchange-RoutingPolicyChecked:
	ZFWjMEqhPbiWW5y1o3+K9PkiVza6BU77xyF66wqJp06SrjCUrqfRMMFlF3EljX0pVcK0h3iVhxSeeRBJQZZmoYfO9St5vf3Vq7KtBPpt0TBDqZb5FJ5zVIsQcDYrq55MAHZxTda4VVVAO65iODGIVbAhjwMgifT5VKb9PQYaAEEslrQy/l6ZxL7Niv51l49kS5MsgWK3GWfLtHX9j15UUTEyT4CMWFB53sxFU45rDc8PiVBjlb2GkFvKFQcB/xb1Sg1HdEa4rt8JKIpgS/UOPEWn0wjzY+aawcrglLqcCgT8xiQEdFn9sF9mJCjq3y75/PiyIYupH2DGXZeJHWAKiw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:57:34.3779
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: edfc40d1-d26c-4960-e005-08df64d160cd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR10MB7589
X-Proofpoint-ORIG-GUID: 8ewSzdh0uB6-j3ZhTaApMzheuPxrg3mO
X-Proofpoint-GUID: 8ewSzdh0uB6-j3ZhTaApMzheuPxrg3mO
X-Authority-Analysis: v=2.4 cv=FKiOVOos c=1 sm=1 tr=0 ts=6b3240a2 cx=c_pps
 a=bo0f5OQ5EW/jR9k4kEC/jg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=AaOIfPvHkMQY4tXpMe4A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX+Y2ZdzyO2xHV
 RhxdhYMJ1zBp3ppzCSo3xPdqCIbHNP9Os+RjV8dpb2hgfFQHEq9JqV3hIffh4nlr0n2emuye7QW
 BqqyZBNjvwzfLSWF6ASS0NMzuufmWR2Wdf/bssTpjMfDANdOEjpWLyD7EDN3XIrPlwpJX30JMAF
 168oRTa0E6vQds8iFQVeMhf4a+2X6a6G5HNGnagwNkczj20iqYXpbMURqSjhVgdVmqRbSfLBX82
 ldE8yy5koSCtNTHiQb32ftmkhJvmvtZ4ze3v6k7UxsfRBL7hAuMAFcpUOSBhsruRegse3dqAJpx
 CSinO9c5mUWSyLPe5eJGzbIhMW0QEktEqL3IR9RKI/k889L0+Y8gYrvWCl+8mdDT7GVYqCQw0Js
 2ofC1chv5ytxVGyOE5iuElOCwK7DBOeVsH1pEa2qhVfotZVMRBDpiiAmfyEtL97PnFacZRP7FwQ
 lDyWBvTjqvA4MmZCZrA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX4IPMobZV8wSC
 lDj2y1YKoSEABMm5vSMgC6R/EoW7oc0cb0NlhxGHQ95ry1w6Vpsh/Q/lF9ySaJckAgZGRz7BISg
 kVnda56PTRpTfC1TlPnvs/DUHr09bqA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 phishscore=0 malwarescore=0
 clxscore=1015 spamscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

The SA2UL engine is a DMA master, so any memory it accesses must either
be allocated coherent or be explicitly synced with the CPU cache around
each access.

The security context buffer is currently allocated from a DMA pool via
dma_pool_alloc(), which assumes coherent memory, which is untrue at a
bus level for many of our SoCs. This causes any fetch issues from SA2UL
to end up getting some stale or unsynced data, causing failures for any
crypto operations.

To remove this, allocate the security context from a kmalloc-backed
mempool instead. Since this memory is now ordinary cacheable kernel
memory, explicitly call dma_map_single()/dma_unmap_single() for
DMA-related operations.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 36 +++++++++++++++++++++++++-----------
 drivers/crypto/sa2ul.h |  2 +-
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 4be2c5339f35..929de357a9f9 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -13,6 +13,7 @@
 #include <linux/dmaengine.h>
 #include <linux/dmapool.h>
 #include <linux/kernel.h>
+#include <linux/mempool.h>
 #include <linux/module.h>
 #include <linux/unaligned.h>
 #include <linux/of.h>
@@ -627,12 +628,16 @@ int sa_init_sc(struct sa_ctx_info *ctx, const struct sa_match_data *match_data,
 	       const u8 *auth_key, unsigned int auth_key_sz,
 	       struct algo_data *ad, u8 enc, u32 *swinfo)
 {
+	struct sa_crypto_data *data = dev_get_drvdata(sa_k3_dev);
+	struct device *dev = &data->pdev->dev;
+
 	int enc_sc_offset = 0;
 	int auth_sc_offset = 0;
 	u8 *sc_buf = ctx->sc;
 	u16 sc_id = ctx->sc_id;
 	u8 first_engine = 0;
 
+	dma_sync_single_for_cpu(dev, ctx->sc_phys, SA_CTX_MAX_SZ, DMA_BIDIRECTIONAL);
 	memzero_explicit(sc_buf, SA_CTX_MAX_SZ);
 
 	if (ad->auth_eng.eng_id) {
@@ -680,11 +685,13 @@ int sa_init_sc(struct sa_ctx_info *ctx, const struct sa_match_data *match_data,
 	/* swizzle the security context */
 	sa_swiz_128(sc_buf, SA_CTX_MAX_SZ);
 
+	sa_dump_sc(sc_buf, ctx->sc_phys);
+
+	dma_sync_single_for_device(dev, ctx->sc_phys, SA_CTX_MAX_SZ, DMA_BIDIRECTIONAL);
+
 	sa_set_swinfo(first_engine, ctx->sc_id, ctx->sc_phys, 1, 0,
 		      SA_SW_INFO_FLAG_EVICT, roundup(ad->hash_size, 8), swinfo);
 
-	sa_dump_sc(sc_buf, ctx->sc_phys);
-
 	return 0;
 }
 
@@ -692,6 +699,7 @@ int sa_init_sc(struct sa_ctx_info *ctx, const struct sa_match_data *match_data,
 static void sa_free_ctx_info(struct sa_ctx_info *ctx,
 			     struct sa_crypto_data *data)
 {
+	struct device *dev = &data->pdev->dev;
 	unsigned long bn;
 
 	bn = ctx->sc_id;
@@ -701,8 +709,9 @@ static void sa_free_ctx_info(struct sa_ctx_info *ctx,
 	spin_unlock(&data->scid_lock);
 
 	if (ctx->sc) {
+		dma_unmap_single(dev, ctx->sc_phys, SA_CTX_MAX_SZ, DMA_BIDIRECTIONAL);
 		memzero_explicit(ctx->sc, SA_CTX_MAX_SZ);
-		dma_pool_free(data->sc_pool, ctx->sc, ctx->sc_phys);
+		mempool_free(ctx->sc, data->sc_pool);
 		ctx->sc = NULL;
 	}
 }
@@ -711,7 +720,8 @@ static int sa_init_ctx_info(struct sa_ctx_info *ctx,
 			    struct sa_crypto_data *data)
 {
 	unsigned long bn;
-	int err;
+	int err = 0;
+	struct device *dev = &data->pdev->dev;
 
 	spin_lock(&data->scid_lock);
 	bn = find_first_zero_bit(data->ctx_bm, SA_MAX_NUM_CTX);
@@ -724,10 +734,15 @@ static int sa_init_ctx_info(struct sa_ctx_info *ctx,
 	spin_unlock(&data->scid_lock);
 
 	ctx->sc_id = (u16)bn;
+	ctx->sc_phys = 0;
 
-	ctx->sc = dma_pool_alloc(data->sc_pool, GFP_KERNEL, &ctx->sc_phys);
-	if (!ctx->sc) {
-		dev_err(&data->pdev->dev, "Failed to allocate SC memory\n");
+	ctx->sc = mempool_alloc(data->sc_pool, GFP_KERNEL);
+
+	ctx->sc_phys = dma_map_single(dev, ctx->sc, SA_CTX_MAX_SZ, DMA_BIDIRECTIONAL);
+	if (dma_mapping_error(dev, ctx->sc_phys)) {
+		dev_err(dev, "Failed to map SC DMA\n");
+		mempool_free(ctx->sc, data->sc_pool);
+		ctx->sc = NULL;
 		err = -ENOMEM;
 		goto scid_rollback;
 	}
@@ -2122,8 +2137,7 @@ static int sa_init_mem(struct sa_crypto_data *dev_data)
 {
 	struct device *dev = &dev_data->pdev->dev;
 	/* Setup dma pool for security context buffers */
-	dev_data->sc_pool = dma_pool_create("keystone-sc", dev,
-					    SA_CTX_MAX_SZ, 64, 0);
+	dev_data->sc_pool = mempool_create_kmalloc_pool(64, SA_CTX_MAX_SZ);
 	if (!dev_data->sc_pool) {
 		dev_err(dev, "Failed to create dma pool");
 		return -ENOMEM;
@@ -2317,7 +2331,7 @@ static int sa_ul_probe(struct platform_device *pdev)
 	dma_release_channel(dev_data->dma_tx);
 
 destroy_dma_pool:
-	dma_pool_destroy(dev_data->sc_pool);
+	mempool_destroy(dev_data->sc_pool);
 
 disable_pm:
 	pm_runtime_put_sync(dev);
@@ -2338,7 +2352,7 @@ static void sa_ul_remove(struct platform_device *pdev)
 	dma_release_channel(dev_data->dma_rx1);
 	dma_release_channel(dev_data->dma_tx);
 
-	dma_pool_destroy(dev_data->sc_pool);
+	mempool_destroy(dev_data->sc_pool);
 
 	platform_set_drvdata(pdev, NULL);
 
diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index 55efe63a13bb..869e43dadce7 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -162,7 +162,7 @@ struct sa_match_data;
 struct sa_crypto_data {
 	const struct sa_match_data *match_data;
 	struct platform_device	*pdev;
-	struct dma_pool		*sc_pool;
+	mempool_t		*sc_pool;
 	struct device *dev;
 	spinlock_t	scid_lock; /* lock for SC-ID allocation */
 	/* Security context data */

-- 
2.43.0

