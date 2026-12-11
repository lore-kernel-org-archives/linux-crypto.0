Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.165.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017132;
	b=lCmTGpa9urjB5vGcOXC4yqHzaPsApC9Ea7QXmJGT2zY0ctnqdGDcCX28hjLSKfRmPFNT
	 qCIEZEYxYYWbPyymOKBrP6IOD8QkGtVnWHKr9nIda2Ro+giM7K+V5X0jF5mcmUulIIC9Y
	 KarxPxXjZnC7rNGpUxrjM+lmhLshSjBkEBrXlOZjhXNj8WR1HJ1KPCtifEVvX+w6lYPrd
	 x2MYTtdx3UyD1uyCarHvgjUw1hi+zy4YhZirYnzGGlZwiklrBVikZW/jiA7hxWHxBbktB
	 ILIXMrtMYL10ZNG/AHv5EHTboAN6rHAcT6Ok+a4ckgWjfQ+ewnuz61HQi7/vo9KAfsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017132;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mzhyug0bnCVvHFsjBjZPGzJfS/FeZ4+gczAPyaHJcrw=;
	b=TsSv+iJaTJkVTzzFtuRrHqdE09i+jp6ISVMTnaMrbpab83YEB3kRBXVLtzAvZGr82U8C
	 4KV6bPEFWqfc20+gZLHZNFOMt0dWS6uKE4uK4Y1cEMCZkGEV8cLj0OkxH5CKv3Lb0YJfy
	 oJjyNJwRIA1eXFYH7VWBWMRAP2+Ckhv+u4B7cB6IzicguvrNNNGiAoFTVZUZAJio108HO
	 7ncAXIlzk/sBSV/p2PnhfTBpc7Jwk/qrgVOgX3gUdbsNDNFkhsYxuVYBsgXc6W/5YFr9n
	 JOn0BpGb8KlH1qwFHZG9vcGJ0FBUC21tw74A57ZDgGDXd5TyT+IPDTT1uH5OvLIzriw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exaion.com;
	spf=pass smtp.mailfrom=exaion.com;
	dkim=pass header.d=exaion.com header.i=@exaion.com header.a=rsa-sha256 header.s=selector1 header.b=gCjWiZOR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.165.81
