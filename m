Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797446504;
	b=j9Iy6YMHyy9bqbLZFfq+lBuQiHSoD2s2Q4HwcsENqgheV1ee0UlKS6Ad5wnLw5Zoawys
	 HgH47HOWxvyO7jbWUAe0vic2+GdoXr9NPu6S7jgtrMQJURj6+RVdvVQd4H+MmYtXP7ziG
	 7cAskD9mIn14KcX71dWZNLw1mQ3+zmfkb0r6NbzB1TgMDnBtYCXn/mv8vpXrAPBK6Bu/G
	 jUX2j6gmWSEnr6WcXgV2/oXisWD3XeYkBRg+rNV2MzXZXlt/MVVsL4DlfAtQw8d+Rk9a8
	 el8QyvPkcjcOG63GUGFFZglwU0XYceuolQ79tRT9HVXREziEv8C7wdJ7PdqDUbhOicw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446504;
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
	bh=bLuKuLAvTpIsE0Sv78TV+syuFQL/2UJfrl9wH7Qj6ys=;
	b=2y3BBC4P0u0xRQQNeUZ8yqKdFd65idi4OVhRdjIzIjYv32dy0V0CUnudtX9H3KPfUByz
	 ZMI2H4jXqLUxH4p789Lo/phhqkwwq1SLwXQIemaP5S4/xuMGRk5JyEUFQ4OC1wjCxBEcA
	 4rfa1HKpAnm9zbwSLtp6AYk6/uK+hcoWvwxoejCmxTE9WLnMwKPLfIFvTDHVykDH4E2He
	 206uDSMcBr6Tn6494z1CjVNd6y/kFh+DbcNY0VFWVoAzUuOjU/+h2vyXx8yU3pA54j/Lv
	 r356NLSShkz3/pvktYTq9EZzUDmeoaIcMqwklm0JIREe+evTixK/270j6KZCcgJ7Apg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jOFGHBjx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.62
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011062.outbound.protection.outlook.com [40.107.130.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C13606A31D;
	Wed, 16 Dec 2026 18:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jOFGHBjx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ej5z5rVvw8GxxIViyWEsVviX3cTMqtm61X/nQfbq7eEX1BUrPx5jynzIvK1noFs1XJBtdRSiVopUsJ5KduSKtyJbxYsXFvRHDH5aJZivD6z2swYukSy1Z2axugeZiaO0OuufDFzEaOU1ay00eh8rnK1TGQZIa19pSa10XdLFyMyy/pzv+/x+VDbotP4X888tB8zBKT/dW5ADdx6X4wvESfdgErBKhguQQY0nHZOXSlr8X+FbqQfHAR2BiXE42obzCKosteqhUjQwa1pZtbksuZISZSoRxSPN1RognIdFZPy4KDxHFmxhqdSTg8RONxgVV/uqiDwQe5Nu+tDGNr4RJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bLuKuLAvTpIsE0Sv78TV+syuFQL/2UJfrl9wH7Qj6ys=;
 b=H3QkdMhzx0Cf1LZlqZxCQuWuglfjgzh/iElg2XFPAKwauDwSv9K+uB9Fk11triRhudvUHbzLa84F3dkvJNh9mJUO1vf4ywwlN3fpOD/A/XuLM1uQuFJ5Wg2Ci+F38calEUotUD7/ng8nNQydqePoWmqWyr7AKVFGext6/zqHXMLcuLNAdtEgd0wFUvc9AQEd9CPOybnqOFAcZceCf+Ht+uE90Ob4j0Qj/+yx7sucRiL7nakxbCiFKd2B9XH4ZhdcAa1Cprs4wBUPD4zC3SNRPY46ycoU5bu0NkqZiLPPVtc14Cn9Yhmoyc9ZKjQc6KBMz4WfENwjOwmKNgoInpT/Mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bLuKuLAvTpIsE0Sv78TV+syuFQL/2UJfrl9wH7Qj6ys=;
 b=jOFGHBjxPS6IK9lHk/DWOYiDYl3PnbulefyG3CuORlPzPfPzLm/h+Kl4zp0uRI/0lfwcyKuUzyLJ8Jr5/iJkh2B6af/gs2rlwWtCILwzp3s+RmoVW+f+jIrZrpSxjaOdtq5AagTLWy7QSipFnRMTcepLKOQP6yloNNeWujumOd6a3RHZKWAMwD7lA5ZmiT9yXHCKxrUTPuTSZRCEwJ9SQbedHIyDg7T4nHFYTh39SeT3W9JezTK0kUvtkLl6asFtGDhHHlORJ8/6c075p3AvCZwYwjxXYq7RnXAR2zxQSK+RvBlJ2q1eyTWcvS0HB67I/b6VidbfvYYBBO8Z6Eg7Dw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB8283.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 18:41:40 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 18:41:40 +0000
Date: Wed, 16 Dec 2026 12:41:31 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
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
	linux-arm-kernel@lists.infradead.org,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Subject: Re: [PATCH v25 03/11] dmaengine: qcom: bam_dma: add support for BAM
 locking
Message-ID: <ayLbWyT6cMwAxJ95@SMW015318>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-3-06fa78ed43f7@oss.qualcomm.com>
 <ayGXfVPLFWGWc62s@lizhi-Precision-Tower-5810>
 <b26oaf37z3nfb3soenljxbljyybfgw73pr47kd6l7ivgjcpw53@yqjsma4kdb5o>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b26oaf37z3nfb3soenljxbljyybfgw73pr47kd6l7ivgjcpw53@yqjsma4kdb5o>
X-ClientProxiedBy: CPBP307CA0004.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB8283:EE_
X-MS-PublicTrafficType: Email
client-request-id: 76c95eef-c9b4-4df0-9156-38e7a96ad5c5
request-id: e8ab80fe-b5a0-4b9e-c1dd-08df5ba438ef
X-MS-Office365-Filtering-Correlation-Id: e8ab80fe-b5a0-4b9e-c1dd-08df5ba438ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|19092799006|56012099006|11063799006|4143699003|18002099003|22082099003|261022075727099003|261022105027099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261021135927099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iFkU6av2RLRFsINti7eNWW51O3UXIarLiOOYzzkyq5PJ8nlQ8Z2Dd6n3p/EkGCQ7cwDuHnVCFmxd2lVrJ2cyr89a4vxsQ59I+pFG1TmubPQZLJ2JMpDKlc/ambaqU7rUMcMjq8X/jDIwfoRS+UK1n1Nimk1F01xm6lAutDgGXLhdYseGMiiahGKD+OX10d6K5rUD5OIpHaid0EnUU9YXwESEktfOTwtyi1TDBwzH8pqHg65Hgl1IPVZrCFrdHNX/eoZLlWPW+eFwDT+3duWB6IAHy1L42bQt95I3vZLJ/FjU2ufB1XRJ65QMExcnUdMBAXgaOGqGTUrTe168Ve6fN0mOmkJzLHWDbmZiiclye9QVUTM0cJBPoomqggVj1o2Z+q010dvohVJB9jflWBkSyGoXURaPoYbaEw8HKAI8ARk61ih/mAogAiJh9kC6zrNaSWJDtv4GaaHSiDiQqSFepWQHcbwjRCejn/S+u7EJgHZefSo6FPe/nch1veZHEr3tYxn2VkXV0As/VSCFGsHlADuobf5Ls/+q++aBrewLo40MmfoLk01g/SZZp9T0GcusXzLD0u/icqMg+HCrnNxjFGSTp2L9aLWEHULbjQjnoeDUOjI/u2DzlounIpADHG0azRdsCpgpiEr8Y+n8QgqoKaFodotkBdF8Mzubfw5w+TU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(19092799006)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021135927099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?usjCshfX1oIK3z5H25kaUDJrQb7g8XrS28CAJbegjWRnNDC0N4JyujlJbU8B?=
 =?us-ascii?Q?Neno25mHarYcIyYel6sHZ4IUC6Qnzj95kGGkxqlLpdncCVz/NfzK1y+S58xd?=
 =?us-ascii?Q?/wXnVVfAE0+ma1c9j7Osu7uZuhWCDdSQJw3G7wqAywoaLwGZjunFevD24xMh?=
 =?us-ascii?Q?hgzvhbF71M6nHo4bH867KwaxLCSW6NEuKMxKBBnjga49vNJWHCsfY1dO0YCf?=
 =?us-ascii?Q?pgeNtkqodRut6SKIwuiKLVlvVxQVFXjPFi985s6HXXZa2klK1gJC2s6RbFOA?=
 =?us-ascii?Q?RI3dLkHPc1Vd/qKPE90NOaMVmCdYIECqijxz0S2iE3a+3RmZ39vJEmv9qx4v?=
 =?us-ascii?Q?/+m1frAfkmIOTNVjT65tGNbIjjJOXONYhqWr4AsO2K0noUwfDRRvW4OPxGsm?=
 =?us-ascii?Q?Bw1ytj8usRYWucX5D1E+siCXgLNU2Dj7khpsTGiI9K+Mec8ib3neJVlMIfX/?=
 =?us-ascii?Q?UfUIRp95b69vluX6ckI4vcizL3PFBTOz+i+VpFvCjKFxR7MPfhM9a2GywBRq?=
 =?us-ascii?Q?wz6ybZbQp+tFhfjFGoI9gmOg8maXrCijQaKCncTnaOEkQbXd7m9aIIzkYg19?=
 =?us-ascii?Q?ZDqumXfb8828Szq10sDpzMO/DKAD6dy/Rghiil/WNx1vaPqKK/mJn/oHSK2q?=
 =?us-ascii?Q?m7+vrvWED6MK/uOZObeiE2zwjt4G26BXueb6Mt6vyArwEZXliztQ0zTi7lvX?=
 =?us-ascii?Q?9UcEir75QDqyqU7CG09d6OvEg+e6fP2v7LspZVByRVPXp2n2lyf0jXo2JEQ5?=
 =?us-ascii?Q?/ph0plc5WNZAQD9zfijmJjNI0O6IgXad5twGP0hvrN35zcy6KCeYLrJN1Zrw?=
 =?us-ascii?Q?PIxuM6DLUJjYJi8733LRJ6lMIbybPS6Hq8Zk51oIuyr/f9SrHooGyPEwJ+Jz?=
 =?us-ascii?Q?2VeOEIs13u1QObaEwZkgy3aNG4pIx9THQ7kpMDpbYSJiyjL2u8xHRH9Pk8mE?=
 =?us-ascii?Q?n73m+7KTK+t7cISayh7pJ81GoWnoa0ryGwMN6lD2CqvBzu/UYZqVHOigitgX?=
 =?us-ascii?Q?TXzsNWBPvvK4qzKNr6IGu6Kn72bx5J7M/xFGZsfhO8NpuYXuPoijODK9CUOW?=
 =?us-ascii?Q?jnyZC7OlSShH8jgO8mCJPHxvdVkzfNhmDesGbMB0v5/J6zJvejHveAr3VijE?=
 =?us-ascii?Q?nne8CROgjOmjcwfkWNY6tZApDp5LNrKBM5zrCq3ugf/QXi7P5EKziGhh6pNX?=
 =?us-ascii?Q?AcQyE9H46BHwimVY653dYIR333xB+oSi3d2cZtAskCYUsOeznQrvl6W1ZV/5?=
 =?us-ascii?Q?qZPLMPjVGZw1aprKKu/EY0KPAzowYmm7XyM9bOAn6SOM3dq9kwIE3/IK0zz/?=
 =?us-ascii?Q?RVpPTPHD6jSkm2jUhnfLQc2QqQ/oIShpGmCj6bkEM4Nvur6gHGQ75NK+LrCE?=
 =?us-ascii?Q?IfmJRvY2eGJbAtB7/ygxDYGp4L1a82ftm6poofY1XQGf9iYcvR7s6g0II0v2?=
 =?us-ascii?Q?XEqHBptuC1tgB1wvMEmH8YzYpgcP0I1sAHkGodPVTljJa4VgN9harsPNXphw?=
 =?us-ascii?Q?CWRtAePLxR5x3eRh2prSaaKxYbeWKqqkN2r9lnnLGCCbgLj/47nLngn7SeHg?=
 =?us-ascii?Q?749IJfU106Qu27hwvScajhGVlY8YIaFMgFkv7+N5vacu2Be+SPRu4syaEz9I?=
 =?us-ascii?Q?5Y0Vcrxpckv7ykMnfS1ijgY5tF6hZ/0JRxqSOCMhD7+hiDQ/wOBdN8URdmz+?=
 =?us-ascii?Q?AtDvYTfhoEUq4EE1biSjqk6xDhjPjqWy6Jr1OaOZcu8i8EFJvnBoyX46iyTM?=
 =?us-ascii?Q?Qh9yoq7pT8NjQXKVmfA397rAbeYnltbNRP0Aczr7RNVtn1PVXLUv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8ab80fe-b5a0-4b9e-c1dd-08df5ba438ef
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:41:40.0232
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: onuODt3CLhLfy+UIfV3Uv0SrBuE3QIFxmXgFAy5wSUxrvdbDiBF28z6OUKoHNuccXG8mmjkWyNMwvCmb/ZYdpwlNYVcxFMy5v6jBO3Uyqg1avjngvdtiLwoRql2uLB5w
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8283

On Wed, Dec 16, 2026 at 02:21:55PM +0100, Bartosz Golaszewski wrote:
> On Tue, Dec 15, 2026 at 02:39:41PM -0500, Frank Li wrote:
> > On Wed, Dec 09, 2026 at 04:08:35PM +0100, Bartosz Golaszewski wrote:
> > > Add support for BAM pipe locking. To that end: when starting DMA on a TX
> > > channel (DMA_MEM_TO_DEV) - prepend the existing queue of issued
> > > descriptors with an additional "dummy" command descriptor with the LOCK
> > > bit set. Once the transaction is done (no more issued descriptors),
> > > issue one more dummy descriptor with the UNLOCK bit.
> > >
> > > We *must* wait until the transaction is signalled as done because we
> > > must not perform any writes into config registers while the engine is
> > > busy.
> > >
> > > The dummy writes must be issued into a scratchpad register of the client
> > > so provide a mechanism to communicate the right address via slave
> > > config.
> > >
> > > Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
> > > [Stephan: came up with the solution to write lock/unlock descriptors
> > > directly into the FIFO]
> > > Co-developed-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> > > Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> > > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > > ---
> >
> > ...
> > >
> > > +/**
> > > + * struct bam_config - BAM DMA peripheral config.
> > > + *
> > > + * @lock_scratchpad_addr: Peripheral-local register address to use for dummy
> > > + *                        write operations when queuing command descriptors
> > > + *                        with LOCK/UNLOCK bits set. This is not a system
> > > + *                        physical address: BAM command descriptors only
> > > + *                        encode a 24-bit address relative to the peripheral.
> > > + */
> > > +struct bam_config {
> > > +	u32 lock_scratchpad_addr;
> > > +};
> > > +
> >
> > Sorry, I don't understand overall picture for this. Do you want to DMA
> > write data to lock_scratchpad_addr?
> >
> > if that, why not use
> >
> > config()
> > prep_sg()
> > submit()
> > config()     //switch FIFO to this lock_scratchpad_addr
> > sbumit()
> >
> > issue_transfer()
> >
>
> Hi Frank!
>
> No, this is the address we put into the command descriptors used to tell
> the BAM to take the lock.

I need understand back ground, is it new appended desc or combine to exist
one.

> As the kerneldoc says: we need to do a dummy
> write to the QCE registers and this is where we write to.

I know you want to write someting to some address

> But we need to
> transfer that address to the BAM driver. Vinod agreed that the
> peripheral config is the best (or rather: least bad) option.

I think peripheral config is correct path. But I need know if
lock_scratchpad_addr must be added.

why use two desc can't do that?

Frank

>
> Bart
