Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797030782;
	b=yyZWWng6sMvO0eb19vvjit376WGJzftVQtXU5xcklauyXWVfL3xhaOHsL7IT4VXV+1mp
	 0ajWxLz5HHWhCzna3sZanq3k6iZWgwNp1vP54Yv6tJLBY6CvWVe3J6fxjhp6sr0vHO+W8
	 vT6tcZrj/7VsElgnEyLVM3Jx1ur7EhQD2RLUY7DgcifZEF/lnm5ZkEi4g7TMzopJEMo3z
	 MlGQ2WtV/uMAXUsv9mIEnughX1n3T5c9IKzw3uT4XaFqj468xjBnI6/PpaHfrAHBPGyJM
	 gdzNB6dqULJYS7M79ONSdjfiOAGKCmD6gD2pW+jJO4AVykMYstEhfpykeDknwdT6Fug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030782;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=+ZdludnctvaNW1P673HCygPtrqbKSa+NbvguJv6GXYs=;
	b=pJQnSS5pDeNDmAXDUFagscHD+fNKhJdQB3I/gvG7d9UxUOSJjfe3/bIW+U+K7LT8X5l+
	 iAX6BD4kqANeRsN7SXh7Ey9FMTSEMBu4PoFIHw/alzOsT5Xwfgq+W87+pWq0iCFPRRsZu
	 bOARJW9ZIXmIU51hZpywUSqevmH3sHiXYcbcTm8pVebmenhsL/R2OGI8/dvwGFtRd/LR/
	 pU1fpEl4etgpi/tAhokzMAlLh8q3SWGScoA/CBuqB5sjfoFmwNoeUookCcaE54W26gjNd
	 VfuDHUhJvBHI+/zCyeWhMxP3Sv92pMmXLjf3jlTzscVKItO3obEgCry44e61rQ7a0PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bjiAVgdA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.3
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010003.outbound.protection.outlook.com [52.101.85.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE91606A31A;
	Fri, 11 Dec 2026 23:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bjiAVgdA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n01Dv7VJHfXZhpJJC/8bV1IHUgOdiheKnjvp3QTuFs3U9byDcHo/ILgBYj1yWxA311Azd3P1bHlh11V+KO021oBUnI2Ucwu3QKGh4DAZmXC5WYRdzc8tClGN8wxFL0XBrDx/2WmL/4FXCMux0Syby5f3YZgJauuY2L3HiZ7XTd/uAXN5xUd5eROqucntiPoENUvFzBij2lf0o/ONhdUliEx06BaAV5RrhExk2CnvS4yVNJhZ41dJ1cGM+IVNIr3scR/ZkODvFh4DWhEHgyqbb81xaJZ9FSvxCuw/xFRKulcoStVaSqUcRLF2M4aBD3SK1YGWuctoBsfGVKUuz93hgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+ZdludnctvaNW1P673HCygPtrqbKSa+NbvguJv6GXYs=;
 b=A0et/z3e962PjXAeOyz5o/2BWk4NYjODW5FHXxmoNssOSg1ZTBV1GcQxN5FLlE3j5CrmmtPpBpmgOn1zBTM6cU02KbkRtl0zP3gL1Fw4dLQkhjRsgPUf3fI9peYuy/u9dFnUh+hfr5/i5o0tohF6tNliwilvlav74ZCOWmooh1ts/L+NvnMMATkJyIQeSzPzmyCDtUXyFs3kBdtWTX8dWKzq2K53m2/J5HbIDDBLJk1URu8V5C/cVAHMQ559KU2aFP6WJeT7Gqm+aU8hGedAFKjrL5v4gXhU/P7kJ2XJVHZmVOl97DWCeExgX/FB0lgCJV1tC9U37295Wd7ZBwejlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+ZdludnctvaNW1P673HCygPtrqbKSa+NbvguJv6GXYs=;
 b=bjiAVgdA7CFK8Eklm/u7yb6tHEujljZGSeknb0sU6rBZYc+rbjslE0gm6DaHHMyAYJTu5IWFLLGPCgirIjbku6gs8SkLuxdoRtE0uPOrnIvw0CmJj4Hhjihe6Poy2rjzKbI+DrElyp/jxGgMitqs30ohe8TDhzhs/h2seh5t830=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by IA3PR12MB880721.namprd12.prod.outlook.com (2603:10b6:208:713::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 23:12:57 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 23:12:57 +0000
Message-ID: <c00d74a8-bdd9-4f27-9335-369596f291ef@amd.com>
Date: Fri, 11 Dec 2026 17:12:54 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] crypto: ccp - Reject MMIO resources that do not cover
 CCP registers
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
References: <20261211073731.28593-1-23159100078@stu.xidian.edu.cn>
Content-Language: en-US
From: Tom Lendacky <thomas.lendacky@amd.com>
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261211073731.28593-1-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH5P221CA0001.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:1f2::6) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|IA3PR12MB880721:EE_
X-MS-Office365-Filtering-Correlation-Id: 3058fa14-a3d8-4f75-0cab-08df57dc4aec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261009221227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	oupb4NTpo6V7UXqV8iCuPsa4uHKfyIil9UIeHe+f/dDcQTBBcLz5jQa0ftSIRFp58XQgOgHL9H+dY+CzAUGIuiSkbRAMT9Lyvd4jbch7ZDFXHbmopTIFAiIWNrkdUvFTcbXM0DrHGKiuuKn3Gqa5OQZydN/M50PFVXIOepPiTdN926mGNh//rsyaI/6Q99iDi27E5ANC8Q2bfDUzDSlBZe4x8CHlnQ718jelKtoqDFqCKZIOXEecmlYw5syRd6k4ryWezmWQs4csD6mM4or0eaVVWnZEzkkPFOVnmvfUG+UrMe5tpphEGDwl/60+UOr+4dxI0cVNqr1hyApaVjX9fBPw9Okj9nFiz7ieKtsL75ZgUrv8F7L9SHMsSB1m+90GkFeR/P8k2IRFhpPy3AteYnqLRYAc/F95XdDtu3yPNS/CQDPJrIMrnO6FJ2cm8/fayMmz3dPuvYvD6IMuP57xWQB+nhPP7M6v2t/w2Rr8opY7h1j8tWDeOhlKkJZsO2E9DT2eRn9W1dOfEioWJJtOBO3BY5olmLA/zPtHvgJcvm6Sb3aIg4caLEkNbhSeZIMxos0oodv5dVXIYkwulHQOOmbLm4uH+JamPY+5v0wyibmpgt+ORxX3A/WI6nek3ZSF
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261009221227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eEJ3SFQzTlZTd3BkYXl4alZwSjNmblVxVmZLOTk3elNYNVZsN09mVE0rN0ow?=
 =?utf-8?B?N2FJWkdNNU9IaUM2QjROdUtGN3hHRzJxSW1kUkNkOU5ob00wKzJzYmtQYyt5?=
 =?utf-8?B?YktDVXl6dEJ3ekJhKzJDaVdGaytINFZvN0pFaVhXdjlaMGVtTnNxU3J2bkJY?=
 =?utf-8?B?aEkyb0tzemRUWDMzQjhKTmxIODVLZUpQdk1WQjQwMTB0anQwK1lqcjVxejNq?=
 =?utf-8?B?UUxieHlvQjdvR0dJN1FGN0FNUGw3SnF1aEhFYXdQZFRmZFA5R1hFeFY3MkIy?=
 =?utf-8?B?NGZ2bGtZNVBmYXB0bkYxSnR2NEhjN3BiRVZwSnkvL2s3b1ZtNTFya3MzUkRP?=
 =?utf-8?B?WCswcHlqcGdYM3FiZ0dvNFNQWGtHVFlLOHRLMk0yQjVTcVQrSXZjd2FCMjhm?=
 =?utf-8?B?VFBnNUhoY0lha0RHdE9sMGpneVFjaTR2WnFGbzM0eThFTjZsYUtrR3FFY29Q?=
 =?utf-8?B?cVZQWXEyWS84eE50NG40R1pEdnBvU1FvWkJVdUxEWjhpWE9EbC9QanZLVjFn?=
 =?utf-8?B?VXR3M09wa05tNzNvalhKM2pKd1cycnNFWWV5QUZ2SE9JMWhqdVdjK2tyeVJ5?=
 =?utf-8?B?dWs4V2Z2Y1J6K0VkbUhxV0hyeERsYmV6VU03U2t0U0FncVVVVVE3SXZrakU4?=
 =?utf-8?B?bFhiT2lMRWNsZXIrZ1dqRWRleEZSQzdkUXdSNnJRTnJrWWFHS2ZoenI0ZUYy?=
 =?utf-8?B?QVF0dDJtOFI0MkpQdHRxNWVOemtHWUNVY2F0aXdCS1FhcHptZVJtYzk4TldZ?=
 =?utf-8?B?QXA0NXdwR2lrMDl3Nm9PcWF6TkFwL1AwRXFCTUVKYmtKSXc1OTJJeDN6RkdH?=
 =?utf-8?B?K1B2K1NYTWVDcHhMUmxjaExZQVlMMU5FajdYTDRxSDZhZUZab21TM3g4eUZj?=
 =?utf-8?B?djJXREY0K0g4eWorMENQaE8xcEg1SGU3bWQ2U2RNQU1HRUhVbXhSWnFCMFFa?=
 =?utf-8?B?Ri9VMHlnNzVUQndCeW5jdjZZQnhwaHJmdStFMTZTRlRTM1JMNGxGYmN4NlBu?=
 =?utf-8?B?cDRXNWI5MUdyUEVlWC8rNkMzVU05NmFuNlZRMThBLzA3QU85K29jKysxT1li?=
 =?utf-8?B?UlA5c0EvMDh4YlY4KzJEU3lWdGtwaEZlandISHNSd29pd2RFQUR3U0w2S3BF?=
 =?utf-8?B?eTZUaHE1SmlUaWJPTEJnRjFwRFdEWGRVSk91Vi83REJIUzhZVHJlRWZtOHdo?=
 =?utf-8?B?UklBdE1DT2hjMW1LTzFGc3NwK3hmMHJLbWtqL1BRbWFDVTE4SWllaTQ4Yk1h?=
 =?utf-8?B?SzlvZWF6Wm41WWhsemRqdS91MkVnOUF2aGxzZ1FMcHRjNXFUcmZlZ3dubU93?=
 =?utf-8?B?b2prYWNGNjlvanV1K2dtc1RhWlhlWkdRV2liS2M1S2R2Vzl5OGNoMER3UUdS?=
 =?utf-8?B?endPa0ZMR2RpUG9KaW82cW5vOEcyVVM1cmZNNmZ6NlBWR0ZUWi9wT1l3RXdt?=
 =?utf-8?B?ZTE2WW9WcjV0VkJUdDRWQWtRWXhKOVBaWVpSV1JOeldsSzI0MlptSEZsTjFK?=
 =?utf-8?B?Mk5EYXhWL1lJcUF5MEJjSWgzVU8xd3JQMGJnbnRNcU8vcHZTcFQxakNhUFVN?=
 =?utf-8?B?c0hTTmYzWTlGelFJSVcxaU05V3dkYUVaWHlSK3k1ZlRSSEFnMGM3NXI1L1Ru?=
 =?utf-8?B?NEFUUkZHeDNVQTMwUVBRd2ZzNE14WWFrTitZQ0EwTEN6eFYrczVlVmZKZlg3?=
 =?utf-8?B?ek1mVlA0V2tTSE5uQTlpTkJXR1M2QUxUcUtnOG9uWDZWTmRjL1pGT2h6dkRN?=
 =?utf-8?B?U1o4OHFzWEFrS2FNcm9KMUhSNU9zSmo5THhFS0xjTlNVVUhKNUJWV3hFNkh5?=
 =?utf-8?B?a1hQLzBDQU5ETnBlSWJQU21oWmN6T2Zvdk1PL1hWNnNnb0ZpSjFDa3B5MkVH?=
 =?utf-8?B?cmJqUmVWMjB3U0Y4Y0xaQ3IwcjRzbXpoeXZzQzVkeWd3VVVnaVFqcndiVmZm?=
 =?utf-8?B?M3h5aUFBUCtmYllVOVdDd3lpYm9zbWZZSzA2ZWhxNmtDZVZoM3NXUTJMRUEw?=
 =?utf-8?B?QXcwcDd3QmVVSWpWSWhFV3IwUXhnUWZNNnQ5bHBvajArUCt2WjBqRjMrU0hv?=
 =?utf-8?B?QVlEWEdaR0JXRXVyOHFxN2NCSWpsU1lmMExiSXdFS1IrN3ZyRkp4TGhab3NW?=
 =?utf-8?B?amIwMmZYTkduOXlXMlB0cmxsSGdlVWpqZklHTlM3MFEzOVZEd1N3c01pNFlB?=
 =?utf-8?B?K0NNN3NrT045akNmSDVxTFNjRCtpdXBHMFEzVFpXUjdNUEltZ1JzSEJENy9S?=
 =?utf-8?B?dVo2RmlYY0xrS0kxUU9PbkFLbDFpSGc2YTZ1SGpoQit6OUJqWVlVaTVIR1Nl?=
 =?utf-8?Q?mGSkZDVFLBIy8fU1CZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3058fa14-a3d8-4f75-0cab-08df57dc4aec
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 23:12:57.2833
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rLu2IarnuiFOGCPFgLmLgvcgryrveLFrqlIyws61pzSyOrpdYwns1G5CXpplpER674zKsXYZqS7eGohh5qUrtw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB880721

