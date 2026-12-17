Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.86.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797501966;
	b=UAYHFS6kR95Hs0wqxjX/QEwz5uhM9Y1RLNmmN2u7GoLb4ylcVPeOKY/p1Ahr5Lf8KaAm
	 H4obgB/H4JUDvEwCmwrDs7VxBitc6sEwn+vGMDCx9IrMVraD5KFboHZUFgXOy5I9uo8xt
	 eZlKL5U5JEPlrXV5XDiDVtJLu1gd86jbd82Jq9jrAEaJ6sqbCLVaR0qxeP5jDkoHFBfec
	 WlLIEyyHAbEjsNO12GNnX8L0Way9OMYmRS2uTBnD5ieE2DxoBZPHgNLZxi73oth5eBwDb
	 0G2zLV6GaHgoC6kc2CXObR/BM1bd6Ovmykpy6BG3oKAMq8PiEyQgixy+HxP0UWU8IXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501966;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:Received:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=IC7XCKlKf7pLMwoXs2MlWI+EWgLWjauQ+h5ioLoRacI=;
	b=OQtopqLTD9lFhYz3hOK9O346NvmRyD+C6J6T4DR56+uPhgQT9JMPRNobrq5Y3IVQotjN
	 D4bxgHlzYhghaljPpXFzRN3tC/EvPg+EfwsDK9DjPPXJwxCi2EvRfqC3qNCkADabwlHQ8
	 lLyWrBTN1/v8qVHiAxw9jewUYxbxqQRau875PvlZURkA0BSzxKdMU92YaCxE1EycC0Q19
	 R8TxVtXd1+GBpQP4VryPAh51fJ15MpnfAbKYyP3uMSuZbpxP8Iuc+BZJAirIDKfIcMHsK
	 WElkm1JBHQuExBjH5nzUUJLs9D2Ofynyk5sqkmiA/dSZcxl03HfPQMXCAcrVGvh3U5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=gRwQDNWG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=173.37.86.76
