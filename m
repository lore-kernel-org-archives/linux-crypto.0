Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.165.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797015400;
	b=tKdH/ElESue91UEM5k7M7kepPw9tq7TiCXV5+KKjwvsDkOf3x9TUIrPpftIztEONk3z2
	 fVkaj5nKBu3+ZHpHNI8XJ/NapXrApjcA0gRdK/u5WI42HtxeQR6t+06y4ThUX5osUmx1s
	 MBytOesrc0MZwP3MmpiG0k9E7JY7kFJYs1Qiy9Fm6BvkujeGVWarMCCTqzqKkyncL2SdN
	 7RawyES3CxBiD+fXiIYMhm40/+5Hvc7gekxbCsStrVvE78CfrxgDIBpxKtqr0ZXsmxfAk
	 iVmjghn/msr8U6rHMijO0rVIGh+zFiM8d83PMMaqN7eoPIDd0d9WwofmZKdHypRp2Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015400;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=IZccXsYsWlE4G2ohAy1Tnw5TF95Z8H5s+cAc8mBy7to=;
	b=OMZqBECG56dwN8Z4ssOz8awzHbYbL5sfN6WKIu/AZ4YP5YM4ZNG4FawfOasUNWq3/LSG
	 hu1ysRfFCg78/4w3C8c4w3b/72ih6yP4ff9sPLNmITKNwGTSwsER2Z9iHYP3AASpSeaBs
	 /fchyqr/b5PkzsDdWELQRyZcD70shKeesKHQBJqgYKLPZDLxHH+l4IbYmO/gPj0cc2VSi
	 jaFjwk8BlAZMxj4EuuhKe6tpLxz5eJEbbA3f2dAd2zgLpVlWUA9NjkRjrfBGv2XAQQUva
	 D5FHd9TGUnY6gwNUK4O2P9l0uDy4crVzFNkcsPi1CFQWvK6UNU73dHuOWxDhbRQF3mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exaion.com;
	spf=pass smtp.mailfrom=exaion.com;
	dkim=pass header.d=exaion.com header.i=@exaion.com header.a=rsa-sha256 header.s=selector1 header.b=CvmVvqz5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.165.132
