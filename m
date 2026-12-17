Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.161.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797509454;
	b=aJAdc2bXQm4dLeM/AZeXkJfz2GSkXD0aEMdGgi/h6mvDnPSI0pCcc9AXYec9sKiudwnf
	 fnG0GiUi5PKifUtDSwNq0NRG5OMO2Gc6BlaWVnQ5PZyEEqM+TAmPKv/tgp1uQBLBhQ6zW
	 3iqWZHtF/yRBByO5jsc0fJEv2gRDPG/rqlCYZTuA9DVea68e0vUX13WNCxYg+8fJLtdKc
	 WwbOjGXbVvJ08tBUQ1xKNzC9O8dB1fibQ7xlMyw6ml7CmAimMPmOYA6jwJy1CK+Z6HhRr
	 DTEI7qR9XovxM1qqVkmNfmpCT9KPSb1UYSntQkmpKccQTq/RMN4kQTVwxNh0K+KdYAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509454;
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
	bh=022A9Q1GsXTokmXadf0BROH67R5xVPYDfdFTpH47ts4=;
	b=ZoryPlO2MbHGZtZ+3C+q8A7Z6otBSmWc2nA6m1pyP9qtNYi2KfDbR1K2TVGOJi5g2RdT
	 3gixlBA5vk4OJDtdJYDSAXBSFfw76zLMahixOvTo8jmQqquyU2PRF+4AlMskZa0P70xbq
	 b4ucZ7zymMtDtTdfk/i+0H6ZjwGSzscEC9kDLl1GMZYmErmV4mP8KKUx/jOBUvatKMZzN
	 +YaDrXLQR1Ih8JE2YBaJ2LK+fe69n60B7hjTpuE//7uk23BiArt8z/jftlkQEgdun+pR/
	 H5GDQ+BMauUMIFO9+zJYJ7UYkqX6reP2dr77/tR+xct48d3nXM+/hKXK2CNKzwylIGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exaion.com;
	spf=pass smtp.mailfrom=exaion.com;
	dkim=pass header.d=exaion.com header.i=@exaion.com header.a=rsa-sha256 header.s=selector1 header.b="tL/hmFva";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.161.84
