Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362596;
	b=tR/cOEY+AKg046Z5W0EUY+1N7JtO7Fl1ntVOuaiW8sa/JMnEinfDsGz99MqlMCHy3VpC
	 Z8PIynOHSocckvI71qDHsoBZomMs20Jej+hMKm3Wpu1tbYsgXEyDs+iv4eNzIsn3V2pxY
	 6i3rARj/X9C+Zt+WR+zXPZtpixSqUFbK9wca26vhTbblup79TGK7SSscwtECpcIYU5tc5
	 Z7UkeEepFlSiiGrfbthRwF0pOLpoQ0FOkhwili2XJ9D7C1V2sfaaibkF1vgWQJbtJ0NLr
	 nnQPbYHjDnQ9HILaUdOMwr9vh3TZrS8vK7s6btj7SPXkXX3KU3cO89BlXfyyfCicmjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362596;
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
	bh=YVXpKNRgxuAftRiHNZVd7gmPTB/rvf216uwesliOpkI=;
	b=QBaeWmlH8wWeFCe9wSWlY9rImaaWzGpAoc1GyH/2tkvvIGIsVLV6F0OgmHkq8RTT1edm
	 AT1cvaAdFzJEmcMqsyJtrOMD3KqCGtCq2PfDg7k3vSw4o9Q7Jy/FCVJuOxqyBpwd4GE1R
	 5pEwzMb63WA6t/9OB1CiaM/T6/s00kBgS45bAIxZIyg3+73g3VNfCabYFCthZt/RDE5qe
	 tqydn5hgWtzAJIbXJ0KrdFI9gbZJVRnw5KpsVm6UYfV5YtsIMRvy89Pu8tLk/hOjY0gu0
	 /uHF85J/5y+pTKIGUCKVoldicRZlYiMaukhmZE4arXWxEZGxvTVlXCJVnVewV8PsnNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PuRDO+ZO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.60
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013060.outbound.protection.outlook.com [52.101.83.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D634B606A31D;
	Tue, 15 Dec 2026 19:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D634B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PuRDO+ZO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eoKphY47gTjWDIPIkhC2h+6UXEvSDr9YT3w3BPK9+MKlDkdKEFF7LDdgXtflJk8bxy0HnCB+Pg1R4wnoFBbH/b4sHRsTBg6Aa/YGjxa2DH98lOgRIeugd8tvhi+AXscUmhWcSOQQ08wROjy9XIgJWRBVixRqcu1xY83+SDDEzcb7OmjKRW79JjSJArciQKVLF2ug4LurvKvBiCQY3oIsG2ESuuymy0ixhyY7V8a5K2Pztm6KObZqdgTxB9PU7BKIRxo0I002sd2rMeosAxqxE7ZltYpl12T+MPGkQ2DtaMNT6EgrBMlGeewYM7BwLwKA1mc67CtAJS9aTBokYdO9Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YVXpKNRgxuAftRiHNZVd7gmPTB/rvf216uwesliOpkI=;
 b=WlHKuSN/wX2qMMD2V7uP2HjuZJUdIzIBNOg5LYHZBcyFulIrVEVfABTG06StpATHk0d8eIoFHAVLVu8gwTUP7//JR45rZIt6JGCulKYMc4ZcDQMIiGi4SyPCEFUGG+GY5eFSGqniH8RHAL2ID1n2wIRXL2HWtS8bc8nZMbwaynDqsRrenDICjQj8kcPQ4Ymx8yBFsQqTcAFEOc6MOW2IjLy1C4RxjsZnj+mfHn8/m1uWkF1gcFMDPH/sJrnPnkjg49HzJYebUyOyXxxS1cBNyykQh6ZYQEZIlI4PttDcqPGm5ltuHr78sHwINtYsrs/d90eexkGPiS/bVTNS7X9yEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YVXpKNRgxuAftRiHNZVd7gmPTB/rvf216uwesliOpkI=;
 b=PuRDO+ZOaIUxHbXUjaquzfyT+k8Fuamflj/RUEQQDoY7COtoh/cCYErFUiGsPGSf3qq0zPPB6vjvKLzFPJiSjzpbP9WIFr6qGm93Ti61DcdvXKJmv2dL64jNhAhNFVNmcG9jWBuwjR4eA6irlWfwAqM6dxlCGUDPLJAOC3aOZQdz8ONv9Y7D1FiOVAqEEiNe+HzCIdjYoZj6LZdw2Vy+H/lFDocoDpUjMijFBgpUB8IAMAOxyCdlJsNmd5AXg/MFO2Ocngi0M6Z4A/biK96HfxcND+NnZLk3u9UejRqjpKSvSoB8ceni12k1OVbed2OVTNnY6/aQvx9F+w2DHaU4IQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by ZRWPR04MB259970.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 19:23:12 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:23:12 +0000
Date: Tue, 15 Dec 2026 14:23:00 -0500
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
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Subject: Re: [PATCH v25 01/11] dmaengine: qcom: bam_dma: Extend the driver's
 device match data
Message-ID: <ayGTlFZqLubEPZam@lizhi-Precision-Tower-5810>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-1-06fa78ed43f7@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-1-06fa78ed43f7@oss.qualcomm.com>
X-ClientProxiedBy: SJ0PR03CA0141.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::26) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|ZRWPR04MB259970:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7378d85b-6246-4fc5-96cf-6be51a9dba32
request-id: 0bc11291-7416-4aba-c401-08df5ae0dc71
X-MS-Office365-Filtering-Correlation-Id: 0bc11291-7416-4aba-c401-08df5ae0dc71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|376014|366016|19092799006|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022115727099003|261102123227099003|261009223027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	c1sqHotifoefgMBU/6KdvYqgdKIVhfR0qg6YMgE81M81k6mZ1oNv31xzmqvVk1Gaeh2vkBgIh9R9NNkL7XO0kYE/OLEEwSWKkA1giviuButBMfP+9hQkRQJVKhM54Ridfk+j+B++JqcdkKNPkrsjYpeyFJnGbAf7YETj9rY1EecSvDZwis6fmnkfpPpUYc0o+4GO3lHpp0yrw2yaPl4BQtQkcXJ/pnOdzARmcv8lNeAGTAiR6+Ril1SSCJ8chrMCFj/5smvZfqV5dw8b56kCHDVAwKVmfgiUhoSvCcv2RGaEb5LOV1r4stx8+WttnH+dr3aBKqY1ubiExcYmLwMWQgKkaWrZ7UTpCcEozYkPNEajebdCgnqeTHRp5loTBOiUBKyk98rapLgBmGcmRboT7doA1yIdGOPJQYolGMqB2ihSQjRfnnebDQsxEGKTKZywY/F140l9bQEkT8FnHzC2/RNuQ0hYFMMY0XFa1KwEELC7+ihxLrxz/Yil2S5AlVO2jb8RRW230faoHM4ajPcxQ18OnbS+gNBH1i4weZ8JWg5Tx9CcKsjOMmScmLKxNyTQprJAUBzcFTvr6OBN4OPJGd0Z/wuxxndNrmZgKJtDfD2tkUXkb/1ZhYQ3eXD0Z6MTE1qNdR0ElBJ1pwb0FTtp+GiRoVy4XzHCpEVvZqNiiHc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022115727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cj9YKA2D960Gq6CW17zNerG//ds8Db37G4wZEavkb3X0T8nAH6eb201odc9y?=
 =?us-ascii?Q?cWwC+XNN67lXpJGN0raO4ZyrY0coWKA2KRyxfyObAvc0sosP5j6uN9USKTGA?=
 =?us-ascii?Q?r1T/xWXKVLSHTgLfBuNoXUZnY/9TnbmcpsrdakH2zkJpV0tu06gl9aX+ih5e?=
 =?us-ascii?Q?tOCnWDjPp4QtnbmSiPmQMYG7q7ljDa2Is5t/yxNfX1f4mvJNIQYHYTJhUdZb?=
 =?us-ascii?Q?jrw/cFht4aqR536fQo4IZ2F1hoXd1kG6r0kDbXsDNUbJA/ZB2VlG2piU6tCH?=
 =?us-ascii?Q?5k0Lr1yCJrgaFlmpHLuHAV/Z0tnDuM1NEzZ3/Erkdg+3B0g6fFVZCFgx32di?=
 =?us-ascii?Q?YaXjbm3gOHsjOCa5DLsCOFEnGIU6eyYBL7pg/cY7ZX9L+Aa55xbIFXKF3nCT?=
 =?us-ascii?Q?oNjXntbbVBBlvpQvail4hZOsAMazQktJsMyPamRHtKpq/9LjrzKZq9RGerYF?=
 =?us-ascii?Q?Z0vc5dhUK/3fRIVlKgzBEoswjxnptRWIZi72Sqp+oTNOBxbh4EBUyHIga44f?=
 =?us-ascii?Q?p30tPRwTdFvCXiOE1rW9sSuyY6cm6KIf1hFQSMcZtK+SooovbSXqsGgp2CoF?=
 =?us-ascii?Q?dbAJ5ICxLzRpEcZdw6k+Qc8whH88vIWaqrRE1ZYANLOMcmA7Rgka845piOLD?=
 =?us-ascii?Q?WT4i3pAF683nGdl9s/+c8CObUcYnD5w5GrNj5zzekhA5CuflxG52f53dt5sH?=
 =?us-ascii?Q?FPgQQx0ecXM3JlKGSbAE2aiqH/vYFdShIxU3ggTLZE45UC3QEWhX20ymcOiN?=
 =?us-ascii?Q?Q2tfVGjUu4jm1IQ+zbJtvB7LUiyS8qGNUwFJoaRVrEb+BSGr1ia8QEM+bHQh?=
 =?us-ascii?Q?ZWd6eN/UXa6IK6yw+ASLEe5gY9WDR3vbycbrEMHU2nr8V4bE5Es1hnZwKELp?=
 =?us-ascii?Q?IY/h3ls+kUsfYWvexv/msNY79dfE+whg0K+W4bx9AZR5vkUaVVzsSd3k4Cjv?=
 =?us-ascii?Q?l5y2Xb9Ahz03AjALL1MiACs7azdm9djsNUBrfKwFpIjCxUgmW3HtZ502gLSd?=
 =?us-ascii?Q?3wB0OoSwS9UHzu/6DsP+Wr8pl3Ar/YRihDjZm47TvdRe3Ik+EJ/t1WDpkDU/?=
 =?us-ascii?Q?NabOrEfRNuQBpEwyOijYqdB4P6e6B2EeWZoZie6YDFltiYKTguqzBA9B3ITb?=
 =?us-ascii?Q?Z0aiP2zVMj4CEqXGeSzkQE0lKNN9ajcWnJeMmO6GrNUKmY+UUrrMZJwfhDN+?=
 =?us-ascii?Q?xz9E8emJE9MjTd6iHqz5y3qkeTrKQP9pEWqarOru0yQb6nNObYl4thUNfvo/?=
 =?us-ascii?Q?/wtT48gN9i6Rllipj3Uv+b9LnWfFfHrgwoKHwuVcS2SEXKkEtqj6EAZUGxlb?=
 =?us-ascii?Q?U43Z7QxYXtmz5UQd2ln411ixznAVLbZbC4dVKUy4kb58Tb+Y2HX0fR4k7c/j?=
 =?us-ascii?Q?R13XIRVieehaCLMeOAVYB88L8FKyTIesvmVBiHFynC1bnPgCAraH29wbUx7q?=
 =?us-ascii?Q?Lijk7Z7T/pApDKR0K3sIUssD0tDbxnPiluMejsskcYfip/tZlL/mFv3DWS90?=
 =?us-ascii?Q?PVXni2rHKPiR+RzeaDM4yOt6xa/yzh76kBN6ClMsaDFc8NB5yBXJVrso8IqL?=
 =?us-ascii?Q?7JgosCGBm6TfDxKz+VCRD48t+f2MjBbm2H8EAbmo6Yohs+6hlT6Du56AJBVr?=
 =?us-ascii?Q?2a8gXBsnbtlShSrNay0yZb2smN8XW99spEhKV1GNjD7vN55876B6EY2QIiDO?=
 =?us-ascii?Q?snIM8pHVryq2m+fELrnsS8i/wLe14vCX0/6cySQ15lxOwKN0MSrf6kJ7l0UX?=
 =?us-ascii?Q?F+ECXnqGfmmFY/r5yVltjAukTDm78f6ZZFtaCjkwj27fAusit5vI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bc11291-7416-4aba-c401-08df5ae0dc71
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:23:12.8975
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jB7mBjdpuSJCicOXCgecFJQN2vZOHPi7yuxUBHim/ZFbpQA3cFt8rw6a3kWucjr6xrjvwXlvFzjEmdBvdrPcC6wLOYSpCFRU4s6yWTBtZMIlp9RXrMgGgqidJ5byx9T4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZRWPR04MB259970

