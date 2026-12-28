Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455378;
	b=eyNGn6KKmAEojb2gUrIpQnhnXBiFdC6chlwZW8fkRmee6u7aQgpsaWpbRDeQvSw5xaRr
	 dNKFBLp+TGO6tb4S7WbWYsQvDicD2w79P4ZyIQxUx/tPTsB4PY2XXQILDkkZLbYxanzBE
	 lBkoFF0mJEPedaPY2Mh1G91go3bhh+kL3SzVduwJfkFmHW/OM6jTCi8qN8iGec71v6tR5
	 Oy1Ir6XojREgp06HULok/tz/ZekkXUrGUfanzqeEV2pdUAYZvRMao1n5twYfl/maVAsx+
	 tyBcAN0v/7puFTHvWWMJC4idSzCJfYvGK1vWf32pDTblInSoxJhsUbpH1evJtw3BGlQ==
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ubr8UyJcdt8agTTxVfARq8rYswqq8j0FQ6d/rwFQYn8=;
	b=atutpsz6N2ib3ncX5BaLI17hcJHQjONUrDHMfEjktgOslbysHgkOkHK7hn75wtHWBFcK
	 pc/w1csx/t/DYorFw5hjosQuBrvuzCQFLLdBxXQB5D4X4g+QeepkwggUCoUPcjlfregnn
	 lsJ3NslsB8xHqOAKcoyNV4s853QLwycltCAJ+AqWgvlgVrlFGdhxcBd46Yka9kmQqhqKa
	 hhkOaojZ/2Rp9sWySiC5GxTyp6fnfDnLNnD1f0q70xByiBMfIvmMtq4uIk+dFzqkprDsV
	 BQF07seLoBlcxMnHRRy3ZKn8iVLo82RaN7bWdmU79WtZeybQIeYa3/piiQOPwDxcC5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=cOeB810X;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="Bm/8L1UZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24E6606A31F;
	Mon, 28 Dec 2026 10:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=cOeB810X;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Bm/8L1UZ
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7qJXW1978585;
	Mon, 28 Dec 2026 04:56:06 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ubr8UyJcdt8agTTxVfARq8rYswqq8j0FQ6d/rwFQY
	n8=; b=cOeB810XP4IxDN2hBrYnmwOZLVbeCPeZpbLEjSIiL0CfraT0RkHPh+3C8
	Tfk6Pg04I6BcPCHlh7MdpLukVidwsb9UN8X7gZVvs+4+t2zyNKNemZ+zGqJbuve7
	/cTGyj7nIhtclFeJow4FxC+IcRR6YuaefXkZiwTOzM6vibDcBA1Zu3A22haXON6X
	GpCGS8Skzdu9UNRFr2gZaqAjT0Jg20k0bdHjbmTsYGkVn84M9MNgW8MZDqD3iEm1
	XSSgNhf4QIV4PFfhB5zJxam4FvqvxTxMLoP8GFosulL+3jvkebHsio4v4tp5TFYm
	B6ivWj6nRD3vVXibO5lFYY5361E6g==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011007.outbound.protection.outlook.com [52.101.52.7])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jtwksmrfh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:56:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I7CcWxrv/DahUvfQLUInC62q4kLl5ptj8GUEkxIX9qPMqWqLNX4VlxEMOzjUOvI/0sYqJNOd6H4f8ndT+bnDgTMsu3rzie3TvC87GCYZnPsRdEOYRN55YrJTuIH4TcxoCReMQjqpVPVz68SUbLyHVGkVyRrAgjCiiczK8KsQ2z6dZ7IQEJPVx9NJ/T4AztAzM11xaFl0Q+REPvn3jKPsTDakN/nU4qlcfir05d2K27bi3H2YySsUoXMpq87G2OEIEUz8a690rGFuNJfpPLJfFjMBQKwIFwE7x1s9A8U3Fy0FaKUTl+6spi/J5HfGAAETY11caXdIW9vE0x6x4ynPVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ubr8UyJcdt8agTTxVfARq8rYswqq8j0FQ6d/rwFQYn8=;
 b=xGNnn6C1lF5vM6Xn+iVAC1FytTfBVgdQEV0gx0N7fk9o0gG0Rmsd2Z2fwft6afXFo3PfsG7jlFwWTvIptZeBO0FbEK2UTgFWCL8xAVmg2w/nGHWTvft7bjYkRJEqPyc14TjRKNCgTh+k0TBSdVOs0TxxEojDOxsBQpS6KGwtsJ38dX5iKBqzou7CkyKWD2H1FnBo7Rb/itBpQP24oVqFkKZvLQID7sxqZmgdAP4mbggXxMqI/0EMcLxfnnOtWhQy58qvotzgsoGt5pOsxLqqGBcix+wysSrPy+3mtswMs9h659+20kKIN+jn7alJX88N69TvDxyUC/s1H8mWN0FtKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ubr8UyJcdt8agTTxVfARq8rYswqq8j0FQ6d/rwFQYn8=;
 b=Bm/8L1UZvQvLuNZkxVDpR2Dia9ywk8qZ5G6fsMTMvKlpGnuei9Zr/oy+8hCmdQSL4qyA64MgPQWI5UyCL8DNUn2uVBxkaWNg4AXoWie0az0VLP31nxrpN0zY7/zI3QHedcbyzYn+aWz4L2HF2r7mJ/C4+Qhm/finfU3StWg0KdA=
