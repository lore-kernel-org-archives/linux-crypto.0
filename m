Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362726;
	b=iiSJUGFG7itWzIrxys3Jl8Lp30fnNGvFbbDRDMH80DWHzI45H9+MdLI0ql9RScBJ2R9y
	 /Rk4dx/rbcNMk85rKJbv2yAZ5Q9NGUBkDHxJvTnfkzemJy5IVVyVcHryLcREFS3gHbcaB
	 vg3kn+MXbUoJpWFjN+2OcyK3QuSMTGCf76YFM4Ib5m+hJjlpawXyp+0JqPqtvhqSBIxv2
	 KskxUfZWWWt4F4Ac4oiNiAbGy85UfaHfK1iRN/VXP6Cq2ZxfVZTRiF6kqSnSoI2fG9qQh
	 4tHCMZcV+zxJ90Ky3pGVOYIN8bBwUJ2Q24m2doCyJqj/rlugSvhXyfAs7jgbleEZV9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362726;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=35MT8Eewf92J2EhrMXxWyn4lY5yHIOtBGEX9ucbR680=;
	b=rWViBRSkDckItqke0Mcpl/G6rex++Ko7sdLt4HANHy/oRn0fjfCSEkjp4Sc7PC6L971p
	 w8uMfbDCTIusea1vyoZV/76JEDxW+eM45R+V394MhKaPYfoZ0XiCiF94TiVtYoaDtMEdP
	 FyF91N9EITxhgHlFe6k/1fFHlJPBpV/NQpieAzaPvmh+NLhSlWE6IPB0e8J99mrXW10lX
	 kTpwU30ysohmJF6JqMSldUPh3rXO37hJq+HL3jvRcah0LCaEB8c5NxknVOnSoKMOlOmSn
	 j3Xi92pTl4dETgjUvYMOxzBWhGhkOgwUAzkFBqnhT1iNIDrnuAI4mehMGLYCw0LQInw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vh5yuZ4b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.42
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010042.outbound.protection.outlook.com [52.101.69.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88719606A31D;
	Tue, 15 Dec 2026 19:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88719606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vh5yuZ4b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n9N0KzMqi6fI8jTDHOgJBEaAgQdefZhRIP86G5b4Sbtkgwy6Q8374eDYoPXatxyvqofn8nFuB1H5IB8LAlNyMJBOWKInhS8VtvqT6PcKA/0103jz3iiLITIHUR8rfFDDlVb60+UDYoa0PXg8st0RFVNZ15i7OavL+GFRnczvJENFqiNB0v+sJVWNIYVGGQmV3Pby5nMAcwpbZl9Yj/eXzK07yGhkDneq57DteEyBfFOYYqzR5Lkv3Kmc3X7xqQ/Jm/O1J/xpjVeyGf8ruPuCBceTFbRO4+XCFDkaRSryKcUXmrjW+TsLxerF/rlgxfrHEO04RUhxAKZXsMlVrmumpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=35MT8Eewf92J2EhrMXxWyn4lY5yHIOtBGEX9ucbR680=;
 b=odeUlRBEUBQOAjn5lD9H0rvWHSbSN9npnuCVct1UFodRURCal9HYW2nXJB6nuLfz/nPITXQHyMpeSRXwa85y04Uv4Vm2vaCEK4/bivcXM2uQpq+D+rqt6IHA4G2anUkvnI9YAV+KOK0ktxqfVI9+RRcm1cIF90kYthtKgYs8oaaIIYudhxYqfYYxwWe/kyayBrEwv/8pnhZe8aBTHrDLbWOy1VVp1ivfA35SMHk3e9HBFcf7ySjEyjdoG63yze284hdqIrDTu240ivyII8Qyjcowrb1345H7evW5DMd9cB6xgdjkDMdmrxDqop6o+wwb8LssqILc1knssOu/ZxXt3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=35MT8Eewf92J2EhrMXxWyn4lY5yHIOtBGEX9ucbR680=;
 b=vh5yuZ4bOzWsCSFQGUfTDJv4I19RZEG3OV1qS10EtGkAJk11SmDxo38z12FQrdwQoq5VXOW3g0iK2wc0HJiL7Pf/XKX6dsG9wjV8r2gNNJqFQFaDGsxWw0iy4vJw8Ej4jHOQW223HIiUnS8Go51K8agt5wQZ6e1m9C8alcZNT3i4g6/qXEPbthHyJiqiOesFz0HrfQDUAkPWOl2oOwWQ+SWvSrGuRFSQr0pJ7hJJsozKqr4XE415btjP8jPtAElgCNYVv0rJp9FCnGirk7pbSPu33rl/A7ap7OiaP2I3mJlJBKcXVi5bEP9EZ2ubBUBhb/B+b5xsu+zikMGOk0YEzQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI7PR04MB106016.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 19:25:20 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:25:20 +0000
Date: Tue, 15 Dec 2026 14:25:11 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Udit Tiwari <quic_utiwari@quicinc.com>,
	Md Sadre Alam <mdalam@qti.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Peter Ujfalusi <peter.ujfalusi@gmail.com>,
	Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
	Andy Gross <agross@codeaurora.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vignesh Raghavendra <vigneshr@ti.com>, dmaengine@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, brgl@kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v25 02/11] dmaengine: qcom: bam_dma: Add
 pipe_lock_supported flag support
