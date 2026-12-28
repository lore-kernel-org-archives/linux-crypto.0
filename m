Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455387;
	b=oQvtLVC0E49t0JzXuejKGAweDV8h87POBUPIIm0gAMQC6klYPkLlFQlxFyF+EQjEKmAQ
	 afiB7qj+FXvu/GdPTgfcq7sDSYNXGxLsW19dLq+tePmUwkltyYYe/CONBOiBazsTKOPVV
	 YNj0rryMh+fDspjtt8kERDVFdhoL/kxfBpePFd2vZssPLq0UAxKE8WiuDJ32Pxy84L8al
	 x1Zrgx/C9zritwhe8IxZaltu6kjTFwAKrwYAKKQ+KE9EIOGLcw+THgr9hIgV43L1GbPES
	 l/beviMe7j6H3kHdKTxBjiLTqo65wj6mfI2Md8VjsVtmTKqVrUQutVW3bJOS8Rw/ssQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455387;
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
	bh=kTuWX4YJ3Op9w6F7Nz1urbB5m7EbkHm0aGY5KKeFf0k=;
	b=Lv6kDziwlx7Pao3dnhL+IsL+RKqPYQoOK2CcQTjjRX53W7PUIy69IKaK+iaTQ3/y8lFc
	 1ffHe8e17dk4WsZYBBf8+5d7zY7dKgMqGrAAr684kMx72G/e2+2Fd605hpvXGX/gLR/F5
	 RmtmHQpOsMB++zParwlkIBH5PbkwOTbVFdbGkGzOBJ3TMfjDJlmKaa+V3Iirrwby05x++
	 KzAJ3EIQL8Y/7Rnc84vgMHeqjblf8AihneAVCTpSj6twqx4fRbFwK8WiUdUEvCNjVJMBJ
	 jn4WzFVdQWWqBvUrVtRAPGt2e8OvnPyLdyo3LCthajV/KFsK6wvaOerTAVgvmsK1+6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UFPUzNp6;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=jfpspCqT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17770606A6AC;
	Mon, 28 Dec 2026 10:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17770606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UFPUzNp6;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=jfpspCqT
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS9MQtc2527387;
	Mon, 28 Dec 2026 04:56:24 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=kTuWX4YJ3Op9w6F7Nz1urbB5m7EbkHm0aGY5KKeFf
	0k=; b=UFPUzNp6Ztlt3CnMDdAwsVhx0w0kTbX018gbovsIAvi8iTagNZMvn+NZ4
	99qMxJasZ23f/3l3+xf0QPlj6mLdHrT4CVfOZoBj3elJEPqGoDUjXC+ZjDMrfOn5
	ayLM5e/XnpaIIsHZYvUAjLyTcAsfbSPV1xsFq5KX0uElfSUs1bGapA9bOUw2/8Y3
	gu7Imr9JxwRDddWfmaamKsuj86si2a4Eo/Pcm4yufG+vfJ+Dfycg4PqstR+pE/LM
	rrMVBn9gvX/ojsQyXCpnauNsZIRyCKzcEcdrcG1vSrALUO/m43Dg3x1PXxklHzhB
	7xm5pJa0epVGEU3JACL9oTXnFXULA==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011023.outbound.protection.outlook.com [52.101.57.23])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jun31rbda-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:24 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HAOFp0zc1JuNiA6E8SQnQZV8CunSMJMxFj+sM3op1sHsPYC/Uu/6X8ipDABwWzNi0Qi18mcLQ2yTpSaZjVdaD+V+xEWNK8rKOcOakp0qdKOvCtqo8VpyDoMr+3xT6vTR0nXz6chPqm70TOsWY9hNdkqJ2a3u9uNbAo2Y+ALCEM2pcfBSbiEv46EgznOyXzIywOwdLIAwM7v+JGtwZX09LoQqaJkQdFcW3aqdHg48UBF+tepU85gs3S0If2YbmZTMPQjHzArLWg2GY4HtRHGEkRWjZlxmJL4YO2Ir6K8uTHP3FkybWE+ae4CdDLEQGH+PjIYz5CGGWgD/qAarrfMS+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kTuWX4YJ3Op9w6F7Nz1urbB5m7EbkHm0aGY5KKeFf0k=;
 b=e8VsuRe8bpU/7S2PzGyb5rmaEhbevFcOMf2Y+tTxL+FRcQLb13DpovmqXeS7AnOrqc2ntHRobvwKItzPj7GjgCfr8PxIBps7vNGa5XPkwNR4D7NvhwtgTWrf+Rr5wy6zZxQ3SGduSbmN/2Yc55/nuDwhD5QLAs37KpZW73DdBVi4qUttFaKj5XDWoUMQlsT8tz4gzIVhX6KSIxyZWlAy/JS7lc61hOL/O1XdG56bLsZpdO2f4SPvqqvLZtB/cUoPvz9A9KOdsI0MBbKnnxXg7riVknRCsJJHGbQD89O0XH9FAkuIxB+1gPWgkJUAdKdgWalzihss10IX4luLQUgvmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kTuWX4YJ3Op9w6F7Nz1urbB5m7EbkHm0aGY5KKeFf0k=;
 b=jfpspCqTa2UfI62NQ1D2rFso7n0L078cdmJc64qPFRXK4BB7lD7ZTe6bsRqiNaxxo+zbzdqbcJmXW+8h2AkLTXx8tVYC+cgGA+/hxy1SMb2WiHptojE0OyIcCJFob/Kx23U9NgtnPsAcKOGDRtSrJlzqiIyszxl23S4wdfEguq8=
