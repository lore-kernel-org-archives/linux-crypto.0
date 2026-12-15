Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348339;
	b=f6hlvszIVlN2UgmeDmf7nB6yaeMsKxOmIRr3v6KnF35lke7EYRYr+JWB6iaQ7fymQhyY
	 QtQSLeFbBe9vn4FzxHX0JI8+7sspe/knPV7R09S4zHZ1igdcXlDwBzxTc0UwB79XnIm96
	 Mg2UrZJP5rmSXkXxRDEBUwL6F1j+khCpkIT7FN1WR7bAKHRd3JPnIOW5ZvJ6Pcqof79ba
	 uyXHshWkK0dP1RDqvsotSIcw3ElrZXfukR8N9VxdE0M/DA1JV1DweMY1w9Rk840EXPOXi
	 LwQr8b6AHEUfTzOlC84RPp+gJoM9rT7sOZBHekRn5/HLuM6HDCC52PSz2UioovaBL1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348339;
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
	bh=cOqoWnXbk8SigQCmr+F70ZsYaxSi+ZNtAiFaInrsA40=;
	b=IwaYRgogJxduBMOi90mJoyf5bySdh2phxTi4eRQacFU9GorW4HvyKSLAeTNLGQAyYhvC
	 yw6qs5fZI4644uOYtsMI2Ure4NFMuYhMtFYDGEaLEiNnQu2TJis8S7NVhM9zkly+ecUJc
	 gsF1+wNIY+SGsj5aXKqcjkWB3n0fSvhFM+pebuDy5qU9MMFUCzu0SHi8F2tH7K1Q0bhnM
	 84hfU/lh0FIxQFEvhEi4GHQw+Bpp4m7bmz2HH8L5pr7vWO+I9flLm+li91fEs5rRaQ7tc
	 YE4aeKk6ebhXR7V7mncj/ZLKwuP6IlpT1M+ArpRX6LNTIKbYiD61tlHEXhOwENwmgYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LCJCD8yT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.38
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013038.outbound.protection.outlook.com [52.101.72.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7A7606A322;
	Tue, 15 Dec 2026 15:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LCJCD8yT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sz42uTQMUQZeUeElhtjRa/OleqVm268ILll/VqHHvbnN9IPhobU/ha+xfZmEwH2brpDr3rc72vzYfpzTGTPdVZNpT6bPmTDnVoF7YKNF9PAdGgMEaFz+klcBYQNgKa4SMYAWOKPEHXFxkH8lzvBU3BFymFypD3CGrEJI0M3hUvWmRqFmC3R63NJFCoU1kzvckjNjqaRiZmJkGWuzEJoGbtEkUal644Qu+jKhGumKy83KxX/Z5h2Us8vI5NiwxnCCYf82KvUNk+iGNA9e/s2/WciTCzKB565R+naIl4dQNS28w702E709p53TTHTfhEXOgc14aeK0IOS9g0bwmyb86g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cOqoWnXbk8SigQCmr+F70ZsYaxSi+ZNtAiFaInrsA40=;
 b=PM9nZFc8kTDppnFplMU/JZeRkd3X6E1kh6wfuyyF+jO+Cb1yZYnhSsCliN9Sd/Q9RY1W8RNKCT+ZNabOkpyk9jRVGsI5SSLloVwqSWPGwNjdgM6jt4X3lZnN6++nsUzdn0znRdoiBrKZlCwMxXB0KUf2uTqMRyOOTKEEeO8hOXpoksa5UMkwHFfbhu2G8+L90+oCgRSuRZG27pXGJPwtvyHFQ2DV/dAs8jkoL2qgUFRxDAJuAmFl4tEqu4hTIZfjOutw2W+9b4h6RVbCkg7Dxmd4ukPipmkeQeQcRAJ8EA1WCATPXY1SC5I67pZ54VcIwu+UYt0Y0ajXcAv/Lzeh6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cOqoWnXbk8SigQCmr+F70ZsYaxSi+ZNtAiFaInrsA40=;
 b=LCJCD8yTFM05NbFMpFQ4rjHDVMR0VUhZqNPVpy26p5uv9AYDbn+blWdBy3YVA5BVdtU2j1n5JIVGOzGfSO/EQ2LeQ48waFLqEgDfH4rMviTCiVRSNCof3QMrdG6xjfstfU5+444+CE5ENLnNzkzqAOT88Miu9gmywhZ/aGPvjHAYvmQx3kLPtgEl4rQM+qPhCQN45HykG9FnBoFh2TCdPtf1sZI4LbuiLxjwd+BKKg+F4I00LILK7pUddakamw//g/cEovKrBht0oV+Sbe8Rl1gpyFB4c6+OCMah4/Lsc5cafGJiv1iKUfrJhVKQX/+iK0g2T+mdyIHnJMCgWdGFXw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7442.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:25:34 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:25:34 +0000
Date: Tue, 15 Dec 2026 09:25:24 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Stanimir Varbanov <svarbanov@mm-sol.com>,
	Thara Gopinath <thara.gopinath@linaro.org>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	dmaengine@vger.kernel.org
Subject: Re: [PATCH v3 3/9] dmaengine: qcom: bam: Initialize idle pipes from
 slave config
Message-ID: <ayFb5HwMU8YN4OKL@SMW015318>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-3-fba1486dbf2c@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-3-fba1486dbf2c@oss.qualcomm.com>
X-ClientProxiedBy: PH0PR13CA0007.namprd13.prod.outlook.com
 (2603:10b6:510:343::37) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7442:EE_
X-MS-PublicTrafficType: Email
client-request-id: a9f72eaa-056f-42b4-88e0-1181c693cc72
request-id: c4c6de1e-d55b-4ec0-d2f1-08df5abfa9c7
X-MS-Office365-Filtering-Correlation-Id: c4c6de1e-d55b-4ec0-d2f1-08df5abfa9c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|7416014|376014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261022113327099003|261021130227099003|261021121427099003|261021123027099003|261026121527099003|261021135927099003|261026135527099003|261021133027099003|261026140227099003|261022115727099003|261102123227099003|261028144727099003|261026130827099003|261009223027099003|261009221227099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	6U82nj+R+r8ZPq1NifUcIIzfq37+fYULh6ZIOjoJnbYWcp25zoj8GQLv3fdynyhRCTTNAihMlRKYakcY9YgbWbRq7x9Sju4pUMJEHsDLBWbGN4w03zfwo2vpIihgF0VDyym8CM/7JMX29tNoZQN/IqbWfTB0avoMuZf/nFegC109lWre2sx4K6mzlGovNU//u9gs8rD1Mx+uRg4l6PS8uPP15kNxsimZpaOcfaGXyldW7vW39E626KU9EwnO54vl+E/1s0UxJBewRirale4y7wdrim9ugb6aHH1Mm2xo0tqZ7UIJY9Yofa30c2ZgxdtAAFcXZZcEsT9mKqAHeODqQORtJy6DD+BONTuUZtLN7pmzxins6g922vY37MwDWoCDYpheMIXPLAMyMQNE9sf4YKEAkl6T4jmmuvsmEHBt2Qb7dSrRsWcbKy9GfOAeL9spgBA5TFFM09HdDPreDoQIVe5A4nQOBe8YAOPbABzaUMk0X2Iay3be05Nuww8RsHoe3NoPDkWMp1lWNyQ/WCBeLTDQQXoIqV4lZwv1DXwgxgxbF7prMuL99KJ8SamU80uveLs5PlFn96OWqLQ+nuPw9bdxPRrFx6x7z62ifpI5SbPN/NKMAHyoOyoZNt1/OThaon5UWnPmjlbuXaJRC2hA0lIpB7UvIu4bi61ukycId+8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261021135927099003)(261026135527099003)(261021133027099003)(261026140227099003)(261022115727099003)(261102123227099003)(261028144727099003)(261026130827099003)(261009223027099003)(261009221227099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yvMmxGLOrLt4O/msLMWX49xpkIrpgjPML0E/NRq+qFm4He7MX52VjEvUuqpk?=
 =?us-ascii?Q?aUtPlFjm8LbW4Bu1wuaVGvoGj60LJuIJnXEOsgxfZTwChm+vFzkfuvXekhnv?=
 =?us-ascii?Q?4TA2RRIcQuWZmO0qiLLBDtsBYrdy+Zi1Ra9Gt76jqONxv9wNcqCW+MZeg4WI?=
 =?us-ascii?Q?kvFEBJta2dou3ix3anIfij9YX6Pic7wZMoUxHF09v/9J+EC+W8E4cuCO2ds9?=
 =?us-ascii?Q?I+1C1iw6n1ZYGvcFHje4F4yNquwBaQHSvDijMYR5UqJ1v4w1URlyuVWvVEDS?=
 =?us-ascii?Q?BzoAvQHBysc3PCct00MsvQZAHr4e0NPQlHm2IT4R1lra1Z2jsUBb2IIlxxZH?=
 =?us-ascii?Q?ZMgZW74gO+4+eMCfDQP3hPvLerVWubhfsnoSCrckXk3Q3tm0zQcbZYJYSEgH?=
 =?us-ascii?Q?CTe4RiJ/fIMaZDLl7+SvP3oxyPesIFa8URRuj4nY9zzbZe/HTllfadOkS612?=
 =?us-ascii?Q?h4HnvJyxTeTobEeVEML+63rOdhIbkWVoDOkKDZEmK/ZSaOn8xrw/WYvwp2zO?=
 =?us-ascii?Q?TbRSklzqqHc0p5x9AiHy0eCrRepVBVKPGYp/WKPQfjZhMSwAKtyrCqlUoFBd?=
 =?us-ascii?Q?Jx3gVurUrdPTam9x99JFRBgaBGTm7oOoadC92W4rlbnRNXgH1tKEeEpPxlSY?=
 =?us-ascii?Q?L0F+B1TFZRjvKtkFFQxIfh93w5jnTZJI00NGoC0aEWl/YpFsw8U3vrhIZ0/b?=
 =?us-ascii?Q?WIYUbMII1OLMhKl/0zDAtuGpspV7sWKKr/iCaoGopgCDxLMEQKFoossSctxW?=
 =?us-ascii?Q?wWpkFR9LrkreBg+ilBrZAM5bK6ROLZvh/CsgZNcct6aO+MhErCoxxk9KKXXQ?=
 =?us-ascii?Q?/L7i1ci2Dn9jQ4Io3fCi2WvbbWIiCxpib5Z6GbSzU8YZLVI+RASAwShCByM8?=
 =?us-ascii?Q?aRI3KDv08sVC6tBcsjUNI5ZZIeQtuZJCWxEdDWGWIvwwt2jYY2HqJRvau49/?=
 =?us-ascii?Q?nJzCZ6M7jSN85sjvCJzaDdIP6kqTTsO8Cy/U9+TaySab6gsFfRA+AL6FkWxM?=
 =?us-ascii?Q?QdLhezOHZO+V5KzX8khvvp46hgQymCzMSRIMGQDHNtlA84n7xc1qci6GSoay?=
 =?us-ascii?Q?/9TX8VyeQ8eCFwfB6gn59iK/S1nf6bfj+XFI9zV5+LlrIQ1mPjMNr/fURagc?=
 =?us-ascii?Q?ZF0XSvJWc+flMBuU1Apx/On/hTfDPFKydUqpCl6mnsXfbgyVEHJGUwk97g3Z?=
 =?us-ascii?Q?xZjGLVMPP5JlHeNkUxoELVUgz0mysj1QYo55vyViIQN5/sFC5+TWJt59QxU/?=
 =?us-ascii?Q?vNrNN9BHMEcWPB+DJmzo1xKH0R3YuY4lCAQFSwzdyAZEhKtxHAwNFaumWeZq?=
 =?us-ascii?Q?lQYu12ztiqHOrUSuWawdg1ByRWA6jEJSi8r4+1vUd4K+ViOyL1tMmEKQOjdp?=
 =?us-ascii?Q?He2lHXJt6moCNC155hkDSpuFDjP8FMRy2jTCqT9n5bFIrmOEdyGT+zSolEPE?=
 =?us-ascii?Q?HVCH2Eo3MSfzkP1CLJ5bg7mNP79Y+t86pZLBUjwXgLb0K60ZlnRS5irIqPWK?=
 =?us-ascii?Q?JjNqVPe6SgS4AUEHk3QtjQw10rDGyFA7a30g1Pbld9Z/4ybhdINAtXovZ9fn?=
 =?us-ascii?Q?JS5BFWGNsRwhIPzQOe3Me5VSRPNKrOHVHWd7WX3vwMWz7uurBmjRmJ1vWFhi?=
 =?us-ascii?Q?2ysJB8/7JcWufeCqFLi1OeT+/3G783ky3hCkNPWpYrE+li8mCymvxKpMeEDj?=
 =?us-ascii?Q?1I0frACQdKsOjyzygwVei3kO2KT8po/3E1nP4lF+MROKjcSJl7t7Yfb0e7+o?=
 =?us-ascii?Q?/m3XKNW3rTHAiCvijgoyjwmb1MJuAj3QIyDvrE62+x2PVVHKLMzd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4c6de1e-d55b-4ec0-d2f1-08df5abfa9c7
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:25:34.5794
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dgbExLDhiWc431ar8iPOu20/Xlr80KXQttSn9QDeQMFgLXY8VoFlHWZTxT4q5Rbwo9Ihrgu2aHfzFUpuo0zoP2DRV9V/zXgSF9zuPNV4bTWi/wr3cWA7PgV3LRe7nK9f
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7442

On Tue, Dec 15, 2026 at 09:01:19AM +0800, Wenjia Zhang wrote:
> The first issue_pending() call initializes a BAM pipe before advertising
> its descriptors. Crypto6 needs pipe initialization before peripheral
> configuration, while data descriptors must only be advertised after that
> configuration. A client cannot satisfy both requirements through
> issue_pending() alone.

there are submit(),  prep_sg() should just do software descriptor work.

you should do,  prep_sg(), config(), submit()  Or
config(), prep_sg(), submit() for difference purpose.

Frank

>
> Add an optional peripheral configuration that initializes an allocated,
> idle pipe without advertising data. Require sleepable context, validate
> the requested direction and reject busy or incompatible pipe state. Take
> the runtime PM reference outside the channel spinlock and release it
> after configuration. Consume the optional configuration synchronously
> rather than retaining the caller's storage.
>
> Clients that do not request early initialization retain the existing
> behavior. The following QCE change uses this option for Crypto6.
>
> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
>
> ---
> Changes in v3:
> - Add BAM readback and publication-consistent direction validation;
>   preserve ordinary slave parameters.
> ---
>  drivers/dma/qcom/bam_dma.c       | 111 +++++++++++++++++++++++++++++++--------
>  include/linux/dma/qcom_bam_dma.h |  12 +++++
>  2 files changed, 102 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index d8d99797c898cbdf052e29189249987e941c787d..6676df845bf971e308a18c6badae69f48452edf7 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -394,6 +394,8 @@ struct bam_chan {
>  	unsigned short head;		/* start of active descriptor entries */
>  	unsigned short tail;		/* end of active descriptor entries */
>
> +	bool config_initialized;		/* direction fixed by slave config */
> +	enum dma_transfer_direction config_direction;
>  	unsigned int initialized;	/* is the channel hw initialized? */
>  	unsigned int paused;		/* is the channel paused? */
>  	unsigned int reconfigure;	/* new slave config? */
> @@ -564,6 +566,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
>  		val |= P_DIRECTION;
>
>  	writel_relaxed(val, bam_addr(bdev, bchan->id, BAM_P_CTRL));
> +	/* Complete pipe enable before the client programs another device. */
> +	readl(bam_addr(bdev, bchan->id, BAM_P_CTRL));
>
>  	bchan->initialized = 1;
>
> @@ -629,6 +633,7 @@ static void bam_free_chan(struct dma_chan *chan)
>  	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
>  		bam_reset_channel(bchan);
>  		bchan->fifo_size = BAM_FIFO_SIZE;
> +		bchan->config_initialized = false;
>  	}
>
>  	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
> @@ -655,45 +660,93 @@ static void bam_free_chan(struct dma_chan *chan)
>  	pm_runtime_put_autosuspend(bdev->dev);
>  }
>
> +static int bam_configure_channel(struct bam_chan *bchan,
> +				 struct dma_slave_config *cfg,
> +				 const struct bam_fifo_config *fifo)
> +{
> +	unsigned int size = fifo && fifo->desc_fifo_size ?
> +			    fifo->desc_fifo_size : bchan->fifo_size;
> +	bool initialize = fifo && fifo->initialize;
> +
> +	lockdep_assert_held(&bchan->vc.lock);
> +
> +	if (size != bchan->fifo_size &&
> +	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
> +	     !list_empty(&bchan->vc.desc_issued) ||
> +	     !list_empty(&bchan->vc.desc_submitted)))
> +		return -EBUSY;
> +	if (initialize) {
> +		if (!bchan->fifo_virt)
> +			return -ENXIO;
> +		if (bchan->paused || bchan->head != bchan->tail ||
> +		    !list_empty(&bchan->desc_list) ||
> +		    !list_empty(&bchan->vc.desc_allocated) ||
> +		    !list_empty(&bchan->vc.desc_issued) ||
> +		    !list_empty(&bchan->vc.desc_submitted))
> +			return -EBUSY;
> +		if (bchan->initialized &&
> +		    (!bchan->config_initialized ||
> +		     bchan->config_direction != fifo->direction))
> +			return -EBUSY;
> +	}
> +
> +	/* FIFO and initialization requests do not replace slave parameters. */
> +	if (!fifo) {
> +		memcpy(&bchan->slave, cfg, sizeof(*cfg));
> +		bchan->reconfigure = 1;
> +	}
> +	bchan->fifo_size = size;
> +	if (initialize) {
> +		if (!bchan->initialized)
> +			bam_chan_init_hw(bchan, fifo->direction);
> +		bchan->config_direction = fifo->direction;
> +		bchan->config_initialized = true;
> +	}
> +
> +	return 0;
> +}
> +
>  /**
>   * bam_slave_config - set slave configuration for channel
>   * @chan: dma channel
>   * @cfg: slave configuration
>   *
> - * Sets slave configuration for channel
> - *
> + * An optional peripheral configuration can initialize an idle pipe before
> + * the peripheral is programmed. No descriptor is advertised to hardware.
>   */
>  static int bam_slave_config(struct dma_chan *chan,
>  			    struct dma_slave_config *cfg)
>  {
>  	const struct bam_fifo_config *fifo = cfg->peripheral_config;
>  	struct bam_chan *bchan = to_bam_chan(chan);
> -	unsigned int fifo_size;
> +	bool initialize;
> +	int ret;
>
>  	if (fifo && cfg->peripheral_size != sizeof(*fifo))
>  		return -EINVAL;
> +	initialize = fifo && fifo->initialize;
>  	if (fifo && fifo->desc_fifo_size &&
>  	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
>  		return -EINVAL;
> +	if (initialize && fifo->direction != DMA_MEM_TO_DEV &&
> +	    fifo->direction != DMA_DEV_TO_MEM)
> +		return -EINVAL;
>
> -	guard(spinlock_irqsave)(&bchan->vc.lock);
> -
> -	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
> -		    bchan->fifo_size;
> -	if (fifo_size != bchan->fifo_size &&
> -	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
> -	     !list_empty(&bchan->vc.desc_issued) ||
> -	     !list_empty(&bchan->vc.desc_submitted)))
> -		return -EBUSY;
> -
> -	memcpy(&bchan->slave, cfg, sizeof(*cfg));
> -	/* Do not retain the caller's peripheral configuration storage. */
> -	bchan->slave.peripheral_config = NULL;
> -	bchan->slave.peripheral_size = 0;
> -	bchan->fifo_size = fifo_size;
> -	bchan->reconfigure = 1;
> +	if (initialize) {
> +		ret = pm_runtime_resume_and_get(bchan->bdev->dev);
> +		if (ret < 0)
> +			return ret;
> +	}
> +	{
> +		guard(spinlock_irqsave)(&bchan->vc.lock);
> +		ret = bam_configure_channel(bchan, cfg, fifo);
> +	}
> +	if (initialize) {
> +		pm_runtime_mark_last_busy(bchan->bdev->dev);
> +		pm_runtime_put_autosuspend(bchan->bdev->dev);
> +	}
>
> -	return 0;
> +	return ret;
>  }
>
>  /**
> @@ -714,6 +767,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
>  	struct bam_chan *bchan = to_bam_chan(chan);
>  	struct bam_device *bdev = bchan->bdev;
>  	struct bam_async_desc *async_desc;
> +	struct dma_async_tx_descriptor *tx;
>  	struct scatterlist *sg;
>  	u32 i;
>  	struct bam_desc_hw *desc;
> @@ -767,7 +821,22 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
>  		} while (remainder > 0);
>  	}
>
> -	return vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
> +	tx = vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
> +	/*
> +	 * Once published, desc_allocated prevents an idle initialization.
> +	 * Recheck under the same lock to catch configuration before publish.
> +	 */
> +	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
> +		if (bchan->config_initialized &&
> +		    direction != bchan->config_direction) {
> +			list_del(&async_desc->vd.node);
> +			tx = NULL;
> +		}
> +	}
> +	if (!tx)
> +		kfree(async_desc);
> +
> +	return tx;
>  }
>
>  /**
> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
> index 32a321ca0043e3914aae625113bdcacade3f3f82..9760c20a3a8d6aa8ac84c881811c1aa9045fa6e9 100644
> --- a/include/linux/dma/qcom_bam_dma.h
> +++ b/include/linux/dma/qcom_bam_dma.h
> @@ -6,6 +6,8 @@
>  #ifndef _QCOM_BAM_DMA_H
>  #define _QCOM_BAM_DMA_H
>
> +#include <linux/dmaengine.h>
> +
>  #include <asm/byteorder.h>
>
>  /*
> @@ -41,12 +43,22 @@ enum bam_command_type {
>   * struct bam_fifo_config - Per-channel descriptor FIFO configuration
>   * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
>   *                 current size. Configure before initializing the channel.
> + * @initialize: enable an idle pipe during configuration, without a data event
> + * @direction: pipe direction when initialize is set; DMA_MEM_TO_DEV or
> + *             DMA_DEV_TO_MEM
> + *
> + * Early initialization requires an allocated, idle channel and sleepable
> + * context. Reconfiguring a pipe for another direction requires releasing it.
>   *
>   * Pass through dma_slave_config.peripheral_config with peripheral_size set
>   * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
> + * This peripheral-only configuration preserves ordinary slave parameters;
> + * configure those separately without peripheral_config.
>   */
>  struct bam_fifo_config {
>  	u32 desc_fifo_size;
> +	bool initialize;
> +	enum dma_transfer_direction direction;
>  };
>
>  /*
>
> --
> 2.43.0
>