Message-ID: <ayGUFx5DszUMcA-x@lizhi-Precision-Tower-5810>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-2-06fa78ed43f7@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-2-06fa78ed43f7@oss.qualcomm.com>
X-ClientProxiedBy: CPBP307CA0020.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::6)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI7PR04MB106016:EE_
X-MS-PublicTrafficType: Email
client-request-id: 40ad2b1a-b3e7-4628-9446-08e383c04a55
request-id: e8ccf2f3-01cb-48f3-ea9a-08df5ae1286f
X-MS-Office365-Filtering-Correlation-Id: e8ccf2f3-01cb-48f3-ea9a-08df5ae1286f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|19092799006|376014|23010399003|366016|4143699003|56012099006|11063799006|18002099003|22082099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/A380X/pz423mgtCKbwvHdqS5TxngFoaeHRbcXjAgqjrNX7XjX4Uc+oG/JQLc+RDeXCmbmce6cExiTNn5TPPaRtifWBSyTzdv+GzIKD7kr0SDPRzIKmbRwZiEov2eWo8vmnfJk/jhBxrniwoT8J8l3cJgPmXdNDaVLPNfiOQw9lo6Tz6sqFjp+T1HE6npycFsnawOvDh6Dq5z7BECc1sYuCRmiSBXOwZaFWtzp5mmmMgFXljfOv7/kmkU3Lh3v7Ar6s5k/3PidsT7jSAuQmQfZJWo+lXSnfbqNAumK1kaHOm6QCtmKDIwilVDA1Zj1UTiqHsGl+LAJ/E8tuRBR4fryP0FJwESNH6yvpD+IKsiuEC0VfN3xQ62O0BKQEpORUSzMzCf+9dkMJdfpG8mXcp8WHGki5xhKAz8PS94N8OC/GL3sj7jniziVAEUR9HH2iE717fJiSkf8S7fY+BZy6L/jP8KaEnZCB95BAzC1g26GvQhAsbCLk1rNAY9NRbf7KFHrSj4NuBM3RIuHXmwCCemeXHOgCTuSnHL9Dqspcs78p66UkrRM/ikl7MTO9S/WW8m3L9X/4a0zvHJ9ZA1VtYvW2C5iinL3s6uAiviWjp5I9SNGRTAizMTrBi/69B7FpSx0mk7tLuxoFeGwO/4ugnmbuXNEYdbN3I5VF3WYRlXfk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(19092799006)(376014)(23010399003)(366016)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ra4dxOW3VP9oGoaD9cUmswvMwK41KM9V8aqAHbd/t2zGEaQnKHY5J46SDxCU?=
 =?us-ascii?Q?tdKAQbRWy36vHc7Cij6yKd06vq/N+MqMlDZKwRuGOmo2F7n252ES0VlZIKRI?=
 =?us-ascii?Q?N/Cu30X2OHnPwKbx63a/GmKdXHFJmUVUtBi22b68rc0+Key+tOIE2qZqAzHs?=
 =?us-ascii?Q?2/wb0B5gFV4lCBXSXofuDMct72mHYmRZXm5AFCuHLZXzmfI832K1s9e92CKE?=
 =?us-ascii?Q?eqJIjGv9VZXIeM3/+e5XaQxbCD9mieQDAj9ZlYRigEIQ1BhYy7R8uNXncZx0?=
 =?us-ascii?Q?pYhuvSGx0OnSSDfBwniCX21XNUFGkt2ZhcOMzCxw1VBlCAXT2m3mhNqq5GoR?=
 =?us-ascii?Q?DKZcgv7jV8LHt9aN3jBbi3kH1Sv2DQexn5JUU6JQOb1/AVFJvNMj6Vbj0Dxw?=
 =?us-ascii?Q?mWuG+eUsAa15G+5BIqqtConBKOFMYELeLBKT043hlxizgstXtRscxQ3/iqSr?=
 =?us-ascii?Q?fgqZG0hlqe12pPzm5BTkYCZCkj6ZvYrDbh1+PmzWgMNxfwXJLhVtZ9LNgr2z?=
 =?us-ascii?Q?KySBz4zlIhftZlhcz5CxUfcSs3PI+PhBNZo6R0Tmv9R2Y+7kuDVdsC7sW+46?=
 =?us-ascii?Q?opUe3/EV+FhKjZ51EoVuJlNxnpbDKkCl5DLJIsJPhL12hl6yTYnLai8jnQ8V?=
 =?us-ascii?Q?/6rma9pLvqjsFyN3S88Yh1gs66Ek+p3E+Xv7ADuAxcNXMWex5qr3I/E1+4nD?=
 =?us-ascii?Q?kIpv03BLDvoDvAhxk2JwsPAlXm6b8sXeUQRVuo7abhqkHxngXlgsmBx+3T0G?=
 =?us-ascii?Q?+Uqr9MlpB6SCLTfWykUUT7bPA1lujuul3FMdyA4gNRbpbqA4H+heIzxxLLwh?=
 =?us-ascii?Q?2vYN72tLXspajF6x79PRH1uZ3MFOQiUdc2bEiecmSLCwEPIaNcojUnWT1sbx?=
 =?us-ascii?Q?dXPWXk904/6nzIlFbC7cphONM9uC9uG0XMUvq/8mPU8zOfvdKb8YSb0XcWG/?=
 =?us-ascii?Q?pBspWmTCEhRDWPpWaEkg6EskddxbU2X3X4vDlUJnIgenF83UuoDyDAnTdqAv?=
 =?us-ascii?Q?2O93I1BtfDzddLKOprPAlcjVmdHn7kH9bqJ/gzhbc9ZGAskyz4/7hkjd3oBC?=
 =?us-ascii?Q?4i5HmfdgWmcEZGpTJIeTjM+09eQUCgeqD57phVVnzWkVvCmakhTPxOwi/kVp?=
 =?us-ascii?Q?rXm3hU9YXgkfAWwcuDLsmoDtS325vGnjJxxCdT+T7K5nfkjXLBnFOnEI7SRC?=
 =?us-ascii?Q?f4mVhWx6LIKphD7+TRwz8RMJC+ItCkCMNc/jnYkhZLqLMuAGgaVXUfZ+49gd?=
 =?us-ascii?Q?8H5EqtrCj9GfcNJeqtB9GoqZ29p9bLh3qgFrhHDUMLYbiZBrygNBoOg2Fbnr?=
 =?us-ascii?Q?tIcrBfNhRSbwGAIPH0EDFSp10/r4PH3g+G6b5PiENt1ttkCmNcSxgMT33AGH?=
 =?us-ascii?Q?x08T5xEJGKJJfyjn6tyL6FxjmWXrTAbOr3j/ElZH1KLF8d9UB7M2G7AYfdZG?=
 =?us-ascii?Q?pJK1LZeHMlP+FaJuhvYrEKZQiaw4sG2KqJt1Ij+i6TFz8J5nbxL8MEW9NjGX?=
 =?us-ascii?Q?L7GwpX/GPU8/ZHA6fVPuP1DaS5x29RtaTSwEZQYsi8pilta+lSJvAGYCShdl?=
 =?us-ascii?Q?ZXb7+ffXnS9a7BhSwcN4b8CXiC+XYepu05YnRwwl3LeshJKQp5DqH5dO/SZ+?=
 =?us-ascii?Q?pgSU8x/rKbQ1w9+KKE+Q4j6Vr6u0Insepjdn0rLcPeZvnK3v75lR0J3zpK6H?=
 =?us-ascii?Q?RMvt3K/vABilB5slqQAIYgyKiE49EqM2bI3XvTVEt7jsGIjo4BiHKFOjxUAh?=
 =?us-ascii?Q?wkFUfgKCxf9vEod/gTUUVF5FSkj0cmyF5oXOO7lT5pGpnM35R/Kf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8ccf2f3-01cb-48f3-ea9a-08df5ae1286f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:25:20.3301
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HC4bzgw5w9NOKiZW4sqUj5y2eadLL8ZaB6TO+PF2RfyU00P/6Le7cwLfqtSyzeLG2+UUoNxTA44l2VPiQ/nEKQW/iaHOYn3V5RkXRbgRmHdrcCLKYbFkM+D67x+CuLvs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB106016

