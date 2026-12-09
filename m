Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804891;
	b=IK9CcShQNIchq3ERMrkdQUyMh1/Qg+k/RtQ5ElzRtY7X2g1utDm3ac3ztCB6koM7mm4A
	 IbL5ZtuoCoOOWIHQxKBy4EZsYdFA0wf2QjLx1F3ppKc37gVXZOgDVptXbw0vCeBG7BRLT
	 SsSFG1ObA/HqltTLjh5++x1khQFvsOBZvtEXNV5jssB/9C4hof9k7IEVjGYK6cG5HrPl1
	 nwdjlEYCbYH/CD7GF+SEvA4ORYJHfT4ufMnYICFDdnxGpZluax3DjE+TamoYgLYFX8UOy
	 85nDGHuXcKlpFuEJN/qGtqR63W4IzkMhWJwnWf4Y1PhtsMb71q6Q5onm9f06E0cvalQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804891;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CSrl2EaihVeYNiU+VsNjB+nj9uP50MYbo3ijpzr5rYU=;
	b=R+kBRGR3g5RTFrR73ZUu1vvCIcr8vBdarivZ4AJhxoLukr6kKriTnQdgoz7hwQhoe7yU
	 9I+tWiPy98RPFBwKoVL6HEeeXihEii/omB5LIDBO6v3OP2KCVZ9G4TTG+9+Av0VRJaozn
	 IVwiAz+fJAQ+hsvHmrNIFL4pZ+EEDKTs6c2gOPh2gfmwDLc2s567gityLcMJov2VLADo8
	 VRT+dZrKXu60UEwhsqfeD0ZM3Z7C+CbpkNFLWqESPpZVSxMj3RfvYI9bGv0q+lOkF5IMB
	 b5UakPt7/KZ5cN4bykOpaEvngLgA3NeWgnm0GM4a6D0B+SmRErTJJUsY7qAt90TiR+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c5tpLdss;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.18
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011018.outbound.protection.outlook.com [40.107.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B78A606A31D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 08:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B78A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c5tpLdss
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SWVEmo26XoVPpV/SxUIQuSvOYGHzHTVF9jN7GZPjet6JhEjFgrIZbhx+LjHp6VitMTGdLY5dUpcUdjfqMyC2c24Le9qeW8pPPNyV6aX3JcKW48tuZ58OPeH5L2bwi9gg4qcm0XzbL5gVzhNBcJR9VBfNoWy+CQS9R6hSZjB4yrz53FOM4cwqNv92neNZmi+G8LRRu7/Sxg96ZRLMEsMmI88DqoslWqRjiRaErJXeBE1C6TCRod4gzeddRvRibqLoZIPrkgWj9e+d29B+lAFxYU1szAwhRP40/9kRKRlKXMWlbx/Vh9pGlBrVvTtsObsjU9GFPQCIQbq1CEzt9BTmNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CSrl2EaihVeYNiU+VsNjB+nj9uP50MYbo3ijpzr5rYU=;
 b=uy0ky9cUE0a12M0epECmXLbLbOhEZ8zvvrzh8Fcs4/aOY0phX93zRLJZtTTNZR+sBx3pphpVO9V+dQB/l/sv9j2rpotH0zi/ZHHYcl6xKE9u4kypefsmTjIL+4vS4vt9i3bycwaMB5CUMhd2qi6+lHaZSbUY4ae5tySno01uDrzzai8RS79zgGB+p8Wcr1GKRCz4LJmDA7/L2gpO5AeilYFwcDa7MkDn5gyIvo+Q9AaCa2lUgwXp5XS97YEpdp4HP0grmTET0ouSQuMvVcOsaJWvu2+2zJ6n7XdZ35d9VwZZpDkC2hXXaXA2uwoJi0U159w3jVmSrfeN/a4KlBFPhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CSrl2EaihVeYNiU+VsNjB+nj9uP50MYbo3ijpzr5rYU=;
 b=c5tpLdssstOfpKIS8AbSvkuPClsi27boWQ2Bb4MunXPnj7/EnBOIyU0sO8IvFqwl8zyaOX2yQ/++ALR1okeskurv14h4qF2S1d0faJ1Cf0grVrAZfHcjMD0K+pYYhptM3sJeSIhr77InUnsAgeHkFgarXPvIisKT7B+SDrh3qk50twddf7zdb+3neOr2gZix03XdnjTnnzm8j34bYYlBadHyUhPo+IeGGkTYES6DSvHEB12nxGAFr1Va1f/UGc1bORA/3h9HJ93pi/LL/xLTB0muJQ2ZQkWc3ELFn0D9wH/lDAq0pp79w/kExjpReXGjHkgdnVoqrT0aNIdJtPbnAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com (2603:10a6:20b:4dc::19)
 by MIWPR04MB432057.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 08:28:08 +0000
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4]) by AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 08:28:08 +0000
From: Sahil Malhotra <sahil.malhotra@oss.nxp.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: =?utf-8?q?Horia_Geant=C4=83?= <horia.geanta@nxp.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: caam - Don't include <linux/mod_devicetable.h>
Date: Wed,  9 Dec 2026 09:28:06 +0100
Message-ID: <20261209082806.2248876-1-sahil.malhotra@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207162816.944370-2-u.kleine-koenig@baylibre.com>
References: <20261207162816.944370-2-u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0357.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f4::18) To AS1PR04MB9358.eurprd04.prod.outlook.com
 (2603:10a6:20b:4dc::19)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS1PR04MB9358:EE_|MIWPR04MB432057:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4530676e-adcb-4f8d-9af7-b821f3c53c8a