Received: from MRZP264CU002.outbound.protection.outlook.com (mail-francesouthazon11020081.outbound.protection.outlook.com [52.101.165.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE52606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 19:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=exaion.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exaion.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=exaion.com header.i=@exaion.com header.a=rsa-sha256 header.s=selector1 header.b=gCjWiZOR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BSvqsQ0zF7zfhgHWMdNyI/gwqdkrn7EurZohJNtdZ9S6RIZF/4lnDKYPeslP7c/3bCJrCHVY1fHUkQ+Gt2wVI0XmCis3HmnFpt983dKRDRPqa2AIhTBRGxX75hV7FVO/+WK21X5Y+azTSn4qrABCe/FmTaAkoFrmvWZxIcO43ymNCNBEI7p/aWPWOLAizsF/PDptFZyRW7Xx+00ydLLujRbpTcRlv6uTqNO3llTbmKn2BzPJCF+4aPE0wH7ZX/f5uOs0ByQgzpi+gbS+sHW5ZhJJZxikIbl6AjY1wB7o0xoJHAOkEyJYBCM9HMruFMPLerXvHXXh9ejVXAVPnAxvBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mzhyug0bnCVvHFsjBjZPGzJfS/FeZ4+gczAPyaHJcrw=;
 b=ZkWE0eAaylbHx/L8QLpVt6LNhjKZVGiu4i+iLX9PFVVB2jIJQUVJgF3WUPAu41620bbSobfMjo0sngcAUqcHqsKrGN0O4K8gC029mLWcqDefwDHEt409YwTYK/2xUWN17D0CgBFA0cSf5EwoWHmIy0v/QDiX+930IlSnjbw+nph+pcvOTpDGDgutGE3NMBZ+ZqXif70iyJgd+OQenpjmgF1gVLijBRk50qalsnm7Bo/U/mLRAxwDjyLG4CLG8ZZgpbd5WYN/z22wO3bvUGUxcfwQKiYu1EWUEvyhR8xE/NKSMTJjdOguUWYHIYmeasLLGDVvN7mC6Lkk62B3GVyyWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=exaion.com; dmarc=pass action=none header.from=exaion.com;
 dkim=pass header.d=exaion.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=exaion.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mzhyug0bnCVvHFsjBjZPGzJfS/FeZ4+gczAPyaHJcrw=;
 b=gCjWiZOR/98n9d4sL/rWjmzjhCRI7T/4QWwJ4OlC+Dp90TjBplCa/ABcl9V9qH7+K83GclgmeR30VKSFiErdw6mwvMgAjKAK4uN2wz79WmQchevie750Ai4qUMZHaTr8gYxQKOHWVKyoSmcZlS9+1WYzqSUO+CjzpUycKc8uhVqBTAMsWrqD5/BgTnSe4HWiHbTvlq5V/2ynJOWUFxKMzUGxk52Hy6idDaNQP+oH6QWNAhEyMPcO84YA5MQfsKl6GjW1Ujl8C5RckqHcZaiyHmRovvlZjNPeoNepFn7Y3rQUq0lKt5kk+UsrTGmKgwwl1jYnQty+eTQJyKavU5LxVw==
Received: from MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:5::16) by
 MR1PPF27D7F3E45.FRAP264.PROD.OUTLOOK.COM (2603:10a6:508:1::290) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 19:25:26 +0000
Received: from MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM
 ([fe80::f988:149:3a18:b5c9]) by MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM
 ([fe80::f988:149:3a18:b5c9%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:25:26 +0000
From: Josselin MOUETTE <josselin.mouette@exaion.com>
To: Mario Limonciello <mario.limonciello@amd.com>, Tom Lendacky
	<thomas.lendacky@amd.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
CC: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
Subject: Re: [PATCH] crypto: ccp - Continue PSP init when the HSTI query fails
Thread-Topic: [PATCH] crypto: ccp - Continue PSP init when the HSTI query
 fails
Thread-Index: AQHdiaFYtKAeBGKlLkuPUgfTt9kDj7dYL8yAgAAD+ICAAAChAIAAAxaA
Date: Fri, 11 Dec 2026 19:25:26 +0000
Message-ID: <3ef0025c235d922370ec9c2fe46b6c0a1a24551b.camel@exaion.com>
References: <388faa0301678e490570cf7deadba92a1fc50364.camel@exaion.com>
	 <fb1fc7b8-7f28-4b3c-9d6a-a8eefe9c699b@amd.com>
	 <39f3de4b8a81536b3dd0e785556055d42408190f.camel@exaion.com>
	 <87215592-cc3e-4b50-9481-faea15053d3c@amd.com>
In-Reply-To: <87215592-cc3e-4b50-9481-faea15053d3c@amd.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=exaion.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MR1P264MB1764:EE_|MR1PPF27D7F3E45:EE_
x-ms-office365-filtering-correlation-id: 2afc79ea-d254-4760-df04-08df57bc826a
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|4143699003|55112099003|38070700021|18002099003|22082099003|261022105027099003|261026121527099003|10067099003|261026140227099003|261028144727099003;
x-microsoft-antispam-message-info:
 9icyp5lR3fP7fDffQobzSbRvqJsowthweOfQtNEUpVjlVou6Bpk5n8Az1I7ZOXzzPhlEALXtgSAAfnGYcjvyITE/NquWn+1qyErgMlt5P4Fu2eeFQqWJ499j9N5WqRwgpyDqubG0KYBcG99wMOFkBDRWT7+bCwTEqseciOl/esDdAzgkAFJECfIOSz1E9SVK4kmdIsRte/IYdKV+mOH9hzfgMSCUFLJvANqU02igbx07Q81xXu/1g2I+mexkj5jqgc6zUx6rEUcKow/mH6Sp+6ODWwAzXmTK+Z3qBK1gd1qvTzWzaLWGQswKI8inkccNy5vD7NNTOc16tRW6ZcFMZYZuBwtslQkHaOV5fmXr3tQG5X+c9GAzL0/AiRFTUO4hSn2OmK4Mc0efsGVbLJVNSG/BMZV93Ht482XBzGK+19iNeYanB0a0Xn/Ad7LzC4VWtqKGTEt1ORzh83yDLgGiy08kcCShtHgQ9CxSYmriWsZcRboSqVrsOfen05RUNfH3o5cMqx+/BxoL9zDIl0Y/T7sbs7bxU2fBIVVOOouV3XfuxAgvyyh5pHk2pOh1hpNVPCkVzH2YZwlXbodCJgOfrNOL7CKGWvAv3VI0KgaVmPlj2l3wkWfNZGzmc1YppYcQiXO+4Rmc+QT1aSHM4Gm0h1L1FqP3cbxBU2FeMb//aq/Z8pi2+HUP3Oi44IgYC2dKbUkCS5mvBN3X/ymUS45ZZPwe5zb86Ih/9n1/fbAcYiw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(4143699003)(55112099003)(38070700021)(18002099003)(22082099003)(261022105027099003)(261026121527099003)(10067099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YU92VW51Mkl6dVRoTVM2WVR5czJiakxsUW5PbVdNWkt5OEF5dVlrUmlINGVW?=
 =?utf-8?B?ek9rcGN3NFA1bFFJanZnSFV6L3lEWGxnMXpwM0RkR3Nvb2VOT24wbU5LY1NZ?=
 =?utf-8?B?WEVtLzhidDJybk1Kc0p6dTdTV1ZUcmkrYUpVblR0SCttQkhzNjNmcXphdk5C?=
 =?utf-8?B?S2FoYVNuYU5EZ0RXbk84NDJrQnBCWnRUOFBoZ0lvYnZDQURPa1lnbWxaSWZm?=
 =?utf-8?B?alRwUjhIQzVHeHRMMjZRRVFEN0w4cHpVeGxzb1NQeGNidTF4L2VrMUdTa3M1?=
 =?utf-8?B?M0VXRUYyY0VGMmRyditUeEg2dUorVkhoQTAvWkJaTk0xQm1hMXkxcGVxNW9Q?=
 =?utf-8?B?L1FCMVIwYW9JTWxqSG5MNXN3Nzg3bW1BZVVtekJJWEtyVFRKdzlsazBpUTRU?=
 =?utf-8?B?Ty9sZC9XOGo3NEpYdTVncnZST0MvM0IwbTZyanpaWExOZDFqeWswM1ZRNlJw?=
 =?utf-8?B?UlhQUkNmN0hpbnhyUnhHY3BNOWRNcFBQaU5FZ2lNWXpEKzRkZXFHdXpmeFZC?=
 =?utf-8?B?YWU4dU9tM002cVh4RDRIcnZ5d2U0WEYxaExzK0o0SXV6VmttUFplK0pLNFla?=
 =?utf-8?B?d0lIQ2lVazlheVQxVCtJVGZwdEtCOHVHMDdlKzNNWkt3bW1WclFJSENmSXAr?=
 =?utf-8?B?SXV5UjhpTHhMRXM1aHFqR2ozb0JEc3pSVG16aVdmQTZzZEFnaWY4MjhWcE1u?=
 =?utf-8?B?cW50VWtZVk5ZK3FKd08rNVhhaEVoNkkvYmZnNHFSUTZIOFBDS01WNC9Db1lE?=
 =?utf-8?B?S0xXa3VLUzl5NTM2VjJ2czBNY1B4V1FpOFU3NjMySnBOSFRlN2FPUWU3OW1T?=
 =?utf-8?B?T0IvNm5abEpiaFhjUGtRaVpITVhoOHpVMzZZcGlpWk1kSXlpeHkzS01YMUpt?=
 =?utf-8?B?N1pFRm1nRHdYOGZKZFdBR21TM2xhQmxtOVBoQTNGV3oxdTYyU1FiUVBjdERv?=
 =?utf-8?B?czIwQzl2VG50QzBpbm1aeitXZGF5cXFkYWgwU0hZMk1xUmgzelpzOWp3Vnly?=
 =?utf-8?B?L0VtYUxEUkpwNzIxeGhNRUxjREhXUUp5bk9jYXAxZ1lRMWxSQnI4aWxZYUM5?=
 =?utf-8?B?V1llTE9TQW5ucEdDbWRCNGI1OE1WTFRocTBWckRuQmsvRmlhOUFmK3FYN09J?=
 =?utf-8?B?QSs5SWNiQlN3T1VuU1NGTU1xVFNoUTdCemVJTkRrK2NBd3BEUzVwYU5OajdE?=
 =?utf-8?B?SEhhSWhYYitYb0FTRFdQTmdRY1BJeWpDOVVzR1hsSHppRWl5cmdjQUpMNzlp?=
 =?utf-8?B?QUNmRU02VG5hWWhKbE56SXhDT2V2Zytjb1Y3R0xUU214S0ZaM1JGRG1laDdK?=
 =?utf-8?B?V0xSQURHUnFIclJNTUdka0tXTWJhbmJ2L2RxbU12S0YxK0JuQkZGNlBsRHBZ?=
 =?utf-8?B?S2RyYWxxN2t1Uk00bkhnYW9YbU5vYi83ZUlJL0lucVpUUERzTDRjdXRLWHVu?=
 =?utf-8?B?T2tyWjNDY3ptWGlPT3pEWFZGelZzZjgxOW5UVWFYSzZYbnNBSno5YTFFM2tl?=
 =?utf-8?B?Mmc3YUlpaWRhOGRaM3dDaHRHeWlRcDNnbThNM2k3bGVNVVdDVlFkV1g0OXVD?=
 =?utf-8?B?aFBVWlNkVE16bVlURlJwbWpiY2dVZk9VYlExT0IyYlFDVGlmT0xoZTZPRmVR?=
 =?utf-8?B?a0cydjZTUEs4MWZ0dGRCaUlENFJvdXlTTmJqaVl2YzlaY3p6N0tzYXRjckxC?=
 =?utf-8?B?d0FoWnJrSDBLVmV2N0NiYUlMa3lCZnF4ZXlqMWExMEc2SmJ0K2hmQ0k2UVJ5?=
 =?utf-8?B?QmlyZGNRY3R3SmIvaklsRGpmQlJhcVJmdENFT1Brc0oyWlRMaVNUUlFnOEFB?=
 =?utf-8?B?VXJhRGFOUU5ZK1dHWW14L3AzcTRqblFqUXhOVnZjeTFqeExLZC9DWkpBREJM?=
 =?utf-8?B?dGpnMzA5Mjg4U3FGbHRPMGQ5OTUxUDJTbW1SNGcyQkt4Vk9ubXpNcjI4MGhj?=
 =?utf-8?B?dFpHT25qY25SbCtJcCtKNWJHVUVxNWtETVpkZjE0YnpzV2gzN29hY25Va3B0?=
 =?utf-8?B?Q2NPbDdxY0FJaHRGZzloVHFtaytaejdLSDNtYVVwQUxCSzFraWxiNTJWRlRC?=
 =?utf-8?B?U3A5V1ZTYVBKeFBJUGtUeTl1WVhoSUNCRFpjMXZDVGxYNmJFdXkvaG9nSnJp?=
 =?utf-8?B?eXdhV1V6c2xTTWh4WjcrVEx2TzJtQ2lSdWVlN2l3NlV3VGdCNVZsc0NwNmJy?=
 =?utf-8?B?TXlXSEpseXBSbVhCMk10cm5rUG4wUzVkR3Y4dXU3c3U2aFNZOGM1aG1mc0RF?=
 =?utf-8?B?N25WMkdRREphUVFMN083S1hIb2tTQXE5MkVaV0xRRU5XaDJ3UG90ek1qcEZC?=
 =?utf-8?B?UCtad3RKcHI0ZmdqRU9IUUdWdFlBU0NYeGhhK0RLdmVUaGpvTm9Ydz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F13BA444922F834EA69E92DDF0981E4C@FRAP264.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: exaion.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 2afc79ea-d254-4760-df04-08df57bc826a
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 19:25:26.3188
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 87b11aa5-cb7c-4f01-9139-7344888cd688
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eCbxfIib0VorSqJtz4mSvtqOx0cxVnh9QpH9wS0pClts8twNNEzKPtiTBYwnPy5pYWQ8YFoLeD834lpgd3bzLEBNuz3aCIfvQr0I6f6qbAM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MR1PPF27D7F3E45

TGUgdmVuZHJlZGkgMTEgZMOpY2VtYnJlIDIwMjYgw6AgMTM6MTQgLTA2MDAsIE1hcmlvIExpbW9u
Y2llbGxvIGEgw6ljcml0wqA6Cj4gCj4gPiBCSU9TIGlzIHVwLXRvLWRhdGUsIGJ1dCBldmlkZW50
bHkgdGhpcyB3YXMgbm90IGVub3VnaCB0byBnZXQgdGhlIGxhdGVzdAo+ID4gUFNQIGZpcm13YXJl
IC0gYW5vdGhlciwgc2VlbWluZ2x5IGlkZW50aWNhbCwgc3lzdGVtIGluaXRpYWxpemVzIEhTVEkK
PiA+IGp1c3QgZmluZS4KPiA+IEnigJlsbCBiZSBpbiB0b3VjaCB3aXRoIEdpZ2FieXRlIHRvIHNl
ZSBob3cgdG8gdXBncmFkZSB0aGUgbWlzc2luZyBiaXRzLAo+ID4gYnV0IHRoaXMgc2VlbXMgbGlr
ZSBhIHJlZ3Jlc3Npb24gbmV2ZXJ0aGVsZXNzLgo+IAo+IFllYWggSSBndWVzcyB0aGUgd2Fybmlu
ZyBpcyBmaW5lIGluIHRoaXMgY2FzZS7CoCBCdXQgYXJlIHlvdSAqc3VyZSogdGhhdCAKPiBib3Ro
IHN5c3RlbXMgaGF2ZSBzYW1lIEJJT1MgYW5kIGtlcm5lbD/CoCBUaGF0J3MgcmVhbGx5IHdlaXJk
IGl0IHdvdWxkCj4gb25seSBoYXBwZW4gb24gb25lLgoKSSBkb3VibGUtY2hlY2tlZCBhbmQgeW91
IGFyZSByaWdodDogdGhlIHdvcmtpbmcgc3lzdGVtIGhhcyBhICptb3JlCnJlY2VudCogQklPUyB0
aGFuIGFueXRoaW5nIGF2YWlsYWJsZSBvbiB0aGUgR2lnYWJ5dGUgd2Vic2l0ZS4KClNvIHRoYXQg
ZXhwbGFpbnMgdGhlIHBzcCBmaXJtd2FyZSBub3QgYmVpbmcgdGhlIHNhbWUuCg==
