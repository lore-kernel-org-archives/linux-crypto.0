Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797070041;
	b=ZUd7mPW6Q4lIA2KI6CoJXDni1+TWOYu2VmoZhKg8ywkM8R62WI1S8MoRn3cqrsOSyI7U
	 7mHgiyWIkxlAB9C8eo/4p843Atu47AqkMTlp2fEI4pn55UvF7ymmgmgPDW+aEIThSDeS+
	 dhxGOvnDkt2Er+Ynn4Qdmm3jFkIypEtZ1dnILN8zO2/rqMv2VuD0M8oFiHuXBUD6Hdo5U
	 rnq1eCqeEllx1kxrwtED3dTzmVeS88dk6eCzSLobJG03m2lqQ6BlxVTnZe6lepJKS1yF6
	 KYtSfMGU1C+UtsamxwtvagoGrzAVtHPSyzhLMewAQsSmyLF1co7wkNf+d9N6tHHVwFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070041;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mLXOvvaMIyLV8/Zl4s049QslXpbUAsHyHyOYcNdbSDo=;
	b=SeG/bKsKTKMFaaWjaSlDc8FJW/mCHFP3jwFKB88XZgVrezObUGVKjFSrJsrZ9TzqbwM/
	 kus5/C+xEmjvlTy/aSiKYP9yfyNJGN2bVNqvcCk64lQTE7KFPrRD7AMzHLmr1m0tpbgzb
	 RY32F29YCGkShzt9VigwZj11WWHQ8q8IJyve9m90KdyfaxZBk5gojVahW7mLcQDQ4wDGm
	 slpR2TqdsSeP1cgfJVVdAeaIdNU3B1ZdCJv4og74WsZPeuRrEM4eLOfw7o76Q0y3Y+w8B
	 6Km2psoV5dXXgpIQzV7rm+LffpdfgSO/kTGlKPANDk5SKLw7YYOuowsD24cAL3sThow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dZr0EenJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013037.outbound.protection.outlook.com [40.107.162.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44FD606A31A;
	Sat, 12 Dec 2026 10:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dZr0EenJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=blIZIIHbFTN6regsRfcVJ2Ji0bjmuK0ZN+RIU+oMTZclIYxtTqinKN+JwKBZ6gTDXQV+drx5ykX78FplGpSCbbo0D9cextVd4QHhBC0VVhH2Kq9R0fiZDOT2otBrVBI4IZMUPpf4PTrpq8MdgPvTYXnnx/UnOqtUjHMWY5yaRm8a4GuCW9B3ma11632pYwJCafqlRMPUsO6i/VBSE0hz4UL9RYEUhQs/BbpLXBF5YwxmcA8fYlmgYk1phIMrplLQJ73Rda1FaO4Q7wme8PtmbTowgrVoUEZkvIQqVaftCDuEWB8kMg/IzSX2PIaqEgqw9qpnaSPCU+nspeCUoNLj0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mLXOvvaMIyLV8/Zl4s049QslXpbUAsHyHyOYcNdbSDo=;
 b=DITNChHLZhpWiRPPY08MKXflNpi+daUQ4UTebzn72PgVhoWslVY0inBYjfqi/gL5UPeNjGZEpbAECIXG6UrT/GmPvFTR8xgVzaEIIjt17KmkezKQPtmDcR7zPC6lnhH4d0Z3vz0pnqxWjUhkJFEkXl4SUrWSx/6g2qdXjdqhRilBXBDd1gewQLl/MZ8UuZZFOLV0X2Wun3Jd4Cguu6fR77WkPlbXXrDVLKXq2H9ip79wPrITLUOLYbV8xfkTIxyb1+ISLK0Rd4ytW+xaR7n+0Lz5GQe08kNLRl+WixoGWbUrxKlhyNf+bE0cDWkqLWqV29qSMxwbjfbQ2nsuhNgQtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mLXOvvaMIyLV8/Zl4s049QslXpbUAsHyHyOYcNdbSDo=;
 b=dZr0EenJo2c/qA8ZGX5UCv0I7q1EgzDzVfzjEXBJAldnmHTJmWX3UlDgPjLXdLpHbVUeMhl7+NrP6fFIHvjBhoFne34vyLCZqiXOpbgsb9Qj//0x/ECiqNrWaH5PDBFrf57sLtpQfDJrd0r/AyjQf/ilkyLYYJwY+t+t9UGETkleFabot2l1P6qfKOUilmDn0pyHEmvhMJQxwPBezQMpTn2Jv2Q96Pvyo6bcFDCRwIm32q3MIh6rlHboUVvz950ZRGoAepQ4+VgRGWOdWVvL28snGV8GT3uhQc/63famaR90CfDKJm6jGCHt/keEjccGFG7280UvJ2w2Zzaw45aFxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
 by AS8PR04MB8008.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 10:07:16 +0000
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb]) by DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb%7]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 10:07:16 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] crypto: mxs-dcp - initialize queues before requesting IRQs
Date: Sat, 12 Dec 2026 18:03:37 +0800
Message-ID: <20261212100338.1604031-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261211085759.495219-1-yuanfuxie@stu.pku.edu.cn>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0203.apcprd04.prod.outlook.com
 (2603:1096:4:187::22) To DBBPR04MB7883.eurprd04.prod.outlook.com
 (2603:10a6:10:1e9::23)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBBPR04MB7883:EE_|AS8PR04MB8008:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8857f216-98c3-4bbe-84b9-8fd2dd980b14