request-id: 61b3d68a-ee5b-4b8c-6e26-08df55ce5a42
X-MS-Office365-Filtering-Correlation-Id: 61b3d68a-ee5b-4b8c-6e26-08df55ce5a42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|10067099003|22082099003|18002099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	6+Ja5lq3zg5CJj35DNRLsUOhlnBanMODyLKlr3uzOup3yA/k3tHpM3az+vR9MKpwo4eYqQNav0VURpVyHfqQgqHC3sxMLmASMR9PALUMX/dQIabD3XB4e6EujeCYXwZeXZLUORfUUPWblgRZHQKjDiuE5R6Y5dkMOI+RetRmpx3+l8fRAgTsjh1WX8hdwc5OrTJHNKbNweExjhBpKAKDcm72ssjkyY/ZckGx5vsFSIOmOHVDWhWDsbP9UPfVv822LGjzhcmUW2nlrqIRXP+gsAXtfuAAOKZA4A90FrJU9LoUugdsANtbWXvcUdX/RjKAX0VuQsiGJbR3RZ7dxraTgM0xo0bbqVNEdBOc6DIB4oTBu1/QfUNF9/yFCMLqT0rYWCqFg4wq4JHg6gYE5K2mhb0T6P9VBE8Jvd9FZkl+75AsO5+62bJnQGrZ5wRuZmhPaZkEuaqLeQn3cbpcHQwa8B0QEmMJ6y2sCOC6zCEbV5OcX58Fzzw4fh2vkR32CYz4xPOP8tyzBTsGjRQyYTqbMWhdsxpJOARBLvABimg7A9GYjrBKHBuY9fqrPS1yeUpx+Y0VVjxkPReaH9wjkdt4qEl/ArWlstF+PWfcKjeWROdo0FgPG+JNzk5EeWYtyST6DQvQwD09AAZyMJLwc4mozCo/N/ph3cV67Jg09I2eRtc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(10067099003)(22082099003)(18002099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VURVUjc5d3AxZkhZS1NTQlhwYWx6OFppM1Z2aVpnek4yM3RneDVBazVmUytN?=
 =?utf-8?B?ckxWdjdPZWlFOTdyM2FUVjZTNmRIN0JEQjBWWGhNeHJDbzFLTGM4UnRFamZK?=
 =?utf-8?B?SXNFbG14dkVNekFFS25leGJCY21qbVQ5ZzdPM01QL1M2UUp1VmZlY1pLaGpB?=
 =?utf-8?B?QmJobW9Tb2VXdVNvOWY4aUxkVWFHVDdBc1lBa3ZJeFMxaXZRZnhyYUNZemk5?=
 =?utf-8?B?Q0tVRzd6bGJuRElSU1hidEZOL1ViSnF2SWVmZGFTU2prM0NqaVZjYnhSZ0ZS?=
 =?utf-8?B?ajluRGhLeHJDTTZjQnQxMXZlY0pDTjNRclEySVk1cCsxQkRIdEpLbCtMMmM3?=
 =?utf-8?B?TStyN2Q4WTlQMm40TGpNTy9EUU1qSEhjdjdBSWNsWlU2MVpFQTQ1V2oxVU5h?=
 =?utf-8?B?VDRRMWNEZVpiSW9ndzJvTUxYTVc3TlFzaXBzL1dDUVpaeWRlVlFIUVdNempu?=
 =?utf-8?B?NS92aDN0VkpsVDJnQVZXdUdHVmhKZ0RpaDRCZXp2Zk12anc5MjJydlQyU2Ra?=
 =?utf-8?B?Q1hCWDloa080TWdNS3NaemVXeGZvSmkvY3pNUkZEdmtuZmZpR1ZQMXJ2VTdz?=
 =?utf-8?B?K0FGTVYxODNjeHRPNVA4bjBoUjZydEtOM28yOWZzVmJ2ejVZUDlrT1lXbXFF?=
 =?utf-8?B?WXBWa0pvQ0paNUFYMHdJSk5WSUhVdGptNmhVN2FWcVN4WmdXZ0lGbGYxQlhR?=
 =?utf-8?B?aUFwblJMai91b0tUbzM3enVDZklQMU5ydGgzdlFORlNra2N6eE92RTNoVytY?=
 =?utf-8?B?RVZJTVJyTkJHNzFMT3BkWmxyeVg3UUhnR0ViWis5NDlSejNGaFJvVGF2RjhX?=
 =?utf-8?B?VXdDK0w2T3ZaQ3preXBta0RsczBMVXRySys2c1BTWnZMTjFnczlnTFlOM3A5?=
 =?utf-8?B?Lzk2Vkx3d1ZVSTAyQ3MyamorQ2xnZlM3TFhjS1NEMlJYQ1A2UjdVNHhSVWRq?=
 =?utf-8?B?THBFU1o5cVdMQlZhQmJBVWNyeW9HRHUramhheEtIc21VczlSRklXd21KMGNo?=
 =?utf-8?B?ZXF6S2o2QzltUDRnMlRFSUcyR0QrNUxVQlhLRFdycWdOQ1lIVlF2YnJobmx0?=
 =?utf-8?B?c2w3RXROalpmV2ViMDRQMng1ZE8waHBCL2RyUklNbG9vKzFoMXpEMGhWaGhm?=
 =?utf-8?B?WDVJRjF6aVJhNytSSE10ZTJ4K0YzaUFJZFROckJ3RjdFbWVzWFRVTi91NjM4?=
 =?utf-8?B?SU9UVlo5R2JmZHZ2dEU4LzFOODJkd3dVZmJlbmVyZWtCOUlXQjY4cXRGTWZo?=
 =?utf-8?B?clNPc2lObXp4cnRWOUdodmtZT3FsWURHc2lSOGRCV0pjUEJzSEYrdnBPSDB6?=
 =?utf-8?B?bzRrd0Jxekw4SzZKTldhZlRuTHQ3YUhZS3VJTHdQbmdOOGw0ZEc5OXNCclJ4?=
 =?utf-8?B?bVB5eks4a04wdVlML1lxYm1pbTAxMHpUbW84TFVmQXV6WE5TTHArUUw3M0c3?=
 =?utf-8?B?MlB4QnNpMmtKYWNmUUlvR3ZWMm84YU5YNUlsYzBwUjRhamVTYzI1c0Y4ck1x?=
 =?utf-8?B?SVIwM1R3WldRL2FHY2VaTERKQmV0MnV4aW5iWENMUDFTSFJqVk9RT2NzV3Zn?=
 =?utf-8?B?OXRRMlJ2bitjK0M5NlNNM015N2x5MUY1cEtPSlVPSHpWTEZZbTViVk1nYkVi?=
 =?utf-8?B?am5NY0dMTU1iMVFSeFpoSjM0bW9FSkUydFdoM0VJNldIVmtLV0xoQUEwL2Er?=
 =?utf-8?B?Q1RQTXAydk9kSUNKTURlZ1FrelNsNjJ4T3haWEFYKzFXcitXVmNHY1ZhTjN1?=
 =?utf-8?B?RUJ6Sk1uZUhzSERua3lmUTJVWnhLZm05SlRFSWlzd2FHVUMvcGI3ajYreDh1?=
 =?utf-8?B?VFRMR0pzSkxYUkFDUVBQMHFadXIvVUhBMFQ4Zy91VWdEUUIxT1ZWbmVXem55?=
 =?utf-8?B?cWpWRVFONGxYQ1JTTlJjNyt0dDJMSmFBQkFIY3o1dE9pY0hKZjJTNnR3NVRK?=
 =?utf-8?B?WFdweVhadTN5djZFaVFGTVpXSi9YTE9EemErK0YzbEMxUnphOEc2K2NwanRK?=
 =?utf-8?B?VndlSHV1cW9LMnU5d0JBNE91QWc2UDljRCtJTEQrM3ZTU1FIYklRdFZvZGIx?=
 =?utf-8?B?N09mc3ZoWFVXdzk3WFE1Uy92NXdyUEhCZDRrUzBkM3gxbHoxc1hMMFlVWDJo?=
 =?utf-8?B?MXZOR0pqaVg5OE5Eb0NRMXJpV0hNVVFSV3ZuMnFqQnByVjk0WC8vTUEzNDdn?=
 =?utf-8?B?M1d5VXdzMmVkdHdTdjBSVE4zS1RCTXZmUmpwK3RiR3dIZGwwcGFMczNXRU85?=
 =?utf-8?B?OUZEMkJUNDZsMVNNSUNJS0JMNWx2TElSNThqc3l2S2ZrUDdSVmpPblRHdmht?=
 =?utf-8?B?U1JjT05WVHpxeEo5QlBYMHdlQWxBOEFCMUx1YS80ajgvRE5UOHR3ZW5scWUy?=
 =?utf-8?Q?UR0AcZJsOS04raC2YS5fPi/2n0KzGSROtgCDR/Zm+g+eI?=
X-MS-Exchange-AntiSpam-MessageData-1: Jr95x1/O4FjXVQ==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61b3d68a-ee5b-4b8c-6e26-08df55ce5a42
X-MS-Exchange-CrossTenant-AuthSource: AS1PR04MB9358.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:28:08.0643
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cuEr9UBLh8EWghK6O/Tp/jteHpyZP8gEqSKVurbb3UETuGn4YVnv3nfYWGrIObeg1phzDlpycdE/ZfPBOQ60O8rRqguZw208s432FAFiWcOERQSajFNz4N2epJXg1Ls5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR04MB432057

On Mon, Dec 07, 2026 at 05:28:16PM +0100, Uwe Kleine-König wrote:
> The consumers of "compat.h" only need two different *_device_id:
[...]
> So the include of <linux/mod_devicetable.h> can be dropped without
> replacement.

Build-tested on cryptodev/master (arm, arm64 defconfig + allmodconfig):
no new W=1 warnings and all CAAM objects are byte-identical.

Reviewed-by: Sahil Malhotra <sahil.malhotra@nxp.com>

Thanks,
Sahil
