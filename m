Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.100
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027608;
	b=X5cr7hpik8eEJo2TzshGBtgSVrMW9gXxr7gg9Cy9SRtK7rbEvo5Y963gz5yVIDm7Z+Uc
	 NG+FFukCxRJiE3H5o2OHfjbQQ66hAxMVSSUblJZXqVqoXquKAo3Zc0nL1A0KGTJ4vL3jH
	 1VbQX1v6PSKv66HfNGUrO9GNvMoi1ezxQl4ev5BW/2Smc2kdsiBGaJHz94ZnMgpqT4fXj
	 AkJmMwdjIJwNXFnLHvXn6hQM6oWv2poTZLd3FFkVyd0M8s9nQ3m8DHMwx7kjSYnWbxGgR
	 D3AAbp5aQDfGnl/mW/oM8Azf9f5I/NPZUviAte3N6FYzdKkcJaXj2dt9PAg2qVmUPdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027608;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 dlp-product:dlp-version:dlp-reaction:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=aD2dsR90ur2lduicTpfzxO6kOMNAs0GDlZJpWPceKcI=;
	b=DZwnGFZBM7aoHQlP2+UuvMDCBM2lXkZsx0O59+Vg5JG9uhhAYp+6c3Z3wVyEUbwXT8yk
	 wDGePdZPKBMjRECD3yhH+rNhjKrLErJ71SUCGdJ/pbXFEa4AJ3DUZVX/N+Irr5WBD1l0r
	 50YhP6hVGopx2wtCxK+Mooq7c7nWkWG5+n0oCj2MzAUlvqh5pEVnKVP6MWYQBeJnn8/2W
	 QGa3nIZObimohnc9IzvWLwskOTzOrxyuuyTzeYUzfCzt9xYeuOi3W+QG+/4ZlR7g15VtJ
	 dbxGIiWRWcPesRuz38yK0EazGkcjI4bUQPh9V5Ji8CwMtMWWugFJP/Y35wYF3Ar/b4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rambus.com;
	spf=fail smtp.mailfrom=rambus.com;
	dkim=pass header.d=rambus.com header.i=@rambus.com header.a=rsa-sha256 header.s=selector1 header.b=u1OY1kRZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.100
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022100.outbound.protection.outlook.com [40.107.200.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD73606A325;
	Fri, 11 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD73606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rambus.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=rambus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rambus.com header.i=@rambus.com header.a=rsa-sha256 header.s=selector1 header.b=u1OY1kRZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ku/0Jji/CmWUw/YkEkeVOowGcmTes0efvMhLtuOfd+yJdRntXL3cKP+cewfWKso0N9BOyx6lYGxn7uOlH7uGynXYYP4V8sSGQPQyv32q6ojxviY6V6E9CiVQjA1/i0MBhiHfw6wrBx60r+bg0tjJVDVj59TTA6fZ+iDIjloTV1h4Z6Okqbiu9+qYhAci+LnfNBFJg562cKNvsqkYExt5XARe6g977xudeskh7E9j6wtffnMWMTMXGAWiVGzgOU2i70M+AxGLa03jHkZp0v57Ak3T2DFpl4LsHPwxHvxWGgvMgVRDS8YOUqJoD6jtwOr0taSy86l4HP0iDK77+90LDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aD2dsR90ur2lduicTpfzxO6kOMNAs0GDlZJpWPceKcI=;
 b=eU32A4sFP0pDEWN2Tz4dqRJ8/SvkJR38YQMt3refQP5Uc7HjC3kJYIOQ8uL987PLMxpcuVgLt+AAu364jofgQDyrxkl12sIamoTyeDep/9o0j4aAIlwEJi9xb7p29TDyQL01LgrDnFO9Ir1BIOUPjFPtn+FxBvrpUJ0+y6HxszIxGuLRz/X9GMEgVMmbpHETL1Ec5OA2dx0UK2f0UCfPAXLjCjLVAtJBmqLKfo26N0YbZ1Bq17pgtUe+Zt+ATKK12nTS+ANe99NKc9E0mndzzW8796oeuyU2+6qLT6MFt2csAb1IPZkBAHB/NsMjbFR0sTlsdejTfI0b+SaA8V5puQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rambus.com; dmarc=pass action=none header.from=rambus.com;
 dkim=pass header.d=rambus.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambus.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aD2dsR90ur2lduicTpfzxO6kOMNAs0GDlZJpWPceKcI=;
 b=u1OY1kRZTRDDsBdkAONSEPxabBWPv0QEHL6PimG9UbxbsdTjCfn5CovFRX+ri9Vb7pCvp0ZS5nquCMLM3LIxwRtfe368j/GWUaqZXfS7tqzPx/A6BAvJixl+wIEzImho0KzwTObWtutM1tJKHAoYdDnv0G6CyXaMrl3RGXM618vbH8nsN8Ff8fcdDYgFehFkF88u3lsOuur4py8BcbYG/ZGHu+aRO3ds+gBIEEIUkxtlxWboIGtd8+qK/2H4KfqiQ7LMXEn658uLVHxf0H0YsxIwjkxq0jhQwy1AYEuC1zQ0AL+lSi4WVM47rLX/YKO73TBfSLQjawbk/fADF5a4Dw==
Received: from CO6PR04MB8347.namprd04.prod.outlook.com (2603:10b6:303:136::22)
 by CH8PR04MB994647.namprd04.prod.outlook.com (2603:10b6:610:373::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:20:02 +0000
Received: from CO6PR04MB8347.namprd04.prod.outlook.com
 ([fe80::b435:8025:e6cc:5233]) by CO6PR04MB8347.namprd04.prod.outlook.com
 ([fe80::b435:8025:e6cc:5233%5]) with mapi id 15.21.0709.014; Fri, 11 Dec 2026
 22:20:02 +0000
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
Subject: RE: [PATCH v10 4/5] crypto: cmh - add AES skcipher/aead
Thread-Topic: [PATCH v10 4/5] crypto: cmh - add AES skcipher/aead
Thread-Index: AQHdgeP10Chaq4litkaCFAmPOycfnbdXxF4AgACzK6A=
Date: Fri, 11 Dec 2026 22:20:02 +0000
Message-ID:
 <CO6PR04MB8347764DA6EEA08F1B27367FD7532@CO6PR04MB8347.namprd04.prod.outlook.com>
References: <20261201-cmh-b4-a-v10-v10-0-400aeae79195@rambus.com>
 <20261201-cmh-b4-a-v10-v10-4-400aeae79195@rambus.com>
 <axvgmBk1rv7MQAXt@gondor.apana.org.au>
In-Reply-To: <axvgmBk1rv7MQAXt@gondor.apana.org.au>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
dlp-product: dlpe-windows
dlp-version: 11.14.1.396
dlp-reaction: no-action
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rambus.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO6PR04MB8347:EE_|CH8PR04MB994647:EE_
x-ms-office365-filtering-correlation-id: 2c719f08-13c7-4421-b167-08df57d4e6b4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|7416014|366016|376014|18002099003|22082099003|10067099003|38070700021|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 sc48dHEP3XH4WoMA/lDnaTQznNS2XTiL9NA2AKJrfsObLdaqwT6hQkKaeuCqGcTmmdz6rq1spcV/zvVeHxuBo9+u14nxadhOPtmqEwid3esJAQ18s7HfV9W5wooju7jADAnuth+XDwPPB2CXbzwl9DrWJOo5aJ9HGL/NLXmbqyvaBxLAxj9HOrGohyGLs5m4jTQj37TwtxbIaLeKoviVOrZ3h+k4UVmEDL2fr3cl5+ZNACyFz2t+8FFuzsFBxWDm6HJh3xVXxe+I/aBezYjiEG64bRE7KcK3vye6pd5IFbbJV4Ij6F3MWifec7+98OaNNvijP4JZb6W3fcQpRvFT+dwTnvXaoyidcGPgk1l5J/g3KM5JVxNmy1h47WJoDlrWWcbWlBUktkGovZGvInhqYHT+wl6DHIdgKqI901HnjKnvktP6XzeBO0XFR8KAVOaBTzyHLp1cxbLYDDMTO1/jXV0I07MlzHng+KF/tni2d28+IzLrwepDoj5yS0b+eyyOIW3tnOQRh++OZSZyUXm1JkNULu9ZtawIOMdy5gsmbt5bYsa49e8ney8yHRYVczV0W6R1VYoaLwReWwniRTlvBDIjx+OJkZ9JKo6pPaCR6yAgyx3bAalVnPYAiFAOTNgdIeAQoxZoW/u9AieFaVxSy1O8F3o+si0yKQiQnBDmROIgwd1/AfanHis39NKklDYtbF6R7GEBNbQvu/o6Fa3MLKgxzbqs/+SqzxCWtn2KT14=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO6PR04MB8347.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(366016)(376014)(18002099003)(22082099003)(10067099003)(38070700021)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?pcUbKZdwyI7QlhlabW0B3s8ylPHkmKVz4o1Ltsp4f3lzw0ov6RnC4MRR3L5+?=
 =?us-ascii?Q?hjl1tE8o0vQFDnzBO/1IoFGbx//pqLSHfuTgEV0U5i9zeCrL6CrkF/PrB5KU?=
 =?us-ascii?Q?KkgyBTvWZac/P1QsnjpGefNjhHDZeZQumkK+pg/D2VF5OPesqirovoxxIiFo?=
 =?us-ascii?Q?ozCpLa3i65NbhRCgYZUDxhCn+pkvIBxqTmvvzlXhPhwYCNlep0L8UnBLaVEF?=
 =?us-ascii?Q?5MOWCXRcLGPd9ZqLTm0+84eA41NcqhrabziB6yksCzPEBIBWQlsIN6Kv6JvI?=
 =?us-ascii?Q?Lbi7r7JLGhr7fx0AHb17iIboPblKbsYGo6h3/1AIjyxCQmzQ3BNl8qYeLZD7?=
 =?us-ascii?Q?t0ve0DgBFLgzqG9xOSbOckaJNUnVf5Z6oGYnEBUyGhOzF1ZnpW/y6XvFLlCL?=
 =?us-ascii?Q?B0W5joq36yVJk0Lk04+kTl/QED7oSEI9O6C2Gcs+Z1Oyb5kPeaohicBS8gz0?=
 =?us-ascii?Q?KXRLcgwpe4HQ74FIcOf6I//lhB9+OcXEctwHId3+bSrOWkkrN8KJO04AShFr?=
 =?us-ascii?Q?sS6zQSsA10KOt4daQcH+AQDHqFDcs0XcAHrYTHRhhxdjAUYIVwx7+WRnWTKY?=
 =?us-ascii?Q?QJVp7HAV93n/EFm3qoHHwqGrF+Lqto9JlQ4tUYZoD9ScVVTl9ijTs0eaNp7F?=
 =?us-ascii?Q?c8j12s29tESFLoml79c9TNvHxI6PXNhBk6pc9Vc3B8cYBruDgxCShbA91XU4?=
 =?us-ascii?Q?ur/PRb15WjqO63i+dihm00JCeI3xBQwysSbe8yIh45C6htdKQsZTicjQb9ux?=
 =?us-ascii?Q?gK9m15yxKefe0H5o1+7xhqmDgEm8HSbRszNoWZ+WYF5xScwzBwnKA5HKMXj2?=
 =?us-ascii?Q?3zjdC4CBgdSKwNV4xScfkrGP7Kapn4z79SmQmmk2k2jnfzdBAXykJE0mj/Po?=
 =?us-ascii?Q?dalc64Gbdcc09t75nKOMj3k9UTKJtrEx/+o7ixeGqz5gqgVfoSucmxc+TWCB?=
 =?us-ascii?Q?kR+A9cWBVdUcoHHSR9oAMjImfvr6+DYN0ln2NHfmbXkMEuTxjnQBzw3ngvLK?=
 =?us-ascii?Q?DPSF/uodRtraPywgWA60KZEsQIz8cjqowHlXNvcSjdE2oupI5XcmEmPQ4TVJ?=
 =?us-ascii?Q?aihzFWQG4jj+cHRK/WufoTnoF1FQoDCmCmU55IMtxkPou0q1pZKdMo/bEB6B?=
 =?us-ascii?Q?YYqg5EqEMz/UpW3/Fs0e+fjub/uTRVn2Zk+2ppZteoGp1jmw9t3luXHms4ek?=
 =?us-ascii?Q?1NxgjGI5eiRuYWOTNQxy6JOzADS2KN1m4lf7Sb1lClsAVbcxC8X6AGIO3nT5?=
 =?us-ascii?Q?ScPEfXPw9/TstIPwV37UIAnV9PcS6Wp1uZrH95DlieSfCo0Y73FB1JZHreWA?=
 =?us-ascii?Q?bJEgXHY52XB7n1t0pKTZjIowiEBKth2Q0zQ++WK88835f7mPhP22hM3t50rc?=
 =?us-ascii?Q?wR/HHDyTLfZrY0IRpJmcWmcfb9S9Kz/GQv/Toarb/9gdyS1yw7JBJxyva4n1?=
 =?us-ascii?Q?3OmoLv87dfmiTSmFWG9WkRviT0jYzCr6yL7Te5puFZFWYgxOZzx9d8gtjIMW?=
 =?us-ascii?Q?YR0vid5wi+44KYEfMb60BG2uQfOR13tCZh42eKFmG15n/PISwWUIVHDd8VoW?=
 =?us-ascii?Q?lMnF6jT7IVVTiO0iC/pDRGsptjt/2nLfMZZegvC1rvzwi+J4Ommcxuyz++Nf?=
 =?us-ascii?Q?EcXuSX6dgnif0fBs+928fRTKi1w53Zb4y95so62CHPxfjfnLb072JRNOJSSm?=
 =?us-ascii?Q?Y7lGSgvc6hyVQM2vWLBPV4xq2Rmua7on/OLMHil9UZdlGN6OkXnta5gO21yr?=
 =?us-ascii?Q?8nl8PAeHdQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c719f08-13c7-4421-b167-08df57d4e6b4
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:20:02.4945
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bd0ba799-c2b9-413c-9c56-5d1731c4827c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BC0IF17/MffHDAGc/+bfr0+P0brUcGYr/7M31rlToInk95qn0lazY3J/MHY7+nMxTvAbAepQZ3IeSf4Y1TS+h8t41rqplwL3D57ZYvZGox4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR04MB994647

On Fri, Dec 11, 2026 at 07:38:00PM +0800, Herbert Xu wrote:
> This should go to the software fallback on failure.
>
> Ditto for any other failure in the driver.

Will do in v11.  Every AES skcipher and gcm(aes) transform will
allocate a synchronous fallback (CRYPTO_ALG_NEED_FALLBACK) and use it
via SYNC_*_REQUEST_ON_STACK for any request the hardware does not take:
allocation or DMA mapping failure, a full queue, an unavailable
mailbox, or a key or size the core does not support.  Errors the
device reports after accepting a request are returned as before, as
in the TI driver after 29a3099b835c.

> There shouldn't be a special case for CCM.  Either fix the
> infrastructure so that the same scheme works for CCM as it does
> for every other algorithm, or just drop CCM.

We'll drop ccm(aes) in v11 and bring it back once the generic ccm
request fits in MAX_SYNC_AEAD_REQSIZE.
