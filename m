Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796008026;
	b=aenKO8ZM4Uz10/1ovNpyerNjS1ERB8rhDO3nEhMQlWQrRrFX9IIqsn7N/fKE9xVTgklM
	 6OKShD917tS4vQI8DWvY3zHmbeQu4Aabl/IX90E/pGTq0yJn/vIYRgs83MoLcN8x6aBhs
	 aYEugZ8sQrSb8M8VzAidn5wF74gyWvWsZNIx1+VXgyKAS1G8ZrtOe2slp+V8/qEE08GWA
	 HKSJp9bMq2XALu3mKYbxjd6PEop5ryH9Qj87GyY/9fy8+CfcVpR7WcnF2+wuJqigaNSvE
	 owDejOByT8c3vIELNQiLAfHVgfNxnPQ1LrivYEF85NoGNLRaoK+WjfYtEeguMPdESlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008026;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7NFp/lB5XfliTyiC0pGDx7lA1U62HLU+xAwz9vwTozA=;
	b=Fb+jBTf42isOBPRc3tF4Vzs82rJNduGZB+MItMAO4m3RWgEa6SfCe1EvOKYAX8yIlj+L
	 ldgO7bXVdIgAEt4uo98Y7SNm3G4CJYaPpFAIJ5oeay4Xh+QAAzbkCyo1MaleckDAMK3B9
	 xWY5UXYZVpho96Az2MDyzfZ1ScjJN8dc+Fu025AK4oQAjkshcxdOT/c6SqykMzVyuk8NG
	 +E/bthLBHFZ2pQXW1zXUoC5h/VnvHvXlRv3GybjpLl44sO/MMD1CpZcgSOYbXXF1lUJcH
	 BaO4oVstHuWBo0L3JEhw7ncpohZNy4GRQQUoIVK32vVLylTg96is3UHZavI2fUT6AaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rambus.com;
	spf=fail smtp.mailfrom=rambus.com;
	dkim=pass header.d=rambus.com header.i=@rambus.com header.a=rsa-sha256 header.s=selector1 header.b=hniMzy3P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.73
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11020073.outbound.protection.outlook.com [52.101.46.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7348606A31C;
	Mon, 30 Nov 2026 03:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7348606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rambus.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=rambus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rambus.com header.i=@rambus.com header.a=rsa-sha256 header.s=selector1 header.b=hniMzy3P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=suciD7bV3NLz7F+J4BJ3UI2olxiDVF6AACtN5ayPHGbcwoS97J/JKWkjt86qCHAe0l2mjFSJoWNb7NhtInlAlKKCVVR2JBqGXLarSYSkV2kJATXi4Ag2/qnKCOA6vssJaCFl7GzLYCK7uZqUanvLRdde4O0qBRaF1xr9EUSiThQeOvRFRfzbg1c6K5872vCGFXIyy/UhaNT+jfGr90+1K33bJqun6MLo1bqCPhCGEYEpj9lhc4xzeIlUk3pz770jMt2fjAAsT0n8CeyyWbqSHv6CgSLLVSNx9n3tqmIWKZcYo6YeQB2HTWenm5ti8y9SVp/ofkPsTXaZ42n363v68g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7NFp/lB5XfliTyiC0pGDx7lA1U62HLU+xAwz9vwTozA=;
 b=Qsa0bzDIwWxEfGcrPHa6zlhLvR5nitYHQqwWHyTcaCArV7LjaAwTQekdZno0z/+uY3b1ipkoTul/iK8Nvv0zZECm+1l3iDKR2LWvryI7WXOHix64l6J89h6dZYRfjm0OPtIYT4Hu4zI2fhrgsHvdCH4KaTWW1GksHHHz4W3NayQxK9Q2+jvBGI5OO9wqtphMlyNgJZlNltC8j1/hz4T+FrxffWWTlu7Rr0RpahfZoDIJS3NodLCHvxkdmYv/7gMFtKTgwOUeKRRhEkRYW0DM/d6L40A6DHoncX+j52Uallmxfj8nrx47FgJyp3XPW0PV7KS+OCp8Vls6gYDeuPJOoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rambus.com; dmarc=pass action=none header.from=rambus.com;
 dkim=pass header.d=rambus.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambus.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7NFp/lB5XfliTyiC0pGDx7lA1U62HLU+xAwz9vwTozA=;
 b=hniMzy3PSmpR4IhOiZ6k83IrtSGy5+W/Ai5xh42fVOpTwePz4L1g+2IRaoyY3QauoEKIfor9Trb8J2/oQgUased92sA0lfBDOFnCae52XnfH5gaUVJ8U/X+MxHx4HPwuF6MlxEjJjcVUwoQb33rFke+v82AJm4kSWuV+a6TL5RjpkrRt14JTwfaCMLj8sZ5d+ScSAJFKEufDg0t+TU9ru/GEHn1VpZP7OcOOYlc9YjTjZuAQfefumHv+Egl8BAPLKPtycTn1rAa5IuCekp5+AhInzAEmqvvY0yfir5gMKf6gciGv9aMwY/V900ftlkGHurmMvDa5CF/hY4/cmUx6+g==
Received: from CO6PR04MB8347.namprd04.prod.outlook.com (2603:10b6:303:136::22)
 by CY5PR04MB994668.namprd04.prod.outlook.com (2603:10b6:930:128::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 03:07:03 +0000
Received: from CO6PR04MB8347.namprd04.prod.outlook.com
 ([fe80::b435:8025:e6cc:5233]) by CO6PR04MB8347.namprd04.prod.outlook.com
 ([fe80::b435:8025:e6cc:5233%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 03:07:02 +0000
From: "Ousherovitch, Alex" <aousherovitch@rambus.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
CC: "Krishnamoorthy, Saravanakrishnan" <skrishnamoorthy@rambus.com>,
	"Wittenauer, Joel" <Joel.Wittenauer@cryptography.com>, "Nguyen, Thi"
	<thin@rambus.com>, "David S. Miller" <davem@davemloft.net>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	"linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH v9 4/5] crypto: cmh - add AES skcipher/aead/cmac
Thread-Topic: [PATCH v9 4/5] crypto: cmh - add AES skcipher/aead/cmac
Thread-Index: AQHdd4WKoO3M2PtYEkOUUVNuyGpd2rdBYNYAgAEhJjCAA3gygIAABlbg
Date: Mon, 30 Nov 2026 03:07:02 +0000
Message-ID:
 <CO6PR04MB8347B2D1E65AA97827880294D74E2@CO6PR04MB8347.namprd04.prod.outlook.com>
References: <20261118-cmh-b4-a-v9-v9-0-70385613fd50@rambus.com>
 <20261118-cmh-b4-a-v9-v9-4-70385613fd50@rambus.com>
 <awkHPjWDibjxrb7F@gondor.apana.org.au>
 <CO6PR04MB8347789202CBBBA316F00661D7412@CO6PR04MB8347.namprd04.prod.outlook.com>
 <awzi30gxE5kL2fB1@gondor.apana.org.au>
In-Reply-To: <awzi30gxE5kL2fB1@gondor.apana.org.au>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rambus.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO6PR04MB8347:EE_|CY5PR04MB994668:EE_
x-ms-office365-filtering-correlation-id: 9e3a4e78-aa8e-4df2-49ac-08df4e8f01cf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 Kg3DCEfwjZypc0rGH+NuzTbSuyzNpm2XfQfVnFlZTCFYYwidDC8xOba2Ft9Y1k7Tv/++QGB7E/gVozcFJuZj3fljdWijuVbc+jppPKCfR42Y4JSTlK/ZOHOQymPNZlHYhHK6RsvmqrWFvlxnJzo0CcnqgV0aHSH5R3cOjNU6+SsI+EFYiCUyY+TzycBmXCxyvCmZOgvzxn/YQDSycLeK09/rpkBJChd4ioKURtIo7v3jnv3hFm0w70mqog/GfwwYcRP8QFVZ2120ggE8oLI66iZ4k2B3AutNs8rt/8+GSdjygW7I8Or2Z8pXOWN+ckWCyXMctFUFSzQsYr0XeauckOJZbp4VO1JgNzNOOH0j4A7nx+Kb4guaqfAt42Gz0OBe/vn+7Kj9hgpGB+Be1mc3cxQjY14Zj5FSgVChe2Suu6HfNFX+vc90ljHiYuucK7bpWMWsTTzo/OVrLeaOcRBMdjkzTrct2aGVXCN3E1t5P/egFsCx2Sb78ho6n+eYT9i0vLko4af1smstV9mNQB0frTl3ASkZcQUel5Frx0tpyvC26qbdi4jnHpKc3j6lX2O1ra5W1wX0K1aLlWJ3fUKvhMJ1V/eLPr7KiuIO8eAIxtxvyNZikEEAenp0/fL0Q/nQ9+Xpm2AiwfpcLzpQzbyxvOXy2EITb/6MkRfhJE9fS1y3jGNmeCxJJQdGCeNPJ/PlKVB+jRCQjH+YKhnAuufiQyp52o0btBdFlZbcL8BHP/A=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO6PR04MB8347.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?bO9a53e2H/PAMfl7hRlYa5yG2IvaIEwXNS3qtSHxlLilYWbXoVshtSUJQEKh?=
 =?us-ascii?Q?zS3jDKLm/ZpgFl8qDp0No/FT9Ypf9GdISIEKln5ppBHrV2DipP/0ULG/aia4?=
 =?us-ascii?Q?Wp1cvLoqF6PzfgkbiDQAK7VET5I5d2v2jExsYRd8fc6XneYvmJdadWQAYFSn?=
 =?us-ascii?Q?19MN/7FYCs2XRjq9u2cSHA/l4bWC+AsIlSLO30Qzdu8LVCR5ewahEvsklWnC?=
 =?us-ascii?Q?VRhKWTjqkFYU/44jyfFDUYrMXRnWV5EgYGVeCCAfXVHPznIMoNkBbgrEPLXj?=
 =?us-ascii?Q?tZpSXa4ugqu7tnBUvg03KIK7wMSjhhkz7HVIWZU3p3u/tXwCE58hkvL6ZeC6?=
 =?us-ascii?Q?Pyy+Otr6Q7+qRQBPANGeEATx6F5Yyvn+pFrlo3nErjWZ+Xit1gxuDy36xMtn?=
 =?us-ascii?Q?dOHlzSzKWb0RzaaSClWY7AZGnY0P1e5k1FDYCUaluLItgC/3/4vMf1QCNVxm?=
 =?us-ascii?Q?Fz9iK2pmWkp22xq6I1nAXjPjDd3JtJ7rwz5G09ENgGHZ7wObaTQ9InDKEK2r?=
 =?us-ascii?Q?fX2sHImyZeNp7BjCyrSUoaElhAHKatOCzt/yfn2QB+exneTZ/sjjniuSFURC?=
 =?us-ascii?Q?KfSwqTfH2hKAHuI3sbUJuvvqRKNXm1uVJxJL6TRI151Hr83m4/cwxNynfNuF?=
 =?us-ascii?Q?qmqoaHv9HIwxxzSQG6JAd1cJusVLWvTM1e+6ka+8W2qCQ5nPF0AXS7EnEEH+?=
 =?us-ascii?Q?1gHdbp7+W2aQo0555Y+U5V3VK8gAuD9eMdWWOgjTigJj1GKDyt/j/5nwpZwn?=
 =?us-ascii?Q?eyRCLcxngvViG5SFFsy3hl0oEZQ+7fXRa73Wx7WnmwAnd8ufvQuyBXSRhRAX?=
 =?us-ascii?Q?qwtJAdPQfip3d1dOKyUX0wFCI+cIoH6kYeKQZor/3oCbXfq6oGyCzAL86aWj?=
 =?us-ascii?Q?njXm0GWR8uj5I99vEPqTDQwMnkFmF82NDV6ej1aK+q92WD2EKQ9Jn8gmf7c+?=
 =?us-ascii?Q?MBDog1cZw3VOTrbPmrjpH/TiXfskvb/uvWeQua1ZbXEI9gp8Gmvm8Xl/RqJK?=
 =?us-ascii?Q?vo+njnWyBHWzWr4kOzy7aGFgVL6NRSvjFUfjaeneRDRMMGit8drc72gwZ6Z/?=
 =?us-ascii?Q?NzVLB/7o/FpZF+jL29W/5TAm48y+cmpLLUvNwxcbSkT/LmQJRKpiCyOCZV2q?=
 =?us-ascii?Q?xWLC4MwYSIJzyTkX7WWOafTuX1SMm7RE7Py6OiEJd+DgdZnFLt4WwNTyjq6Q?=
 =?us-ascii?Q?+D5c4y+Q9pkFo5OL7sHgxKoeCkLXCzCnBGPAyTTEvt1PQWkLqnVvA5RQR0Yb?=
 =?us-ascii?Q?DypI3ypqKze5yXA/q3NwAcXjNfFs1pkLZAbJcHjaJZ2aHJWMW1L0tOWAFTil?=
 =?us-ascii?Q?wF2UC5prIKF3BOhjZOohg34UmgszyxPl+t1IzvWkrxUQAWr+0+8UHfMGtal9?=
 =?us-ascii?Q?VG3BplLkM6oZeGBU8wZ/bYhL74Jjz45BXyUNFtP/Qb+K60POHLV9opLAgvXU?=
 =?us-ascii?Q?Vh1pd+qexvHrScWvQwysA9sdO15Yrhy3ZHAl+VzG6Z9Ow2bR76AdnQTw6PDk?=
 =?us-ascii?Q?ruBpXvjIHN6HjgmJYAUtmi2QUXY8VAHrb7rce16yMaPNXRhEgqMUEYtc5bBp?=
 =?us-ascii?Q?3f78rnvpZSjAJHsHk+ACQxra5DADbXgt6ofc6ppoS/Yz6Z9ZqKLZNS9Iy/lx?=
 =?us-ascii?Q?g5MigVTsukxKMKqAPgnEshyuoXSQoyLxNyE7llAqMToXHNTMnL3Ve39d9fS5?=
 =?us-ascii?Q?vfN6fAkw+2uN2lesp0iXrJhF+uIeVnjnFWMIZ/oAIcwmRHd0zDOqffaLwmey?=
 =?us-ascii?Q?FUPiCWCfVg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: rambus.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO6PR04MB8347.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e3a4e78-aa8e-4df2-49ac-08df4e8f01cf
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 03:07:02.7030
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bd0ba799-c2b9-413c-9c56-5d1731c4827c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TtGFWrxoZdRJGJnGpO6pw8CzLwm/9Rnj4r/hc1BLyQi+VYTHTWv3mYsy2Hi8t30Mc/XphUo6gRIYyu35wlv69GbD0GIKVyfQZ6VQpCgt6FU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR04MB994668

On Mon, Nov 30, 2026 at 10:43:43AM +0800, Herbert Xu wrote:
> Can you please drop the no-fallback algorithms for now.  Let's
> get the basic stuff working first and then figure out what to do
> with these ones later.

Will do.  v10 drops cmac(aes), and the later series will not
include cmac(sm4) or xcbc(sm4).

Thanks,
Alex
