Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455457;
	b=dFUdNCDR5XltK9mulRVHizpfBU7SJZnSiT8m/j+jR3Kq1N3UgX9waOg33PG6pRz2ZHYj
	 xLdlgY9kwPw07YfZ4jaiV+QhcUWcTrSfmTw15TjPUWEmesOuvSMFzV3nugZqj5VGFboBt
	 y3StqYMMqt1t0/p6fDQvn4a8Irzu6j+GDS3PGsl3Ao0hKaqlvVGjvCwqfd4fuZ+uqblTl
	 zls2curDiIM9JojUYlsADu2ut695eOF/ENeClDEc980WBT0RqyS2oc/fSaWMR7Y4P4ltd
	 1CPa4a0whf5JMC0Q/74aSyhTXwcirgvfCo3Awhxys1uvSdGHRP7DFcoEb5nSbbsWzCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455457;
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
	bh=V+SmbF8EZ54GL5Up7LD6ACIHWYQIH6JBU9wbyoinSFQ=;
	b=sIbTES+zLSO5vAsc3ublFTqjLr7HNyclsGWqfmoPmyTbkVS6r9I2cSYb8p0RBYbuImGg
	 k1RRSpxXTAp95hWTF2DnlvlrwBmFMDMEmrjwJ4zjsE5vfTtfEQwcvveWP4BOdlgDrtK/1
	 G+VuYQH0yfAROxpQ4zT/ycGF1q/L6/cT3QLX5oqbej9hxC7IkKXBFM/oiEgVjJTGpJqGH
	 2VwCI9j0Y3SxUWXrONm+d7mKdHhCNYdtY+nAyRQe2bnkalzFoPfUKEfslS+LS+DO0FikG
	 b/v/3Xc4k2Emj8y3qtkcsVKjuyGR2mAa56GV15etB772cSRJqSPcEag1cPsX4+4iESQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=b0FtAGtS;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MLRa4wS4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EA2606A31F;
	Mon, 28 Dec 2026 10:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98EA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=b0FtAGtS;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MLRa4wS4
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oVt84054457;
	Mon, 28 Dec 2026 04:57:34 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=V+SmbF8EZ54GL5Up7LD6ACIHWYQIH6JBU9wbyoinS
	FQ=; b=b0FtAGtSwm5CbCjBDAAZ2v2iNO9snKFFVMZfFNFlgheNE7TI7/9dlhUiH
	gQvKxlv+bBnkvVe2XvSLAK9O/yBMP7U+825tEzJl1R3PzIUYmKlZtJNhn0R0uiWi
	2f+ou8RXD0EHeiPe2zn1Oe1gM1lrCHGkWWhzi1dvGw9NkTqU5ZyeQqqkrlUWbC4k
	BPzRotVVOg+fdDNu6hzAIIrSPFU/++moxTXy0D+8T1GZP7awUaJ1TW1n4sUZ9GMk
	GDDNME4XIqiDpHmjj6pXXkNNZvhdz382NCR0+Lkf/a6r13V6VQCauszKW5geSkUt
	TqbEC78hLfujyZ/d52Jnwzr5K6j4w==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010026.outbound.protection.outlook.com [40.93.198.26])
	by m0384305.ppops.net (PPS) with ESMTPS id 4ju0dsceyv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:57:33 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BwpxIA39Zky3a1rYIhFHSXELOneF3JDbxENOnngc0GkbB1G4DSrxS15Ds7M1qN8lyjo0NP15gK3F77j47Hmgx+pB1z2/GzxsIwfSn4l2YfvRlM3pJ64/791prd5uenBs3vZLKrvhFgP01XozRNoZJPv0cWLxTu41Sc8kbCHmPtcT5ILxJN1EnBY+k2tbbbIGRKW1fBEdWTyK0nVCShLgRA5oZ9zfGGj0Z4fxonUGrI/EoRw6vqcI72jAHbt4UeVcQhLecZWuAmOhldphCV0F9OY14UES8+OYm7Iawi01+oAYcq4opdEdLT5H8G85q7LcVCwa4D0IHQl6oP7Uvg3Tww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V+SmbF8EZ54GL5Up7LD6ACIHWYQIH6JBU9wbyoinSFQ=;
 b=i9RTxR06Sjo6eszYkQW28ikh//8aYY2BU/5IezWGvq0PQ2xADhTatDbm7PgOjS6oB54cgS6Vqic/kRJVfp0CrAA7SLRlfZeXWcEp2Fy3Ge/1WkhZXmYGNO4w3FDFl4Mz2ZxoXiwXDcoG1OEnqBJEK6+YJdMlZMxaO6IbNwPXsEhJBO0c77edpaCL88YN2cWP9E+5/Zewy27v8v2hz5nYHNnwSfVox56DL57ToCXpjdj+Dcd0D0iu47xJMZbjIr0+VKc2S0/r5fCym5gQl+lZ4MNKTRC7G/nzS6ISCoY1o/j4Lr+31Jbltthh6qZ8vm8D7J4AMlt/ImUYtgUY0SsaPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V+SmbF8EZ54GL5Up7LD6ACIHWYQIH6JBU9wbyoinSFQ=;
 b=MLRa4wS4L8UmdyhNCA36hS5lN067W6r0zEKeYe9nTCsKArZPuOY0NWJR1YEIzHhpd9QLsAOLt85uATJ2V92uBL99c1e4QNIZsqW1s+kQwHGULZuQun2NZKZfB24v923f9rnIfuXEBv7R08vq/lD2mflj19NwXDW98GAVV2WfCZ0=
