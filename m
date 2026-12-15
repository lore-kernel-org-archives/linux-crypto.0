Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797363599;
	b=ayco2V52VK5CzPeU8KlgFWuy+Jm1+AWt4U85/hOHR5XcIRSlXR90clQ40Qxi8BeEEI81
	 HbhJLTRa1Cjr4SwW2r8m8GLxwhZMV2Wth9C6H6R8WKLTyx6/QgNjT6+LVsOz6L/pKTSH7
	 LfTQXeJS/skcAYnzcCj5n7RxldJWV0RNWEk0Sxwm17dFL2a9TqH7IruP54T9v+UkTzpUy
	 v8e9ysKbFxQsRdn9DUfEdlE81DfN1FhHuXL4qLQi2xBM89bzzDFMYeLAeWZQXC6hafIpW
	 j9tJIiU2Ju1CGMavZHo972hW4dOpVC2C0EFPPw9KVDj71jJAiGjDIHFVgyGCUM1oHpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363599;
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
	bh=qNR/bnqr61MmxdTe5Mgza6L9bG2E5jRlYivcIzvF3mg=;
	b=YD+iq6OvQD/LN5y54GOeolL83WZ06haFk1MSnKV+yA5wAHOdydQw9sUSXr2sRIPyQe5/
	 9ntu1D2Cs8i02vcTsXgxb4HReA6tF7JomqHVuJea9PAnFjgt2HCL2V1YfOTIrOqEwgKLw
	 SZ+v74qF9ws6K/3/aOHo0rvyP/tBc8LtBLUyEGWfl3Izb1M69mUXFikYO6c2t0GD3877i
	 X1FzoPAp1hBCOKG6WKChb8rgG/78QiP1n/RqygDq9WNELOJogszyFTm67gc0c3ySDvN2V
	 TqSKTwZJgvEuoBKBHtSb5Ya52TNdxtKdmFEx8X9bzyRZ6GYmD0vJAz9xXNKQwdAvvTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AGgn0VWO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.6
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010006.outbound.protection.outlook.com [52.101.69.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6265606A31D;
	Tue, 15 Dec 2026 19:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6265606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AGgn0VWO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FaMPDxj87q7tjB4D/iu/VVj4P8elFK/xdTVI4i24eyGC2BrMoqkNN0I6bi2neUwpZg+QZMMWkaDau0Q/zw8Ui/jNM4riCS+NgrehrJulNWXLd7wCDLX2F8Sn1NhsIHdnEsdITxD+uBus6blbYjht3MEOXmtFqZi52e77EbOy8U4ynOVfZMJlVZbgIZVH+QbaXSF97yzoEpUOncU/yv57J8zCqgm7e6BWywpvxXldk1CwiPMXVJxbarx9+POqrQZLAO7VP5RGnZUd+Q2XV9f20lXUZ8I88DsgUgDbWbHGamrSgpK7oCRotsRefVGPRrXGp54eeyLpzh4JQf6Ur5Wvsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qNR/bnqr61MmxdTe5Mgza6L9bG2E5jRlYivcIzvF3mg=;
 b=ACr+zHYbbyy2/mwHfL2HjOR7SicxF2dNbmtAhajylUkAr4hDpOFGrJpMElrGBvoG7vI/4J/p0eSICYhdnapozlplpgGtH1T+ud5tFjcA7VG4KCzSkddRdvNGAgkbxgxkD+RGDARelPFkfH/Ixk/eWdxHAKXZcQ3O/1/EjDl8cGgIcGPXEvncLkRUMA91y4U2beHn0h+9vpOaGEsHjCeY2FJ//AnUrnUN0A3E7K/DzRMZVH5q0s3BC+ghQ6/oI6pjQLKlCby+CaRgZ1t6lrWli8ZEgSelhFdjZIF+vof7p0iCfytn/pDPFsgs3CKlFnch2MIZYQV2Ol4RgAt4vwsA6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qNR/bnqr61MmxdTe5Mgza6L9bG2E5jRlYivcIzvF3mg=;
 b=AGgn0VWOxl4+Lz6bCnWpOSQPIUFJuW4d8CrDB21ZwaWCw/dVafWPN1de+wKnzYY/QmpTg8RYhLN8ubb50epv5F4M27Ytc3gw4QZL3B+gZNV5FpFx5pPnDo+k2Nm6ScWCU4Se4CEPQMytVT/MyzS2/HoMf39Y83ao6kyoAkYn69x5HXHJxD19+DEE5x1w5Kcr8FfdapSufXaZCS6z/GJrS9YUypgv2AJghBtJ3jeXkKy6NfX+kto+dFS1d1UC7thl3PTCt1ulwf6pMcPXk+jKD0ew1bv5eo6+PHpNbp+8Zb2aD4yhwpl2dfLVBYNVXprLKKgUvIFZgLijXjoWCFDJLQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11216.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 19:39:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:39:54 +0000
Date: Tue, 15 Dec 2026 14:39:41 -0500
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
Subject: Re: [PATCH v25 03/11] dmaengine: qcom: bam_dma: add support for BAM
 locking
Message-ID: <ayGXfVPLFWGWc62s@lizhi-Precision-Tower-5810>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-3-06fa78ed43f7@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-3-06fa78ed43f7@oss.qualcomm.com>
X-ClientProxiedBy: SJ0PR13CA0045.namprd13.prod.outlook.com
 (2603:10b6:a03:2c2::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11216:EE_
X-MS-PublicTrafficType: Email
client-request-id: b4840055-b580-41f6-aebe-90506d83e34b
request-id: 63b5dac9-c9a3-482e-06eb-08df5ae33180
X-MS-Office365-Filtering-Correlation-Id: 63b5dac9-c9a3-482e-06eb-08df5ae33180
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|376014|366016|7416014|56012099006|4143699003|11063799006|18002099003|22082099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261021135927099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	seZtIen8j/ZKON+uXBb2Vb+Q3/70fl0T4zX9O8AXKJxkhmV3CXKXQ6f4b/OGU5P4cD4oh0AmfKzTbWaS34bq+YMdPVT6KuwgwGVAuO5mXRFb+J90MIkNHxz5Y5hdtEDGWuzqAcPYPXdjbmayb3WIucjd9v/UJuC4lgK8G3xx1gFscZpN+E966KcplZrAOvxE4r3m/zBjNQu1GXaZmP387mQAuhW+0FXW6f/Fr1OgzPX+seNWqCPBrX50cNM/oicL9mVdqZnyr552vAgdZWTQl4miNsl63BkP80QMMAlc925Vt0qzCnmxyxKc5ZP6MnBKraZ0f8FN8tYSEgwlIhlZ3w5XuT61GMcvxe2OhhKCsD212ekrgdi8RMI1hcM7Q8uIX4DCP7a2NfiBocXrgpneHd5JJdceg7rz7HTnHFEA2ICVdOKy4/TyEaDdQwNd80mD95acsrFGdMuCcIM87zBAgYWm+Gga0thhBpY/HdIuuxcvrGASwraj9HbS1tcrJ6Q/AJWl5AUHYOFhLhOFOsztppMn0P3Kel2865mpNlYaF9Z/COqSPq296h6pp2qTteOkui1IuKYStgGyZXIlL4JO+KV/JlcEDCNlH+L/7Ndum9aNRbgM7KR3pqbQYIBtojN7Gq4KRaGahaVVxmpfS7uLufBnNxXAtoS7IEGOR3MuAPQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(376014)(366016)(7416014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021135927099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VFTydQJhLnxpBGu5tzRAaXPxsxORe+X2EqXtCKYXi3TeRredS5qEwo1817D7?=
 =?us-ascii?Q?RMAeM+xKCpjWSNIBPXv2HEv4umK5olSTA85KxWE0Mxs1uxZ59wxrodF63VfG?=
 =?us-ascii?Q?Ud6XfwjIZ22PQlRM6dOOFRItOUIDt8nB6P4d2qXafD3T9bUjVv00WWSwTiz6?=
 =?us-ascii?Q?j3lu0iQNZwIJpt9ts/7hb0OakZ3xOp0O56JJjrXDa2BxatPv5OsysW/fSdSF?=
 =?us-ascii?Q?Zq4irDIJiMS9D0RSyXp45Egqvjs6mqpmixewT7LuKFqejR11LsL5GFhGxHMy?=
 =?us-ascii?Q?GbbcC9T0CxB0OzPHRdOUDhPPEdq6Xzxi/fPPkvW87QQI5KCgTGJB1CysAdqi?=
 =?us-ascii?Q?wFwkhM40yfqhXr+5d9qV9CIFM3L0CKLyewF7nXxKkXN46LCHFLWrGu3H3GYa?=
 =?us-ascii?Q?fDcsKGr5q16NlcIEPAZwWmRi8iDSRAifNMROYaGsorTzKlkqX43z6sjMsgHM?=
 =?us-ascii?Q?hmBfGwRoHwaFzG28SVYivVs8TaVTL5ip0jEYhx5TQI2GzY99UwLOUYFRDa/h?=
 =?us-ascii?Q?4BVKoeT0YG+np5oRiwDT3ER0J5kinoA9OBBK+9ZxsF2+6UyQa9Q5mdWnxqiO?=
 =?us-ascii?Q?Q4XamD29Jqvg7I61YDjHX62uf5u1ca0QLExSUZi+F7r+T69jyDqajWrMAuCF?=
 =?us-ascii?Q?j48Cq47j27BUptsWoLp4tNhGMknPQwRlTmDJOLqgLGMIkknbtplU7B2whb76?=
 =?us-ascii?Q?StJV5E2eFx7U5F9Kh6QAVcZEA9J6EB3fk5DeV4CDA8YZv4wJ3YuQj9xPlLPj?=
 =?us-ascii?Q?NsaeEL6Ru9XzlV/fAcwyLHQPU2UUseaPOQ0WHo62g5tqz4bomdZdH2I12gy0?=
 =?us-ascii?Q?DplMLQDPRKA3+hc+PqDNs+Fo2MMM0PtTg7AuJYfT1z+ErS4QYAYUH3/GUFqj?=
 =?us-ascii?Q?LDdZh3zgzNQ9ehFoz6nNwyXbvEMGvWwLRyDwLPKZs30Jbd9cdxcwzTJHW6GP?=
 =?us-ascii?Q?xLMAM6jZxnTfixP5JSAV/rcJfqqLdtQ+0Yg+3pNaWmzNkw7j7VH6BBwaPfvn?=
 =?us-ascii?Q?WUEOaxG6NzUr+UOH5Ofmbid+v8UsY2IiFyvR+ZGKZgzNFl5NjPHjfry7XMQG?=
 =?us-ascii?Q?hdSoHM4dHJPwFoIcVI5+fmzrcaW/jQEUkiNPylf/3l0ICagU4rnorFRGtfhd?=
 =?us-ascii?Q?UOAmBM9A8WOmhuXU+RaNPK/fDCZ7Gi9TLn7YaIH86Yb2gzmX0kPxnj8pN+LJ?=
 =?us-ascii?Q?zgE+MF2Wg7A87VQDOX4hbfkYABfPqBfs4yQbgEzgH/X+sSRBg9ZKzDyvY7qr?=
 =?us-ascii?Q?EqQayvKQwUN9b8HGqW0RFXVMgPKTODOe6mEXjUeh+m85iuAPjVZ588/CQELt?=
 =?us-ascii?Q?UFFXlP+1xMziXebezd9hdphTUFMNienConmIwcXaPvl/pgdK1EU/6lj2+qBa?=
 =?us-ascii?Q?tITW8zyNgjRjxvg7+r+GB77FNyvMFIUra3pZu6ZB+yOXIjfJZyTyX3VaOvuK?=
 =?us-ascii?Q?e2yOu7rp1NTMYQf0LhE3IWmqh9qtBQ+I4hePh/objxNdx01KH0QgYMov4+Hn?=
 =?us-ascii?Q?F+VZWLFio3DbYOmhdf0nrtbPsSKwPDeyr05BiFLVg4r2qOG0LmkntqbFFC94?=
 =?us-ascii?Q?QJIjlIG/c95YSqohN1RKJA4ek7bY7xZJvQIY4sBXDoe0Tid7MQ98JhUt7njK?=
 =?us-ascii?Q?5np/14h80yJhBXepFVnBqeXksEZGvSIdARzbDaFEcD8P1pO3vJAUmYov2AAO?=
 =?us-ascii?Q?9lpPo/tpT+M9KbtXz+x9r794vqczWoo8GVswfkDQCrQRulVDmcvfK0MJ6UgX?=
 =?us-ascii?Q?7wU0+9V+Mbf+ClC0H/5oqNR8F9Mvum5DA/XUp7WmEiIQFr8m17nL?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63b5dac9-c9a3-482e-06eb-08df5ae33180
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:39:54.5098
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K6XxnNt67KuaSdS1+ziIWjGGiEXs0/Ve42TtpOJTHohEDfARDnByU0sVtwiczsSennSwIIakZo6gYdT6wCE3Q1RdH3iFavjE93hY5lSxxJhcisJ5NkG00aGLeRUROn1E
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11216

On Wed, Dec 09, 2026 at 04:08:35PM +0100, Bartosz Golaszewski wrote:
> Add support for BAM pipe locking. To that end: when starting DMA on a TX
> channel (DMA_MEM_TO_DEV) - prepend the existing queue of issued
> descriptors with an additional "dummy" command descriptor with the LOCK
> bit set. Once the transaction is done (no more issued descriptors),
> issue one more dummy descriptor with the UNLOCK bit.
>
> We *must* wait until the transaction is signalled as done because we
> must not perform any writes into config registers while the engine is
> busy.
>
> The dummy writes must be issued into a scratchpad register of the client
> so provide a mechanism to communicate the right address via slave
> config.
>
> Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
> [Stephan: came up with the solution to write lock/unlock descriptors
> directly into the FIFO]
> Co-developed-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

...
>
> +/**
> + * struct bam_config - BAM DMA peripheral config.
> + *
> + * @lock_scratchpad_addr: Peripheral-local register address to use for dummy
> + *                        write operations when queuing command descriptors
> + *                        with LOCK/UNLOCK bits set. This is not a system
> + *                        physical address: BAM command descriptors only
> + *                        encode a 24-bit address relative to the peripheral.
> + */
> +struct bam_config {
> +	u32 lock_scratchpad_addr;
> +};
> +

Sorry, I don't understand overall picture for this. Do you want to DMA
write data to lock_scratchpad_addr?

if that, why not use

config()
prep_sg()
submit()
config()     //switch FIFO to this lock_scratchpad_addr
sbumit()

issue_transfer()

Frank

>  /*
>   * prep_bam_ce_le32 - Wrapper function to prepare a single BAM command
>   * element with the data already in le32 format.
>
> --
> 2.47.3
>