Received: from rcdn-iport-5.cisco.com (rcdn-iport-5.cisco.com [173.37.86.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8929606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 10:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8929606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=gRwQDNWG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2799; q=dns/txt;
  s=iport01; t=1797501965; x=1798711565;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=IC7XCKlKf7pLMwoXs2MlWI+EWgLWjauQ+h5ioLoRacI=;
  b=gRwQDNWGu5O9qtKhnMUc2VyagWZJcSFDnzhLfCrk1vwqZ3W7u887JHPE
   yuiBJEmI6PY8sbfAWD9MJ4z2pjFy9jIWT9bjhe8hybnnUzBVU/APXwdV/
   UmLLrlqE/hlmxsi1E2kS2f2yjIIlNxEt/gfF4qOJD+7JsEJfhGQP7V/TF
   7B5X7dBM1tgYVxyp9rCIynitF52RMmlV4HFR8cRq0u0mzjzIa9Zq0N32/
   wza6E2AFHkPWuknjpMSxweDFL/O2xs7e1LLVRDX8wwhr6MBbJTotRodyK
   6Bj7BAla2t6i15QR4ptDkhbBA/mLmEiQgqaP4Fc+ZdWVA2bOBoYAjpd8E
   Q==;
X-CSE-ConnectionGUID: 1UOn7u60SOOJ3wKy4+Sxnw==
X-CSE-MsgGUID: agwXrvnNT3iIAHrWJpN4kg==
X-IPAS-Result: =?us-ascii?q?A0CDAwD1siNr/5D/Ja1aHgEBCxIMZYEgC4FuKimBCYETE?=
 =?us-ascii?q?ohuA4UriHoDnGGBSIF+DwEBAQ9RBAEBghKCcwKOJgImNAkOAQIEAwIDAQEBA?=
 =?us-ascii?q?QEBAQEBAQEBCgEBBQEBAQIBBwWBDhOGXJASAQEBAQMSXAsQAgEIDgouMSUCB?=
 =?us-ascii?q?A4NDAcHhVUDAQKxLHMCih14gTSBAeA9gU2IYgGFfYNhgR8nG4E/CkSBFUKCa?=
 =?us-ascii?q?j6ERYQUgjAEgiKBDIJVjVSKLglJeHgsAVUTFwsHBYElQwOBBiNLBS0dgSM7F?=
 =?us-ascii?q?xEeWBsGBRIgKkBDW4ESgQNbgSsmXQECH0QtFYF1AoJQgSNdAgFGQQ4HRVMJJ?=
 =?us-ascii?q?T4FEkckIggSCQETGiwKgRo1PAkmPxUMWwwLGgUaRwgCCwIMcigREBMdHCQvB?=
 =?us-ascii?q?RcmPBsHgQwnHBsXDgIoBhUhC4EJGgUHbQcXJxYDbT03FRkDBIEANQWYZYFjW?=
 =?us-ascii?q?QpvOBENHLEzlRkKhCOiFxeEBI0UmVuIHItshQCkEIUPAgQCBAUCEQEBBoFoP?=
 =?us-ascii?q?IFZcBU7gmhSGQ+PWAEH0H6BNwIHAgcOAwuTaAEB?=
IronPort-PHdr: A9a23:dl2TZhVDcQ4QpdHGp5DL9K2R1KLV8K3PAWYlg6HPw5pUeailupP6M
 1OavLNmjUTCWsPQ7PcXw+bVsqW1QWUb+t7Bq3ENdpVQSgUIwdsbhQ0uAcOJSAX7IffmYjZ8H
 ZFqX15+9Hb9Ok9QcPs=
IronPort-Data: A9a23:Kzwu0KpyCltkm5oogM7XXoIODrdeBmJPZBIvgKrLsJaIsI4StFCzt
 garIBnXOfaPYGD8ftwgbdnn9kgFu5eAzIA1Gwps/C4xHytH8+PIVI+TRqvS04x+DSFioGZPt
 Zh2hgzodZhsJpPkjk7zdOWn9T8sj/zgqoPUUIbsIjp2SRJvVBAvgBdin/9RqoNziLBVOSvV0
 T/Ji5OZYg7NNwJcaDpOtfvZ8Uw35ZwehRtB1rAATaET1LPhvyF94KI3fcmZM3b+S49IKe+2L
 86r5K255G7Q4yA2AdqjlLvhGmVSKlIFFVHT4pb+c/HKbilq/kTe4I5iXBYvQRs/ZwGyojxE4
 I4lWapc5useFvakdOw1C3G0GszlVEFM0OevzXOX6aR/w6BaGpfh660GMa04AWEX0r9KJmcR6
 KJAExcqTEucpPPqg4mrTPY506zPLOGzVG8ekmtrwTecCbMtRorOBv2Vo9RZxzw3wMtJGJ4yZ
 eJANmEpN0uGOUASfA5LVPrSn8/w7pX7WzRepFmPpKE3y2PS1wd2lrPqNbI5f/TXGJsJzxjF9
 jyuE2LRCx4FBMaBzxy5qXONr8/VogHjft4RG+jtnhJtqBjJroAJMzUSVF2msbyykF+mR9V3N
 UMZ4GwtoLI0+UjtScPyNyBUu1aetRIaHt4VGOog5UTVlezf4h2SAS4PSTsphMEaifLajAcCj
 zeht9joHjdo9raSTBqgGn289Fte5QB9wbc+WBI5
IronPort-HdrOrdr: A9a23:WvtOJ67oalXwUY1H8gPXwc6CI+orL9Y04lQ7vn2ZFiYlEfBwxv
 rPoB1E737JYW4qKQ8dcLC7VJVpQRvnhPhICPoqTMaftW7dySWVxeBZnMTfKlLbalfDH4JmpM
 Ndmu1FeaLN5DtB/IfHCWuDYqsdKbC8mcjC65a9vhJQpENRGt1dBmxCe3+m+zhNNXJ77O0CZe
 KhD6R81l2dUEVSRP6WQlMCWO/OrcDKkpXJXT4qbiRM1CC+yRmTxPrfCRa34jcyOgkj/Z4StU
 TVmQ3w4auu98q81gLd0GHr6ZFXksvKy9dIBsCA4/JlagkEjDzGWK1RH5m5+BwlquCm71gn1P
 PWpQ07Ash143TNOkmovBrEwWDboXQTwk6n7WXdrWrooMT/Sj5/IdFGn5hlfhzQ7FdllM1g0Z
 hMw3mSu/NsfFb9dWXGlpz1viNR5wyJSEkZ4LcuZrtkINMjgYpq3MsiFYVuYcw99WzBmdoa+a
 JVfbHhDb5tACCnhjbizypS6e3peGgvFRGbRUVHkMmU3z9K2E1d9SIjtZEidrNqzuNjd3GCjN
 60bpiBmNx1P70rRLM4C+EbTcStDGvRBRrKLWKJOFziULoKInTXtvfMkf8IDcyRCdQ1JaEJ6d
 /8eUIdsXR3d1PlCMWI0pEO+hfRQH+lVTCozs1F/ZB2trD1WbKuaES4ORwTutrlp+9aDtzQWv
 61Np4TC/j/LXH2EYIM2wHlQZFdJXQXTcVQsNcmXFCFpN7NN+TRx6HmWeeWIKCoHScvW2v5DH
 dGVD/vJN9Y5kTuQXP8iAi5YQKlRqU+x+MHLEH3xZll9GFWDPw4juE8syXM2v22
X-Talos-CUID: =?us-ascii?q?9a23=3A2XFKs2oE2gwpQYr+f3C8HW/mUZkYVXuC0SmIGGi?=
 =?us-ascii?q?fKz12a6zJCmSA/rwxxg=3D=3D?=
X-Talos-MUID: 9a23:2Psb4ASY9bLGzwIXRXTliy5SLtluxZj1CWEksY85mdGiaS9/bmI=
X-IronPort-Anti-Spam-Filtered: true
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 17 Dec 2026 10:05:58 +0000
Received: from rcdn-opgw-1.cisco.com (rcdn-opgw-1.cisco.com [72.163.7.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 79B1D18000498
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 10:05:58 +0000 (GMT)
X-CSE-ConnectionGUID: T/kT01IrRxaiZVkN1pmHBA==
X-CSE-MsgGUID: l2+G15QKRXqr5W4LHiQy3g==
Authentication-Results: rcdn-opgw-1.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="78969528"
Received: from mail-westus2azon11012026.outbound.protection.outlook.com (HELO MW6PR02CU001.outbound.protection.outlook.com) ([52.101.48.26])
  by rcdn-opgw-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 17 Dec 2026 10:05:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ceimP5gd7ND8HJvErq6g0IrZvyKwFxr14rAUKScp/r0/idSsUzAsq+jRdVeD3VLTbmeHTrsL4lPXsGVK0DQNMmwqh3qd9eEFvDh/McfrlEgL3bniShz7+mZz+gLwzkzyvwQLDeHb3B0Oox0k0g4v/mAMJfMLvcZIaiGnPf7hPSTc/27qCeYoaZaI1sN8soRbqYyCn3OlD8KORGPEtnJZRP0nUXwmicB/1rdebK8HbCUoXWFSybeeEJzpNySmSTJiFL4hJB+AUv+Kjd0X8eZ0fSXDVfsI+gAcs27e0mR9UVPBF7PuChRIVLz7PoyefVctdWHAx9C0/xqaAELbKC+zmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IC7XCKlKf7pLMwoXs2MlWI+EWgLWjauQ+h5ioLoRacI=;
 b=aMz5Orl4w8J66ynT3+7Sa/rQG7CbcywytxOeAEtOneBSAj5bxRj3iHHKlRqkK8d2wj6LRLBCAR2ADwrOPkQYzs5r8WvyLLokRrIK6eCzBg8F+PvimWWMd2lEwIdkKn+o7aB0Y1l5y6HPWE6M8PLpHYgNrX6oLNUtjgyl/ofX1n83+/Z3/I5q+mZ9QJVaSlWct70OoFU6q2hmMt3F0BJK/jkppXQXJ3Pvyk9Ffc+3ZwIl0PPcPO8Vw8VdlRz8ho4figee5h4dFLJkyG1z5aG+hZl4lhmqvcYl47w/7w2rwEC52okFvtE1gx/478UUszMSo964LDnPwWV1fCLweqRwcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH4PPFABB70E9EB.namprd11.prod.outlook.com
 (2603:10b6:518:1::e6a) by DS0PR11MB876909.namprd11.prod.outlook.com
 (2603:10b6:8:3de::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 10:05:56 +0000
Received: from PH4PPFABB70E9EB.namprd11.prod.outlook.com
 ([fe80::bc3d:8d55:f49d:940b]) by PH4PPFABB70E9EB.namprd11.prod.outlook.com
 ([fe80::bc3d:8d55:f49d:940b%7]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:05:56 +0000
From: "Andy Crichton (andcrich)" <andcrich@cisco.com>
To: Eric Biggers <ebiggers@kernel.org>
CC: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
Subject: RE: HSS/LMS and XMSS verification in the kernel PKCS#7 path
Thread-Topic: HSS/LMS and XMSS verification in the kernel PKCS#7 path
Thread-Index: AQHdjIXP3rLphRsyYky3EeI2es8i4rdgNfsAgADMoK4=
Date: Thu, 17 Dec 2026 10:05:56 +0000
Message-ID:
 <PH4PPFABB70E9EB4A9FE4458471D1CCF587D85D2@PH4PPFABB70E9EB.namprd11.prod.outlook.com>
References:
 <PH4PPFABB70E9EBC3BFC7322DB84BF8796DD85F2@PH4PPFABB70E9EB.namprd11.prod.outlook.com>
 <20261216215050.GA17828@quark>
In-Reply-To: <20261216215050.GA17828@quark>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH4PPFABB70E9EB:EE_|DS0PR11MB876909:EE_
x-ms-office365-filtering-correlation-id: 038aa78e-a9b7-4c39-fb9e-08df5c2557a6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|5023799004|4143699003|11063799006|6133799003|38070700021|22082099003|18002099003|261021130227099003|261021135927099003|261021121427099003|261102123227099003|261022113327099003|261022115727099003|261028144727099003|261026140227099003|261026130827099003|261022105027099003|261026121527099003|261009223027099003|261022075727099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 7ZpY5toUGSvdkcmM7z3M8NXYcNmEaOt/6S0KHcXICfiZOVnPkxYd2Ay5PjVolnAQQ4Srh1bJ6w4/ccsqbwEFKUinL49p7wnNg7yi1fp3ch+thkLhklR+w9Kuyqdf3SYbEhZRaugZTcnvL7VjhrUs1g9z5z+jssPGuD7nkiKkbO/3k/eZ/UjTJ0dwCaLDc5DMazLmhFwtrGxlGCHwP4TvZeOK9VyojYmCVY+MyXiOmt1y5tZnvGGdLumJnPV8tuxIcdObAoQmCXBpCVX1VvGaO/td+dUjNT55D6xiNQJslRKwbM0Apr1QPABGzjnMxJT0g0WlFIjfxs+l4K7vvLv6ojHV2VQQTLJ6Heo9QyoxJ0RvNDAdfBS/9YnrNeiq4ApgML9OJqh2igFE7xQamqtHK0irHHHRbeWpFtD/3R2MBF2gK0ZRZaYcEzbego9zuREY5eGSgiejvid8wJ9o09ySXBkzy2RoLuHwfu7ra1MyaA7RDhxnu8UWFwv6dBhU/KbesDwNYd4QbRqDgck+wEcL1gMWL3cKt321JIlytUdefxbtXoR8JoxCVq87+nwtHiExGjCxefhXOt4TAdzzH0ftgp5hvhPVkYtJaphmoffz9Tg0ikgADhOHYPObyiyHlPOcFybFoFINkRgcsNBO3Or2tnKBWCbhoeGFg9pDhkXqI87awRCT0PLNSzJoVtOtcnSYWBVkyKmnCoVgfrHDFxRDSupcMhZWSGBBZU2gr2EpQmQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH4PPFABB70E9EB.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(5023799004)(4143699003)(11063799006)(6133799003)(38070700021)(22082099003)(18002099003)(261021130227099003)(261021135927099003)(261021121427099003)(261102123227099003)(261022113327099003)(261022115727099003)(261028144727099003)(261026140227099003)(261026130827099003)(261022105027099003)(261026121527099003)(261009223027099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?K0lpf7sJkCmZ2WNu+axsRaRX9cReNWa/Lbh3dTbMbW1fhOk0uO+xfu11?=
 =?Windows-1252?Q?1um43m+HWbmi5DmXkyTkyOVpbvWl8vnyf7X20jsOj5RljQK0ivfFbRfm?=
 =?Windows-1252?Q?KyT9U+RErps59aFg1pOzzgN5sexDKJBsNhHMjlM0wFRpTKl8vEnf608h?=
 =?Windows-1252?Q?ftnyboAPoOxgaH8i/q9ojWJrT1t989Pl5vj97aKtFSMTAHEu5e1g7hmy?=
 =?Windows-1252?Q?a7T2/8K5zyIWSClmUWmPzIPsABlQ/VyIzALEqEUhuF0Q4rVIjFghzTGx?=
 =?Windows-1252?Q?ydS6/Vj9XXVWduium1Bk68b/XYSXzVKn2K12efp/prTvRnlosAH/R3sB?=
 =?Windows-1252?Q?qrI4EOKzBAupinbfeinFEe0nhPIhnj5Wf2B65xBR257eQtg0yUFYV/7u?=
 =?Windows-1252?Q?4VxqZXlzpNGphN4vNlvyDWWJTdFsqY3UEXu7eKpeIfuab5XLRtHUnOAA?=
 =?Windows-1252?Q?WLPdmbU9uqMqZoy0kn+X/1+q5777nQKukLutagmOaDy+391mZGEYO2rD?=
 =?Windows-1252?Q?rCEb8uZhMjTQyUCsQRF5cIyqLAv1tDqq4/iOCASZnuXNFcf4esk8294G?=
 =?Windows-1252?Q?YFVkSwCHnk+Fb5r9hPah8jaRsfJ7yemQ1OwpaNe25+U29QXfx5CRLR1U?=
 =?Windows-1252?Q?BbcUSI9VcBWCH4yYrhdbr1Bq42B1PF6PWoLjWfhxxM1ldvHGuAalYD1b?=
 =?Windows-1252?Q?RyxAPSXnSsNjcQjkkiCSk8GzguFg7fRhwBT4Izke7ZMcQ/xLiMeVgRR9?=
 =?Windows-1252?Q?vdSHkktLTCWGlRtHQMf7Mm0nFc7Vz94vfpwVBwrr9vn4Mr0S7QgYk6P6?=
 =?Windows-1252?Q?jXPXxOPwsR/Q1psUrd9Z7SR1oqfvimOQGSTIRd+fSZbE2bdU4KFl9nTw?=
 =?Windows-1252?Q?Tp4RfJxgnQsJUnLGrRmZmQQz5pBo9E7/G2wT+GgR0x6P4IzkZLITFza/?=
 =?Windows-1252?Q?mVN+hMT/lCxltnVu0n1zZ6XvB4HRDnVC2Xtrygyyti7YaFEoozFgejpL?=
 =?Windows-1252?Q?Ud0ZgepFC3o22CnsM30u8pKrifu++kW1UVBPKlvnM/WTP+0yeEnN/Fu/?=
 =?Windows-1252?Q?FsIdS9uKBcAsrRSs+7FOTxfZQyI8rbObfDuXfs1spi+7yLxUG8QhP/+5?=
 =?Windows-1252?Q?h+KkbDqXqlk3fc5TLpAu/xFOmDpxFTRQ7JAoL6D6Hl84M+uOwGFvAl8h?=
 =?Windows-1252?Q?hHqdhbq6J2CH44mmCMCS+Occqm81624/0YLjzeL4dyj0SSBW+169F6GK?=
 =?Windows-1252?Q?QSksumq6rRmqg4+j/88CipliAdevG61MIO+huLFQYKzMD8vtesP5hoDR?=
 =?Windows-1252?Q?2U7KvXnskQLPZQ5F5u1GPbJUr1KLrCjoGiUolMObwc62F2IaxdTSGakZ?=
 =?Windows-1252?Q?4XkMt/O7PqvV75I+LnFmBIkhQLVdhlX1Ngdn2RRQBWtkz5BltB8282Dt?=
 =?Windows-1252?Q?XdlVA5+vJRIVJfVT1YDQfO7jX8xWW69ConCmmmp2oAZeWLBlfWcysKUf?=
 =?Windows-1252?Q?V4cSSxPewVvWuZfTPrSH451i0jqdjEG9iuUr8OCaKRfVGyCMku8Dk0gN?=
 =?Windows-1252?Q?H9gQdTmD1uJhmTnUzvqNac2K4qnRpi/PtvTDZwIYcIlE3ffbahMqr7k+?=
 =?Windows-1252?Q?DzdpDTgk3q34LJ3oqAayAz0EPuATEYL+Dq285LjyQKoOj7DsSQ+e+bge?=
 =?Windows-1252?Q?DowXAymxdmRhh/FQDWOw+DcFBZPsUUZ8GgHafz1xrdRqej8R5efb26Lg?=
 =?Windows-1252?Q?pzn+MxlE3+iYwLNYAVwENYsc7bR9OnaAJiu9AVifzX4/82WBRY7rAXJV?=
 =?Windows-1252?Q?yc1CGu0uf6o81Lnv4TifCMXcD2cTdeG81AeS4CkdPU88a3Lx?=
Content-Type: text/plain; charset="Windows-1252"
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
	Dvv5eOuuQZ0wEuED4uVCd08BtVklcb8OoD3GvRQ3Tcz09bxWmM3HF7TprbBiM5xDfOu6mWWpaAKn0InP8zeyTgRmtFYEvTWfjLnLb47i6fJHNXeQnZmrvqBJc+roZERC2hkGhkpBNk+e7IJmEXrGz3AtUslzSfqQoDefljbbLgBNoDkfGra8+8foYyccVysjA6Biwp8M1kV5haKe/F/m2mqM4+yKYO+o8VVLwX7pVIpz42ivUnPwzhDvRtOn51nTtdNtGWPOb0eXU6v4jRSTn5WDl2hlNyukJ7OWBXWgk4k1V3N+key5SIYyeINXwEiMiDcNDF+hS3yYLWObYqP8ZQ==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH4PPFABB70E9EB.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 038aa78e-a9b7-4c39-fb9e-08df5c2557a6
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 10:05:56.3398
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cbLjYz5j8nhYcYlBUmmB6vhb86KNgpceodWGsuo2DzcO0oM4Cd3xAzE2Xpor7A5I4gXq6zrT00H13K694Ey2HQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB876909
X-Outbound-Client-TLS: ANONYMOUS;rcdn-opgw-1.cisco.com [72.163.7.162];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 72.163.7.162, rcdn-opgw-1.cisco.com
X-Outbound-Node: rcdn-l-core-07.cisco.com

Hi Eric -=0A=
=0A=
I'm happy to help with some of the other issues you mention first, and will=
=0A=
happily sit on my patches for a while. Please do let me know if there are a=
ny=0A=
specific areas where you=92d like to see contributions.=0A=
=0A=
Regards=0A=
=0A=
Andy.=0A=
=0A=
On Wed, Dec 16, 2026 at 21:50 UTC, Eric Biggers wrote:=0A=
> Hi Andy,=0A=
>=0A=
> On Tue, Dec 15, 2026 at 11:31:07AM +0000, Andy Crichton (andcrich) wrote:=
=0A=
> > Hi,=0A=
> >=0A=
> > I'm looking at verify-only support for HSS/LMS and XMSS in the kernel's=
=0A=
> > PKCS#7 path, including X.509 public-key parsing and software signature=
=0A=
> > verification.=0A=
> >=0A=
> > I saw the crypto: cmh series for hardware-backed LMS and XMSS. Is=0A=
> > anyone already working on X.509 or PKCS#7 integration?=0A=
>=0A=
> PKCS#7 has a lot of implementation hazards and isn't very suitable for=0A=
> use in security-critical applications.  PKCS#7 vulnerabilities regularly=
=0A=
> go by on the mailing list.  So this request isn't off to a great start.=
=0A=
>=0A=
> But in any case the first step would be actually implementing these=0A=
> algorithms.  There is nothing to "integrate" into PKCS#7 until they are=
=0A=
> implemented.  (And they cannot be supported in random hardware drivers=0A=
> unless there is a software implementation too.)=0A=
>=0A=
> However, just to put this in context, someone sends a request for a new=
=0A=
> crypto algorithm to the kernel community about once a week.  Just last=0A=
> week was SM2, as well as ML-KEM and several different ML-KEM hybrids;=0A=
> the week before was ARIA; last month was AEGIS-128X4.=0A=
>=0A=
> The kernel community is already drowning in technical debt from the huge=
=0A=
> number of random crypto algorithms supported and legacy drivers.  I'm=0A=
> having to spend time cleaning up obsolete code for ARC4, DES, Blowfish,=
=0A=
> FCrypt, PCBC, etc. and broken crypto drivers from the early 2000s.=0A=
>=0A=
> So I'm afraid the bar to add new crypto algorithms is quite high, and=0A=
> most requests need to be ignored/declined/deferred.  I already added=0A=
> ML-DSA support to serve the quantum-resistant signature case, so it's=0A=
> not like there isn't a solution offered already.  There are other higher=
=0A=
> priorities at the moment, like supporting ML-KEM hybrids (which multiple=
=0A=
> users need) and fixing some of the existing implementations and APIs.=0A=
>=0A=
> If more people would help with these things (including cleaning up what=
=0A=
> is already there rather than piling onto it and then disappearing), then=
=0A=
> adding new features could be more feasible.  Otherwise it makes sense to=
=0A=
> focus our efforts on the highest priority items.=0A=
>=0A=
> - Eric=0A=