On Wed, Dec 09, 2026 at 04:08:34PM +0100, Bartosz Golaszewski wrote:
> Extend the device match data with a flag indicating whether the IP
> supports the BAM lock/unlock feature. Set it to true on BAM IP versions
> 1.4.0 and above.
>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Acked-by: Manivannan Sadhasivam <mani@kernel.org>
> Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/qcom/bam_dma.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index 5f213cfeb036c505f6826ff36bd9cf0d7215d4de..a501bc009b24bcc9e0ad8531c0dbbdc067bb5d7f 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -114,6 +114,7 @@ struct reg_offset_data {
>
>  struct bam_device_data {
>  	const struct reg_offset_data *reg_info;
> +	bool pipe_lock_supported;
>  };
>
>  static const struct reg_offset_data bam_v1_3_reg_info[] = {
> @@ -180,6 +181,7 @@ static const struct reg_offset_data bam_v1_4_reg_info[] = {
>
>  static const struct bam_device_data bam_v1_4_data = {
>  	.reg_info = bam_v1_4_reg_info,
> +	.pipe_lock_supported = true,
>  };
>
>  static const struct reg_offset_data bam_v1_7_reg_info[] = {
> @@ -213,6 +215,7 @@ static const struct reg_offset_data bam_v1_7_reg_info[] = {
>
>  static const struct bam_device_data bam_v1_7_data = {
>  	.reg_info = bam_v1_7_reg_info,
> +	.pipe_lock_supported = true,
>  };
>
>  static const struct reg_offset_data bam_v2_0_reg_info[] = {
> @@ -246,6 +249,7 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
>
>  static const struct bam_device_data bam_v2_0_data = {
>  	.reg_info = bam_v2_0_reg_info,
> +	.pipe_lock_supported = true,
>  };
>
>  /* BAM CTRL */
>
> --
> 2.47.3
>
