Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222683;
	b=s9pqlkLJ26Zw6qO2euqOCU6T2n9etpvEUuVlN8XrdrVfchKyAbuodtYp1SSeIzlfR0r+
	 Ah6+Hj5JLARotdDSgtUiQICbXdUq2LXpTuZxpe+DBI6x58jwhnJXzTu4wOhc10tk+7e9y
	 VqmWQNUIroSJMl60RW1hnjN65lMd4npAqyN1MaqkDEcv0BYOA2xi9d1ygMO9Q7czvul/q
	 OtLOCq438dwHLgJ68Tf7HhFJ8w64X4Mv5x6B1jkWGLqwpzTEJZ+1TZKnmjwWzcqwem1A1
	 ozjpWDJdcV2eh+z6DQAb13wt1SQq/xP21BrVhHPE30hr5bt/yPFlPULhcdt00nB3qoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222683;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=igqs056CyUWMMHEORMSNT74Veq2e249GxMhcG1CUmCY=;
	b=Lx38rr6kHjmH3eSe4cIcNAR2wAU7aQ8zgBu4ifmiXtRoQ2N+KWoSNlHdwtyISD5Ibi/Y
	 o8wbdfki3Snbv0DUyQm0CXoAyW8baB4oGj3wyHIcb+HxhZFqFxGVgWEkHrAaHVCOsa+WA
	 JvTN5NToKXw0Tl+ez/cDLRwdXLfsKOjgcrcAIw418dwC1H+r6aMZbFpvBtwP3KVIoR+RH
	 JwccFIiFFW1wndpYMw5L5l19EYA4opEUF7BRgNvHqMRg+wKlvTdWZz0dTdAWz8s/YBpL2
	 h0UYCn9yyPYzmwpkGigH8bNNuYvCmxaqOGnX/qXBfEv15gOP6+DcPF3u9VFoQ8r9piQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=me9mxnC2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.35
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011035.outbound.protection.outlook.com [52.103.43.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10425606A322
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 14:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10425606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=me9mxnC2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PjD/UnKAVWZN3UD9f7EQXB/YqeGLg6+CPCsmcBY7N1IBH34M51yLa5hIcbmHBth/cNO4UwPTwiZD6UIF38uqUzyS4k9dHffn4hthJqUHODd7A49INUQZdF9LPzlFXP8UYiIQTKEOvxHNmyiUxribHARSX5znSD+5fbYKZBjCFG9M91DcH2LJYWoSku5PmSgH9vexvV+jF3ceqCcwr063uPRyNaTdezq9tncpbIEVyM2t2t3t8NIgv90Tu7Y6Sh6C3Qc1XAhEO+bLLC1zYLXkZRMV6hDVyRXIZLyXsDfmHkmpSKQcBrsKbESLYfjyaNAYf2ojH9L2kRtVMTUtVhjoTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=igqs056CyUWMMHEORMSNT74Veq2e249GxMhcG1CUmCY=;
 b=FrzFOkD2n8lhPtwj5JKLW/5XkSJ8nj5wjgnRxzq1mAfGe7tt9KHGlD2gvRmIDfsGUKwku1AprHa87XSdhOXhiOjsx8T+5BueLisv4TxJkQuej/FzpleltPnYpHe6WvZmUMfx20Ga0yJuEis1myjd2tShHoVkbc6JmlBzv4VRdQNwp46uoSmeEz6h9VNtWEZz35VtG+DrhzrinLMgVLhZR92Xli3szrvWh5x5a4kI3HMbcQ7nnupGPo+6trrs/cpUlEuPqcK4jaJUH4CWr5jZ0h6IkiZR96htO+nffArNPsjpmXTuN5PE04tX14mOxzaaR3laLGNL6bgiNR8iC3AP0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=igqs056CyUWMMHEORMSNT74Veq2e249GxMhcG1CUmCY=;
 b=me9mxnC2RSlj0HwQtLyiilRRD0da9tfAgLCebnJuoWat69oOZuPbOCmr6kNvhlsFqnYhlghEFPemiveGmmn3Z27AtqDRXIw6obxvftzQC17/lBqpEOMsam5SxkhxfavoviOa1VKuhVxDPzWQ4NPZg12ON7G36L2EtN2zWSFuNT0aCIM4wR1nlAZtxVpiHeDzwn2BOA6A0kkCf5l2eUnXuOyXGXCj8FCu7ORu69kpzIXfWxRPKNiO8faQwac4OjgqvD7Z+EJrYKiq3D4cBG3n4cOqQiMI8IoYQQnW1FDiwFKvnL2M3b5QV1UQlZ4L/sfLd12qPbU/e26yYrCrH3vGmw==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TYYPR01MB12981.jpnprd01.prod.outlook.com
 (2603:1096:405:1c6::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:44:38 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 14:44:38 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "herbert@gondor.apana.org.au" <herbert@gondor.apana.org.au>
CC: "horia.geanta@nxp.com" <horia.geanta@nxp.com>, "pankaj.gupta@nxp.com"
	<pankaj.gupta@nxp.com>, "sahil.malhotra@nxp.com" <sahil.malhotra@nxp.com>,
	"davem@davemloft.net" <davem@davemloft.net>, "linux-crypto@vger.kernel.org"
	<linux-crypto@vger.kernel.org>, Keisuke Tsukuda <tkdkei@outlook.jp>
Subject: [PATCH v2] crypto: caam - allocate enough space for blob descriptors
Thread-Topic: [PATCH v2] crypto: caam - allocate enough space for blob
 descriptors
Thread-Index: AQHdgmuoff52hetrmE6VUtP6R75tWQ==
Date: Wed, 2 Dec 2026 14:44:38 +0000
Message-ID: <20261202144433.63570-1-tkdkei@outlook.jp>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TYYPR01MB12981:EE_
x-ms-office365-filtering-correlation-id: 0d3c9ae1-4d0f-4a5b-8ebb-08df5082ca93
x-microsoft-antispam:
 BCL:0;ARA:14566002|5062599005|24021099003|15080799012|31061999003|25031999004|41001999006|25010399006|51005399006|55001999006|7072599006|38102599003|8060799015|8062599012|19110799012|26104999009|3412199025|4302099013|440099028|102099032|1602099012|14041999003|40105399003|10035399007|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?RGtFaExMc3hXUVpNNmxMb1JvVWxBc1pqMDJoL1B2cUVTMllMMGZCN20xQjdz?=
 =?utf-8?B?SjJUZzlCeUQ1VDRzcStQNjV5U2VWM0xVZGhuck43U2hWV3VCWkIreTZRY3lH?=
 =?utf-8?B?MkJwVnRPQ2c1Q3UxSW9DT3hCNmhhYUFHazVndW1GK1F5c1BEekRBY2VWTUVy?=
 =?utf-8?B?dCtTdW55bTZaRnl1d3RpNFdXWUxwSmFJanZzcHQ3d0JBWnYwZlJPSVlaZGVp?=
 =?utf-8?B?UXJ2SlZ2TWk2c09uNEwyOTJSNEJ1SmJ4ZlVRTVYvZXczbDZ3aVZXejRJNnVX?=
 =?utf-8?B?L1ZEY3I1d2l1SmVseW9zWDI4T0V5Q1VrckFCRHhta3hpRXhMckM4OTI5WFNt?=
 =?utf-8?B?WTQ2ZHk1SmkyK3BaVktIdDRTMkZIeE1WV2FSeUhpUHkyd01mQTkwY1V0djZz?=
 =?utf-8?B?UVloYWh5QnE4UE9MRHpFdEU5QXBxNUxtUHI4Zzk2ejB6eTl6dEVXdjRlU0VM?=
 =?utf-8?B?dmc0MFhJQ2doZzhIRjdnaDRaaHlZcFV0Q0hxN0dHNmNsVFhjYnI0dTZMODZB?=
 =?utf-8?B?VksrRVlGdG13UWlhU21XSG1ySjNyQk1nbEVpV05VeVZxZXhmK3JXZTc5YjJX?=
 =?utf-8?B?c1krU3hGZXJmV3JBS2ErclpKUDAwZURJZzFVSG8rNHIrRTJONzlMbHJvSmZz?=
 =?utf-8?B?d1RaTFgvZGxnSmJ2NjRtSjRETzdvSlYwY2ZJOTc1K1l4Vm9HNTVaRDdFTFhU?=
 =?utf-8?B?WXNaODREcTBUak1GakJxdkwyVkhMd1ZidWc2dko3VnBRNmw0SnFrVEUzK3FI?=
 =?utf-8?B?dXdoQ2dVTG5tc1ZrcXlFN0l2c0dMMVRZcjh3Q2VKU3BFY2QwSVcxaEd4MlFm?=
 =?utf-8?B?dnJEcm9jRmZhMzdBd0VHNGR3YW0vUFhPNFlJZFNvZDRVYTNja0Foa2NXRDdX?=
 =?utf-8?B?aFBWNURrcTJQcnFId2tGYjhQVVRWeDNKOXFPSTg3WlNCTlBYME50dWxlSXVw?=
 =?utf-8?B?K1VBcmgyaE9vT0F4ellPOFNKUmJzS3pwTXY5aEpZNTlLYVpuVGJMWmphNEt5?=
 =?utf-8?B?c2lpbU1hWHpBV0cwejk5bERWYklQNXJYVGlRbkgvMzN0bEs0eEFWak9RUFZQ?=
 =?utf-8?B?cE1qNzVJVDZ2SHRXb2pCcVR3cVJhc1NmT0JXMFNENlhkcG5pZ0JRdWtjRVlj?=
 =?utf-8?B?SHo0cklITnRKNmVmWisrZ3NZdmJ1bTNrL2dsUlJQWkgwUHN4VnIxZWM4eUxP?=
 =?utf-8?B?WEtWU2I5MFYyWThHYlhKeUdHM0JyVGhGUkg2V0hxZEFnQ01aQ1p6M0lMOG80?=
 =?utf-8?B?NllHSG1EajRENEQ2a0FJa3d2RmNmTUd0U0pvKzY0ZXNINGdKcis0b283enVG?=
 =?utf-8?B?dldpb1ZrSkVzQXJZSGdUYUpQczM2VVNYQXExdFFMTlJzR2x0eFNScjl6VklO?=
 =?utf-8?B?WE5CMmMzeXRtazYzR1ROMHQrK2lXL1lXK1V2QW5xTGJqSGptTGw5TkhxNzI1?=
 =?utf-8?B?NmdMejZuWTBkSnhqTGVOOWU0RzZRSDVTZUlNcnlMT1EvOGY1Qis1WEEyaUx1?=
 =?utf-8?B?N0xvMlJ3d3AybWt6cVhsWHJsTzVoYVYxUi9CK0JsbGtOc0hERWpYOHE4N0w2?=
 =?utf-8?B?b3ZxUEtaMUd2WFdTYS9GQ095aXBobGk0Yy8wcUJOcEkwT2FHQmpaTVRsSWEx?=
 =?utf-8?Q?nvRsx9kdjqjK9g4bDwzshZJ3C+oEMUm/dfgmF0gDug70=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NEhINmJ3RHNsNGw3dXY3enRUWnpQcGQwSU1wYUNrd3ZGRzNUMDZWYlJXKzNo?=
 =?utf-8?B?aitoa0d2UEZmS05XZ1EwdCtrSk9TUlNDRlNWR3BzQitmVDBnVEV1cWd0d3p1?=
 =?utf-8?B?R0p0R1VyaHc4OEFJRGNLaFI2WkJMSFR5UVVHU0ZjRXhnNS9RaXdINS9idU5u?=
 =?utf-8?B?QS8veXk0Z0txUU5rKzVYUkc3Zko5d0hiMGcxamQ4UEhxWUpJVGVVYjNrb2tr?=
 =?utf-8?B?dFF4bWd1a3RKZXB5dFFUZHEzMk5BMVRSYkgyRmdiS3F5ZHVack9yTVlUNmVy?=
 =?utf-8?B?TXkxczZDQnZrWm1MQ1ZQMWFHQ0NoVWkzZTJEZU94SDROY2hYb2tHdjQzbWsw?=
 =?utf-8?B?cmJaSWlETXp3V2tqM1p2M0w0SysvUmMxQTVxK3pBUUdFcGRSR2wzZGYrWS9n?=
 =?utf-8?B?bStsczIrN0JlQy9MVXc5bzhBNEpZUFhZdjdWN1FyVnF4OHZjam13L0tvT2lq?=
 =?utf-8?B?cXkvRXhwemt3cEZLbEdaS0x3alBVd1lELy8xWVhhMjRvQ0dCTFF4YkdPSVVl?=
 =?utf-8?B?TGxvZEhwYU52Q1Qwdy9kQ1BRd20yQmM3ZVA4OUV5MmsrQ2VkTi9pZjJLcVRX?=
 =?utf-8?B?MGtpODJEamg4KzdWUzVWUHpaV1BzNDFTVVNTTXRidmFRL0w2V1lFbEY0Qlc2?=
 =?utf-8?B?MDk2NHB2eG9hb1VtdnY2bXhWalhKNk16WnBJRDlHWUVkOThKQm5kUTZtWTg0?=
 =?utf-8?B?VUdJRVovR2lwbnFteTFCQjFxS0hTb09zNGZES1Z0SXRoYTJ3QzFoZmp0Nmd1?=
 =?utf-8?B?WGhVTWZpWWVUd0VuMGdKNlFxYnl1ZjJBeWJCRCs5MVpUUDhmMCtuN3VVOXhO?=
 =?utf-8?B?enJIRnpoRmFBVnJ2YzZScFhxaDdrTWx5ejZsOUl2ZEJ0ODBWbUpYMkNoSmc2?=
 =?utf-8?B?aWtMYkNNOGJuTExRSW93MWdqTmZPWFc0L3VSQlhGTllSMUFZdFdKdFB6VlF6?=
 =?utf-8?B?TXkvOGdyRFA3Y1NvNVBBdDh3dzdzZEUvZllzMGhhU0RxTjI3WDNsam0wVmZt?=
 =?utf-8?B?d3VlNkQrT1hCK2p6ejFPdjlQemgrdWRqSU5rT2JMZnk0dDAzVzVVdTZqamlU?=
 =?utf-8?B?U1JKKzNlOXRwWmVEaElZVzFMR1FBazJnT2ZBTHZuWVFxQzAzQjhMYjZBNzhn?=
 =?utf-8?B?VDlxaks0ZE9TczlRSEl4dnBQK0s2VzZZRmlrOE84TVNiT05SVldBdHRBb3Jt?=
 =?utf-8?B?S3JUV2w3OHlXb0hON2F3VlVRT1RGNys0Nlh2SHBSZnhHS1gvcHdkeFRaT0dk?=
 =?utf-8?B?OC9ENjRHQWFFYUE3M0MwRi9nNVRQaDNEVm1pSW43cVo4TXRjczZ3ajdZbHow?=
 =?utf-8?B?SVg3cG14OGZSMGVMakVOdGczMHVYM05KNGYzWDh0QjQ4SmpCTzU1WlNsbm54?=
 =?utf-8?B?enFDZVZBbjhFU1kzTldqZWVMNmEyc25LWS9hV3Q0VzlLRjdGRG9kRTR5c0RJ?=
 =?utf-8?B?RXJlS3piOERKQVlkUzRyMGdVcWNpcmxvZ2NzWjN2Y1dhTjV6M3JONlk3NUo1?=
 =?utf-8?B?Nlg2Y2xoeTdCcUhjanJMbVYvY0ZqKzNYY2laM0JmN2dxZXJaTGpad2xaOU1E?=
 =?utf-8?B?YUZEQW5EeGJyMEE4UkhiRlk4MU9mdXpDYkR3Uk1pazZrL1RuNmhRUCsyL0Z6?=
 =?utf-8?B?Y0g0dGRrY0ZOTnVjQVVlN285aGNKaXZOQUpzZ2tlMjVGdE9nNTBsZm9NOWpQ?=
 =?utf-8?B?TDNyRkZTcXREODg1aXVobmVhQVBRL3ZVNFJlcGpmS1FlMmI5aE1OZG56eTha?=
 =?utf-8?B?MWpsQ1gxTDVMR0pQTXJEYkRRZ2xrc2IzMGR3THV4NFlNZ09Tb0dwT240Tm05?=
 =?utf-8?Q?j9ECZBkjU7Chp0TTfSBHQu7Q0rmXM+IoLz17U=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB14363.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d3c9ae1-4d0f-4a5b-8ebb-08df5082ca93
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 14:44:38.4235
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12981

Q29tbWl0IGE3MDNhNGMyYTMyOCAoIktFWVM6IHRydXN0ZWQ6IGNhYW0gYmFzZWQgcHJvdGVjdGVk
IGtleSIpCnJlcGxhY2VkIHRoZSBfaW50bGVuIHNlcXVlbmNlLXBvaW50ZXIgaGVscGVycyBpbiBj
YWFtX3Byb2Nlc3NfYmxvYigpCndpdGggYXBwZW5kX3NlcV9pbl9wdHIoKSBhbmQgYXBwZW5kX3Nl
cV9vdXRfcHRyKCkuIFRoZXNlIGhlbHBlcnMgYXBwZW5kCmFuIGV4dGVybmFsIGxlbmd0aCB3b3Jk
IGZvciBlYWNoIHUzMiBsZW5ndGgsIGJ1dApDQUFNX0JMT0JfREVTQ19CWVRFU19NQVggYWNjb3Vu
dHMgZm9yIG5laXRoZXIgd29yZC4KClRoZSB0cnVzdGVkLWtleSBjYWxsZXIgdXNlcyB0aGUgMTAt
Ynl0ZSAiU0VDVVJFX0tFWSIgbW9kaWZpZXIuIEl0cwoxMi1ieXRlIHBhZGRlZCBsZW5ndGggbGVh
dmVzIGZvdXIgYnl0ZXMgdW51c2VkIGluIHRoZSBtYWNybydzIDE2LWJ5dGUKbW9kaWZpZXIgYWxs
b3dhbmNlLiBUaHVzLCB3aGVuIHRoZSBETUEgYW5kIENBQU0gcG9pbnRlciB3aWR0aHMgbWF0Y2gs
CnRoZSBhbGxvY2F0aW9uIGlzIGZvdXIgYnl0ZXMgc2hvcnQuIE9uIGFuIGkuTVg2IFF1YWQsICJu
ZXcgMzIiIGJ1aWxkcwphIDQ4LWJ5dGUgZGVzY3JpcHRvciBpbiBhIDQ0LWJ5dGUgYWxsb2NhdGlv
bi4gS0FTQU4gcmVwb3J0cyBhIGZvdXItYnl0ZQpzbGFiLW91dC1vZi1ib3VuZHMgd3JpdGUgYXQg
YXBwZW5kX29wZXJhdGlvbigpLgoKT24gdGhpcyAzMi1iaXQgY29uZmlndXJhdGlvbiwgdGhlIHBy
b3RlY3RlZC1rZXkgcGF0aCB3b3VsZCBidWlsZCBhCjY4LWJ5dGUgZGVzY3JpcHRvciwgYmV5b25k
IHRoZSBvYnNlcnZlZCBrbWFsbG9jLTY0IHNsb3QuIFRoaXMgcGF0aAp3YXMgbm90IHRlc3RlZC4K
CkFsbG9jYXRlIENBQU1fREVTQ19CWVRFU19NQVgsIHRoZSBleGlzdGluZyA2NC13b3JkIGRlc2Ny
aXB0b3IgbGltaXQsCmluc3RlYWQgb2YgbWFpbnRhaW5pbmcgYW4gaW5jb21wbGV0ZSBibG9iLXNw
ZWNpZmljIHNpemUgY2FsY3VsYXRpb24uClRoZSBzYW1lIHRydXN0ZWQta2V5IG9wZXJhdGlvbiBj
b21wbGV0ZXMgd2l0aG91dCBhIEtBU0FOIHJlcG9ydCBvbiB0aGUKcGF0Y2hlZCBrZXJuZWwuCgpG
aXhlczogYTcwM2E0YzJhMzI4ICgiS0VZUzogdHJ1c3RlZDogY2FhbSBiYXNlZCBwcm90ZWN0ZWQg
a2V5IikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKUmV2aWV3ZWQtYnk6IFNhaGlsIE1hbGhv
dHJhIDxzYWhpbC5tYWxob3RyYUBueHAuY29tPgpTaWduZWQtb2ZmLWJ5OiBLZWlzdWtlIFRzdWt1
ZGEgPHRrZGtlaUBvdXRsb29rLmpwPgotLS0KdjI6Ci0gQWRkIHRoZSBzdGFibGUgQ2MgYW5kIFNh
aGlsIE1hbGhvdHJhJ3MgUmV2aWV3ZWQtYnkgdGFnLgotIE5vIGNvZGUgY2hhbmdlcy4KCnYxOiBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMTI0MDAyODMwLjM1NDQ0LTEtdGtka2VpQG91
dGxvb2suanAvCgogZHJpdmVycy9jcnlwdG8vY2FhbS9ibG9iX2dlbi5jIHwgMTQgKy0tLS0tLS0t
LS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMTMgZGVsZXRpb25zKC0pCgpk
aWZmIC0tZ2l0IGEvZHJpdmVycy9jcnlwdG8vY2FhbS9ibG9iX2dlbi5jIGIvZHJpdmVycy9jcnlw
dG8vY2FhbS9ibG9iX2dlbi5jCmluZGV4IGMxOGRiYWM1Ni4uMGIxOWU1ZjdjIDEwMDY0NAotLS0g
YS9kcml2ZXJzL2NyeXB0by9jYWFtL2Jsb2JfZ2VuLmMKKysrIGIvZHJpdmVycy9jcnlwdG8vY2Fh
bS9ibG9iX2dlbi5jCkBAIC0yMCwxOCArMjAsNiBAQAogI2luY2x1ZGUgImpyLmgiCiAjaW5jbHVk
ZSAicmVncy5oIgogCi0jZGVmaW5lIENBQU1fQkxPQl9ERVNDX0JZVEVTX01BWAkJCQkJXAotCS8q
IENvbW1hbmQgdG8gaW5pdGlhbGl6ZSAmIHN0YXRpbmcgbGVuZ3RoIG9mIGRlc2NyaXB0b3IgKi8J
XAotCShDQUFNX0NNRF9TWiArCQkJCQkJCVwKLQkvKiBDb21tYW5kIHRvIGFwcGVuZCB0aGUga2V5
LW1vZGlmaWVyICsga2V5LW1vZGlmaWVyIGRhdGEgKi8JXAotCSBDQUFNX0NNRF9TWiArIENBQU1f
QkxPQl9LRVlNT0RfTEVOR1RIICsJCQlcCi0JLyogQ29tbWFuZCB0byBpbmNsdWRlIGlucHV0IGtl
eSArIHBvaW50ZXIgdG8gdGhlIGlucHV0IGtleSAqLwlcCi0JIENBQU1fQ01EX1NaICsgQ0FBTV9Q
VFJfU1pfTUFYICsJCQkJXAotCS8qIENvbW1hbmQgdG8gaW5jbHVkZSBvdXRwdXQga2V5ICsgcG9p
bnRlciB0byB0aGUgb3V0cHV0IGtleSAqLwlcCi0JIENBQU1fQ01EX1NaICsgQ0FBTV9QVFJfU1pf
TUFYICsJCQkJXAotCS8qIENvbW1hbmQgZGVzY3JpYmluZyB0aGUgb3BlcmF0aW9uIHRvIHBlcmZv
cm0gKi8JCVwKLQkgQ0FBTV9DTURfU1opCi0KIHN0cnVjdCBjYWFtX2Jsb2JfcHJpdiB7CiAJc3Ry
dWN0IGRldmljZSBqcmRldjsKIH07CkBAIC0xMDksNyArOTcsNyBAQCBpbnQgY2FhbV9wcm9jZXNz
X2Jsb2Ioc3RydWN0IGNhYW1fYmxvYl9wcml2ICpwcml2LAogCQlsZW4gPSBpbmZvLT5pbnB1dF9s
ZW47CiAJfQogCi0JZGVzYyA9IGt6YWxsb2MoQ0FBTV9CTE9CX0RFU0NfQllURVNfTUFYLCBHRlBf
S0VSTkVMKTsKKwlkZXNjID0ga3phbGxvYyhDQUFNX0RFU0NfQllURVNfTUFYLCBHRlBfS0VSTkVM
KTsKIAlpZiAoIWRlc2MpCiAJCXJldHVybiAtRU5PTUVNOwogCgpiYXNlLWNvbW1pdDogMDRjZDY4
OTlhYWFlZWFiODJhZmI5N2U1OGViODYxOWZkZTM1YjQ3ZAotLSAKMi41MC4xIChBcHBsZSBHaXQt
MTU1KQoK