Received: from MW4PR03CA0281.namprd03.prod.outlook.com (2603:10b6:303:b5::16)
 by SN4PR10MB5606.namprd10.prod.outlook.com (2603:10b6:806:209::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:57:30 +0000
Received: from EA8PEPF00000007.namprd05.prod.outlook.com
 (2603:10b6:303:b5:cafe::1) by MW4PR03CA0281.outlook.office365.com
 (2603:10b6:303:b5::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:57:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 EA8PEPF00000007.mail.protection.outlook.com (10.167.249.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:57:29 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:57 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:57 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:57 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVj2787198;
	Mon, 28 Dec 2026 04:56:54 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:53 +0530
Subject: [PATCH v3 22/25] crypto: sa2ul - use synchronous fallbacks and
 fixed request sizes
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-22-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=14669;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=U/xIS7HNQMRMow6wRYkxEAdJW6EgaB7jrubqYNxV0CE=;
 b=dfAXLutlftXBIV2QbAC+Lk+YpSsDw5SrfS1cFpCJYT1qLk/MUT10b3B6749MIcEc7UTU7Gc/6
 Ky0RI/g1exaAvF5QNClBcUUxC0WlWAIbZUBaj0C694lB7TFlzjFvkXT
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000007:EE_|SN4PR10MB5606:EE_
X-MS-Office365-Filtering-Correlation-Id: 13f1ca06-e9fa-46ae-5a86-08df64d15dcc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|261223233116899003|82310400026|18002099003|22082099003|10067099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261102130727099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	+0Zl0cBLA81t1YU2QwaPh4BSklN1A6MFJIdZY2arNbR+P89fDKWK6HGjAQ/lTo8tReWYqovlfWoYXG77yyvKgRgOxm8ktTEWUYRiaSWNBXetJFKbwd0LtKtWWmpIh9SDHaKu5VBCQ9CrPSg7LzxSwblxMZR+llhcdMkcD3z0BORYJglWfoeU/uzZ2c+b6+6XqiWbLKMpadAlJp7KhWu5Q8RlVldNVeDrP6smGWRh2nNnZD4vBNrQBLvSJIb2BV3qT7kxfY5oUGGJ8LFaHavnYnRNziWGjbGnUgQjr8AtbFUBC7yPu+z1Sc73YPfn1OPUrK63UtWxxvZnYcfbfSw33XgPAgGaVAUiSNfLqGlLwO8xCyLbMshnYQ1kZgBvHip5dxJb7XZDfyylra8w7mIMdkvI6LR9j0JoHTUiyLaGB/yHoDo3ZYbYL/Ua563JwydlTrlNrAfD6veIil7j3UkYhHx/styEZe60GMXAy7GfGTQ/2aCFmA30mGDcg0xZciYWMNT3quDJx//ZA3+fSPbcfMLR5Z3y3VPCsYtqmb1ImNMkY+RnXs7UkIuqrg7/oWLZFomvK7xNBGyAxH9DRdkRiITAkfnCnmLCjqyljl7w447+iE42bM29x9H+5VwzwFf0uLGBq0n/ccopGBeMNvFzCmsEJ/xu+JjWw6pd7JByj4LLO5JH4o6nfV6MaxQmYb2ggjdwYgHNWXuoSXnXjPKlVA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:sk;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(261223233116899003)(82310400026)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102130727099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zHenDQsbkNX8AeXydzzlFwnXN2xUshgysUIJwu3R+qs9OlKAv6gtHJtL4eIFpS0mMTxVFY9EJAm7oCbT5qlBSwJdhEW9gy55pCmygMd5YQZYC2Ww+7jdElxl7itUdaAf2BcmcqO9g2e3EanX1WG4KGzF/RGe1OclX2wlsD1+iAEUONBtPE9IQs9DqzF/j6whjUO5+r1OocgwBlDde0AvkZCEbd3e+v1azKe2I9oTBLqwm+WWuz4miiYaZtyXUvj2xI20hdeHqvZ+wYn/NluvT+V8bjSaXEGo4Op1UyCl31ypoZX93G/OGlaJHeT696m0QGiq46yrxfYqqxWiNtiexn/4kVccu68+oID0KipCrooKCtA2ayUXamLLAQvtpXNPumKBcj7x/m2cuQwlnqPFXKiDbMlAAg5Mjn5D4181r5DavyRiWMKix7Hs9IeonFnb
X-Exchange-RoutingPolicyChecked:
	nSDl2taAmyxlCzaTzxYRwykUbmQx0pHRU2/TsFBwzw77I98rpgoRpJwSTUnPpG9j6Gti+772ld4Pg0jr9934U2msmMM3vsR2As+IMQgqKR7HBmC0vM2vqeggSvKp600yxAxGe5VcihZIfPR9ygYf74MEKL9fTxedc30OPVDBRKM5fXw/9ljh6VQfjt2euTvHUaqq3Y6WvUJsX4OQQXqtIpMtzwQiVta036yJ9E3X63gaMRVHbNqFXtmnfuQoDMydh734TJyCqluezwzNwQ4UwolyrLojWOFtYO94dyOXkwVXWwqN/Znw/YvE9ZrcpVoZ1b6JSIWI6ctDxnqHYrxiOA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:57:29.3176
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 13f1ca06-e9fa-46ae-5a86-08df64d15dcc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000007.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB5606
X-Proofpoint-ORIG-GUID: _t4_WnpSYhDH0M0z59_bLjeGz7qROWHk
X-Proofpoint-GUID: _t4_WnpSYhDH0M0z59_bLjeGz7qROWHk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX/fy/WqZdIZ6i
 ucwgECylmBB4yUpy3iviiCi74gIoaJaLDp/YXIyn8zBtMvRW08qTRWgGfyB08srqkQZOR5rt4+R
 kmwR6mloOh2mTruzsV3QPmamAqGicD4=
X-Authority-Analysis: v=2.4 cv=JcEpPkKV c=1 sm=1 tr=0 ts=6b32409e cx=c_pps
 a=Ygqo7cOtIQGOrOEccxCoSQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=nRq_4veAmY2V1hAKaIIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5ydnz9uq+B7t
 l8livkbfGcVFwFdjvtaAvQZfux4QkHTekiTqNPjY/JapJ8q7GT1oFfnsw2eaMZuS/l7ln54m69n
 FQdovPyJvcoc3Xk0GdfUq/FZ8YVqdMnJeZvIivZGcyiPTqNnPPrJdmEgRjeqTkJ/aecuhY8lEJ+
 PKiceCPcn36ySXFHVIifBLTSEWWRd4t2zMlcY4SbcyC1Xql6E6vxQxHbS8XPnwN+YEw78lPz5d2
 504QwV9iiS2Ze1N26ObUQlYA91tEwHkqbBP9Oi0HxgqOniybTHYmgVSN9kLDbseYV2pbyascTny
 wbE2uOPgfoexn2cKusPrCQGh3Z493pIBhyd5hgwufCfEqX30mZx228UncRIL0P/XWCMPiMJhEEk
 fNkL4iTb3CQBOHpR8yr8FGK4olcoL3gqRnrcoqGJIpv4Q6wSGoPWTVq4fCwnmbxmCqaypGuTtq1
 mDj3F7NJBCaPUrLjrFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

To move away from crypto_*_set_reqsize(), use synchronous skcipher
fallbacks with stack requests to avoid reserving fallback storage in
each hardware request.

On arm64, native HMAC authenc requests need 448 bytes for SHA1 and 488
bytes for SHA256, exceeding crypto_alloc_sync_aead()'s 384-byte limit.
Since the sa2ul driver registers these authenc requests, keep ordinary
AEAD fallbacks with dynamically sized request storage.

For the other requests, start using cra_reqsize, keeping its embedded
fallback request for incremental hashing.

Also, while at it, switch hash transform callbacks to init_tfm and
exit_tfm.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 129 ++++++++++++++++++++++++-------------------------
 drivers/crypto/sa2ul.h |   2 +-
 2 files changed, 64 insertions(+), 67 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 929de357a9f9..0867b53de49c 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -758,7 +758,7 @@ static int sa_init_ctx_info(struct sa_ctx_info *ctx,
 	return err;
 }
 
-static void sa_cipher_cra_exit(struct crypto_skcipher *tfm)
+static void sa_cipher_exit_tfm(struct crypto_skcipher *tfm)
 {
 	struct sa_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
 	struct sa_crypto_data *data = dev_get_drvdata(sa_k3_dev);
@@ -770,15 +770,15 @@ static void sa_cipher_cra_exit(struct crypto_skcipher *tfm)
 	sa_free_ctx_info(&ctx->enc, data);
 	sa_free_ctx_info(&ctx->dec, data);
 
-	crypto_free_skcipher(ctx->fallback.skcipher);
+	crypto_free_sync_skcipher(ctx->fallback.skcipher);
 }
 
-static int sa_cipher_cra_init(struct crypto_skcipher *tfm)
+static int sa_cipher_init_tfm(struct crypto_skcipher *tfm)
 {
 	struct sa_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
 	struct sa_crypto_data *data = dev_get_drvdata(sa_k3_dev);
 	const char *name = crypto_tfm_alg_name(&tfm->base);
-	struct crypto_skcipher *child;
+	struct crypto_sync_skcipher *child;
 	int ret;
 
 	memzero_explicit(ctx, sizeof(*ctx));
@@ -791,7 +791,7 @@ static int sa_cipher_cra_init(struct crypto_skcipher *tfm)
 	if (ret)
 		goto ctx_dec_err;
 
-	child = crypto_alloc_skcipher(name, 0, CRYPTO_ALG_NEED_FALLBACK);
+	child = crypto_alloc_sync_skcipher(name, 0, CRYPTO_ALG_NEED_FALLBACK);
 	if (IS_ERR(child)) {
 		dev_err(sa_k3_dev, "Error allocating fallback algo %s\n", name);
 		ret = PTR_ERR(child);
@@ -799,8 +799,6 @@ static int sa_cipher_cra_init(struct crypto_skcipher *tfm)
 	}
 
 	ctx->fallback.skcipher = child;
-	crypto_skcipher_set_reqsize(tfm, crypto_skcipher_reqsize(child) +
-					 sizeof(struct skcipher_request));
 
 	dev_dbg(sa_k3_dev, "%s(0x%p) sc-ids(0x%x(%pad), 0x%x(%pad))\n",
 		__func__, tfm, ctx->enc.sc_id, &ctx->enc.sc_phys,
@@ -817,7 +815,7 @@ static int sa_cipher_setkey(struct crypto_skcipher *tfm, const u8 *key,
 			    unsigned int keylen, struct algo_data *ad)
 {
 	struct sa_tfm_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct crypto_skcipher *child = ctx->fallback.skcipher;
+	struct crypto_sync_skcipher *child = ctx->fallback.skcipher;
 	int cmdl_len;
 	struct sa_cmdl_cfg cfg;
 	int ret;
@@ -833,10 +831,10 @@ static int sa_cipher_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	cfg.enc_eng_id = ad->enc_eng.eng_id;
 	cfg.iv_size = crypto_skcipher_ivsize(tfm);
 
-	crypto_skcipher_clear_flags(child, CRYPTO_TFM_REQ_MASK);
-	crypto_skcipher_set_flags(child, tfm->base.crt_flags &
+	crypto_sync_skcipher_clear_flags(child, CRYPTO_TFM_REQ_MASK);
+	crypto_sync_skcipher_set_flags(child, tfm->base.crt_flags &
 					 CRYPTO_TFM_REQ_MASK);
-	ret = crypto_skcipher_setkey(child, key, keylen);
+	ret = crypto_sync_skcipher_setkey(child, key, keylen);
 	if (ret)
 		return ret;
 
@@ -1242,18 +1240,16 @@ static int sa_cipher_run(struct skcipher_request *req, u8 *iv, int enc)
 	if (!req->cryptlen || req->cryptlen > SA_MAX_DATA_SZ ||
 	    (req->cryptlen >= SA_UNSAFE_DATA_SZ_MIN &&
 	     req->cryptlen <= SA_UNSAFE_DATA_SZ_MAX)) {
-		struct skcipher_request *subreq = skcipher_request_ctx(req);
+		SYNC_SKCIPHER_REQUEST_ON_STACK(subreq, ctx->fallback.skcipher);
+		int ret;
 
-		skcipher_request_set_tfm(subreq, ctx->fallback.skcipher);
-		skcipher_request_set_callback(subreq, req->base.flags,
-					      req->base.complete,
-					      req->base.data);
+		skcipher_request_set_callback(subreq, req->base.flags, NULL, NULL);
 		skcipher_request_set_crypt(subreq, req->src, req->dst,
 					   req->cryptlen, req->iv);
-		if (enc)
-			return crypto_skcipher_encrypt(subreq);
-		else
-			return crypto_skcipher_decrypt(subreq);
+		ret = enc ? crypto_skcipher_encrypt(subreq) :
+			    crypto_skcipher_decrypt(subreq);
+		skcipher_request_zero(subreq);
+		return ret;
 	}
 
 	sa_req.size = req->cryptlen;
@@ -1384,9 +1380,9 @@ static int sa_sha_setup(struct sa_tfm_ctx *ctx, struct  algo_data *ad)
 	return -EINVAL;
 }
 
-static int sa_sha_cra_init_alg(struct crypto_tfm *tfm, const char *alg_base)
+static int sa_sha_init_tfm(struct crypto_ahash *tfm, const char *alg_base)
 {
-	struct sa_tfm_ctx *ctx = crypto_tfm_ctx(tfm);
+	struct sa_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	struct sa_crypto_data *data = dev_get_drvdata(sa_k3_dev);
 	int ret;
 
@@ -1413,10 +1409,6 @@ static int sa_sha_cra_init_alg(struct crypto_tfm *tfm, const char *alg_base)
 		__func__, tfm, ctx->enc.sc_id, &ctx->enc.sc_phys,
 		ctx->dec.sc_id, &ctx->dec.sc_phys);
 
-	crypto_ahash_set_reqsize(__crypto_ahash_cast(tfm),
-				 sizeof(struct sa_sha_req_ctx) +
-				 crypto_ahash_reqsize(ctx->fallback.ahash));
-
 	return 0;
 
 err_free_ctx:
@@ -1424,9 +1416,9 @@ static int sa_sha_cra_init_alg(struct crypto_tfm *tfm, const char *alg_base)
 	return ret;
 }
 
-static void sa_sha_cra_exit(struct crypto_tfm *tfm)
+static void sa_sha_exit_tfm(struct crypto_ahash *tfm)
 {
-	struct sa_tfm_ctx *ctx = crypto_tfm_ctx(tfm);
+	struct sa_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	struct sa_crypto_data *data = dev_get_drvdata(sa_k3_dev);
 
 	dev_dbg(sa_k3_dev, "%s(0x%p) sc-ids(0x%x(%pad), 0x%x(%pad))\n",
@@ -1435,8 +1427,7 @@ static void sa_sha_cra_exit(struct crypto_tfm *tfm)
 
 	crypto_free_ahash(ctx->fallback.ahash);
 
-	if (crypto_tfm_alg_type(tfm) == CRYPTO_ALG_TYPE_AHASH)
-		sa_free_ctx_info(&ctx->enc, data);
+	sa_free_ctx_info(&ctx->enc, data);
 }
 
 static int sa_sha_init(struct ahash_request *req)
@@ -1507,13 +1498,13 @@ static int sa_sha_export(struct ahash_request *req, void *out)
 	return crypto_ahash_export(subreq, out);
 }
 
-static int sa_sha1_cra_init(struct crypto_tfm *tfm)
+static int sa_sha1_init_tfm(struct crypto_ahash *tfm)
 {
 	struct algo_data ad = { 0 };
-	struct sa_tfm_ctx *ctx = crypto_tfm_ctx(tfm);
+	struct sa_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	int ret = 0;
 
-	ret = sa_sha_cra_init_alg(tfm, "sha1");
+	ret = sa_sha_init_tfm(tfm, "sha1");
 	if (ret)
 		return ret;
 
@@ -1522,18 +1513,18 @@ static int sa_sha1_cra_init(struct crypto_tfm *tfm)
 
 	ret = sa_sha_setup(ctx, &ad);
 	if (ret)
-		sa_sha_cra_exit(tfm);
+		sa_sha_exit_tfm(tfm);
 
 	return ret;
 }
 
-static int sa_sha256_cra_init(struct crypto_tfm *tfm)
+static int sa_sha256_init_tfm(struct crypto_ahash *tfm)
 {
 	struct algo_data ad = { 0 };
-	struct sa_tfm_ctx *ctx = crypto_tfm_ctx(tfm);
+	struct sa_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	int ret = 0;
 
-	ret = sa_sha_cra_init_alg(tfm, "sha256");
+	ret = sa_sha_init_tfm(tfm, "sha256");
 	if (ret)
 		return ret;
 
@@ -1542,18 +1533,18 @@ static int sa_sha256_cra_init(struct crypto_tfm *tfm)
 
 	ret = sa_sha_setup(ctx, &ad);
 	if (ret)
-		sa_sha_cra_exit(tfm);
+		sa_sha_exit_tfm(tfm);
 
 	return ret;
 }
 
-static int sa_sha512_cra_init(struct crypto_tfm *tfm)
+static int sa_sha512_init_tfm(struct crypto_ahash *tfm)
 {
 	struct algo_data ad = { 0 };
-	struct sa_tfm_ctx *ctx = crypto_tfm_ctx(tfm);
+	struct sa_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	int ret = 0;
 
-	ret = sa_sha_cra_init_alg(tfm, "sha512");
+	ret = sa_sha_init_tfm(tfm, "sha512");
 	if (ret)
 		return ret;
 
@@ -1562,7 +1553,7 @@ static int sa_sha512_cra_init(struct crypto_tfm *tfm)
 
 	ret = sa_sha_setup(ctx, &ad);
 	if (ret)
-		sa_sha_cra_exit(tfm);
+		sa_sha_exit_tfm(tfm);
 
 	return ret;
 }
@@ -1610,7 +1601,7 @@ static void sa_aead_dma_in_callback(void *data,
 	aead_request_complete(req, err);
 }
 
-static int sa_cra_init_aead(struct crypto_aead *tfm, const char *fallback)
+static int sa_aead_init_tfm(struct crypto_aead *tfm, const char *fallback)
 {
 	struct sa_tfm_ctx *ctx = crypto_aead_ctx(tfm);
 	struct sa_crypto_data *data = dev_get_drvdata(sa_k3_dev);
@@ -1652,17 +1643,17 @@ static int sa_cra_init_aead(struct crypto_aead *tfm, const char *fallback)
 	return ret;
 }
 
-static int sa_cra_init_aead_sha1(struct crypto_aead *tfm)
+static int sa_aead_sha1_init_tfm(struct crypto_aead *tfm)
 {
-	return sa_cra_init_aead(tfm, "authenc(hmac(sha1),cbc(aes))");
+	return sa_aead_init_tfm(tfm, "authenc(hmac(sha1),cbc(aes))");
 }
 
-static int sa_cra_init_aead_sha256(struct crypto_aead *tfm)
+static int sa_aead_sha256_init_tfm(struct crypto_aead *tfm)
 {
-	return sa_cra_init_aead(tfm, "authenc(hmac(sha256),cbc(aes))");
+	return sa_aead_init_tfm(tfm, "authenc(hmac(sha256),cbc(aes))");
 }
 
-static void sa_exit_tfm_aead(struct crypto_aead *tfm)
+static void sa_aead_exit_tfm(struct crypto_aead *tfm)
 {
 	struct sa_tfm_ctx *ctx = crypto_aead_ctx(tfm);
 	struct sa_crypto_data *data = dev_get_drvdata(sa_k3_dev);
@@ -1853,8 +1844,8 @@ static struct sa_alg_tmpl sa_algs[] = {
 			.base.cra_blocksize	= AES_BLOCK_SIZE,
 			.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
 			.base.cra_module	= THIS_MODULE,
-			.init			= sa_cipher_cra_init,
-			.exit			= sa_cipher_cra_exit,
+			.init			= sa_cipher_init_tfm,
+			.exit			= sa_cipher_exit_tfm,
 			.min_keysize		= AES_MIN_KEY_SIZE,
 			.max_keysize		= AES_MAX_KEY_SIZE,
 			.ivsize			= AES_BLOCK_SIZE,
@@ -1876,8 +1867,8 @@ static struct sa_alg_tmpl sa_algs[] = {
 			.base.cra_blocksize	= AES_BLOCK_SIZE,
 			.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
 			.base.cra_module	= THIS_MODULE,
-			.init			= sa_cipher_cra_init,
-			.exit			= sa_cipher_cra_exit,
+			.init			= sa_cipher_init_tfm,
+			.exit			= sa_cipher_exit_tfm,
 			.min_keysize		= AES_MIN_KEY_SIZE,
 			.max_keysize		= AES_MAX_KEY_SIZE,
 			.setkey			= sa_aes_ecb_setkey,
@@ -1898,8 +1889,8 @@ static struct sa_alg_tmpl sa_algs[] = {
 			.base.cra_blocksize	= DES_BLOCK_SIZE,
 			.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
 			.base.cra_module	= THIS_MODULE,
-			.init			= sa_cipher_cra_init,
-			.exit			= sa_cipher_cra_exit,
+			.init			= sa_cipher_init_tfm,
+			.exit			= sa_cipher_exit_tfm,
 			.min_keysize		= 3 * DES_KEY_SIZE,
 			.max_keysize		= 3 * DES_KEY_SIZE,
 			.ivsize			= DES_BLOCK_SIZE,
@@ -1921,8 +1912,8 @@ static struct sa_alg_tmpl sa_algs[] = {
 			.base.cra_blocksize	= DES_BLOCK_SIZE,
 			.base.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
 			.base.cra_module	= THIS_MODULE,
-			.init			= sa_cipher_cra_init,
-			.exit			= sa_cipher_cra_exit,
+			.init			= sa_cipher_init_tfm,
+			.exit			= sa_cipher_exit_tfm,
 			.min_keysize		= 3 * DES_KEY_SIZE,
 			.max_keysize		= 3 * DES_KEY_SIZE,
 			.setkey			= sa_3des_ecb_setkey,
@@ -1943,13 +1934,15 @@ static struct sa_alg_tmpl sa_algs[] = {
 						  CRYPTO_ALG_NEED_FALLBACK,
 				.cra_blocksize	= SHA1_BLOCK_SIZE,
 				.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
+				.cra_reqsize	= sizeof(struct sa_sha_req_ctx) +
+						  MAX_SYNC_HASH_REQSIZE,
 				.cra_module	= THIS_MODULE,
-				.cra_init	= sa_sha1_cra_init,
-				.cra_exit	= sa_sha_cra_exit,
 			},
 			.halg.digestsize	= SHA1_DIGEST_SIZE,
 			.halg.statesize		= sizeof(struct sa_sha_req_ctx) +
 						  sizeof(struct sha1_state),
+			.init_tfm		= sa_sha1_init_tfm,
+			.exit_tfm		= sa_sha_exit_tfm,
 			.init			= sa_sha_init,
 			.update			= sa_sha_update,
 			.final			= sa_sha_final,
@@ -1972,13 +1965,15 @@ static struct sa_alg_tmpl sa_algs[] = {
 						  CRYPTO_ALG_NEED_FALLBACK,
 				.cra_blocksize	= SHA256_BLOCK_SIZE,
 				.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
+				.cra_reqsize	= sizeof(struct sa_sha_req_ctx) +
+						  MAX_SYNC_HASH_REQSIZE,
 				.cra_module	= THIS_MODULE,
-				.cra_init	= sa_sha256_cra_init,
-				.cra_exit	= sa_sha_cra_exit,
 			},
 			.halg.digestsize	= SHA256_DIGEST_SIZE,
 			.halg.statesize		= sizeof(struct sa_sha_req_ctx) +
 						  sizeof(struct sha256_state),
+			.init_tfm		= sa_sha256_init_tfm,
+			.exit_tfm		= sa_sha_exit_tfm,
 			.init			= sa_sha_init,
 			.update			= sa_sha_update,
 			.final			= sa_sha_final,
@@ -2001,13 +1996,15 @@ static struct sa_alg_tmpl sa_algs[] = {
 						  CRYPTO_ALG_NEED_FALLBACK,
 				.cra_blocksize	= SHA512_BLOCK_SIZE,
 				.cra_ctxsize	= sizeof(struct sa_tfm_ctx),
+				.cra_reqsize	= sizeof(struct sa_sha_req_ctx) +
+						  MAX_SYNC_HASH_REQSIZE,
 				.cra_module	= THIS_MODULE,
-				.cra_init	= sa_sha512_cra_init,
-				.cra_exit	= sa_sha_cra_exit,
 			},
 			.halg.digestsize	= SHA512_DIGEST_SIZE,
 			.halg.statesize		= sizeof(struct sa_sha_req_ctx) +
 						  sizeof(struct sha512_state),
+			.init_tfm		= sa_sha512_init_tfm,
+			.exit_tfm		= sa_sha_exit_tfm,
 			.init			= sa_sha_init,
 			.update			= sa_sha_update,
 			.final			= sa_sha_final,
@@ -2036,8 +2033,8 @@ static struct sa_alg_tmpl sa_algs[] = {
 			.ivsize = AES_BLOCK_SIZE,
 			.maxauthsize = SHA1_DIGEST_SIZE,
 
-			.init = sa_cra_init_aead_sha1,
-			.exit = sa_exit_tfm_aead,
+			.init = sa_aead_sha1_init_tfm,
+			.exit = sa_aead_exit_tfm,
 			.setkey = sa_aead_cbc_sha1_setkey,
 			.setauthsize = sa_aead_setauthsize,
 			.encrypt = sa_aead_encrypt,
@@ -2064,8 +2061,8 @@ static struct sa_alg_tmpl sa_algs[] = {
 			.ivsize = AES_BLOCK_SIZE,
 			.maxauthsize = SHA256_DIGEST_SIZE,
 
-			.init = sa_cra_init_aead_sha256,
-			.exit = sa_exit_tfm_aead,
+			.init = sa_aead_sha256_init_tfm,
+			.exit = sa_aead_exit_tfm,
 			.setkey = sa_aead_cbc_sha256_setkey,
 			.setauthsize = sa_aead_setauthsize,
 			.encrypt = sa_aead_encrypt,
diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index 869e43dadce7..7a5ba53ce3e0 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -241,7 +241,7 @@ struct sa_tfm_ctx {
 	int iv_idx;
 	/* for fallback */
 	union {
-		struct crypto_skcipher		*skcipher;
+		struct crypto_sync_skcipher	*skcipher;
 		struct crypto_ahash		*ahash;
 		struct crypto_aead		*aead;
 	} fallback;

-- 
2.43.0