Received: from MW4PR04CA0355.namprd04.prod.outlook.com (2603:10b6:303:8a::30)
 by CH3PR10MB7458.namprd10.prod.outlook.com (2603:10b6:610:15a::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:56:03 +0000
Received: from PH7PEPF00000007.namprd04.prod.outlook.com
 (2603:10b6:303:8a:cafe::8b) by MW4PR04CA0355.outlook.office365.com
 (2603:10b6:303:8a::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:56:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF00000007.mail.protection.outlook.com (10.167.243.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:56:02 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:55:48 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 28 Dec
 2026 04:55:47 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 28 Dec 2026 04:55:47 -0600
Received: from uda0497581-ant.dhcp.ti.com (uda0497581-ant.dhcp.ti.com [10.24.51.159])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BSAteVO2787198;
	Mon, 28 Dec 2026 04:55:44 -0600
From: Manorit Chawdhry <m-chawdhry@ti.com>
Date: Mon, 28 Dec 2026 16:25:32 +0530
Subject: [PATCH v3 01/25] crypto: sa2ul - remove unused includes, defines
 and struct fields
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
Message-ID: <20261228-b4-upstream-sa2ul-cleanup-v3-1-851e10a43d67@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455340; l=4408;
 i=m-chawdhry@ti.com; s=20231127; h=from:subject:message-id;
 bh=f0ql5adhs54UF3xSh1z2fqLso1v0JLpoZah/rvbs4mY=;
 b=v0BK0UaE0BKD2Ro7bbMOj6URAxhKKMAduXzdSrzBNMJ0BeWPjDVsJsiLofe54rJmP7aZuDU4C
 /p8G1pIEQIGDZpBWoNWUxpVQAYRlgco1SIIoFP07Q/jEmib0zQ9eExZ
X-Developer-Key: i=m-chawdhry@ti.com; a=ed25519;
 pk=fsr6Tm39TvsTgfyfFQLk+nnqIz2sBA1PthfqqfiiYSs=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000007:EE_|CH3PR10MB7458:EE_
X-MS-Office365-Filtering-Correlation-Id: a5c21c07-ce4b-4abc-bcd0-08df64d129f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261026140227099003|261102123227099003|261028144727099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	PX7+qXAc0EtWb4x8MhEz3uphvHXP1hiQCEY7Vn4vmXOImQJLP56nrnTGjqg5Mp2eP4Wl61sCl2oDkTZAtYuKVcd+404SmYB4okFX3jXyrCLE5a56FalStalBQtRpa2kHu7+jbsIp49DAdIU2JbNzZN4CAGtbpw7ZUKQm/oFX4b0SiFcMVyH5sASbIQyuF6Y1b2kjuCqxoWS3Rtwmj9szL7ajVUrXM7iakrVEQxLz3HRfWKfWXQbmylOLNaG2IH+Zq8fKXYCquN9jbfqx9N5XduAQSgTUxKZsg4a56NKw5XMsP6aMaG+HSjNXxXlFhT/oBdwskOk/Ph425eOpSNa4z+MkfH6Za263rrBIeOt2lGOALsETzrey6tGPgFBIVuTIF09mHISHoalTQnKm4MRFwVyq9DPWcBT+veiyHWmUE+3DJ2+fQjIpNAq+IFJAoOdi94DGXFtxQMMk5yOLRca2LS1DWfbYKdwEV1R4anW9NLfpZSq6CdnXP6RPERnxn/XRUOjrzC2JmHrCPizM+0ydgo5KUwJdC8A+WRazMPG15AtZ7LHu3DQNYqbV8VnlE4PDCi7obq1TpoUyJ8aayoMp6NrFbg/2Rv1fRe6lWtPqYLy3Au40Fe24VTd3ikXV1CfIqruY90sBue9rbLnkH0s4JISF8cYVTtVvaD8vT6DRJUFxW/95Ic+qxZOwjMghylTacpx0upqadn/KaC+ZtmnT3A==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026140227099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fZML76Btws3vxPsu2c6pSVjx/nsqqayV3ZuMu0zhAX15XY04puS5Fhgi6H1A92+eZu8JwfW5k03FRCurnFATKWiv3WuQGsUSh8IiQKkJVpnzx2IoEsBEHVlnxVNmw9/tq8qZ9W2XtlK+ysFHOctaGVBD341QmcNiOdtv2yqbFwRUjiVtJrL/3qqUIEJnF0yunDpuUopUP1vkRu6mREDvIU071sGl73lBVh80/HutWImi3LdRJqQLW2d0u4zcozlhGLB7tEPHN+nGn/jzaAbVet8cAyhdQiPabCzIvaBlFBvSN1xQ3z6zf7R7MlT5+EbZuH701yjPy653K8QyCyygVRwvdUtxr23OWA7T3FL1xUEEVF3taQ31Xube4+AQP0c7L0/IhKtAIHtQ2lD76i55/c1oPBgJfWsy8Q5O0ORP2vYdkK7/AgKFuwiIBEDvPByt
X-Exchange-RoutingPolicyChecked:
	jG4jLoL2SIRYInogy92It1kApmtyRB9LmUBPo+FL9BS8fwTwJEocp+hJPFkFnEea8d298GKnK27C7t0/jfE7dLccJo4rm3KuLxUT2ojAvdsfZv535UjDbdmM7NHH0oWqqeEGZ0FPdrx+Je6XHYUdFSiqugfEgSrMgymwvkl78oQf1zM1z2DEqkrSKlZEM4hKysYiTGuG5m8H2nWqzqVgYnlpvlTHVWLPzKqa7P6rS4o0imHzRFoxug4Gh88UYDT0r5m6QBYDp5lmEWHl1uBMKnr2lHq6ApRZKhpTlGAqK6QfEAhmxEPqAWCQue6mI+Pu15V7VLRpZdoPeLMLZ26YkA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:56:02.3903
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a5c21c07-ce4b-4abc-bcd0-08df64d129f6
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000007.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7458
X-Authority-Analysis: v=2.4 cv=P7KvFSAu c=1 sm=1 tr=0 ts=6b324046 cx=c_pps
 a=St7v3kIWLLX4ycmTPR678g==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8
 a=276cIgwr5aXbG1D-nl0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 4lNzU8qGGH_Xk7dhCAc2BQqrZ6OBUiL8
X-Proofpoint-GUID: 4lNzU8qGGH_Xk7dhCAc2BQqrZ6OBUiL8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX/IcFBkGtQIDz
 VMC8CfdOGjKLS/95LjV4xbFDq94xEpSYSGKoNRpWsjvomAIX5Hjbvf4gfPRMWP3hkPUyKuB/BdM
 vlouKxnbGMVNK8Ln0MEUY5xyaOxs009DqTmyWjnsbQ5YpoNYtyYkMIKiPe+THhG0RIjZ2g9Y2CT
 PGTfdzHOF/O6RPUdxr+ldEbAdnv7YspabPbormUZqchS4tyLSbPOwXtwkyyDi60bMqzzWBzqZjR
 FU1HMsPqewiELahy+HXaCojOFxx7w42LFsPqORAaHfI7SBBphG/2WEPl131USmwnwjJfqO8PA+7
 ZrQmz1l3lv9bMPexuiHMBOLxrqsoQqGKcUlSWrfRdbRzabasym6QzH1ykXefsOUvnwlKYasce2a
 vbpd+ub/e0XAy4LSTGkC7HowjEgiRrJkzfhfD6ki7RkBRPlRpxQxLmaqBFfCH9amWDK7mEzWcJL
 BiNgNzpVwoLyjixe7dw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX3s7DN3QbsIX1
 Hs/eyqeUV1Htsbx0WZ36GyNjze0fc/xFyW3uM6yFOYuuCUIaJD00p+1LiK4o1i2R10x/JOEUi/I
 iwSsZuc815lRjVYAa93n6Wa6HAwvH3g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 bulkscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Remove unused includes, define statements and structure fields that are
not referenced anywhere in the driver. Remove the redundant sa_tfm_ctx
forward declaration as well.

Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>
---
 drivers/crypto/sa2ul.c | 15 ---------------
 drivers/crypto/sa2ul.h | 11 -----------
 2 files changed, 26 deletions(-)

diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
index 1d9cb5932b25..5b034ff2469d 100644
--- a/drivers/crypto/sa2ul.c
+++ b/drivers/crypto/sa2ul.c
@@ -9,7 +9,6 @@
  *		Tero Kristo
  */
 #include <linux/bitfield.h>
-#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
 #include <linux/dmapool.h>
@@ -58,14 +57,6 @@
 #define SA_SW2_EGRESS_LENGTH		0xFF000000
 #define SA_BASIC_HASH		0x10
 
-#define SHA256_DIGEST_WORDS    8
-/* Make 32-bit word from 4 bytes */
-#define SA_MK_U32(b0, b1, b2, b3) (((b0) << 24) | ((b1) << 16) | \
-				   ((b2) << 8) | (b3))
-
-/* size of SCCTL structure in bytes */
-#define SA_SCCTL_SZ 16
-
 /* Max Authentication tag size */
 #define SA_MAX_AUTH_TAG_SZ 64
 
@@ -188,16 +179,13 @@ struct sa_rx_data {
 
 /**
  * struct sa_req: SA request definition
- * @dev: device for the request
  * @size: total data to the xmitted via DMA
  * @enc_offset: offset of cipher data
  * @enc_size: data to be passed to cipher engine
  * @enc_iv: cipher IV
  * @auth_offset: offset of the authentication data
  * @auth_size: size of the authentication data
- * @auth_iv: authentication IV
  * @type: algorithm type for the request
- * @cmdl: command label pointer
  * @base: pointer to the base request
  * @ctx: pointer to the algorithm context data
  * @enc: true if this is an encode request
@@ -207,16 +195,13 @@ struct sa_rx_data {
  * @mdata_size: metadata size passed to DMA
  */
 struct sa_req {
-	struct device *dev;
 	u16 size;
 	u8 enc_offset;
 	u16 enc_size;
 	u8 *enc_iv;
 	u8 auth_offset;
 	u16 auth_size;
-	u8 *auth_iv;
 	u32 type;
-	u32 *cmdl;
 	struct crypto_async_request *base;
 	struct sa_tfm_ctx *ctx;
 	bool enc;
diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
index 6d5a3e65dae7..9d4a83f063d8 100644
--- a/drivers/crypto/sa2ul.h
+++ b/drivers/crypto/sa2ul.h
@@ -19,7 +19,6 @@
 #define SA_ENGINE_STATUS		0x0008
 #define SA_ENGINE_ENABLE_CONTROL	0x1000
 
-struct sa_tfm_ctx;
 /*
  * SA_ENGINE_ENABLE_CONTROL register bits
  */
@@ -184,7 +183,6 @@ struct sa_match_data;
  * @sc_id_end: Ending index for SC ID
  * @sc_id: Security Context ID
  * @ctx_bm: Bitmap to keep track of Security context ID's
- * @ctx: SA tfm context pointer
  * @dma_rx1: Pointer to DMA rx channel for sizes < 256 Bytes
  * @dma_rx2: Pointer to DMA rx channel for sizes > 256 Bytes
  * @dma_tx: Pointer to DMA TX channel
@@ -201,7 +199,6 @@ struct sa_crypto_data {
 	u16		sc_id;
 	unsigned long	ctx_bm[DIV_ROUND_UP(SA_MAX_NUM_CTX,
 				BITS_PER_LONG)];
-	struct sa_tfm_ctx	*ctx;
 	struct dma_chan		*dma_rx1;
 	struct dma_chan		*dma_rx2;
 	struct dma_chan		*dma_tx;
@@ -210,19 +207,16 @@ struct sa_crypto_data {
 /**
  * struct sa_cmdl_param_info: Command label parameters info
  * @index: Index of the parameter in the command label format
- * @offset: the offset of the parameter
  * @size: Size of the parameter
  */
 struct sa_cmdl_param_info {
 	u16	index;
-	u16	offset;
 	u16	size;
 };
 
 /**
  * struct sa_cmdl_upd_info: Command label updation info
  * @flags: flags in command label
- * @submode: Encryption submodes
  * @enc_size: Size of first pass encryption size
  * @enc_offset: Encryption payload offset in the packet
  * @enc_iv: Encryption initialization vector for pass2
@@ -231,7 +225,6 @@ struct sa_cmdl_param_info {
  */
 struct sa_cmdl_upd_info {
 	u16	flags;
-	u16	submode;
 	struct sa_cmdl_param_info	enc_size;
 	struct sa_cmdl_param_info	enc_offset;
 	struct sa_cmdl_param_info	enc_iv;
@@ -294,13 +287,9 @@ struct sa_tfm_ctx {
 
 /**
  * struct sa_sha_req_ctx: Structure used for sha request
- * @dev_data: struct sa_crypto_data pointer
- * @cmdl: Complete command label with psdata and epib included
  * @fallback_req: SW fallback request container
  */
 struct sa_sha_req_ctx {
-	struct sa_crypto_data	*dev_data;
-	u32			cmdl[SA_MAX_CMDL_WORDS + SA_PSDATA_CTX_WORDS];
 	struct ahash_request	fallback_req;
 };
 

-- 
2.43.0