Received: from MRZP264CU002.outbound.protection.outlook.com (mail-francesouthazon11020132.outbound.protection.outlook.com [52.101.165.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39AF606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 18:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=exaion.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exaion.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=exaion.com header.i=@exaion.com header.a=rsa-sha256 header.s=selector1 header.b=CvmVvqz5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vWu0pgauYTpetTvIAIlq4ig1RS/F0mxPPptkZzc5JsgQKrf7F3Xav4EXXYYPJXs+zXHECQeDLtKF8Mu7xCX2JZChQ6I6T2pXw2clofN6OVqVh69AUdY3vDEpn2tp1AMOU6xpph3nlEuhWjdEH0jHn4xYC0IIqLLHWmVTxnjf+RxP4L6WlPF7WLL8h5MNJnb9vZcSg8OnRWJll+jTiyXvmJTs7atlZcrAQfnVnJ5Lm6R4vaMTIyXZwa2YJjk15Tj6qx23GwkjzLtwFO/snvP4fuShztjz1gH69n+ekSsp+K6bW1NrEUouJs0x3AW5XEripuMChWlXwQ5/wBYJC3dhqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IZccXsYsWlE4G2ohAy1Tnw5TF95Z8H5s+cAc8mBy7to=;
 b=dg2qNQXYwo3Y4aoAuPDfHueOGbQLJoKyzr7dlmOnnvPAfQqgndEz83nKN2F/r5++PNSXZRPMCB3gfbyHN+UEV6SYFJzfaoFUfAHI/aaWLXAibAkZwaJofAm9lihhS7SAV34Lch/TPoVp+uH7QBMMoXN9LRXoJh+wvR+JC5Ola6i2LdPJSNFuKKYOhufeaRiwUPL9QE5tpwLDfZ3lxnWpkUOny790b+qF4eQYd4kjJyJDDf2vn+aL8cDNkrSEnNw0oIPO5UdAM9jeebadhbdnQbg9Q444Fvp6z4FHMoHavy/d025FRU5yOT5w129PxzqlsUjohChCYew988yn1neryg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=exaion.com; dmarc=pass action=none header.from=exaion.com;
 dkim=pass header.d=exaion.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=exaion.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IZccXsYsWlE4G2ohAy1Tnw5TF95Z8H5s+cAc8mBy7to=;
 b=CvmVvqz5EVbOuEoW1UM1NhIFHNCE0TXvu46VbfjK+4Lqe7ChEMrTytVUi+R2FFr21dVCx2DadxpD1FdvnOD9Oln2TghByHHg6u5E0Uup1qcqWwIrVxTiBGpzKCAOs6ceTiH+ihXur8IU/oZpuYGIBT8fceGjzdu7R7fE2+P7IN0KuakTzYNPkDud439I04DviMHgswyDsQIUnmykeHXNUWmJaNb9UkkGmRLNUE1/67H5IFgAjKnr7x02XHy2XBoAGelEEkbgd/TABQFY+VpdboHlYxxxO5wpy7tTJbw6vZ85cAY0/uTKfr4Q9no2BPsYkcJizokAQ0MhkyJ0RtW7vQ==
Received: from MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:5::16) by
 PATP264MB7603.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:596::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.11; Fri, 11 Dec 2026 18:56:36 +0000
Received: from MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM
 ([fe80::f988:149:3a18:b5c9]) by MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM
 ([fe80::f988:149:3a18:b5c9%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 18:56:36 +0000
From: Josselin MOUETTE <josselin.mouette@exaion.com>
To: Tom Lendacky <thomas.lendacky@amd.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, Mario
 Limonciello <mario.limonciello@amd.com>
CC: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
Subject: [PATCH] crypto: ccp - Continue PSP init when the HSTI query fails
Thread-Topic: [PATCH] crypto: ccp - Continue PSP init when the HSTI query
 fails
Thread-Index: AQHdiaFYtKAeBGKlLkuPUgfTt9kDjw==
Date: Fri, 11 Dec 2026 18:56:35 +0000
Message-ID: <388faa0301678e490570cf7deadba92a1fc50364.camel@exaion.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=exaion.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MR1P264MB1764:EE_|PATP264MB7603:EE_
x-ms-office365-filtering-correlation-id: 823eb6d3-293a-430b-63fb-08df57b87b24
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|5023799004|56012099006|6133799003|38070700021|18002099003|55112099003|261026121527099003|10067099003|261028144727099003|261026140227099003|261009221227099003|261021121427099003|261022075727099003|261009223027099003|261022105027099003|261021123027099003|261102123227099003;
x-microsoft-antispam-message-info:
 H/vGxeG66KfzJz7eKPjimUWfBpIHO/GZZDmokjUw9MUppyK5qIJdPj7GSoK6BaeasYB2r6X61kNaLmixstUvmlIo1JeCCCtdJ1u4+X8uoXfOVz1vKvaPDY2aIVa+ukQXCwGkrOKJkd91x3vIJKvoRErl+vbaduQ+47+HWgLuYr7qI8itag3Ge6KkZ90LTlWLBLrnpdobfYAZKVVla2Pj+dVSfetC5toJ/fycu2rsn1qM/q2QjghNBxLoN1kmAUk0XT3cYtBZe1C+XGWEWukf79YbTO/7DuZTy/qOMT/duuLtkUe6uDkW5qWeW3O8Vw31BnI4LHcvWTaNEJIHv3rULDROMY/05wRf+w5+aDvi+bjqKv+BYtKWo+v8sr+2jlyPzomEXzHEMSN4pHv9nSs5d1nzPPUWgtql1VxjyYcpKg+cV7riNFgI9hIW3ZCXJjpZy1ztaM7aqZ7QzzryLhXPetVIKCyUX2LbIhn9x0P9OWP7IowqBw7nNGWI06wj+BmjQAZmRey0Na4CWybmmtS7QWtb/piKQZwlvZX6I3po2u2azT4Chb1H6nGxkD6XKTn+T+gOcz+KdwgiowReE1yQsjXzEgSakkMCM8UqVJD6W5hy8jM//FqPyQ1DS2F5qcyLquOfcfhiTeZXKPt1iQHNNZv6sbtZrwJuzoIVawG6XDMP9TEC4lYnCXcwsILiCoh/oeiDKicZkf/zRHxTuChf8xL7c/ETvXOccasAxQWNDe0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(5023799004)(56012099006)(6133799003)(38070700021)(18002099003)(55112099003)(261026121527099003)(10067099003)(261028144727099003)(261026140227099003)(261009221227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aWkzN29uU3RVcmU2UmRxQ1Q2cjYyeHZBOTVMdkJWalZGQUlpcXJHYUZNelRI?=
 =?utf-8?B?NW16bXRYZXJ2SXFSLzZIUUp6bTgyOFNKQ3YrM1RiSXdPN3VmNFF4alFOcWlU?=
 =?utf-8?B?S0U1SU5Vb0dLZHpReTN3U2I4OElscDJZdHE4V1d4VXZNcEErQkh4VDYzZlIy?=
 =?utf-8?B?T2dRMXQ0NTZhaExHSC9GZ2Z3ajArRHdjNUxEQ29rYm5kc2Q2cUhHaWlUYjdt?=
 =?utf-8?B?LzdrOFhFcGdMS0R6a1o1aDdSdVlYb1NYNzAvVEFodnV2UTlUa1BCVjlCSnpm?=
 =?utf-8?B?cnMwTVNjZjJiVGxicCtOTjF2cy91Yis3U2NpNnMrSmNlUzV1STdSejBOQlNO?=
 =?utf-8?B?cCtoWmR0S2NOWTBGZS9ieGJubXFKSXoxdldlbkp4MC84SmdQaFN4Z0htV09L?=
 =?utf-8?B?OXZiSWU3WjlhaXZzVUVqK3grN1VxOXh1UlNIWUExMXd3T0czR3VZakhjbjdI?=
 =?utf-8?B?QTByWHFZLzVhdGNSNDM5U0NxU0RjWTRzUG5pZXZwdE9VNVk5a2lxeXdNcVI1?=
 =?utf-8?B?cFdHeDVWSUUzU3lRUVE1UzV4ZkJCeGYvdHJHNmFqZk9RQlh2VnJzYm5DRDZ4?=
 =?utf-8?B?OStDL1VxZnlNOU0zOEhwTUQvUy94L3d0WXJ4em40amlGdmhTaFBseFNVQmc0?=
 =?utf-8?B?dFhTN3cxVlkydjVsOHBDbFEvTzVpSS9Lc0NTbnZZQTk0RUdhNXBhVTlsVUda?=
 =?utf-8?B?b053YWJPVGRhTy9adnpKQ3lLeDBKWG12SVN4SytKb2V1ajBqdlE1RVpCakhh?=
 =?utf-8?B?WW95aDUzZ2dMMTV0QzRGWFZDNFB5Z3liWjFFYnpsOHBseC9OVU9wSXNQbnJp?=
 =?utf-8?B?K3RqUjc5dGIrMkppRGlaQWxCS2xEWnJESytVSGF3L0dlVS94QUNmeDgvOUdk?=
 =?utf-8?B?VG80WWFWd0VoenJxVFRjeEw0SEZTb0JmNWwrRmhMNDJiRmFIUkZLME9Qdm1M?=
 =?utf-8?B?a2Jwaks4YjBMNXV1T2hUR1paSXc1MUhGSmgxZVM0UUV5WlIrN1kyMlFoM0Ux?=
 =?utf-8?B?TkVQVytYV3Y1bmFVNUFyVFY2Tm0yY3A5TUhJR1QyN3llQWswNDdYZG50WFdh?=
 =?utf-8?B?VElLMzVLUTR0ejFadzY2TTRBTFBwcGZORWlUT3B6RW1WTjVlTmFPdEEvZmtT?=
 =?utf-8?B?L0VQdlhNSGwyN3YvK2YreVdNSmtIQ1VCRDNrK0ExZmo5RnB0ODU3NVBxbXln?=
 =?utf-8?B?ODVLdjlEVEI5NDI4L2NzQ3VtYmQ0eTM5UlNMbng1bzlEOFlvSEFtN1BEdGRQ?=
 =?utf-8?B?YTlkUGpGd0lxV2ZieEZnYk9HTFNWaDZoaXVSV1FEL05IUkQwRmFzd0tleWF5?=
 =?utf-8?B?bnhrbmswUE81dFRyZHBwSDJsVE5wUWdzeFBjYkNQU1UzMWgwaWZhMmczTlJ2?=
 =?utf-8?B?aG1qbFExN2QvZzg3YWFremo5VHM3a0F3NWplUzIzaTdMUTlTc1haWm1wUjFz?=
 =?utf-8?B?WlBhc1c1bjJhbWd5NFM1c3VVRHNjWVkzbzlqU0cvREJDTHgzQnFtTUd0ZFFI?=
 =?utf-8?B?Q2pJaTVVSEtYZGdCZVlGU3czeEtzYTVBblR0NlRMZWFLdWNYSkEyM3lhK1RD?=
 =?utf-8?B?MzZIbWxQZWpMWmhYYlRTMTFJK3psaUZUeXdBcGs1QXNUUWNSQ2g3TjJ1akNN?=
 =?utf-8?B?UmhrRVJYYmpuOU5yQ1Q3d24wdVJURDdRTzhicUsyNFdVSUtBS01scjlXMDJ4?=
 =?utf-8?B?SjkwbGd3eUUydk04VGs4dnpsVVhUMi9zZk5tYXBSeUxsRzFPVmc0L0J2SUJn?=
 =?utf-8?B?L013OTQzWVNlZUZSRlBFTjJ3Z0V3Ym52V2VEdDRoeDhGM2lGclJNRWJWbGpW?=
 =?utf-8?B?VWY3Zjd1WGtNK3hFOWhEZHZEYXMyMExuT3J6T045YVF6SHBjL0pVQUJwS093?=
 =?utf-8?B?bWpCZnRRbXJNWURyVVczMSs3Vk1GUmhKenp4c0c1RkVqUmRmZlAvNk5BYWFm?=
 =?utf-8?B?Ky9YczFwR1dYckNvdktZaTgvSnlxNUZhY1RzRTRqYkR0QS9qVXRqbFBpUU5h?=
 =?utf-8?B?QTJRQnRqRVdvS0hSdDlTeE1hT0F6S1ZoRWJRRHJ4dE5pSTVoTkpQYUozNGdI?=
 =?utf-8?B?VzBQdFhNZVdVaHhZL1FvL3ZpaEFRRTBacEFuOENWenFwM1pCRVpRVGFUYmFB?=
 =?utf-8?B?OW1BRXUyc0J6cFc2WWJlRE5uY0xRekFIVk01YkkvWE5Jb0RGZjZlQ0c0K0tT?=
 =?utf-8?B?UUVDMEkrVE5lZWxJZ1NsUE4vc3BkUmFSRHRWVy9LOUJzK3dicDZUZmRnNTNM?=
 =?utf-8?B?L0lkL3UzUktFcDNYalVjRU5XWjFkcHBJVXJGSHpuRkx0Y3Bwb0FwYWxzcmw2?=
 =?utf-8?B?Vk1ZU012ZWlhMnZzb0NLdnQrNFFWUjBzeVBwTTlqcHFMRFY1Mk44dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <133B7C699957C640AB2AF0033E5203D9@FRAP264.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 823eb6d3-293a-430b-63fb-08df57b87b24
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 18:56:36.1136
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 87b11aa5-cb7c-4f01-9139-7344888cd688
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: STZMfVQXpQixEAR+sfSrx9PjcQIa+e8I7AMMm77uOzRDOUsi9l/PIk9K3diMZSHmE71ikpaxCVDcUpKas/ruVwxSRI8vXyC+ZKDP/o0FRdQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PATP264MB7603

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
aWNlIGl0c2VsZgppbml0aWFsaXplZCBzdWNjZXNzZnVsbHkuCgpMb2cgdGhlIGZhaWx1cmUgYW5k
IGNvbnRpbnVlIFBTUCBpbml0aWFsaXphdGlvbiBpbnN0ZWFkLgoKVGhlIHJvb3QgY2F1c2Ugd2Fz
IGRpYWdub3NlZCB3aXRoIHRoZSBoZWxwIG9mIGFuIEFJIGNvZGluZyBhc3Npc3RhbnQ7CnRoZSBm
aXggd2FzIHZlcmlmaWVkIG9uIHRoZSBhZmZlY3RlZCBoYXJkd2FyZS4KCkZpeGVzOiA4MmY5MzI3
Zjc3NGMgKCJjcnlwdG86IGNjcCAtIEFkZCBzdXBwb3J0IGZvciBnZXR0aW5nIHNlY3VyaXR5IGF0
dHJpYnV0ZXMgb24gc29tZSBvbGRlciBzeXN0ZW1zIikKU2lnbmVkLW9mZi1ieTogSm9zc2VsaW4g
TW91ZXR0ZSA8am9zc2VsaW4ubW91ZXR0ZUBleGFpb24uY29tPgotLS0KIGRyaXZlcnMvY3J5cHRv
L2NjcC9wc3AtZGV2LmMgfCAzICsrLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwg
MSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvY3J5cHRvL2NjcC9wc3AtZGV2LmMg
Yi9kcml2ZXJzL2NyeXB0by9jY3AvcHNwLWRldi5jCmluZGV4IDRlNjQyMTdmOGMyZC4uODE2Njg5
OWI4Yjg0IDEwMDY0NAotLS0gYS9kcml2ZXJzL2NyeXB0by9jY3AvcHNwLWRldi5jCisrKyBiL2Ry
aXZlcnMvY3J5cHRvL2NjcC9wc3AtZGV2LmMKQEAgLTIzMyw3ICsyMzMsOCBAQCBzdGF0aWMgaW50
IHBzcF9pbml0KHN0cnVjdCBwc3BfZGV2aWNlICpwc3ApCiAJLyogSFNUSSB1c2VzIHBsYXRmb3Jt
IGFjY2VzcyBvbiBzb21lIHN5c3RlbXMuICovCiAJcmV0ID0gcHNwX2luaXRfaHN0aShwc3ApOwog
CWlmIChyZXQpCi0JCXJldHVybiByZXQ7CisJCWRldl93YXJuKHBzcC0+ZGV2LCAicHNwOiBIU1RJ
IHF1ZXJ5IGZhaWxlZCAoJWQpOyBjb250aW51aW5nIHdpdGhvdXQgc2VjdXJpdHkgYXR0cmlidXRl
c1xuIiwKKwkJCSByZXQpOwogCiAJcmV0dXJuIDA7CiB9Ci0tIAoyLjQ3LjMK