On Wed, Dec 09, 2026 at 04:08:33PM +0100, Bartosz Golaszewski wrote:
> In preparation for supporting the pipe locking feature flag, extend the
> amount of information we can carry in device match data: create a
> separate structure and make the register information one of its fields.
> This way, in subsequent patches, it will be just a matter of adding a
> new field to the device data.

Create a bam_device_data structure and make the register information one of
its fields to prepare to support the pipe lock feature flags.

Frank

>
> Reviewed-by: Dmitry Baryshkov <lumag@kernel.org>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
> Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  drivers/dma/qcom/bam_dma.c | 34 +++++++++++++++++++++++++++-------
>  1 file changed, 27 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index 823b92099bcca95170d260602a4d84938c2701c2..5f213cfeb036c505f6826ff36bd9cf0d7215d4de 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -112,6 +112,10 @@ struct reg_offset_data {
>  	unsigned int pipe_mult, evnt_mult, ee_mult;
>  };
>
> +struct bam_device_data {
> +	const struct reg_offset_data *reg_info;
> +};
> +
>  static const struct reg_offset_data bam_v1_3_reg_info[] = {
>  	[BAM_CTRL]		= { 0x0F80, 0x00, 0x00, 0x00 },
>  	[BAM_REVISION]		= { 0x0F84, 0x00, 0x00, 0x00 },
> @@ -141,6 +145,10 @@ static const struct reg_offset_data bam_v1_3_reg_info[] = {
>  	[BAM_P_FIFO_SIZES]	= { 0x1020, 0x00, 0x40, 0x00 },
>  };
>
> +static const struct bam_device_data bam_v1_3_data = {
> +	.reg_info = bam_v1_3_reg_info,
> +};
> +
>  static const struct reg_offset_data bam_v1_4_reg_info[] = {
>  	[BAM_CTRL]		= { 0x0000, 0x00, 0x00, 0x00 },
>  	[BAM_REVISION]		= { 0x0004, 0x00, 0x00, 0x00 },
> @@ -170,6 +178,10 @@ static const struct reg_offset_data bam_v1_4_reg_info[] = {
>  	[BAM_P_FIFO_SIZES]	= { 0x1820, 0x00, 0x1000, 0x00 },
>  };
>
> +static const struct bam_device_data bam_v1_4_data = {
> +	.reg_info = bam_v1_4_reg_info,
> +};
> +
>  static const struct reg_offset_data bam_v1_7_reg_info[] = {
>  	[BAM_CTRL]		= { 0x00000, 0x00, 0x00, 0x00 },
>  	[BAM_REVISION]		= { 0x01000, 0x00, 0x00, 0x00 },
> @@ -199,6 +211,10 @@ static const struct reg_offset_data bam_v1_7_reg_info[] = {
>  	[BAM_P_FIFO_SIZES]	= { 0x13820, 0x00, 0x1000, 0x00 },
>  };
>
> +static const struct bam_device_data bam_v1_7_data = {
> +	.reg_info = bam_v1_7_reg_info,
> +};
> +
>  static const struct reg_offset_data bam_v2_0_reg_info[] = {
>  	[BAM_CTRL]		= { 0x0000, 0x00, 0x00, 0x00 },
>  	[BAM_REVISION]		= { 0x1000, 0x00, 0x00, 0x00 },
> @@ -228,6 +244,10 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
>  	[BAM_P_FIFO_SIZES]	= { 0xC820, 0x00, 0x1000, 0x00 },
>  };
>
> +static const struct bam_device_data bam_v2_0_data = {
> +	.reg_info = bam_v2_0_reg_info,
> +};
> +
>  /* BAM CTRL */
>  #define BAM_SW_RST			BIT(0)
>  #define BAM_EN				BIT(1)
> @@ -421,7 +441,7 @@ struct bam_device {
>  	bool powered_remotely;
>  	u32 active_channels;
>
> -	const struct reg_offset_data *layout;
> +	const struct bam_device_data *dev_data;
>
>  	struct clk *bamclk;
>  	int irq;
> @@ -439,7 +459,7 @@ struct bam_device {
>  static inline void __iomem *bam_addr(struct bam_device *bdev, u32 pipe,
>  		enum bam_reg reg)
>  {
> -	const struct reg_offset_data r = bdev->layout[reg];
> +	const struct reg_offset_data r = bdev->dev_data->reg_info[reg];
>
>  	return bdev->regs + r.base_offset +
>  		r.pipe_mult * pipe +
> @@ -1234,10 +1254,10 @@ static void bam_channel_init(struct bam_device *bdev, struct bam_chan *bchan,
>  }
>
>  static const struct of_device_id bam_of_match[] = {
> -	{ .compatible = "qcom,bam-v1.3.0", .data = &bam_v1_3_reg_info },
> -	{ .compatible = "qcom,bam-v1.4.0", .data = &bam_v1_4_reg_info },
> -	{ .compatible = "qcom,bam-v1.7.0", .data = &bam_v1_7_reg_info },
> -	{ .compatible = "qcom,bam-v2.0.0", .data = &bam_v2_0_reg_info },
> +	{ .compatible = "qcom,bam-v1.3.0", .data = &bam_v1_3_data },
> +	{ .compatible = "qcom,bam-v1.4.0", .data = &bam_v1_4_data },
> +	{ .compatible = "qcom,bam-v1.7.0", .data = &bam_v1_7_data },
> +	{ .compatible = "qcom,bam-v2.0.0", .data = &bam_v2_0_data },
>  	{}
>  };
>
> @@ -1261,7 +1281,7 @@ static int bam_dma_probe(struct platform_device *pdev)
>  		return -ENODEV;
>  	}
>
> -	bdev->layout = match->data;
> +	bdev->dev_data = match->data;
>
>  	bdev->regs = devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(bdev->regs))
>
> --
> 2.47.3
>