request-id: 2d8a4ae7-5054-46f6-2899-08df5837b2e5
X-MS-Office365-Filtering-Correlation-Id: 2d8a4ae7-5054-46f6-2899-08df5837b2e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|1800799024|19092799006|366016|22082099003|18002099003|10067099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	MAWcxU+N7T27Frt7oC3LQB5M2wXvaGjUl59XCyug+bUCbQzmtWAq/CM/SsPy/Nx6ruAq1YylovAQSEc1qiJovTrR7oAIV3po8razlibIGx+OhmFA+6pNpeRhgoYfCme55+JqB9HiCzIsfv8ZvdPLot1FINzANu850C+BA0x+efvGej5yeUefJCRimChbptP3REdBrfQ24jFUeivfl8YuvRU9YmfSBvpUhrai3/68t21XWODRPh8oLjDlP4pAZ1AS+zIOAO6jFp/dPPpxoO45q7fJhifhMvNtF9TL4EcMsdDbObIFYyy2+lZKNOXPeBpQ7Fgy4o2JLGGegOOGbTWxl8vKLN1uQGY2N4U/3qIOT2iOsItUfOvn6wjszXyqWjEp/zjnMVqPXh9KYqNzBN56Btd/wn0ZXia+45JqVS1TmJxxThRHTwSn+bXPOdhw3ikOnAj0sD1xpZ85TstzGUhjYzMBVqWTmInaZWaOshUn0RW8dydm2SlPkpXjVRlftX2KH8u6BP00eUKgHFVvU5UIOOXwCFxE0SpEECn06pmTb4HTXUmZhg9f6psXk4jAUXKtQR8rBZhI1OXuB8d05A7Wp8TSc50ilNSTyQ8snk9UNQmJ+wkroFQ+B3KCAgnqLBs9REWbbHmPzNZrdx2C9zjH5OokXMjbbwO5RoZDl0+9KIk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(19092799006)(366016)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8eo3kzw2T/nOudpJqgobcmiQbFY9gRxX9f87Sztvtx/wnn2L5zNbXs+iR4NK?=
 =?us-ascii?Q?enR5NARjm9KhS5HN1rl/LskQve5PII5rvE2S3mXHvQbYJ9PEEj5CePApm2Vv?=
 =?us-ascii?Q?3ttlajJO4AlztwZRUuCt+AKE0LjikcDgWQEd6yb0waNL//jMPJybRdWs0vfE?=
 =?us-ascii?Q?2cAY5i0W1FwSRbBBY+zwU9X6L2+zZqKYiydvS0Vo5EMv6bbA43JLcv3mNxHF?=
 =?us-ascii?Q?ko6KWoQkNJXEGch0V1ese64AKHuDl8Z/DoVLpAZq5knO3C6xAa6keuKprbjm?=
 =?us-ascii?Q?2HEczp0N0vbLEppnhjFWUshf0wc3EkFBPJIYau6gAdcpuTxHJOaCP+4lypbg?=
 =?us-ascii?Q?f/E7f0Hr09y4za4oYi3aHpvVYUgnXhMgKuRKPvBmm0EhjEuuFpSU9ESLJQuA?=
 =?us-ascii?Q?ToLc5udLNXurAnPCt/q/ZEOuCVYyK+zPAIY4YHvcl3LU/VWgSE4vNTm0Q5zT?=
 =?us-ascii?Q?XvU0dJp1uaAAUs0V6CptL6lDcW07GSLOJ6ML5eeI1hrNsnrDO4K+DQwkZNXM?=
 =?us-ascii?Q?nW/F1SChxd1x7qS8cq+9ABpM0+mz3L+jSaAEa6lWtMwVG6suR/D55b+sRVMq?=
 =?us-ascii?Q?anY8FAzPcQpoEmyKU6IW01idiIJOuIxtRfMPtRh2lPvJb8uJ7e9083KWHGXF?=
 =?us-ascii?Q?mX0nUFzSQolrgIiP3wIDAtMn2hUjEVHSgrtH+bS8VcWpDqEtFj//XmOC2pGB?=
 =?us-ascii?Q?7z5P4YfPy7am7f9DBaUX1nrgnnr0hDi82m/dNsV58Iz8PwBJ3YGpNGULCqND?=
 =?us-ascii?Q?OOLCxpu6U4Ut8KkrT6s722FuXc8pKSKRjd+CkaUqduTS8wBVVn8xTrZWDQlH?=
 =?us-ascii?Q?Ml1yTJCbHWoRolxLwsibkaX9m5rUPjBLKgFD92pn/KGyx3tZbekC3kHgW1v0?=
 =?us-ascii?Q?dPL1WHRoAypICKEJpyQoodf0z1GZJN/ISYxAn3JtMSFlYEhufkpU4p4ADhL+?=
 =?us-ascii?Q?cT3BLdXCE8NkcKfUIcydCZGVCZlc9SI+tWsRcPndM27vwJLw85f9RmJYMSTQ?=
 =?us-ascii?Q?+t17KKY1SLHSnDn0mRrASn3mvrdtDTmxMatq/DPMwwz0HHmE6SS3yACyGZdb?=
 =?us-ascii?Q?lLd0f/Al2HdvxV68Kagz19T/VeE7hbQqkFsaH5wOQ+cqYcYuOW5sBAVr6gt5?=
 =?us-ascii?Q?YQsYxnF7Skh+KiRRKMztFraUchqVV9qbmi6tU6MnPuXB8cax/n2xTkpqchUl?=
 =?us-ascii?Q?nAdwVKGjuLklEmvKhkc+7vmvUHazcvn9Ofp9/13tbFQIqQDpC+2vOlL/UQ7o?=
 =?us-ascii?Q?XW6MU5W1YpeRyFBzvT7KjtJZH13QNpJmazeO984vZ4P3BYKSNPJ/2qqiCZ5C?=
 =?us-ascii?Q?I+IT0RZVtiPpxWHD/vQbE8LfIuHBife63ONaZCHUTim53HWW36xrVjqnUEOf?=
 =?us-ascii?Q?34xkxX5L/z0b/GyN5eLWb38tPJPyCQ0o66+N0ZERncAQlv70gTlLPbcBqb+W?=
 =?us-ascii?Q?PrmtX66bIwkAIhrEI5MwLZoric21o8wdVkiJnzA2oQIEWMnH4d0O+6eaPqxT?=
 =?us-ascii?Q?oIQpIz/f9abqzdRczYXTR6VA0hqvmgWd0M1lKoGX3mr6UURo2suHXIC7FWlW?=
 =?us-ascii?Q?Y9mATlPP3D+Jsew1sRaq2LpiRQZby/Vh1ULxK4/2zsnX3ims9MJ7ij70GQ4Q?=
 =?us-ascii?Q?8EgZre2FrSopM/FTYa9mQJnauPvqaz0Bq13dUeY11ZEh1otyOrwUaZa3zOd5?=
 =?us-ascii?Q?MPCTwz2BgklZAVYs4FPONLAxc2wPBFITz73CVNNkNMdfU3ThIPkbvOWwnjgq?=
 =?us-ascii?Q?WnPbZYbddVGEXmM3aU/A7HLKgsGNotUlz96K8FOKL8zamxb1sSiy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d8a4ae7-5054-46f6-2899-08df5837b2e5
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB7883.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 10:07:16.4311
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b5mlgtjPXpil1w+yC9JFwNJHg3Fjsl0iS2xRejnC6x9mXwAi76P/y+fPYu/xlRsv81EKkhfqi9xHNH93AgbSc/XqI8DUML96E7pSc8GAViGfpzw3jJFAeQmc3+DHHM6e
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8008

On Fri, 11 Dec 2026 16:57:58 +0800 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wrote:

> mxs_dcp_probe() calls devm_request_irq() for both interrupt lines before
> the per-channel spinlocks and completions are initialized. The lines are
> started by request_irq() and mxs_dcp_irq() completes
> sdcp->completion[chan] whenever the matching MXS_DCP_STAT bit is set, so
> an interrupt pending at probe time runs complete() on a zero-initialized
> completion and dereferences a bogus wait list in hardirq context.
> 
> The pending status can be left by the bootloader, by kexec, or by a
> previous user of the block: the driver resets the block and clears
> MXS_DCP_STAT only after it has requested the interrupts.
> 
> Initialize the per-channel state before the interrupts are published.
> 
> Fixes: 15b59e7c3733f90ff1f7dd66ad77ae1c90bcdff5 ("crypto: mxs - Add Freescale MXS DCP driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