Received: from DM6PR02CA0207.namprd02.prod.outlook.com (2603:10b6:5:1f4::49)
 by DS0PR10MB6173.namprd10.prod.outlook.com (2603:10b6:8:c3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:19 +0000
Received: from CY7PEPF000000F1.namprd05.prod.outlook.com
 (2603:10b6:5:1f4:cafe::1) by DM6PR02CA0207.outlook.office365.com
 (2603:10b6:5:1f4::49) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CY7PEPF000000F1.mail.protection.outlook.com (10.167.247.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:18 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:04 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:56:04 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:56:04 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVT2787198;
	Mon, 28 Dec 2026 04:56:01 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:37 +0530
Subject: [PATCH v3 06/25] crypto: sa2ul - zero out security context on free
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-6-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=690;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=US9xJhdXgrqfzgiHtUNr224OfguKEyutTaIhQSskjEc=;
 b=bhbqvxPTw2hsZ1U5d1R5ZTAxtPb4zFov2a0s1oe7HT2AiyS/n//8qf3wa5yOKeN3K4rurL6hL
 7EV7S3cRM40CmdNEeUJtBxvk/mPahj6WXoEIBt6G0bdlAGZKAfhUyUI
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F1:EE_|DS0PR10MB6173:EE_
X-MS-Office365-Filtering-Correlation-Id: e7194d9d-7159-4046-e473-08df64d133cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|56012099006|18002099003|22082099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kXTvakGgOaryjFWXPQfDemD95KCtvbOYEwUfsi/EHKCkO1sktTBOTUEJAeJo8LWeIA1crxacYvFJBMNo9EWCa8sFt0KG/sXzVlyUMnF25mklOMQG1z4H73Ps/0yMCspeoR95g8Vf9sHvRTJCUzntJ082JDkp+RBOq0FU1/YBDq6MAX7e3W5aIxTSyCjGv6wO4ZKboQkHTNbYJVSOzWm2sneGCFhfUHtXg+C5NvsqCfsn65aN13q3O/RYpsdcfhrWwNS8ls+uqHvrHRtG9wZk1BiU4jMVcgSaLX4P0dQxV5ktdoE/rtzfLjvDFNTqLrx6jjc0+7LBKVoFc0OiFSQwQU3rd5MCB5rIboClfrLEOW3PKfmKIxaNfT6HxLRRfJ77VtrcGZ1zXDWeG2tUijAyyli+VDnWRtLiK77wv8TSkTUKROufvId9RsojbYFNSGRjGC3JJYUmJc70lV18aB41NpInwd1Aeyg4ayE1aKwFjbGARnvQVd86TWG3KTPLetM1u2648xPQZ5LIcojLP7XkczlNk2SverL5OkyyD8Npd4oVPg9/7oym75I7xNB5pHOXKywF3ne/SQhb8MduxBJfUT1RWqgKadrWiAR4EnablwUmBJFuwQgRkFmKjHMzmURCuPFkhn1W1vv9uhEdvhrsXuJifztXGkcyqbGOoZBTqLoKSHr8aSliOgDxP3ql03YRhNhqCGmkH5aK1EWVziv5iA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NpKvhMGli0q3gA1Fs63DFiHIpxvzoVe+6IygHZpGDvPLvluTxmR+JF4YB9TmwLvWxVw6+0dnbKK7gzcst08hct4HCzz0jNgK8jHomlvWS/uzx1jw8hyhgUlHv9snMpC1zpNZXZsD1cVegzvrU9gNReI8vcyxGPzV3/dHhCYuknjzGqrQRy9C11AVbfJtrBTLIhnphubIJ1q5mrQsdHnSOYAFdSVC8jac2SRvDj37HxKIrpQg2P/cJBNRrwgtoEPvqdA27u8o3NhI1WMNNCCIfSk+8L9qPtfsWeNjEuFT+qILJandLGhELF5CSUa6lr4+3ghfgA52vGm28wy2SJ6YPCnw7wfa1+gNSFPmskOYNgXsROFmrOJgYCZZRx6s5ZwrbBsWJnSzR5b2RQ0cTejujKjnVhXI3pf+3OCQYQdugzzz+O/lvMDxdu++7uRm9Pkg
X-Exchange-RoutingPolicyChecked:
	okQoMdXyjUFI4e8NvrtfOrA+yA3MksfGtw/60H6oNMqps7v8qDfqreHELDwVUFB5fn3UOH10qAGiIUBJWFod8rPjVulCDetN6DPyyD6jzyA8oH3Fk2zegIgybR72J3KORxK9zc/IXR8/iA1S4BsaKWfwqF55gItjkw+2VJynDnGA4Q4XgJOqVzpw9dZuNvMiftRlNQcoMXgSr/HGg26iCgBoa1nodKPvyP8bqvH9o3fZm0HmGg22rMCkerJDFtNd6c0MvsyVAo+Y2MBWscJ4TeLihc9PWyfvPxyfp9l+fRm5qEbzNd/4ngWptEOe/TV46FIej+fYEqE+VkcTWzL47g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:18.8974
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e7194d9d-7159-4046-e473-08df64d133cc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6173
X-Proofpoint-ORIG-GUID: toXuN9aJyseTpTLO6uWCIbpude2CCSf9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX/5Z8h4zhN1yQ
 2kPZtBoC7kqHWAJS0fzxzfn2N7TKpQ5V3WQ486nfwEEFXM8EnUokxk6bVch0NS/L0me4jOqxguh
 64jmPNwpmp8sGhvSJN8CjKNi9/GdIp4=
X-Authority-Analysis: v=2.4 cv=bdb+w+PB c=1 sm=1 tr=0 ts=6b324058 cx=c_pps
 a=n8CZQ1v8Y1OZ9xNCwzzv5Q==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=QMk6ud2451SdQzNupOYA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
X-Proofpoint-GUID: toXuN9aJyseTpTLO6uWCIbpude2CCSf9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX6SvjhBLbCcOe
 yJcWhdSf+5SZdmORVYDyJAGDwKP4JkDzU+VumrkOLBuNnW2jCzAG9a/zbU3cTzDAdXnF45ZKeab
 WEIhmR9vXSOz/h3suodN4ewpco12Eqy1EJyJzV52SUTtJ28NuwZGrZD6zvTP0vRfc0kj5Pttll8
 lvisYtDRET3CjAnhJjySiVfQNk/3FyKNVyELp2NKWtzNYKSEp0SHvDn/+kpKlnI33QZdodaRKRS
 K+Ld3y4vC+Nc0ewUIk75rkOwRTq2DjyN3GtoBz7nhjUNUHn4LfdLb2BJxNYcnllOp0jn2ZzK1pW
 Ek2LQ9HvO5N503pbmalznBnU6QODQfusa2yBKHfQn5Rt1VfSTLe3o4NGyhV+N5KIgxbV9gRaW3P
 4o9Q2D0FNYnkqBE6lm2d9GF4f7wWYU2qijl/6ipeQp6vjP/LK4G+TJ1Zsmgl+nVCvUtJMKQMU/Z
 Dle5dYtynGFx7VfNyDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 adultscore=0 spamscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Zero out the security context memory before freeing to prevent
potential information leakage of cryptographic keys and state.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index f6e0e39df084..ab56eb671737 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -695,6 +695,7 @@ static void sa_free_ctx_info(struct sa_ctx_info *ctx,
 	spin_unlock(&data->scid_lock);
 
 	if (ctx->sc) {
+		memzero_explicit(ctx->sc, SA_CTX_MAX_SZ);
 		dma_pool_free(data->sc_pool, ctx->sc, ctx->sc_phys);
 		ctx->sc = NULL;
 	}

-- 
2.43.0

