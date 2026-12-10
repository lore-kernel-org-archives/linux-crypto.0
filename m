Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892344;
	b=eRip9DCMpsT8h/QYXYOa3WL2kz+qhSmcEd4/Z5Wq3vVD76X5LbA908l1m8zZEfgLgMWF
	 2aOO4qP6nebYWzrS4pDHU+2BZtJzvGwSuxCZgBfDiEV1cEp3HUnx+9C5HWTLzOsE8LlUw
	 reQm9TQ9FNxKXMIZZOPPuUjU3idfF246AsX05qHhZij0Iq6DKbd06Z4Kp6uOemIjkSa5X
	 Tnd3DsoNUobHT7ZPROPCH6rO9afw14sSkvZ8+VqETKSCJ5YqFcXGt4pwiMk7+ENJjgDoA
	 Bru6VIcoplEmLjj2qs5IrKwrm4CGeX434emCsO9zNEAC59q/xhD9icuurQC/nQVRHww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892344;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=+4jS/a7A+yKQQKkcwiKou4Y5Yt37iarO0GnpPLEcTlo=;
	b=fsDq0yyQ4l4Kj+e1xq5C5le6Eww8VumJ+RrbXMrpzCsd71z3Ye714OEQ1YaIdy4IDSxL
	 A9JEDEYIw0Xi29LxBQpxGv+Q6MQg0IBmf4M+o/jCa5K0PcFO2zeUz8gyJjPXhtPmHC8CX
	 E0DVHnKpgTIWk7X80oE7XtmhbYAAkuwTSrhXMUW7HTTg91Z0V8GHb7zmUnr/T2mSpHPLp
	 figOLDJqGpJbWtcu/USdc8iZOFGUYnDarXZFWfJspSKgezXi6AfKMzK2wvGQS4k//EONC
	 E07HYt4inv0QqvPozh31QtwBaJO8/YrU1A+MFvWhjznSiWrdg9879khYR+xGAm1LiIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=PTqoLloK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.55
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012055.outbound.protection.outlook.com [40.107.209.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF50606A31D;
	Thu, 10 Dec 2026 08:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=PTqoLloK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o9p9QODUnW9JwrqmrBXAezIbbOG5hhls2vLE1GigQmyaEKp8rPiBKCJdXtvyu/72iT3l8F0xom9ONz7geVFRoha81n9O/2wYmFHD4tNbMsrvZ73mzSQTzaj73IMqq1rCWvkgOpTv4Tk5MH4O7aqMablxEGay4eWYiMec9iHmyjKmnbbCSybrmzpWvwOFnxETz2wtlpWd2jNZMLF2v/lnnD+oZCsX2Vw6/nLN6MxkTTs0K8tID+QoNTcmU3LVDKMRQkvGnKPMyyzpngH7WJZXApOIkSiTuBtYxChnVVay4UiSpGg97pW5B5fASo+tyK6Gk5gSUw4N7tWyhhMXSNHx4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+4jS/a7A+yKQQKkcwiKou4Y5Yt37iarO0GnpPLEcTlo=;
 b=gZGbgPJZxCVF/734hvJXPtSQWzWdPrvTDzN5oMy7Ug25D7z32xZdBPP9NASwbPKjQPQR0iDSzrnkieJgv8TxanRJcUPEGusRe3CYa6Yu1fTOjUwDd4yAvmq45F5GJni6NKM//W9SLvM6BPfMrmHz3LbBRCjK0CYSh63yjFHE6FFKuJ/2sUEjvtN0898upFSQDObMwzn4YZgye3zlb4Eeol/3k2vx3mXe0JR09Vz64sUC6kd56MtaRSSABm7RjuWxByAnuUY3RmnhKnqLyGf69s09bzVFxA5DGZLOv419hBDFx6LAbRgU5JX990F6lUFCOoTYr9aUL6t1LJIqrJ86HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+4jS/a7A+yKQQKkcwiKou4Y5Yt37iarO0GnpPLEcTlo=;
 b=PTqoLloKYRtszwFo8qzsAgNZu0FuUQWTv25VgtJVW/EldVxMH9T4k+SgK6z+C2CKEO1SYhEJDocYbvtsuy3Su0+C5oyFuMIPr7TY2Ut0bAT6s+G+xwecsuQo/Q94jWIaEpjJphyGQuQgtN0dZiuEF68br0RaFbde48JoCw2qiCLQjVg5JBogK/7OIR+htbzOD3n7aTc4sgf+hz2yURlHXQkwZFxXj8KeJjzVqqNiRI07w9OW9f0v1ebnWD2/WelvX9yPIgXpJf1l945rSwkyAqOzt/e03V2dQVGK2qUviKR0Te3o41se3TVw/yAL+8aav1eTQcPCTmz/0PAKTRPvwA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by BY5PR03MB4983.namprd03.prod.outlook.com (2603:10b6:a03:1e3::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 08:45:38 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 08:45:38 +0000
Message-ID: <decec116-d9d5-4a15-ac93-3d01cb6b0504@altera.com>
Date: Thu, 10 Dec 2026 16:45:31 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] hwrng: socfpga-fcs - Add FCS random number
 generator driver
To: Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>,
 Dinh Nguyen <dinguyen@kernel.org>, linux-kernel@vger.kernel.org,
 Olivia Mackall <olivia@selenic.com>, Herbert Xu
 <herbert@gondor.apana.org.au>, Eric Biggers <ebiggers@kernel.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Frank Li
 <Frank.Li@nxp.com>, linux-crypto@vger.kernel.org
Cc: muhammad.nazim.amirul.nazle.asmade@altera.com, tze.yee.ng@altera.com,
 chee.nouk.phoon@altera.com, genevieve.chan@altera.com,
 adrian.ho.yin.ng@altera.com
References: <20261210044711.21178-1-hang.suan.wang@altera.com>
 <20261210044711.21178-3-hang.suan.wang@altera.com>
 <9aae9a25-fafa-4c4d-b356-eedff6ee7129@yoseli.org>
Content-Language: en-US
From: "Wang, Hang Suan" <hang.suan.wang@altera.com>
In-Reply-To: <9aae9a25-fafa-4c4d-b356-eedff6ee7129@yoseli.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2P153CA0037.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::6)
 To DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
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
X-MS-TrafficTypeDiagnostic: DS3PR03MB097838:EE_|BY5PR03MB4983:EE_
X-MS-Office365-Filtering-Correlation-Id: d46131e6-17fb-4876-e06b-08df5699f6eb
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|4143699003|11063799006|261009223027099003|6133799003|3023799007|921020|55112099003|18002099003|22082099003|56012099006|261021121427099003|261102130727099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261022113327099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UAZ6Fb17/PnlKa2DWHvQEYlCBMU5bw6v2CbZwSJLT7zHnkR3fQDw9xXO2lGnJ6ZeZ7jM6PPtvd0unovGS370NvcK8ey47Id9A/EdVP8tiKy7Zv0YS/C/BOiZJ9vYlLl8luWzpNjw4lXktJvojQAHeZMto5hBlCc6f4MakKfro1SvmfXbC9fi15LutNR26wm+Am/vZ04eyNVvwURAd8iuKRzNweOqOy88DzGEUIh7Aiv3VOQO+UfPYMlqs/HCYzyVdoKkgYTVbRV0IGThY4O3o+LrKcgiJeWbUY6xm5A9EePJnXXJdNVcwednVw3/RXaGgxtO117bLDOMPtyfDShX8MT/mwKux+DqIx+T1nGlGWJ4E6MeMnAi+1xbYlnGe1L4FG99w2bpiSUETcgHyp5SCQHcPcpQX1D7s3BaZJ/32WovzHpDmkZpdPmTyVgtQ0JZaA+eLZ/8hVsPodqLhAassQpmASuAgAyuEJGEDLP8ZWNoyndcHPXLXPRvH/0yJNKXhKOqzYFZtzWs65UuykVB4DEo7Zfegjy/wkXcLmdcDaam6iuAtiMfW/IKXzukf7BPKRX+NdTdNiTLQONm0MWRR7UUyzx4+ig0Uteha1r/3LLUBTwUuxxF2ZpeuTBtruYEjitMEbL4DzuQP+A1iQfwtlpidbQ7Fo6ZN2KZq7kEgWSBC1oY4hCJP81dB/X/ocBz5kM9i+ns6w1x0RkatTdvIQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(6133799003)(3023799007)(921020)(55112099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261102130727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eWJPQ2FNV0ZuZ0xGTXhoa00vVzQ5b3ZJbTJMdm9hTSswNmczc3lxanlMMy9D?=
 =?utf-8?B?TVBLa2RhRGpmY2U1NzFSRFFPT0hzNjNoNkxhOS9SYjBtY004Tm5uQVpsMWtQ?=
 =?utf-8?B?a0F3K28xeDFHRmJ3eU1iOEpHTjgyUEpWVGN3MFdMZGNkMXJjTjJJWTVFZm5N?=
 =?utf-8?B?VXVrVG1MS2pxVkVXQkNMSy9EcmhaeHRSb3pQdmYrbkpqa2krbHlocktmS3JS?=
 =?utf-8?B?cGxJZjM3RVREQ1pRNFhUZlBBNmxzSUtjZUZSb3BiNi9UaFoxL0l2SDNxb1hn?=
 =?utf-8?B?aWZ6TXNnV1k3NkxiUVNUVTBvU0c5YmFMSXBtaDZXclFEMXNNandDS1g5S1Vp?=
 =?utf-8?B?dzJvbis4TS9qQURjbTU4NlBWUmVzRkJ6aGpiS3RyZEMwbzBXS1lMMlN4Nnkz?=
 =?utf-8?B?WXNuUFQySjdWdGh6VFBhY2FwZkpWaHQ0N3ZWd3JtSVJxVXJZaTF2NHNvNHho?=
 =?utf-8?B?eWVTeGdvLzNMaDVRWEhPaHIvR1pDNTNmZmlJbnFKRDI3K0VUMTdLSmttdGxK?=
 =?utf-8?B?WVdQajkrb2FONVlZNkFHMCtDM3BvS3FZZDhDajZLWnRzdGVLczhwTCtFWW5h?=
 =?utf-8?B?eDlkZ2xlbTNxYThKaXRVekpNNngyRjhUeXRUWTI4RWNZN2E2dWV2Z2NxZ05U?=
 =?utf-8?B?MnR2d0YyUWl5RFdhcW1VRzBsYXIwblJFNkhhUWg3eDdJZmxqQ2xNQXBLQU5D?=
 =?utf-8?B?VVhkV2pHdjZrTzdMeXoyQnNtZzVQU0RGSnZucEZ2UXFBNVo4V2tGUDMzalo3?=
 =?utf-8?B?enBJWmNqaTBzNWpuYVRZYkFvMDdLWllQLzhLMXdDbnV5Z2pKK1I0OStoMVI4?=
 =?utf-8?B?TzBZYjNIRCtrU0xBNnB1ZHZVcE5XTm5kemVjZWVhSVlQMGpieGJGamp4NXVL?=
 =?utf-8?B?amZ3QVppcWRYdnVuUk9XMWVremdLb05uL05MOUZ1M01VYkpYb05BMUwvQzhh?=
 =?utf-8?B?L1RqblNsc3JhWHlJeU5vWFltZ2tMVStjMWZqa0YyazAwUXpqMzVXYWNXK3VS?=
 =?utf-8?B?Y0w4aVUyS1BCcDFmVGZrd0F0WVd4UHF2NzlIZzN2bGlGOTdCWUQ1eitMOXRY?=
 =?utf-8?B?ZlV0V0RDQkxxREM2d2tNUm1ENHV0OTVILzJDWmlzTkpJMEF1dlJPY1NpYVhD?=
 =?utf-8?B?a29veHZNNEFUYzQ3MFhBQXo5YUJDZll0dlpkMjhlRnJhSnQ3NVZJaUN3NExy?=
 =?utf-8?B?cHdXZnhMcjNEd1ZuOHExU0c2ajQ0QXd0V2h1SDd3UHFEWlc0WUJUWGNBYVBH?=
 =?utf-8?B?bjRzSk0raW1pcUxJUi9GMWwxSDlNa2RMcUdJRXhVd2dIRTV4Skk1anFLWDZv?=
 =?utf-8?B?Q0h6b3AyeStTZTlFeUlhbHpYdUVBKzJCb2FxZkp4YU1yYmdKdU56dXR6VU5x?=
 =?utf-8?B?NzdISGNocUNrMllxdnZqVmRVTEtmd0VSb29iQllmWitQRnJacU9ObWVNb1R6?=
 =?utf-8?B?Y0JnemVYZklqWTZ3K0VXTkNvbHFiL2xrRHRSTUVSTlQ5MnpDUkdFOEVjVWRt?=
 =?utf-8?B?M09pQW1lRXpuWjNDeHBnNXp4M1hhMlB2RHYxN0svL1A2d1pKM1Y1Rk9ObnJM?=
 =?utf-8?B?aDhzVmxCaWdmdVJmVlZGamdxcVdTSmdQTlAwS01VV21MbXd3Vko3b1hvblps?=
 =?utf-8?B?dlFTNVEycmNTVTVsc1k1T0prUExJQVJ0LzBQL3dNYXE2NURHODJDclREZmxa?=
 =?utf-8?B?MlNzVXVnMWxPRmRjbUxYY3h6eEY2dDhjYUxlV1lyOWlTSUozK3VuNVUvVFZl?=
 =?utf-8?B?ZUlpWUhVa3FKLzhLZUpIVkVHUXhGSFBDSTA5VDFsTlU4RUhkcU5XRnhEMnB4?=
 =?utf-8?B?WDdTSnNyNWw5bVMrNVZwR1dmcmJiZkRYQVZMcXcrTm4xZlV6U2RSMTlJUXgx?=
 =?utf-8?B?TUxGUmJqZ2RCWEM2SFdUUUxCRFplMDZWVWg1T0hSS2dsdUl3QUNkL3lQQWJ3?=
 =?utf-8?B?QVJKTmFkU1owVVUyaC9icGVvRStaV2dNT2MxZjlTK01WLzJwYUZab3J2ODh6?=
 =?utf-8?B?OHhHbWQxQ1VxTXFOajYvS05wbWxId0F2czl1Wm41T09qbWVNMXY5NlJkaUV6?=
 =?utf-8?B?VVBnODNkZkI4WWlKd3k1Vm1tUWNGWEF4RkhLNHdDd0dNYXBqVVlKY2hIRDc1?=
 =?utf-8?B?QUd4Y3Vud0w2VllGbXowOWR2bzl6YWwxUkkzKzZVY0tDRUNaMnhjV0N4NGpU?=
 =?utf-8?B?TmlxNVFvaFY2UjFyK2FGOFRzVjlGR1V4YXNNM1V5dW1RTmVjRzJleWtrclQ0?=
 =?utf-8?B?dFg5a3NiS0grTXltbitta1lKVmZXcW5zOFpYMjk3QWtzNEJmb0w1clBlQXZt?=
 =?utf-8?B?dHZMdVJTRmhZZGMwcVRtZHVlMmoyblNoOHN4angwMU8wa3dMYVFXd2NVbnQr?=
 =?utf-8?Q?SLNh4SuSCJKws5h0=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d46131e6-17fb-4876-e06b-08df5699f6eb
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:45:38.5550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +S2z5h9BRrr5YFCdG1YHA1skzq2XGXVilCMw0AZGYYjXTyzvHg5zjThVvpvmMoegUnlKDKxouu6FMBpSqInjh0cazPYs63jALsFs2SEfGFQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR03MB4983

Thanks for review.


On 10-Dec-26 2:30 PM, Jean-Michel Hautbois wrote:
> Hi Hang Suan,
> 
> Thanks for your patch !
> 
> Le 10/12/2026 à 05:47, hang.suan.wang@altera.com a écrit :
>> From: Hang Suan Wang <hang.suan.wang@altera.com>
>>
>> Add a hw_random front-end for the SoCFPGA FCS random-number service.
>> The driver owns no session or service-layer state: every request goes
>> through the FCS core, which serializes access to the SDM crypto session
>> and forwards it to the SDM through ATF.
>>
>> The Agilex FPGA series generator is an SP 800-90A compliant DRNG hardware
>> block in the SDM, in particular, Agilex 7 is SP 800-90A compliant DRBG
>> generation flow and is seeded with the TRNG hardware block.
>>
>> Unlike existing hw_random drivers, this RNG produces data only if SDM
>> crypto session is open (for example via FCS_IOC_OPEN_SESSION
>> on /dev/socfpga-fcs). The session is held by the FCS service, not by this
>> driver. With no session open, socfpga_fcs_core_engine() returns -ENOTCONN
>> and the error is passed through unchanged: read() on /dev/hwrng fails
>> with
>> it, and the hw_random entropy thread treats it as a transient failure and
>> retries.
>>
>> The ATF accepts only a non-zero, 4-byte-aligned length, from 4 bytes
>> up to
>> 4080 bytes per request.
>>
>> The hwrng.quality is left unset. The hw_random core treats 0 as the
>> maximum
>> (1024 bits of entropy per 1024 bits of input), which matches a
>> conditioned SP 800-90A DRNG, so the driver claims no separate estimate.
>>
>> Signed-off-by: Hang Suan Wang <hang.suan.wang@altera.com>
>> ---
>>   MAINTAINERS                                |   1 +
>>   drivers/char/hw_random/Kconfig             |  12 ++
>>   drivers/char/hw_random/Makefile            |   1 +
>>   drivers/char/hw_random/socfpga-fcs-rng.c   | 133 +++++++++++++++++++++
>>   drivers/firmware/socfpga-fcs-core.c        |  71 +++++++----
>>   drivers/firmware/socfpga-fcs.c             |  33 +++++
>>   include/linux/firmware/intel/socfpga-fcs.h |  23 ++--
>>   7 files changed, 245 insertions(+), 29 deletions(-)
>>   create mode 100644 drivers/char/hw_random/socfpga-fcs-rng.c
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 8fed8012195a..52e8650d22eb 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -981,6 +981,7 @@ L:    linux-kernel@vger.kernel.org
>>   S:    Maintained
>>   F:    Documentation/ABI/testing/sysfs-devices-platform-stratix10-fcs
>>   F:    Documentation/misc-devices/socfpga-fcs.rst
>> +F:    drivers/char/hw_random/socfpga-fcs-rng.c
>>   F:    drivers/firmware/socfpga-fcs*
>>   F:    include/linux/firmware/intel/socfpga-fcs*
>>   F:    include/uapi/misc/socfpga-fcs*
>> diff --git a/drivers/char/hw_random/Kconfig b/drivers/char/hw_random/
>> Kconfig
>> index d3108991c251..9ebb52536854 100644
>> --- a/drivers/char/hw_random/Kconfig
>> +++ b/drivers/char/hw_random/Kconfig
>> @@ -648,6 +648,18 @@ config HW_RANDOM_QCOM
>>         To compile this driver as a module, choose M here. The
>>         module will be called qcom-rng. If unsure, say N.
>>   +config HW_RANDOM_SOCFPGA_FCS
>> +    tristate "Altera SoCFPGA FCS Random Number Generator support"
>> +    depends on ALTERA_SOCFPGA_FCS
>> +    help
>> +      This driver provides support for the random number generator
>> +      of the Altera SoCFPGA FPGA Crypto Service (FCS) in the Secure
>> +      Device Manager, through the FCS core engine. It can only be
>> +      used while an FCS crypto session is open.
>> +
>> +      To compile this driver as a module, choose M here. The
>> +      module will be called socfpga-fcs-rng. If unsure, say N.
>> +
>>   endif # HW_RANDOM
>>     config UML_RANDOM
>> diff --git a/drivers/char/hw_random/Makefile b/drivers/char/hw_random/
>> Makefile
>> index 8fce2aa6cf7d..8496471d568b 100644
>> --- a/drivers/char/hw_random/Makefile
>> +++ b/drivers/char/hw_random/Makefile
>> @@ -55,3 +55,4 @@ obj-$(CONFIG_HW_RANDOM_ROCKCHIP) += rockchip-rng.o
>>   obj-$(CONFIG_HW_RANDOM_JH7110) += jh7110-trng.o
>>   obj-$(CONFIG_HW_RANDOM_XILINX) += xilinx-trng.o
>>   obj-$(CONFIG_HW_RANDOM_QCOM) += qcom-rng.o
>> +obj-$(CONFIG_HW_RANDOM_SOCFPGA_FCS) += socfpga-fcs-rng.o
>> diff --git a/drivers/char/hw_random/socfpga-fcs-rng.c b/drivers/char/
>> hw_random/socfpga-fcs-rng.c
>> new file mode 100644
>> index 000000000000..17b91b5d63fb
>> --- /dev/null
>> +++ b/drivers/char/hw_random/socfpga-fcs-rng.c
>> @@ -0,0 +1,133 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Altera SoCFPGA hardware random number generator driver
>> + *
>> + * Copyright (c) 2026 Altera Corporation
>> + *
>> + * Front-end for the FCS random number service. This driver contains no
>> + * session, locking or service-layer logic: the FCS core
>> + * (drivers/firmware/socfpga-fcs-core.c) is the sole owner of the SDM
>> + * crypto session and serializes every request. The RNG can only be
>> + * used while a session is open (e.g. via FCS_IOC_OPEN_SESSION on
>> + * /dev/socfpga-fcs); socfpga_fcs_core_engine() reports -ENOTCONN
>> otherwise.
>> + * The error is passed through unchanged. The hwrng core's background
>> + * entropy thread treats it as a transient failure and retries after a
>> + * delay, while a read() on /dev/hwrng fails with it.
>> + */
>> +
>> +#include <linux/err.h>
>> +#include <linux/firmware/intel/socfpga-fcs.h>
>> +#include <linux/hw_random.h>
>> +#include <linux/module.h>
>> +#include <linux/platform_device.h>
>> +#include <linux/random.h>
>> +#include <linux/slab.h>
>> +#include <linux/unaligned.h>
>> +
>> +/* Maximum bytes returned by one FCS_DEV_RANDOM_NUMBER_GEN_EXT
>> request. */
>> +#define FCS_RANDOM_EXT_MAX_BYTES    (1020 * 4)
>> +
>> +/*
>> + * The Agilex family SDM prefixes the random data with a 12-byte
>> response
>> + * header that consists of session ID (4), context ID (4), crypto
>> parameter
>> + * size (2), DRNG output type (1), crypto process stage (1).
>> + */
>> +#define FCS_AGILEX_RNG_RESP_HDR_SIZE    12
>> +
>> +/* Offset of the context ID in the response header. */
>> +#define FCS_AGILEX_RNG_CONTEXT_ID_OFFSET    4
>> +
>> +struct socfpga_fcs_rng {
>> +    struct socfpga_fcs_priv *fcs;
>> +    struct hwrng rng;
>> +};
>> +
>> +static int socfpga_fcs_rng_read(struct hwrng *rng, void *buf, size_t
>> max,
>> +                bool wait)
>> +{
>> +    struct socfpga_fcs_rng *frng = container_of(rng, struct
>> socfpga_fcs_rng,
>> +                            rng);
>> +    struct fcs_cmd_params params = { };
>> +    size_t len;
>> +    int ret;
>> +
>> +    /* ATF requires a non-zero, 4-byte aligned request size. */
>> +    len = min_t(size_t, max, FCS_RANDOM_EXT_MAX_BYTES) & ~3UL;
>> +    if (!len)
>> +        return -EINVAL;
>> +
>> +    params.dst = buf;
>> +    params.dst_len = len;
>> +    /*
>> +     * SDM requires a non-zero context ID per request; this wrapper
>> +     * generates it.
>> +     */
>> +    params.context_id = get_random_u32_above(0);
>> +
>> +    /*
>> +     * No file owns this read. NULL is accepted only for the RNG
>> +     * command; the session must already be open.
>> +     */
>> +    ret = socfpga_fcs_core_engine(frng->fcs, NULL,
>> +                      FCS_DEV_RANDOM_NUMBER_GEN_EXT,
>> +                      &params, wait);
>> +    if (ret)
>> +        return ret;
>> +
>> +    if (params.status || params.dst_len <= FCS_AGILEX_RNG_RESP_HDR_SIZE)
>> +        return -EIO;
>> +
>> +    if (get_unaligned_le32(buf + FCS_AGILEX_RNG_CONTEXT_ID_OFFSET) !=
>> +        params.context_id)
>> +        return -EIO;
>> +
>> +    /* Pass random number data to the caller */
>> +    params.dst_len -= FCS_AGILEX_RNG_RESP_HDR_SIZE;
>> +    memmove(buf, buf + FCS_AGILEX_RNG_RESP_HDR_SIZE, params.dst_len);
>> +
>> +    return params.dst_len;
>> +}
>> +
>> +static void socfpga_fcs_rng_put(void *data)
>> +{
>> +    socfpga_fcs_put(data);
>> +}
>> +
>> +static int socfpga_fcs_rng_probe(struct platform_device *pdev)
>> +{
>> +    struct device *dev = &pdev->dev;
>> +    struct socfpga_fcs_rng *frng;
>> +    int ret;
>> +
>> +    frng = devm_kzalloc(dev, sizeof(*frng), GFP_KERNEL);
>> +    if (!frng)
>> +        return -ENOMEM;
>> +
>> +    /* The parent (stratix10-fcs) publishes its state as drvdata. */
>> +    frng->fcs = dev_get_drvdata(dev->parent);
>> +    if (!frng->fcs)
>> +        return -EPROBE_DEFER;
>> +
>> +    socfpga_fcs_get(frng->fcs);
>> +    ret = devm_add_action_or_reset(dev, socfpga_fcs_rng_put, frng->fcs);
>> +    if (ret)
>> +        return ret;
>> +
>> +    frng->rng.name = "socfpga-fcs-rng";
>> +    frng->rng.read = socfpga_fcs_rng_read;
>> +
>> +    return devm_hwrng_register(dev, &frng->rng);
> 
> With quality left at 0, hwrng_register() sets it to 1024, so this driver
> becomes the current rng as soon as it probes, ahead of any hwrng with a
> lower quality.
> 
> As long as no process holds a session on /dev/socfpga-fcs, every read
> fails with -ENOTCONN, you said it on top of this mail: hwrng_fillfn()
> sleeps 10 seconds and retries forever, and reads on /dev/hwrng return
> the error.
> 
> Since only one session can be open at a time, keeping one open just to
> feed /dev/hwrng would also lock out the SDOS users. The entropy source
> then depends on what an unrelated process does with /dev/socfpga-fcs.
> 
> The service layer already has COMMAND_FCS_RANDOM_NUMBER_GEN
> (INTEL_SIP_SMC_FCS_RANDOM_NUMBER), which needs no session and has no in-
> tree user today. Is it not available on Agilex 5? If it is, would it not
> be a better fit for a hwrng?
>
No. On Agilex 5 and later devices the SDM provides random numbers only
through the session-based crypto service, COMMAND_FCS_RANDOM_NUMBER_GEN_EXT.
[The legacy session-less command is not supported by the Agilex 5 SDM
firmware.]

> If the session is really required, the driver could open its own session
> in .init and close it in .cleanup. With quality at 1024 it becomes the
> current rng at probe, though, so it would hold the session from then
> on... I suspect the single session limit rules that out with SDOS?
> 
Yes. With one session per device, a hwrng that holds the session locks
out SDOS users, and a hwrng that borrows someone else's session fails
whenever no session is open. I agree hw_random is not a good fit here.

For the next version I will drop the hw_random driver and expose the
RNG as an ioctl on /dev/socfpga-fcs, next to FCS_IOC_SDOS. As with SDOS,
the caller must own the session, so the FCS core no longer needs the
NULL-owner exception and there is no interaction with the hwrng core.


>> +}
>> +
>> +static struct platform_driver socfpga_fcs_rng_driver = {
>> +    .driver = {
>> +        .name = "socfpga-fcs-rng",
>> +    },
>> +    .probe = socfpga_fcs_rng_probe,
>> +};
>> +module_platform_driver(socfpga_fcs_rng_driver);
>> +
>> +MODULE_LICENSE("GPL");
>> +MODULE_AUTHOR("Hang Suan Wang <hang.suan.wang@altera.com>");
>> +MODULE_DESCRIPTION("Altera SoCFPGA FCS Random Number Generator (RNG)
>> driver");
>> +MODULE_ALIAS("platform:socfpga-fcs-rng");
>> diff --git a/drivers/firmware/socfpga-fcs-core.c b/drivers/firmware/
>> socfpga-fcs-core.c
>> index 365cafb46545..b40877d3782d 100644
>> --- a/drivers/firmware/socfpga-fcs-core.c
>> +++ b/drivers/firmware/socfpga-fcs-core.c
>> @@ -99,7 +99,8 @@ static int fcs_svc_send_sync(struct socfpga_fcs_priv
>> *priv,
>>    * @msg: service-layer message to send
>>    * @timeout: time to wait for the response
>>    *
>> - * Return: 0 on success, negative errno on failure.
>> + * Return: 0 once the transaction completed, negative errno on transport
>> + *         failure or timeout.
>>    */
>>   static int fcs_svc_send_async(struct socfpga_fcs_priv *priv,
>>                     struct stratix10_svc_client_msg *msg,
>> @@ -238,6 +239,22 @@ static int fcs_svc_send_request(struct
>> socfpga_fcs_priv *priv,
>>           msg->command = COMMAND_FCS_SDOS_DATA_EXT;
>>           break;
>>   +    case FCS_DEV_RANDOM_NUMBER_GEN_EXT:
>> +        if (!params) {
>> +            ret = -EINVAL;
>> +            break;
>> +        }
>> +        dev_dbg(priv->client.dev, "Sending command:
>> COMMAND_FCS_RANDOM_NUMBER_GEN_EXT with session_id: 0x%x, context_id:
>> 0x%x, len: 0x%x\n",
>> +            priv->session_id, params->context_id,
>> +            params->dst_len);
>> +        msg->arg[0] = priv->session_id;
>> +        msg->arg[1] = params->context_id;
>> +        /* The svc layer passes msg->payload as the destination. */
>> +        msg->payload = params->dst;
>> +        msg->payload_length = params->dst_len;
>> +        msg->command = COMMAND_FCS_RANDOM_NUMBER_GEN_EXT;
>> +        break;
>> +
>>       default:
>>           dev_err(priv->client.dev, "Unknown command: 0x%x\n", command);
>>           ret = -EINVAL;
>> @@ -257,17 +274,30 @@ static int fcs_svc_send_request(struct
>> socfpga_fcs_priv *priv,
>>       return ret;
>>   }
>>   +/*
>> + * fcs_non_owner_command() - commands that may run without the
>> session owner
>> + *
>> + * The caller does not hold the file that opened the session. Every
>> other
>> + * command must be issued by that file.
>> + */
>> +static bool fcs_non_owner_command(enum fcs_command_code command)
>> +{
>> +    return command == FCS_DEV_RANDOM_NUMBER_GEN_EXT;
>> +}
>> +
>>   /*
>>    * fcs_seq_begin() - start a serialized FCS request
>>    *
>>    * Takes @priv->lock and checks the device is present, a session is
>> - * open and @owner owns it.
>> + * open, and @owner may run @command. A caller that is not the session
>> + * owner is accepted only for commands from fcs_non_owner_command().
>> + * Any other caller must be the file that opened the session.
>>    *
>>    * Return: 0 on success, with @priv->lock held; negative errno on
>>    * failure, with the lock dropped.
>>    */
>> -static int fcs_seq_begin(struct socfpga_fcs_priv *priv,
>> -             const void *owner, bool wait)
>> +static int fcs_seq_begin(struct socfpga_fcs_priv *priv, const void
>> *owner,
>> +             enum fcs_command_code command, bool wait)
>>   {
>>       int ret;
>>   @@ -288,7 +318,12 @@ static int fcs_seq_begin(struct
>> socfpga_fcs_priv *priv,
>>           goto unlock;
>>       }
>>   -    if (priv->session_owner != owner) {
>> +    if (!owner) {
>> +        if (!fcs_non_owner_command(command)) {
> 
> This lets any in-kernel caller run the RNG command on a session opened
> by a userspace process, which until now only its owner could use. Is the
> SDM fine with requests from two different parties interleaving on the
> same session? If so, it would be worth saying it explicitly in the
> commit message, as it relaxes the ownership rule added in the previous
> series.
> 
This goes away with the change described above. The RNG will be an
ioctl on /dev/socfpga-fcs and, like FCS_IOC_SDOS, will require the
caller to own the session. The NULL-owner exception in fcs_seq_begin()
is dropped, so the ownership rule from the previous series is kept
unchanged: only the file that opened the session can run commands on it.

>> +            ret = -EPERM;
>> +            goto unlock;
>> +        }
>> +    } else if (priv->session_owner != owner) {
>>           ret = -EPERM;
>>           goto unlock;
>>       }
>> @@ -327,18 +362,6 @@ static int fcs_engine_step_locked(struct
>> socfpga_fcs_priv *priv,
>>       if (!params->context_id)
>>           return -EINVAL;
>>   -    /*
>> -     * Copy-out below treats the firmware response value as a byte
>> -     * count, which is only defined for SDOS. Reject
>> -     * an output buffer for any other command instead of silently
>> -     * misinterpreting that value.
>> -     */
>> -    if (params->dst && command != FCS_DEV_SDOS_DATA_EXT) {
>> -        dev_err(priv->client.dev,
>> -            "copy-out not supported for command %d\n", command);
>> -        return -EINVAL;
>> -    }
>> -
>>       params->status = 0;
>>       params->status_valid = false;
>>   @@ -393,14 +416,15 @@ static int fcs_engine_step_locked(struct
>> socfpga_fcs_priv *priv,
>>   /**
>>    * socfpga_fcs_core_engine() - run one FCS command
>>    * @priv: state returned by fcs_init()
>> - * @owner: token passed to fcs_ctx_begin() when the session was opened
>> + * @owner: token passed to fcs_ctx_begin() when the session was opened.
>> + *         NULL is accepted only for FCS_DEV_RANDOM_NUMBER_GEN_EXT.
>>    * @command: FCS command code to send
>>    * @params: command parameters, with a caller-generated context ID
>>    * @wait: true to wait for the lock, false to return -EAGAIN if busy
>>    *
>> - * Takes @priv->lock, checks the session, sends the command and copies
>> - * the output back. The SDM status is stored in @params->status, valid
>> - * only when @params->status_valid is set.
>> + * Takes @priv->lock, checks the session and the owner, sends the
>> command
>> + * and copies the output back. The SDM status is stored in
>> + * @params->status, valid only when @params->status_valid is set.
>>    *
>>    * Return: 0 if the transaction completed, negative errno otherwise.
>>    */
>> @@ -410,7 +434,7 @@ int socfpga_fcs_core_engine(struct
>> socfpga_fcs_priv *priv, const void *owner,
>>   {
>>       int ret;
>>   -    ret = fcs_seq_begin(priv, owner, wait);
>> +    ret = fcs_seq_begin(priv, owner, command, wait);
>>       if (ret)
>>           return ret;
>>   @@ -419,6 +443,7 @@ int socfpga_fcs_core_engine(struct
>> socfpga_fcs_priv *priv, const void *owner,
>>         return ret;
>>   }
>> +EXPORT_SYMBOL_GPL(socfpga_fcs_core_engine);
>>     /**
>>    * fcs_open_session_locked() - open a crypto session on the SDM
>> @@ -771,6 +796,7 @@ void socfpga_fcs_get(struct socfpga_fcs_priv *priv)
>>   {
>>       kref_get(&priv->refcount);
>>   }
>> +EXPORT_SYMBOL_GPL(socfpga_fcs_get);
>>     /**
>>    * socfpga_fcs_put() - drop a reference on the FCS state
>> @@ -780,6 +806,7 @@ void socfpga_fcs_put(struct socfpga_fcs_priv *priv)
>>   {
>>       kref_put(&priv->refcount, fcs_kref_release);
>>   }
>> +EXPORT_SYMBOL_GPL(socfpga_fcs_put);
>>     /**
>>    * fcs_mark_removed() - refuse further operations after the device
>> is gone
>> diff --git a/drivers/firmware/socfpga-fcs.c b/drivers/firmware/
>> socfpga-fcs.c
>> index c4a0c96ccca9..51812d409304 100644
>> --- a/drivers/firmware/socfpga-fcs.c
>> +++ b/drivers/firmware/socfpga-fcs.c
>> @@ -235,6 +235,30 @@ static int fcs_driver_probe(struct
>> platform_device *pdev)
>>           return dev_err_probe(dev, ret, "Failed to register misc
>> device\n");
>>       }
>>   +    /*
>> +     * Spawn the hwrng front-end as a child device. It discovers this
>> +     * state through dev_get_drvdata(dev->parent) and only ever calls
>> +     * socfpga_fcs_core_engine(); a failure here is non-fatal, SDOS
>> keeps
>> +     * working without the RNG.
>> +     */
>> +    if (!IS_ENABLED(CONFIG_HW_RANDOM_SOCFPGA_FCS))
>> +        return 0;
>> +
>> +    priv->rng_pdev = platform_device_alloc("socfpga-fcs-rng",
>> +                           PLATFORM_DEVID_NONE);
>> +    if (!priv->rng_pdev) {
>> +        dev_warn(dev, "failed to allocate socfpga-fcs-rng device\n");
>> +    } else {
>> +        priv->rng_pdev->dev.parent = dev;
>> +        ret = platform_device_add(priv->rng_pdev);
>> +        if (ret) {
>> +            dev_warn(dev, "failed to add socfpga-fcs-rng device: %d\n",
>> +                 ret);
>> +            platform_device_put(priv->rng_pdev);
>> +            priv->rng_pdev = NULL;
>> +        }
>> +    }
>> +
>>       return 0;
>>   }
>>   @@ -246,6 +270,12 @@ static void fcs_driver_remove(struct
>> platform_device *pdev)
>>   {
>>       struct socfpga_fcs_priv *priv = platform_get_drvdata(pdev);
>>   +    /* Unregister the hwrng child first so it stops calling the
>> engine. */
>> +    if (priv->rng_pdev) {
>> +        platform_device_unregister(priv->rng_pdev);
>> +        priv->rng_pdev = NULL;
>> +    }
>> +
>>       /*
>>        * misc_deregister() does not wait for open files. Tear the svc
>>        * channel down here (parent may free it as soon as remove
>> returns);
>> @@ -295,3 +325,6 @@ MODULE_LICENSE("GPL");
>>   MODULE_DESCRIPTION("Altera SoCFPGA FCS SDOS encrypt/decrypt driver");
>>   MODULE_AUTHOR("Altera Corporation");
>>   MODULE_ALIAS("platform:stratix10-fcs");
>> +#if IS_ENABLED(CONFIG_HW_RANDOM_SOCFPGA_FCS)
>> +MODULE_SOFTDEP("post: socfpga-fcs-rng");
>> +#endif
>> diff --git a/include/linux/firmware/intel/socfpga-fcs.h b/include/
>> linux/firmware/intel/socfpga-fcs.h
>> index 4d2d9f538b16..8ddc5d434e3c 100644
>> --- a/include/linux/firmware/intel/socfpga-fcs.h
>> +++ b/include/linux/firmware/intel/socfpga-fcs.h
>> @@ -57,8 +57,10 @@ struct fcs_sdos_req {
>>    *                         socfpga_fcs_core_engine()
>>    * @src: kernel input buffer, or NULL for output-only commands
>>    * @src_len: bytes in @src
>> - * @dst: kernel output buffer, or NULL for input-only commands; only
>> - *       FCS_DEV_SDOS_DATA_EXT supports one in this series
>> + * @dst: kernel output buffer, or NULL for input-only commands.
>> + *       FCS_DEV_SDOS_DATA_EXT and FCS_DEV_RANDOM_NUMBER_GEN_EXT use
>> one;
>> + *       the engine treats the firmware response value as the number of
>> + *       bytes produced.
>>    * @dst_len: on entry the capacity of @dst, on return the bytes
>> produced
>>    * @context_id: SDM context ID, generated by the caller
>>    * @arg: per-command scalars, passed as message arg[2]/arg[3]
>> @@ -85,6 +87,8 @@ struct socfpga_fcs_priv {
>>       struct stratix10_svc_chan *chan;
>>       struct stratix10_svc_client client;
>>       struct miscdevice miscdev;
>> +    /* Child device for the hwrng front-end, owned by socfpga-fcs.c. */
>> +    struct platform_device *rng_pdev;
>>       /*
>>        * Held by the driver and by every open file. An fd may outlive
>>        * driver detach, so this state is not devm-managed: the firmware
>> @@ -114,8 +118,9 @@ struct socfpga_fcs_priv {
>>       bool session_opened;
>>       /*
>>        * Opaque token of whoever opened the session (the struct file for
>> -     * the ioctl front end); guarded by @lock. Only the owner may run
>> -     * commands on the session or close it. Compared, never
>> dereferenced.
>> +     * the ioctl front end); guarded by @lock. Only that owner may run
>> +     * ioctl commands on the session or close it. A NULL owner is
>> +     * accepted only for the RNG command. Compared, never dereferenced.
>>        */
>>       const void *session_owner;
>>       u32 atf_version[3];
>> @@ -126,6 +131,7 @@ enum fcs_command_code {
>>       FCS_DEV_CRYPTO_OPEN_SESSION,
>>       FCS_DEV_CRYPTO_CLOSE_SESSION,
>>       FCS_DEV_SDOS_DATA_EXT,
>> +    FCS_DEV_RANDOM_NUMBER_GEN_EXT,
>>       FCS_DEV_ATF_VERSION,
>>   };
>>   @@ -144,15 +150,18 @@ void fcs_mark_removed(struct socfpga_fcs_priv
>> *priv);
>>   int fcs_get_atf_version(struct socfpga_fcs_priv *priv, u32 *version);
>>     /*
>> - * Open/close a session. Only one session may be open, and only its
>> - * owner may use or close it. Each takes @priv->lock itself.
>> + * Open/close a session. Only one session may be open, and only the same
>> + * owner that opened the session can close the session. Each takes
>> @priv->lock
>> + * itself.
>>    */
>>   int fcs_ctx_begin(struct socfpga_fcs_priv *priv, const void *owner);
>>   int fcs_ctx_end(struct socfpga_fcs_priv *priv, const void *owner);
>>     /*
>>    * Run one FCS command on the core engine. @owner must be the session
>> - * owner; see the kernel-doc in socfpga-fcs-core.c.
>> + * owner, except for FCS_DEV_RANDOM_NUMBER_GEN_EXT, which accepts NULL.
>> + * The session must already be open. See the kernel-doc in
>> + * socfpga-fcs-core.c.
>>    */
>>   int socfpga_fcs_core_engine(struct socfpga_fcs_priv *priv, const
>> void *owner,
>>                   enum fcs_command_code command,
> 

