Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797334271;
	b=2jlPL5gxx3yFx/3EJ4TTWzzw6C1DxqC3ODJP9Mxstza9MvrW0MOyNSMq8hCFvApg2VLd
	 gEZISTvf5rzOqIc7cJJJF++v9Ko5yPdZ3Y6/7aCOracm9D8K1yQQtNKunVU61uls0RRCN
	 bu6ElcghxI70/+Ol4Wc9Crwbgrs4sm8OCg+E9jUlI5Rde5h3zvqk14ctvGS9DZfkG/5ch
	 gff5L+93gNOlB5JbGRtnY1rgIA59XBnTG+DEvk/l6OHiW1+tZy2rkjOHyaFfOqRV+zpOE
	 nj8n0lXFLf0V1eX6Dn/YndCqqxSyyG6euMcj7E3iCGWLKW1Wy6X/RlVIprn8hL5k9fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334271;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=Ep+pvs4ceFtAoYFDd1WKYqOerTAJLl+K7E6dVjKYPf8=;
	b=UlcYP642KphNLuDCpOq1fvk2YTUGr4oeYaeLe+0bHOXNtp69i6d++9uLn88SHqOG+bqC
	 XdYUc648bOYq3kPCVCZA+DBjzt5dCCk4ECnhMWD8ExeY9xgE2uuxxA5uI+cDT5CDj2SgA
	 aRR7gJwUEOUjLvE7kicu8KRYy93v/mMuphz2ReJVxlNdfpSRmbXMTSNpD1Hnug3UFzvbz
	 iwTEUMlV++5jkGU76VqXJUwoYnmwZDYEvk9tIUVgvObJZhlrCGS9JpYk3h5Q92MO/M9/P
	 gCcf2WG7hWilP9JtUzSMEamPCoHXaEsQknsYXEFn/iM2SepA9Rx80tc1iGNIW+UxJLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=Yto2OTMx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.142.92