Received: from PR0P264CU014.outbound.protection.outlook.com (mail-francecentralazon11022084.outbound.protection.outlook.com [40.107.161.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20497606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 12:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20497606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=exaion.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exaion.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=exaion.com header.i=@exaion.com header.a=rsa-sha256 header.s=selector1 header.b=tL/hmFva
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xS/NwQbxIbbbBTVFptHfBiZB3ajWnqX8R4n2HpL1LvR3WnBWzFClneQLh7FrEuO/0R4w1neukKU9+d/2I3ep1FSr/QMS6XJr+wFam/atVkfganFcaKx2LyG1EjFGWFAJLiIXHKyrwWwFIiS2nR2gIKVSwmho4PQIVaDnclJ/9ckdbRGa5kTzJJ/54R7nUgtr9nby+u35plEGPxj6Hiz5+dH7FXRTpZWd6e+D8yONDPLrbnyWB7ADbmDZcOBI5vxqJH8J2q5hnuVxpo5pTg0LoHJgxXaFLtobhlUyN4nWpqn0IITjClXY2UoZ9PHchfoEb9tXHDGFKv4TV0sdLM2oew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=022A9Q1GsXTokmXadf0BROH67R5xVPYDfdFTpH47ts4=;
 b=H0J+Mcfjf+ECoTCAvqnGkM5GqhM3KZ+oTgfTp/dpXjzbSPwVLz7weGDHTDzbkivbfoWpWBUR71dZnpE38EH9sNcQeQyGbtgS36C15IkHTpV5NYcWVl817gxBP2k84JZEqkmLx4ZFFQoTC+OP8ucZ8cBiEYEVPxhuzXqwhsVdPef/DTTYNGvjffAOR2by30Jv5e1n1721DFajaLa9lrEwodk45MLFO53MDjPpFMBXPA2CmKoGT2MvfH0saa1D3fLg1okbM6ftkAavjHb1RNEPkTYBGNXhKeyxWomR7V9L/hM2cBaP1B/iLTLiPz4hboQSwb4NvtcRDm4AgvfpaKgRFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=exaion.com; dmarc=pass action=none header.from=exaion.com;
 dkim=pass header.d=exaion.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=exaion.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=022A9Q1GsXTokmXadf0BROH67R5xVPYDfdFTpH47ts4=;
 b=tL/hmFva+yOcHPQ4DkW7lfc/yWTK4PykNvXiaY0BHK0aGYj81O1me4g1faJ2kk4Fr1gGPBNj1RYjMLsR5M145W9/hI/GVLngTE8KBHzblnuZvE6q9O0xcdLSpxJ7hQxriRRBsvki1fu97bgEH5q+dbBJf6kmYNCTT5iRppFj+o4bGhl9itpn8Qe4wyCuL/5nA+4glQKGDH9MObLsh7Sy42BeI4pGBC9n6Gfz4Fw9iLm6KV2wIXwaVL8WvnoAF869v8dhe1EL70y9KR+fJiUnh9mS61Ark+J7i0ixsKqISY6cqlwST44OknwRn1yBJHDRY44EF1DMRiY3H7zIuKPwbg==
Received: from MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:5::16) by
 PASP264MB7005.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:540::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.17; Thu, 17 Dec 2026 12:10:49 +0000
Received: from MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM
 ([fe80::f988:149:3a18:b5c9]) by MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM
 ([fe80::f988:149:3a18:b5c9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 12:10:49 +0000
From: Josselin MOUETTE <josselin.mouette@exaion.com>
To: Herbert Xu <herbert@gondor.apana.org.au>, Kim Phillips
	<kim.phillips@amd.com>
CC: Tom Lendacky <thomas.lendacky@amd.com>, "David S. Miller"
	<davem@davemloft.net>, Mario Limonciello <mario.limonciello@amd.com>,
	"linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
Subject: [PATCH v2] crypto: ccp - Continue PSP init when the HSTI query fails
Thread-Topic: [PATCH v2] crypto: ccp - Continue PSP init when the HSTI query
 fails
Thread-Index: AQHdjh+nfbApj/vBl0u3HOY0BmrPNw==
Date: Thu, 17 Dec 2026 12:10:49 +0000
Message-ID: <46692beb7d5a2ee34ac187bc37daafdeab233901.camel@exaion.com>
References: <388faa0301678e490570cf7deadba92a1fc50364.camel@exaion.com>
	 <ayPG9bW7nXpgPNwA@gondor.apana.org.au>
In-Reply-To: <ayPG9bW7nXpgPNwA@gondor.apana.org.au>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=exaion.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MR1P264MB1764:EE_|PASP264MB7005:EE_
x-ms-office365-filtering-correlation-id: 61cd5f8b-f136-4da2-3c74-08df5c36c9be
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|5023799004|56012099006|4143699003|261009223027099003|6133799003|261009221227099003|38070700021|55112099003|22082099003|18002099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 Tmf7XcogXgIAV7MzMUD7JYgdONjF/7M6eTmuXuznn/HFDTY3p55UIq9bwdL8cxqSJiXNFCCETcCdjsepO3vUH7m2pGbZXn0WJwEPfjkN7AJBLUf1GmQIyqb4hN6Xr75YSSJArTjA3KmVmmP6+iD7qPiePXVI7jr6vcSDYkKhMAber3pPrI7/UeWKm/4yNBR81ye9vOVipECj/MiXO4zEaSTu69UAQFClTCLPoIhGBr9y7TZOM+2YyV2kgSbFR2VIihKnHCMtwZNtQK7yjC6HGBX1xcUtPoQC/zjV4HxHCbfn/OZU/vbUORrv27ll4PSjNAJsIhJT9CTZqWQ+v30o5HxrX/aHUykEACcejehaRCaz9LpXU6B5/4y7lWbdkwZQAg8P3TRUvFw1a2B6WXGwk0fRkewyck6mSFigqWb/zBW3Ac/4K/CA4WPAPr0doQipnUKk3k26yjn6XVsEA+F/8LHlhl4JQuyNu8q10UQG81BETzbPolcFNU5SgfMlFV049h43w8ETnYOkOIywRYvqX3vPwLMCFhErqP2tuAHsrWs9TvCttoJDMYQ0LU2s0NoBmGp80TYphaG5IJ3RT7TesZyCURiYE+a/mWRJ+Hk8J4y3ryOf/3j5k7NC/32n+Yc7tslhPAGv9qjwqTyoeSkz2gAQ4FFwTgQeX/VLFa7Gld4gR0tLakdsIHNPVDCxEPFupIE53ORjBeS5sUfy08/wkdiS+Yt0O8j2GSqhSZbf/yc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(56012099006)(4143699003)(261009223027099003)(6133799003)(261009221227099003)(38070700021)(55112099003)(22082099003)(18002099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WGRuUWhIdkIvMzlScjZ4UUtsK3JiMlRnQm1hK1kvdjkwVHkzcmZyN2o3UzFX?=
 =?utf-8?B?cTFHQlAwQjloUW5lYWtEeHJEQnJkQTRaRTBRd1hFNnhvVWNqMmcrNjhONXVJ?=
 =?utf-8?B?M0Z4NEEzOVkzeUp5N2k0bGdtQk9ZdjVCS1RWOVhQSW1pL09BWWFsdWJtSkJo?=
 =?utf-8?B?UjhadTNyU3BDUkZBZ3dYNWk5SHMvUUVLcTlTdzBJRzNybWNEUW1pZ1ZaYkFW?=
 =?utf-8?B?UkNWNnNIb1E1U0xMVWE3L1VXREdFd3VYai9yTnd5Z1RIR1FiUEZmNncyQUlS?=
 =?utf-8?B?Vi85bVk5bWNUMnBVNnNzdHNJZEgzNXVSZ2ZoVFdKY3hzalNRY3JRTjBhRUFl?=
 =?utf-8?B?RUlvL3cxNHA0ankzTkhWSFlLYzl4WWdscTBFMFJjN0oxUzA1WmZQL01KdHFj?=
 =?utf-8?B?N01vNFh5dldwTFA0ZkEzYzJTNDhwaHNXNTlveFJoYjFHM3BiallaUEl4RUZF?=
 =?utf-8?B?ekZGNi9uc293ZU9GZktKbzRNRDVFR2VQcDlyQ3BnTSt3VnZ5dmlnLzFVaVAw?=
 =?utf-8?B?NEQ0R215bDZuOHZobElvV29aRGxuVmFCeW1kRmREdytXTFhRTi94R0xLM3Nt?=
 =?utf-8?B?bmZTOWgxVGZLN3lVOFpmSDBKZmdhSkRINzhKVDk1ZithT21UZDlNY2NjemZj?=
 =?utf-8?B?Y1pnZlNkWmdhaUV3MlVXRjZ0L04yb29ZRHR2Zkx4TE5iWXlVaGtmNWdVcmVH?=
 =?utf-8?B?NGtsSk94ZG5hNnNkWXF3NXNuYThtTzRiQjNINVBtVFhreDFJc2pXelhjaWwz?=
 =?utf-8?B?V0dHakFqb1NldXErbEJ6d2FNSTROaVhRRTlFNzFNS0VYMG9aMGwrNkcxc1RZ?=
 =?utf-8?B?QVNmOUt5emQ5U1dGQmlyMlZ1bEVHVmZVNk5GRnhZVGhGREZYR2p3T1FwVzIr?=
 =?utf-8?B?Ym5ZVTdYdGdDSzhKcU5VUGgyZWJSQmw3YzJzT0FLNWI0Q0NKZExZQzVGQTNi?=
 =?utf-8?B?VXRlS1JSREIzM0EvODFxRnEvQnQ2aklIT2N5eWVCWUlhbU90YWF3NWtoQ3dD?=
 =?utf-8?B?VWkxV1dnSTFyOGlQZHRBYjYyK2tUUVBkZkx0eVlxUHhFa1dlSDl0Zi9uVHhB?=
 =?utf-8?B?WUxKRUJ1aUJUK2NQZUhJcXh4ckVXVEdCayt5VTYzRVpjU0lzNjEwQlVGcC85?=
 =?utf-8?B?ZnNIeE1wTnNnTEgySnhsV0tmVkxZM01BTkxKU1lOK0ppNVlrdDlsY1dERTFs?=
 =?utf-8?B?SjZ2RGpFcG9Cc1NJNW50U2tTRVhVVXRISnQ3d0FFSTdnMUpRcklIdXBJaFN4?=
 =?utf-8?B?VVlJUUdBV1dSVmJnWDF6T2hzWllPMjlpeGZXYlFhT3ErUGdTSFpEYkVSWitt?=
 =?utf-8?B?Yjhjb1VRTHZpTTJIMHA2UGhON3Z3bkZKcEVRVnFIZU11aENiZ3JPbjR6L09H?=
 =?utf-8?B?R1puR0NuV0pvcXUzK3dBRWJDQzk1SjBJMzNuSFVabmsydkVlWXdkVXBSeE00?=
 =?utf-8?B?TUdsMkpBa3J4WjZ2TS8yMjNUVlhlYjFIcU03M050NU8wZEd3TlArbVNaYTR4?=
 =?utf-8?B?cFp4TVhyQUYvK2tRZnRlUEV3RlRrMVNPYzFtMmFDUXNUUk9hNWtLT2hIUFlr?=
 =?utf-8?B?Q0pEQ2dxYyswclhMZ1BQVWlxVFBsQTY4UTJkY0EzQS9SZEU5cUI5OExSODhS?=
 =?utf-8?B?WXVGd3FrMEQvY2ZLT2I4U244N2U1amFxZHJ3dXc5Y3lqN21weWJBNG9MZlpF?=
 =?utf-8?B?bWpSODVVUGRjTkQvRUh6QUhPVTBBRldxM2FFeko4ZVZzRWU0Ni90eUlOM2k1?=
 =?utf-8?B?UjJ1WDlFTzA1cU93Vm1DMnRCQ2cvSzVYMGpZT2wyUnQ2S0FHRys2RFk5S0NY?=
 =?utf-8?B?cisvbklGLzFhNTFrcEdyWnlTT0JVeGpZdnVocy9iMHpmRFlxTTgzSXhzc3Ri?=
 =?utf-8?B?aEN6YjNPK0gxMTVPTGNmOEM0NjNSc1Jkd3Y1SmluTElmOGdBV01tT2VDdVJP?=
 =?utf-8?B?aWgycERzVVNla2pSQnRDME5kaXpMbmVPZGp4NDhYbk9IbVpXbW5RVkQ0ZHpl?=
 =?utf-8?B?UTUweGFJU0FZeUpyRHkrenhmazBydHhLeVVTaE5rcG1iZGR1Uk44d2Q3WEhT?=
 =?utf-8?B?Y2NvWTd3NSt0L2hPemhONEpQc3AreElVZlo5TUJVWkNha3o1c0Q5TWtMcHMx?=
 =?utf-8?B?V2ZmWjlNSGcyRDRubGFSbkNrTGhMelkvWjNvREd1aTNEL1NmejJGWnFZZ3Q0?=
 =?utf-8?B?TkVUN1pFTFRGY1ZwUVhtZ2JYNVFIQVNVV2dHWEpoekJ6T2U4V0RrYTAwRlRl?=
 =?utf-8?B?YVhuZC93eWc1R2RTQUVBTU9sWDc1T01RZjlIK3NwT0ZqWi9RSUE5ZTI3Tm5Z?=
 =?utf-8?B?Tyt2YlcwenlwSFpHeXdQaWhZdkpqOGs1QW1raHp4VzI4eVVlcHdTdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0D9DC70866674C44B1862AA5A46CD58C@FRAP264.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 61cd5f8b-f136-4da2-3c74-08df5c36c9be
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 12:10:49.2154
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 87b11aa5-cb7c-4f01-9139-7344888cd688
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TlM49MnYgzuvJlUpN5E5mNq3jts/GO0fZiwHtZX200IPeXeeSNiOT4NsRHKxemK+K2y6MnMK2o3KVjtqE8S9r3ZPJ5f+6bY/5+bbMVRzHGY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PASP264MB7005

Q29tbWl0IDgyZjkzMjdmNzc0YyAoImNyeXB0bzogY2NwIC0gQWRkIHN1cHBvcnQgZm9yIGdldHRp
bmcgc2VjdXJpdHkKYXR0cmlidXRlcyBvbiBzb21lIG9sZGVyIHN5c3RlbXMiKSBtYWRlIGEgSFNU
SSBxdWVyeSBmYWlsdXJlIGZhdGFsIHRvCnBzcF9pbml0KCkuIFBTUCBmaXJtd2FyZSB0aGF0IGRv
ZXMgbm90IGltcGxlbWVudCB0aGUgSFNUSV9RVUVSWQpwbGF0Zm9ybSBhY2Nlc3MgY29tbWFuZCBh
bnN3ZXJzIGl0IHdpdGggYW4gZXJyb3Igc3RhdHVzLCBzbwpwc3BfaW5pdF9oc3RpKCkgcmV0dXJu
cyBhbiBlcnJvciAob2JzZXJ2ZWQgYXMgLUVJTyBmcm9tIGJvb3Rsb2FkZXIKMC4yNC4xNCBvbiBh
IDJuZCBnZW5lcmF0aW9uIEVQWUMgc3lzdGVtKS4KCk9uIHN1Y2ggc3lzdGVtcyB0aGUgZW50aXJl
IFBTUCBpcyB0b3JuIGRvd24gZHVyaW5nIHByb2JlOiBwc3BfbWFzdGVyCnN0YXlzIE5VTEwgYW5k
IFNFViBpcyBzaWxlbnRseSBsb3N0IC0ga3ZtX2FtZCByZXBvcnRzICJTRVYgZGlzYWJsZWQiCmFu
ZCAvZGV2L3NldiBpb2N0bHMgcmV0dXJuIEVOT0RFViAtIGV2ZW4gdGhvdWdoIHRoZSBTRVYgZGV2
aWNlCml0c2VsZiBpbml0aWFsaXplZCBzdWNjZXNzZnVsbHkuCgpMb2cgdGhlIGZhaWx1cmUgYW5k
IGNvbnRpbnVlIFBTUCBpbml0aWFsaXphdGlvbiBpbnN0ZWFkLgoKVGhlIHJvb3QgY2F1c2Ugd2Fz
IGRpYWdub3NlZCB3aXRoIHRoZSBoZWxwIG9mIGFuIEFJIGNvZGluZyBhc3Npc3RhbnQ7CnRoZSBm
aXggd2FzIHZlcmlmaWVkIG9uIHRoZSBhZmZlY3RlZCBoYXJkd2FyZS4KCkZpeGVzOiA4MmY5MzI3
Zjc3NGMgKCJjcnlwdG86IGNjcCAtIEFkZCBzdXBwb3J0IGZvciBnZXR0aW5nIHNlY3VyaXR5IGF0
dHJpYnV0ZXMgb24gc29tZSBvbGRlciBzeXN0ZW1zIikKU2lnbmVkLW9mZi1ieTogSm9zc2VsaW4g
TW91ZXR0ZSA8am9zc2VsaW4ubW91ZXR0ZUBleGFpb24uY29tPgotLS0KCkNoYW5nZXMgaW4gdjI6
Ci0gVXBkYXRlIHBhdGNoIHRvIGFwcGx5IHRvIGNyeXB0b2RldiBicmFuY2gKLSBIYW5kbGUgRU5P
TUVNIHNwZWNpZmljYWxseQoKIGRyaXZlcnMvY3J5cHRvL2NjcC9wc3AtZGV2LmMgfCA5ICsrKysr
KysrLQogMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvY3J5cHRvL2NjcC9wc3AtZGV2LmMgYi9kcml2ZXJzL2NyeXB0by9j
Y3AvcHNwLWRldi5jCmluZGV4IDNkOTM0MWMyODc2ZC4uNWQzOTNhOGU5YjM5IDEwMDY0NAotLS0g
YS9kcml2ZXJzL2NyeXB0by9jY3AvcHNwLWRldi5jCisrKyBiL2RyaXZlcnMvY3J5cHRvL2NjcC9w
c3AtZGV2LmMKQEAgLTIzMiw4ICsyMzIsMTUgQEAgc3RhdGljIGludCBwc3BfaW5pdChzdHJ1Y3Qg
cHNwX2RldmljZSAqcHNwKQogCiAgICAgICAgLyogSFNUSSB1c2VzIHBsYXRmb3JtIGFjY2VzcyBv
biBzb21lIHN5c3RlbXMuICovCiAgICAgICAgcmV0ID0gcHNwX2luaXRfaHN0aShwc3ApOwotICAg
ICAgIGlmIChyZXQpCisgICAgICAgc3dpdGNoIChyZXQpIHsKKyAgICAgICBjYXNlIDA6CisgICAg
ICAgICAgICAgICBicmVhazsKKyAgICAgICBjYXNlIC1FTk9NRU06CiAgICAgICAgICAgICAgICBn
b3RvIGVfZGJjOworICAgICAgIGRlZmF1bHQ6CisgICAgICAgICAgICAgICBkZXZfd2Fybihwc3At
PmRldiwgInBzcDogSFNUSSBxdWVyeSBmYWlsZWQgKCVkKTsgY29udGludWluZyB3aXRob3V0IHNl
Y3VyaXR5IGF0dHJpYnV0ZXNcbiIsCisgICAgICAgICAgICAgICAgICAgICAgICByZXQpOworICAg
ICAgIH0KIAogICAgICAgIHJldHVybiAwOwogCi0tIAoyLjQ3LjMK
