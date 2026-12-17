Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797542695;
	b=oGiDLs+C39eLkK0gXk9hUXm9x9CoPmFivauHorituoC2cKIRJ1ljzUc71hIZBFtPUjvF
	 mYzm1Xw575ehwp4kw0kToda8nBxBZQUlt+AN0f1iOaUpdaX30DXCEoynTzaFDKkd5ewkj
	 F7FQ49qDcRu7Highy4HI/qO2Tbzj0OdssNb2nYZpHmExBE9mH7kT2qqh03j2ysaESgMnV
	 HqjIlixLTdIS7FyvLG/EZSAE9ZwCbo5Jmgl2RWvGIuc4BOvHs+Gt7XUPo448/121uOzf2
	 D4hra/apwwCnM+32vnybSXm41UA/jGHk3lw7cb8TVSHOBevx/IGjX4cI9yna7R8nOuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542695;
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
	bh=1+b8PUsMX4l0PKPH3DCD/UtghrSdqPWvCP+In8sl5L8=;
	b=tvB8UxX6WsCpwrc4RiQovrwIBg7KTNbQMmSLqby6pDjWDkxkinzh/omHDgOgiBtaXYRI
	 39UCZfhAc5BpDfSg96/A81+jAadsgB8IAgteJ+IpqVrZ/fWTSCwc9lGQFCdUoJ+TEXMKl
	 WBXyVmQ+pdYQF47Fp6zRxCHriyslNphGOYpIS4/podiUEIPvvPDJlToDWXj/AmK1lWi96
	 KX5BBFd8E3uAle1eGoLR/CUU4yKH5Ly5YK/WnoySndy3ESXawBmM8U6HUTZAaSTDhiGeY
	 y0vD661ZIKfyTlXilLZrzhlNWgFvfNsA4a6dM/FMpILDspVUT3lMuh3Bo6dciR53LCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rambus.com;
	spf=fail smtp.mailfrom=rambus.com;
	dkim=pass header.d=rambus.com header.i=@rambus.com header.a=rsa-sha256 header.s=selector1 header.b=CU3HHlnX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.108
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020108.outbound.protection.outlook.com [40.93.198.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415B6606A337;
	Thu, 17 Dec 2026 21:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415B6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rambus.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=rambus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rambus.com header.i=@rambus.com header.a=rsa-sha256 header.s=selector1 header.b=CU3HHlnX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aaJVWOlIib6kC1W+ra8AozLCB50nIVG1w13wSKa2FEeQfs453Fvs6oTn1ChI851GJnEoNq7LqA48fjBQ7f9XEwd2Q9IC2ZNtgvO/7+cI2nvgV9fRlgK7dl38MPa0+S3BG+cUMDIMnHBR/zPaDN7+BqF2Ubv77oDzNLItw553ZMaYRA0YnanwWVrKOMuRBEnoTsU1ipYzhmnYeTchfeUF3l19spMnhMsAo1wuNE22XsIvLpC/OohzpvQY8Iq2KnqBF9LdRsTw3MPho4t9xahRkP/KMhjjx16UxT347eFaQWLx6Dxm8ARpbJaxNrD8yhmHTDz6Igc59OKMjHj+jWFjng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1+b8PUsMX4l0PKPH3DCD/UtghrSdqPWvCP+In8sl5L8=;
 b=b/2aVoIq2yAhPrd3Al6Akawd+byUgcdwaRevmUrc93ky4HovHOMg/wdLodqmLJlrIG4AdF1Px2BEYTtaFXGw9tcfKrCY1oA9s/qnOymuONxdBew9/S5oT7aah4j4I3zb1fy75cw2nfeF1EoGg/mzyP5CmoEMYO/7mbCqCqL/O1EH7rnKcc4L7YS75eyDd5Rks/wLb35mZ1STWVIzn0DS8bBvQLCetncapyEAlsgiHmLbuFyEYhPGl1v9hwqP7djnBKanU3/qiZcaoRUWFeVZeaTbTF7BNJOc105E1lwltvDQLrlCSFjDpyUj5f7vTk0RIscgSSfea9YHqlfRy8QFGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rambus.com; dmarc=pass action=none header.from=rambus.com;
 dkim=pass header.d=rambus.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambus.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1+b8PUsMX4l0PKPH3DCD/UtghrSdqPWvCP+In8sl5L8=;
 b=CU3HHlnXIMvcKiJxPqM28KIbfNjW6PWe2NnfjtSamrA56xufEMlG8wcMNpO/VmQzHQ0AmfSKyiis9w8SWCgBpNMmFEVZyDjoIhOZc+ZW19yQCNuRi4/3jAwG6mUbxM/NxyICEWj7Id+oA7oNTw+D381tA4+Y4JJna4YjVWaSs2nDnKP1WeSXsKdJu0Or5Z3YJqk/F2oPUMr8Zp33j1hw3Q6VEJStR7e21bX0F+R4E5OOdmyGDeCxkBKj5I+toJQ6XT2d3f+HDwpRdQnzRkz5xnBE2d6W5DIp0ZeIXXH4XmBZnj4M31KCqeUFV/dso6eysGdMnPd3fFz2pCyBkwQYdw==
Received: from CO6PR04MB8347.namprd04.prod.outlook.com (2603:10b6:303:136::22)
 by CH9PR04MB10094.namprd04.prod.outlook.com (2603:10b6:610:345::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 21:24:50 +0000
Received: from CO6PR04MB8347.namprd04.prod.outlook.com
 ([fe80::b435:8025:e6cc:5233]) by CO6PR04MB8347.namprd04.prod.outlook.com
 ([fe80::b435:8025:e6cc:5233%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 21:24:50 +0000
From: "Ousherovitch, Alex" <aousherovitch@rambus.com>
To: Eric Biggers <ebiggers@kernel.org>
CC: "Krishnamoorthy, Saravanakrishnan" <skrishnamoorthy@rambus.com>,
	"Wittenauer, Joel" <Joel.Wittenauer@cryptography.com>, "Nguyen, Thi"
	<thin@rambus.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David S.
 Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan
 Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, "linux-crypto@vger.kernel.org"
	<linux-crypto@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: RE: [PATCH v10 0/5] crypto: cmh - add Rambus CryptoManager Hub core
 driver and AES
Thread-Topic: [PATCH v10 0/5] crypto: cmh - add Rambus CryptoManager Hub core
 driver and AES
Thread-Index: AQHdgePxFnj54r095EGt/Z0e4bZEm7daLGEAgARIkFA=
Date: Thu, 17 Dec 2026 21:24:50 +0000
Message-ID:
 <CO6PR04MB83470DD7BC01B15711EDBEE2D75D2@CO6PR04MB8347.namprd04.prod.outlook.com>
References: <20261201-cmh-b4-a-v10-v10-0-400aeae79195@rambus.com>
 <20261213002248.GC114276@quark>
In-Reply-To: <20261213002248.GC114276@quark>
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
x-ms-traffictypediagnostic: CO6PR04MB8347:EE_|CH9PR04MB10094:EE_
x-ms-office365-filtering-correlation-id: 3664512a-23c6-4371-12a7-08df5c842f00
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|56012099006|4143699003|11063799006|6133799003|38070700021|18002099003|22082099003|261021121427099003|261102123227099003|261021123027099003|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 /e5T5HUKNwWC+2piDBwrOGw9MjHimrfs+QyPVMJ7/UoCH+aIhOzczexh1JF/mdqh9e6dpX3QdGdZakZdmjB3H+JJeQhxQbeui6bEjudqmkPMa/3fgomwuxhUkHyqpnUc0rzRPwIV4t70Nn6wEExPkowXqYafef111ytZlR03DsL+D1dzQl21VbtERzmo64yzJ65tMoMbOLTDfGjPDh64/jECrNjY2xA2tjI8mMa9GCnjkEq0BDbRkt7PXbQuQI/O/QY3f0ZtX8/RpU/ro+zSslEF7x4aBCCLlLT24MUgsOW+3N8E6IFfSSUZXOhF3SAUgsphTJZiJXD6oFrRG+PZnnv7GEcXP8HnDr+h6xlsqdTn2mdyQnwsxU8xTmkXZqItP5JoWHzOVTQScgodnz7OkGPdhVPmssDXDLsNSisAWARwyRqKEuat3ANkDjmu2AMy5mLDPb6kPV23aVnneD1aa28ODfhx6ff1PH4FA9V/+CFgvNF13RDDPM/sPJOa2bg0lfNWqfm5pL1TWXEO0iQ4IXdmBkinWxY0q9UirEv7jv1gIKh0PyBm4cN/hZhdbfeAmSLTbK9saY57LgeaEhKVa7pHmi2jMpxQAMgrNHzZJjoIydehrJGUv882W5KsVZWk3Wqo144uhAQvkz7wxWKi9GvJlSMgBtl3ZZsEXoHzXBhxoF4S2nNoJ9cxNFP52awyCb++3lKL90BSbVFmRIXvYbbDxEjsHRxWIocVnP9GNhE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO6PR04MB8347.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(38070700021)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?IujrTCgai0TP8WgmcDc5qTFQoTs2/zI5u2avZCgf+rLaON0xrsXEG3bz0xgt?=
 =?us-ascii?Q?wBKH6jp1hOJsmzAwZ2pnobW9CWa2LDmGad091+0u/Bk4Zeu2F1kW326nvNYI?=
 =?us-ascii?Q?6TELHca8TiWwyxzIt3GLpzrBxxkxNeDq9DBDkejdhWGALXLmGOX5jQs50FLA?=
 =?us-ascii?Q?HEN7uGPdE0WOSCvVmxrE84GNF5fjkPQgLTQ7WkpEHiQuSXM03w4VqzkuXjm5?=
 =?us-ascii?Q?0yZ/qla+8z/Y3fLhU6ooukZ9Mfw4cHNIc2qGMJ9tLzi9MZSxzftbFY1RqvHA?=
 =?us-ascii?Q?vfHUDf7syNWeh+oeDsDrdPAEVbdxv/pBXfMeyI7yipti/fXSC44FReeOiV8b?=
 =?us-ascii?Q?A0wvn1MgK5bKSnrYWwjGq3h5o+DCnw23QMLdqvOLfE50aN3rgHni76LvrjVi?=
 =?us-ascii?Q?7h6B+IV3luldBUF3lAdZsfz+0w/ZfoV43HqTjGgr3Y4XqWnQPqdNPWCjYV+m?=
 =?us-ascii?Q?vxMBp9cljcjmLYY/13jcdYgpSntLqTdfbdwEFmo09+DIfNByN11szq6z2O6B?=
 =?us-ascii?Q?cCQbty2XjVf4gjaeH2d9GmtgXU3RVOTjSs+pT3z8kJ7vAvMgrnUsKk4zhmQr?=
 =?us-ascii?Q?ap3uXfoFwVn2W3qF8Zzr9ycYYJUMbqH12vQ3PYOma3vFAD1qtX6Hb00By5fK?=
 =?us-ascii?Q?IIzmN9XxPo2P1/yOxZIBh6Z7GAvhUDC0amaT3xQLmgiEc5WsM9G4I7AsX3YV?=
 =?us-ascii?Q?A9lQMMWseJ29OOr4PgS8eFlawxlWFbEWpWjztzrlgbcEE/1CC2YrH3Q2+3kl?=
 =?us-ascii?Q?HSsu6IDnERpP7khSviNlp7W5+86Lzo8AH0yKwy4bMmi2KmcDpWKV5XxtZcaW?=
 =?us-ascii?Q?DL6kJzR7y6pCjeOyZZNsJUoApqPlyyVWNK1u1C9sN1Z+uaqJ+gomHd3JYg+r?=
 =?us-ascii?Q?CJzcYW6Sbjap/yBOOhvdN8pPCSi2PPmoXmUDBEPrOFXiTzrmhZaeolmaCIsF?=
 =?us-ascii?Q?VOTzW4+2KrMRbEI8uAO5jqN4oTSAjt5Bjc4JT9XPfHA3yowPKyAejLsf1Bpk?=
 =?us-ascii?Q?CpP09jHbhlHB5qG1rDplmaGGp7GO5QZPZXAOViApv9y8cwnzNMH+n/vNf9bZ?=
 =?us-ascii?Q?yLYYrZHK3IwMNmljwlCdbMtACGG45NjCs1hZE+jCiy99S0Kg6kV0H6gpM6Gl?=
 =?us-ascii?Q?VJaGHD+T/UNBDlrPKSqpKhx5dwDyQFHeJO7O9Ea/XbgYtRuhne2cCX+LBPTA?=
 =?us-ascii?Q?annyjOH6CuAiBgEDjKRlTNfNBMPwd5Q5jQtyMBqafDcWEZVvFbQghrUGSCc2?=
 =?us-ascii?Q?zvOivDrveHsEu/u77f3/uAiAtsgZJeRMxHqwUXKxOEISQRtfg2vsmUa56lRp?=
 =?us-ascii?Q?Q7g9cMeGKDr0vQxEfHspDjVMeT6XQyV4Z/dImnKWg4bS4kb4xFPmAKhdC85i?=
 =?us-ascii?Q?3nSiJepr5EXcSUhuZVbcUXgb5GQk1CVumvdh1dr6O3eDPVCn/cXdJB1SP1PY?=
 =?us-ascii?Q?2BagCMAnDxk9gnFd/9ITAljbEyWTNQnKCc8AdolLWobG+uTb5TOESVrEQmyD?=
 =?us-ascii?Q?dh+MDpfEdE6ZO5EnV7vkfwanxLY+R9xQOUPUaub8M6DAhlVcmEC9NA486bIz?=
 =?us-ascii?Q?E7CByS0P/mswlj7H1nuyWaFMfVXPja9rTxCg8YZvPPwSdqik4TLJqUZHc6bT?=
 =?us-ascii?Q?6hNsr1DMld/6Qjjf0Y+icD//uRnukoa+tbSVPYfvHWwxNw0FSYNTUTcvBorn?=
 =?us-ascii?Q?MwxVtFpkHtv7uhUT6chI7aa3wDne4CGj2ETmHS5dENqnSz9jjVfMQev+FXI+?=
 =?us-ascii?Q?iAmJeTF9gQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3664512a-23c6-4371-12a7-08df5c842f00
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 21:24:50.3656
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bd0ba799-c2b9-413c-9c56-5d1731c4827c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lpnpECYeMPECLp1a61dkT/CsaINn6PWY7Gdpk2dJEdFV5WKKOt6LJRCee8ZnxgIGPTuYa4sSOS3yGYesMXnVBPu7gBDRsd/LUs0pTCqjXsQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR04MB10094

On Sat, Dec 12, 2026 at 04:22:48PM -0800, Eric Biggers wrote:
> Is there any evidence showing this is actually useful, compared to just
> using the existing well-tested and supported CPU-based crypto code?
>
> In almost every other case, offloading the kernel's symmetric crypto
> operations via drivers/crypto/ has been shown to not be worthwhile.

Thank you for the detailed review.

CMH is a hardware security IP block: its crypto cores implement
side-channel (DPA) and fault-injection countermeasures that the CPU
implementations do not provide.  The driver lets in-kernel users run
their operations on those cores, with that protection.

> Most in-kernel users of symmetric crypto do not use or support this
> obsolete style of offload at all

Kernel TLS, IPsec and MACsec accept asynchronous implementations, so
they can use the driver.

> Is there any demand for this patchset from actual users, along with
> benchmarking of it vs. the pre-existing code in a real use case?

CMH is licensed as a security IP block.  A silicon manufacturer is
integrating it into an SoC, planned for launch in Q1 2027; we will
share the details when they are public.

> Note that at least one of the claimed use cases (dm-crypt) does not
> actually work with this driver, so that must not have been tested.
> Earlier versions of this patchset also falsely claimed fscrypt as a
> user

Both mentions were an honest mistake, and they have been removed.

> Some of the proposed algorithms like "ecb(aes)" and "xts(aes)" are
> effectively dead code.

Agreed; the next version drops them.

> Two other users, SMB3 and Ceph, that could
> theoretically use this driver via "gcm(aes)" can pass messages > 1 MiB,
> which this driver actually fails to handle correctly

The next version handles them: requests the hardware path does not
take, including those over its size limit, run on a software fallback,
as Herbert asked on v10.

> The driver also has a lot of overhead, such as excessive memory
> allocations which can fail, global spinlocks, and global kthreads

A request whose buffers cannot be allocated now runs on the software
fallback rather than failing.  The driver copies requests into buffers
it owns because the device has no DMA-stop primitive; after a failed
recovery the driver must be able to keep every buffer the device may
still access.

> There's also an idle 200ms watchdog timer

Fixed: the watchdog now runs only while a request is on the device or
a mailbox is recovering.

> There are a lot of indications that this was never tested with *any*
> actual in-kernel user, besides maybe the crypto test suite.

We now test the driver under kernel TLS and IPsec and check that their
requests reach the device.  The tests pass on QEMU (riscv64 and arm64)
and on an FPGA with the CMH IP.

> There's also been no indication that this driver would work on any
> upstream SoC -- which is a requirement for upstreaming too.

CMH is being integrated into an SoC by a large semiconductor
manufacturer; the SoC is not public yet.  Meanwhile we test the driver
on QEMU, with a model of the CMH, and on an FPGA with the CMH IP.

> This hardware may be useful in other contexts (e.g., firmware, secure
> boot, or hardware-isolated key storage), but that does not mean it is
> useful to expose it through the Linux kernel crypto API.

The side-channel and fault-injection protection applies to the
operation itself, so the crypto API is where an in-kernel user can
benefit from it.

Thanks,
Alex