On 12/11/26 01:37, Shuo Qin wrote:
> [You don't often get email from 23159100078@stu.xidian.edu.cn. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> The devres conversion removed the MMIO length checks from both the PCI
> and platform probes. A mapping can succeed even when the resource does
> not cover all registers accessed by the driver. PCI CCPv3 starts its
> register window at offset 0x20000, so a short BAR can put even the
> initial queue mask read outside the mapping. The platform variant uses
> offset zero but still needs space for the queue registers.
> 
> Record the required register span in each CCP version descriptor,
> including the last queue or configuration register and its access width.
> Check the PCI BAR and the platform memory resource against the span at
> the version's register offset before mapping. Return -ENODEV when the
> resource is too short.
> 
> Fixes: 970e8303cb8d ("crypto: ccp - Use devres interface to allocate PCI/iomap and cleanup")
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>

NAK. This is not needed as AMD BIOS controls this and configures the BAR
properly. Have you encountered this condition or is this just something
that AI found?

Thanks,
Tom

> ---
> Changes in v2:
> - Validate the platform MMIO resource before mapping it, using the same
>   version-specific register span as the PCI path (Sashiko review).
> - Update the subject and commit message to cover both probe paths.
> 
> v1: https://lore.kernel.org/linux-crypto/20261211030519.22853-1-23159100078@stu.xidian.edu.cn/
> 
>  drivers/crypto/ccp/ccp-dev-v3.c  |  4 ++++
>  drivers/crypto/ccp/ccp-dev-v5.c  |  3 +++
>  drivers/crypto/ccp/sp-dev.h      |  1 +
>  drivers/crypto/ccp/sp-pci.c      | 14 ++++++++++++++
>  drivers/crypto/ccp/sp-platform.c | 14 +++++++++++++-
>  5 files changed, 35 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/crypto/ccp/ccp-dev-v3.c b/drivers/crypto/ccp/ccp-dev-v3.c
> index 60a133e23e5f5c0597ed8430caec6f760881351d..3fb8c067f33ecbd47e63833e4e3b0d05eb63e7c6 100644
> --- a/drivers/crypto/ccp/ccp-dev-v3.c
> +++ b/drivers/crypto/ccp/ccp-dev-v3.c
> @@ -585,6 +585,8 @@ const struct ccp_vdata ccpv3_platform = {
>         .setup = NULL,
>         .perform = &ccp3_actions,
>         .offset = 0,
> +       .io_regs_size = CMD_Q_CACHE_BASE +
> +                       CMD_Q_CACHE_INC * (MAX_HW_QUEUES - 1) + sizeof(u32),
>         .rsamax = CCP_RSA_MAX_WIDTH,
>  };
> 
> @@ -593,5 +595,7 @@ const struct ccp_vdata ccpv3 = {
>         .setup = NULL,
>         .perform = &ccp3_actions,
>         .offset = 0x20000,
> +       .io_regs_size = CMD_Q_CACHE_BASE +
> +                       CMD_Q_CACHE_INC * (MAX_HW_QUEUES - 1) + sizeof(u32),
>         .rsamax = CCP_RSA_MAX_WIDTH,
>  };
> diff --git a/drivers/crypto/ccp/ccp-dev-v5.c b/drivers/crypto/ccp/ccp-dev-v5.c
> index dcd6aab51e4767fca9e36c80d26155303ec1b722..e155d3e5a093d7dfbeca2d476319620b37a5d11f 100644
> --- a/drivers/crypto/ccp/ccp-dev-v5.c
> +++ b/drivers/crypto/ccp/ccp-dev-v5.c
> @@ -1115,6 +1115,8 @@ const struct ccp_vdata ccpv5a = {
>         .setup = ccp5_config,
>         .perform = &ccp5_actions,
>         .offset = 0x0,
> +       .io_regs_size = CMD5_Q_STATUS_INCR * MAX_HW_QUEUES +
> +                       CMD5_Q_AX_CACHE_BASE + sizeof(u32),
>         .rsamax = CCP5_RSA_MAX_WIDTH,
>  };
> 
> @@ -1124,5 +1126,6 @@ const struct ccp_vdata ccpv5b = {
>         .setup = ccp5other_config,
>         .perform = &ccp5_actions,
>         .offset = 0x0,
> +       .io_regs_size = CMD5_CLK_GATE_CTL_OFFSET + sizeof(u32),
>         .rsamax = CCP5_RSA_MAX_WIDTH,
>  };
> diff --git a/drivers/crypto/ccp/sp-dev.h b/drivers/crypto/ccp/sp-dev.h
> index a83751cfd00603c609ce037d83bbad39d7e87387..4bf7d6281a43d6aaf3933445ac85011a454ac783 100644
> --- a/drivers/crypto/ccp/sp-dev.h
> +++ b/drivers/crypto/ccp/sp-dev.h
> @@ -41,6 +41,7 @@ struct ccp_vdata {
>         void (*setup)(struct ccp_device *);
>         const struct ccp_actions *perform;
>         const unsigned int offset;
> +       const unsigned int io_regs_size;
>         const unsigned int rsamax;
>  };
> 
> diff --git a/drivers/crypto/ccp/sp-pci.c b/drivers/crypto/ccp/sp-pci.c
> index ede6ff9ad0c24e3207df0f8aa449d6b7b8ec5744..7cfbe69b5667b638f608b6139c42617cf0d43fcd 100644
> --- a/drivers/crypto/ccp/sp-pci.c
> +++ b/drivers/crypto/ccp/sp-pci.c
> @@ -232,6 +232,8 @@ static int sp_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>  {
>         struct sp_device *sp;
>         struct sp_pci *sp_pci;
> +       const struct ccp_vdata *ccp_vdata;
> +       resource_size_t min_size;
>         struct device *dev = &pdev->dev;
>         void __iomem * const *iomap_table;
>         int bar_mask;
> @@ -260,6 +262,18 @@ static int sp_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>                 goto e_err;
>         }
> 
> +       ccp_vdata = sp->dev_vdata->ccp_vdata;
> +       if (ccp_vdata) {
> +               min_size = (resource_size_t)ccp_vdata->offset +
> +                          ccp_vdata->io_regs_size;
> +               if (pci_resource_len(pdev, sp->dev_vdata->bar) < min_size) {
> +                       dev_err(dev, "BAR %u is too small for CCP registers\n",
> +                               sp->dev_vdata->bar);
> +                       ret = -ENODEV;
> +                       goto e_err;
> +               }
> +       }
> +
>         bar_mask = pci_select_bars(pdev, IORESOURCE_MEM);
>         ret = pcim_iomap_regions(pdev, bar_mask, "ccp");
>         if (ret) {
> diff --git a/drivers/crypto/ccp/sp-platform.c b/drivers/crypto/ccp/sp-platform.c
> index 3f9843fa77827c9be17b26d8a5e4d2fd2c5e4ec1..a1c230a5d3e08e8a3b606a4a2e93660f732c1b76 100644
> --- a/drivers/crypto/ccp/sp-platform.c
> +++ b/drivers/crypto/ccp/sp-platform.c
> @@ -98,6 +98,8 @@ static int sp_platform_probe(struct platform_device *pdev)
>  {
>         struct sp_device *sp;
>         struct sp_platform *sp_platform;
> +       const struct ccp_vdata *ccp_vdata;
> +       struct resource *res;
>         struct device *dev = &pdev->dev;
>         enum dev_dma_attr attr;
>         int ret;
> @@ -120,7 +122,17 @@ static int sp_platform_probe(struct platform_device *pdev)
>                 goto e_err;
>         }
> 
> -       sp->io_map = devm_platform_ioremap_resource(pdev, 0);
> +       res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
> +       ccp_vdata = sp->dev_vdata->ccp_vdata;
> +       if (res && ccp_vdata &&
> +           resource_size(res) < (resource_size_t)ccp_vdata->offset +
> +                                ccp_vdata->io_regs_size) {
> +               dev_err(dev, "MMIO resource is too small for CCP registers\n");
> +               ret = -ENODEV;
> +               goto e_err;
> +       }
> +
> +       sp->io_map = devm_ioremap_resource(dev, res);
>         if (IS_ERR(sp->io_map)) {
>                 ret = PTR_ERR(sp->io_map);
>                 goto e_err;
> --
> 2.34.1
> 