Received: from alln-iport-5.cisco.com (alln-iport-5.cisco.com [173.37.142.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2D2606A31F
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 11:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=Yto2OTMx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=352; q=dns/txt;
  s=iport01; t=1797334270; x=1798543870;
  h=from:to:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=Ep+pvs4ceFtAoYFDd1WKYqOerTAJLl+K7E6dVjKYPf8=;
  b=Yto2OTMxlBWOGgUjY9thFwHugKoKPVsFxXxO+3kh53Pi3uHJ2DIRRbgD
   svbZu8nHzpaVzifU0bB8K86kZTcDdYGI2MzEtvNF4GUKD6e41VDnyAPwY
   uC0A6dhnl42xF+DqkKaGsFZGIjXMLEvur8xoinSgqTNCqmVOOynJPHCvJ
   tmDoZw6h5nJ5qIrFxqiKTq0e96001p/vyb6XNH6lmtK6wXWumtIzvfcfp
   4KzOe/rYYfTviSy0f4ZoRyMET37RVlSHUthbhKjhnqmuUlJswjMxij00m
   c1u4h5KUCM26o9A9MK6kgT99PnEA/biO+08sheYgjJd39uoF/MwzUC/2C
   A==;
X-CSE-ConnectionGUID: WK3KQOXlRca2/2JUxo/NTw==
X-CSE-MsgGUID: /v0c51HOQR+tcF26BAyqCQ==
X-IPAS-Result: =?us-ascii?q?A0AiCwDIJCFr/5EQJK1aHQEBPAEFBQECAQkBOoErAoFsU?=
 =?us-ascii?q?4EJgRMSiG4DhSuGWZ8FgUiBfg8BAQEPFD0EAQGCEoJzAo4kAiY2Bw4BAgQDA?=
 =?us-ascii?q?gMBAQEBAQEBAQEBAQEKAQEFAQEBAgEHBYEOE4ZQDJAreQF/JwQbGoVVAwECs?=
 =?us-ascii?q?GhzAoodeIE0gQHgPYFNAYhhAYV8Gx2DKYEfJxuBPwpEgRVCh22EFIIwBIIig?=
 =?us-ascii?q?QyaSoFKeCwBVRMXCwcFgWgDKi8tbjIdgSM7Fy9YGwYFgRyBHoESgQNbgSsmX?=
 =?us-ascii?q?iGBBoF1AoJQggACAUZBDgdFUwklPgUSRyQiCBIJARMaLAqBGjU8CSY/FQxnC?=
 =?us-ascii?q?xoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHBsXDgIoBhUhC4EJGgUHbQcXJwdtP?=
 =?us-ascii?q?TcVGQMEgQA1BZxUKaRPoX0KhCOiFxeDcQGnAYgci2yFACOofAIEAgQFAhEBA?=
 =?us-ascii?q?QaBbwcuK4EucBWDI1IZD+AkgTcCBwIHDgMLk2gBAQ?=
IronPort-PHdr: A9a23:AncXJhFO4boj/nwzQ8/wG51GfhMY04WdBeZdwpMjj7QLdbys4NG/e
 kfe/v5qylTOWNaT5/FFjr/Ourv7ESwb4JmHuWwfapEESRIfiMsXkgBhSM6IAEH2NrjrOgQxH
 d9JUxlu+HTTDA==
IronPort-Data: A9a23:7abLz6pfe4UBK0sKj9BMG5HO2SNeBmJMZBIvgKrLsJaIsI4StFCzt
 garIBnUPauJZGv9fd5zPISy9R5XvpDXzNM3SgI4qC4wQi0a8+PIVI+TRqvS04x+DSFioGZPt
 Zh2hgzodZhsJpPkjk7zdOWn9T8sj/zgqoPUUIbsIjp2SRJvVBAvgBdin/9RqoNziLBVOSvV0
 T/Ji5OZYg7NNwJcaDpOtfvZ8U435pwehRtB1rAATaET1LPhvyF94KI3fcmZM3b+S49IKe+2L
 86r5K255G7Q4yA2AdqjlLvhGmVSKlIFFVHT4pb+c/HKbilq/kTe4I5iXBYvQRs/ZwGyojxE4
 I4lWapc5useFvakdOw1C3G0GszlVEFM0OevzXOX6aR/w6BaGpfh660GMa04AWEX0tlUWkJ30
 swcEjsENFfZpd+mx/WddvY506zPLOGzVG8eknhkyTecCbMtRorOBv2ao9RZxzw3wMtJGJ4yZ
 eJANmEpN0qGOkMJYwtKYH49tL/Aan3XejtUo0iUrqof6GnIxws327/oWDbQUo3RHZwPwx/J9
 woq+Uy+HEkRaYW/7gO/sW6nqLWRtwrqQakrQejQGvlCxQf7KnYoIBkXU0ar5PKjm1aiXPpBJ
 EEOvCkjt64/8AqsVNaVYvGjiHeAuhhZX59bFPc3rVndjKHV+A2eQGMDS1atdeAbiSP/fhRzv
 nehlNLyDjspu7qQIU9xPJ/Oxd9uEUD59VM/WBI=
IronPort-HdrOrdr: A9a23:lz3HVq09qXmROtTGSJnCRAqjBaFxeYIsimQD101hICG9Lfbo9P
 xGzc566farslcssSkb6K290cm7LU80hqQFnbX5Wo3SETUO2VHYZr2KgrGSuAEIdxeOktK1tp
 0QP5SWaueAd2SS5PySiGLXYrRQpeVvm5rY49s2uk0dNT2CHJsQljuRZDzrdXFedU1tP7Z8Pp
 ya4cZMujqnfloqTunTPBM4dtmGjefm0Lb9bzA7JzNP0mSzpALtxK/xEhCe0BtbaDVS3Lck/1
 HClgzy9o+jv/u4xhK07R6d031RorTc4+oGIPbJptkeKz3qhArtTp9mQae+sDc8p/zqwEo2kf
 HXyi1Qfvhb2jf0RCWYsBHt0w7v3HIF8Hn502KVhnPlvIjQWC86McxcnohUGyGpq3bI/esMk5
 6j7Vjp8qa/Pimw2BgVIOK4EC2Co3DE40bKV9RjyUC3H7FuMYO55rZvg3+9WK1wYh4SrrpXXt
 VGPYX7+Otcd0+cYjTyu2lix8HpY1EIdy32GnTrfqeuomJrdLcT9TpC+CQS801wha4VWt1K4f
 /JPb9vk6wLRsgKbbhlDONEWsevDHfRKCi8eV56DG6XY53vAUi93aLf8fEw/qWnaZYIxJw9lN
 DIV05Zr3c7fwbrBdeV1JNG/xjRSCHlNA6dgf129tx8oPnxVbDrOSqMRBQnlNahuewWBoneV+
 yoMJxbDvf/JS/lGJpP3Qf5R55OQENuGPE9q5I+QRaDs8jLIorluqjSd+vSPqPkFXI+Vmb2Eh
 I4LUzOzQV7nzWWs1PD8WrssinWCzzCFLpLYdvnw9Q=
X-Talos-CUID: 9a23:nBQGXmMQzbg+Be5DZwo813czKsQfeXSHiy3yHl+/TkBVV+jA
X-Talos-MUID: 9a23:NVlpXQo0AaE8hdVKgs0ez3Z8bMw1uoSJMXpOjZ4o4ZeuHD1pEA7I2Q==
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-08.cisco.com ([173.36.16.145])
  by alln-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 15 Dec 2026 11:31:10 +0000
Received: from alln-opgw-5.cisco.com (alln-opgw-5.cisco.com [173.37.147.253])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-08.cisco.com (Postfix) with ESMTPS id E06261800045C
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 11:31:09 +0000 (GMT)
X-CSE-ConnectionGUID: NBxIpdFeTzWBlNRBcPUi2w==
X-CSE-MsgGUID: fW0hBBmJRCad8GxkaEbC7Q==
Authentication-Results: alln-opgw-5.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,103,1794873600"; 
   d="scan'208";a="74977950"
Received: from mail-westusazon11010021.outbound.protection.outlook.com (HELO BYAPR05CU005.outbound.protection.outlook.com) ([52.101.85.21])
  by alln-opgw-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 15 Dec 2026 11:31:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n23FRUefirpxTVJunhhIo7MvrcXB08uPtr0QOBMd7+aIYtBi/TZfsqWhWpEbPU7KzfKwZUBB7456LYKtjIE/p6Nd7GgRJrQ0OkQ7DknMKEEECaqs/mukHn1i/7b6lF9KSmz8amVF3t785nqqufbyqrBgX2bVBh+PAVNCaO80di2qTzl0zSKNWqu2iUNr6+k50MbHTojOpGZKgWJPagPETNwMt8aNwI92WW5dttDnuYgtHEWZLZwz9WYD1g6u/M4qBcaW6Cg15u6HUloAJeL9wIrBITPrqbCuvWeHwK2exNwMdmyV08NjRfFf8qt9IvaLlnuEvg6kCmv8/KBmctEASA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ep+pvs4ceFtAoYFDd1WKYqOerTAJLl+K7E6dVjKYPf8=;
 b=RIjI/s2+qriPhfrKV+PpYPqjKfRWbZg29mr81fbagJxsjJYuSnQBo2MVgNYvpt4G+nGYpRQWFi3iXfshNzBAU4T4Gyclf8G7bpOmMCkOd+MMUGB8kQz5qhkTQDC+kxnciI6xPXurWp/UhA/IWMn0piGnWPVhrQIWFVgjwEJODd1qBk4VjsqlM5lODkw5KQg6MNvq16d2Y6MzlUFwTKy9iQiyYcYUD3+x9oj3DwYGVSaj4RsZ1RwAa4d/oO8R94F0qfxfLwXWOBKJ0yw3WDhs8FxO0ktQTz3CuJdCospUyHYvYUEuxL0AxD+A1r8B70ZUXTZcn7+9ECTUToesbIB52w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH4PPFABB70E9EB.namprd11.prod.outlook.com
 (2603:10b6:518:1::e6a) by SA1PR11MB6760.namprd11.prod.outlook.com
 (2603:10b6:806:25f::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 11:31:07 +0000
Received: from PH4PPFABB70E9EB.namprd11.prod.outlook.com
 ([fe80::bc3d:8d55:f49d:940b]) by PH4PPFABB70E9EB.namprd11.prod.outlook.com
 ([fe80::bc3d:8d55:f49d:940b%7]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:31:07 +0000
From: "Andy Crichton (andcrich)" <andcrich@cisco.com>
To: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
Subject: HSS/LMS and XMSS verification in the kernel PKCS#7 path
Thread-Topic: HSS/LMS and XMSS verification in the kernel PKCS#7 path
Thread-Index: AQHdjIXP3rLphRsyYky3EeI2es8i4g==
Date: Tue, 15 Dec 2026 11:31:07 +0000
Message-ID:
 <PH4PPFABB70E9EBC3BFC7322DB84BF8796DD85F2@PH4PPFABB70E9EB.namprd11.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH4PPFABB70E9EB:EE_|SA1PR11MB6760:EE_
x-ms-office365-filtering-correlation-id: 6b37f826-d68b-4ccb-181c-08df5a9ee8fe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|38070700021|10067099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 GI2HY+I2An713JSQSJnHGgtO3BNy9zHbvjRJSd+7xR6jtsT699ey7Oca3R8fSSdpJVzmCTdvg968txQDVuPY05cA3pWLKY/tgAETqJyErS1lwk6tSMt4g6YiUjdLjayv2T8i15R8Q9lOci35BdKJUqbSTINhfDx52MgyWMuCfh63+mIY/0Bh/NFISMGGpM/GgzRaWJy3PLzYsPRv3//CB+GetTiRvkK9ICdWlMqlOGab10U21jouPI2whEQp1t7iY2E4ptfnbouF3WbOzCcx2Ve3dlpzwak7RqvIu9A8SKErZSZtHM83LBcZ8MHOSNZe0e8u5sZeBq6G7Avwm940YwMkbg74sI5ggECVsP9dbM24Kch1D9IfW/+5OL3KBD8BsCOArL0gHI6cJclu/zEiMLeF4/8njdrpYFcn4AU8C2yYSuaSPkBGvheqGLZU27NYIZlsTomjbfoI3JgTp+u+3HO/YiO9LG6GA75aAXvlX15K6cU6FZ3khiX6E7VfP926k+weFmkGXhIH5KkIJtDuFWzcw55P1B+6QDj4bNDOJY0U7YBBtOhET8MTuPZ9zhUIYRnpMMTYgHIGlZ4nBCyL2f2uuI1OyNXTNqzD0R+/qyRPPKzWf23z2uDLobw+k82TeePghUMVAdMpTaeoYfL6o+NTc9oxJthf7J1VxG7zCAi87PX+7zlUY+Q+DNV+iM1w/UvSY6PrP5+qfBb3D7owPwvOS2M6AqAbWTtgpCqyvps=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH4PPFABB70E9EB.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(38070700021)(10067099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?IvJYj811aS8+z5qDTRWIHbP6T2eyMNBsC+yYcJgmEPJ8j66VU3X9jUd43m?=
 =?iso-8859-1?Q?Lhq8REtcmGHmEvcTVhZ9KQih6X1GzaBOyVWgw2a49dlNm+ZW47TsjvCTl8?=
 =?iso-8859-1?Q?lzZOUgVG55rVNmG+G/58TH10XtK9Z46sytH74AcQlPH0V8TJa43PxNsoGA?=
 =?iso-8859-1?Q?URBKFmu1tcE8bvX+UANqk2KGdIouX3CI5zv7YeW4kE2H5oR3cqtrPdX91N?=
 =?iso-8859-1?Q?0YoaDUXaVnjtdkIUmGgdmYgbida4P+IDnuBh6qTzOpizLUhjP8V3N2KKM/?=
 =?iso-8859-1?Q?KGTQjG4Ag085iEoud79pyGldTdNzEIbbes3pJIJp5f2Wu6O6eevQFFi4o8?=
 =?iso-8859-1?Q?e+MlsNhhwOYEu6lMMRTHy/NQRWJNYvyNkLPUFJDkt2BvEYmQ4sKLXshK2L?=
 =?iso-8859-1?Q?1X0AeYP7SS4MjgzzbiBhTCyBL+ZIlbUt+hthJJa9wBsK9KDN40/H1xZErB?=
 =?iso-8859-1?Q?iP7DVlCiauhdlrqIjDXDC/KdKqMspO9B4mPezuY0E5kr5FH49i4TGa+MtA?=
 =?iso-8859-1?Q?Pp1rJYX020SgMfk5/pSFXzFzgvqaQWZnYpQx/ta+ZeJG56ONM9Q1F/GcP7?=
 =?iso-8859-1?Q?9jBF6mAebydjtzSKIZVgXFPXIJy1j6R3D2e5JULuIEwjU32MoKZmXYQt4y?=
 =?iso-8859-1?Q?7jlN7vexa9ioigjoFAOjZohGHxwfoHFarOUedXRhMEi1bxchGpRZxM0H86?=
 =?iso-8859-1?Q?IDOEYgkNvhJ8jm2i2qnmBBEsT1otlJlmtCg+PNEX17/bRjBMKTKIgcqAFw?=
 =?iso-8859-1?Q?jHomnHqXT+r1RAKAOotG4+wtD9bXf1CspdkaWVwk06uVIn3HbptGhrHwD/?=
 =?iso-8859-1?Q?RgIPXzMEK8wngP0eNOlLctB+wofWtrcarOFntqJMAG8PmoqVaNsAeVWGrw?=
 =?iso-8859-1?Q?No6hMi7zVrY1MxYGDLhZMeBsTH2Y3LB2g5H2gj4SmP398EuEUqmIQ9k/dt?=
 =?iso-8859-1?Q?o1rSQdO65g4K9ek6GytVk1mqoQueOz3Y2OiK9JpMzQjMuXtA50UL5J/dK4?=
 =?iso-8859-1?Q?EJThLG2SIL/A6t2Gc2kcR3in0FhUQO4/+YUXtgBM/qjTmapPcvIb2wZEAZ?=
 =?iso-8859-1?Q?Hdoeri+BI4EMCi6KgVagq/zIksxS//cIBnVDTgioYA+iDG2mfuOqdAGaNv?=
 =?iso-8859-1?Q?WWhXg+tyeMuw0PxtIFgvg3xh86f94NTVoZGcdXADVtPhhMKXSNPIH9JiQM?=
 =?iso-8859-1?Q?4ao4a8VGo1sTOAfHd0c3IUYP0PGU6OIe75Rt1UMfyLQnTgQ/y9DnVYCX8T?=
 =?iso-8859-1?Q?w6zYz2Yafi6uiieHyC9O9UwmYNMbLZ0VFdvi8gfIK1vR4+ucI+Bo4oU9Ac?=
 =?iso-8859-1?Q?oqGVopqxYfFDItXnpz/PIpfSkafTgeuocnOKE4sqQmUP6VFRFBBrtGXFQH?=
 =?iso-8859-1?Q?gicvWZtlSo95vEucOOXlkrYM40GRrkMFPP615zbz60CDxci6prwRx4LsSH?=
 =?iso-8859-1?Q?zMtThcbYk1yQa6gJ9UlAwdu00RPgFWXdRoE1dvIs8DMIx3uSbz15Gisdvl?=
 =?iso-8859-1?Q?laLSm5mjxBlROurTRojL8yP1Z7ziMRB8cd8bOryMj1/VRu+7uZT3xjmr4d?=
 =?iso-8859-1?Q?T/ZLLQHkUnTyENfcaqQxh8acFULVPBdAu+j6G4N2jbx8ozVpZlkv+SHcyq?=
 =?iso-8859-1?Q?LC9yyjGrx4jo2m9jbCtxbOOXFEvnYn5BptwPnPPTdRTDjoYBVtUFkwbXIF?=
 =?iso-8859-1?Q?KCFhDcnZNkd/F4eAINpGI+Nio9aFDf7wiR4MWdrYGU5rQZdNBe8LKBWAFM?=
 =?iso-8859-1?Q?Mwy6/D+batXmbMDUUzSzg9dd0BRYcOqobU6NXvS/hpZWSb?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-Exchange-RoutingPolicyChecked:
	g8iBmwc58MNnu942By5KR3h5cAnMME2I88DlWH6r3ZdZiF2rFZlnZFKQmRm7W6rWQ0BkZfhg1sC0oMx1XPFaHgGpH/+gf3wFCFzyBKerB5y/HZpjYqx529TIMYGGtaA2lTfnu1dqHMneUwIL5pNTPbDXywqM374dQaEL9X1BzY2qWP4EDH1CbwLScfosrDulqppBemXnpXtNwku9uvjbUsNippxTQTqjBlpbrn3sIbJS6b+352f81NCfi4brA+L02dbWSeW52DT4kwals1ZDe9xoRWXzpTRDl3pjf8rgTRzDjddNa0kV0OBZ00Cho3yGj8TwCS94IDvJzFpMFw2L4w==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH4PPFABB70E9EB.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b37f826-d68b-4ccb-181c-08df5a9ee8fe
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:31:07.0056
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gUuqynh3QYXTrL72NOwAc69R2Cr6ac5XnbzfXphbn4xv1juFRtkka+Vp7Z5wLMc6CwpYeeZfTUKKnwjqtg7UDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6760
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-5.cisco.com [173.37.147.253];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.253, alln-opgw-5.cisco.com
X-Outbound-Node: alln-l-core-08.cisco.com

Hi,=0A=
=0A=
I'm looking at verify-only support for HSS/LMS and XMSS in the kernel's=0A=
PKCS#7 path, including X.509 public-key parsing and software signature=0A=
verification. =0A=
=0A=
I saw the crypto: cmh series for hardware-backed LMS and XMSS. Is=0A=
anyone already working on X.509 or PKCS#7 integration? =0A=
=0A=
Thanks,=0A=
Andy=
