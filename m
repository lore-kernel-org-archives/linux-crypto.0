Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.160.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797016332;
	b=qG9aGH2LoOgUkPwpAh1ba7q+TnfjY6CexYJi04xUtSbzvC0uTJ5s6AJA4Ux2R+YYc+Xx
	 Lh0ABtQn0i711awcrjlnJMgJVDOuPbxhUeskfxFzPze4NLWaV/wP5fcC0shM33DhlITxO
	 Ger+1AYp4LnmI8kT9Ud3BlItUGqsRrIg8oJP1TfAZsoy+X0J414TMYeKt2jRnGnUSWz9q
	 G+rPRBvAMvU59P7t7dapaj3zbl3lMbZnbO1OOYLtS960aHAjU9NWE3rvdIaor8rdBmvUe
	 3dNlwMgKvrsEt5FY2fWBTpIoSCeIZ7tu39JUr8RfHbBeQosQnmPMVtpubs6E6C/haMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016332;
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
	bh=nsPm1b7sPbbpZbyN2KU1nxjK3HWQcGx+V4BOmR1+kL0=;
	b=DcJ/h7U42fxqkESZU97sLwU9znO9AtFV57k+6WLwscQ5hgMXRFOoKnu+x8FDOB+qlMXK
	 oG+YtPLX2QMlU/AUXIy5KQxoegAYCxnRhw0tSs5Fe8rvZkizptqk9ICtlRw6mVAyb1qKX
	 WF7jSTTzy/8lc0IK4SNG9HoDaw24DV45gICRqPmwtIxo6AmJt8m0Uzh8iEo0Ty8i7iz7D
	 v7S1ThB+vgaNOSIgZfbH/V5KsOaVR0bnp2I6T9En3+k/FVYo0VgfEWKmLB7Tu2GbesMql
	 qgfQYuKOLeq2g0Fk0eOJaXtsxPPUHZNGBjSvmWM0yS/y3xPqYXlRIgGzg/nmT5tovcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exaion.com;
	spf=pass smtp.mailfrom=exaion.com;
	dkim=pass header.d=exaion.com header.i=@exaion.com header.a=rsa-sha256 header.s=selector1 header.b=ImxEfsjW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.160.74
Received: from PAUP264CU001.outbound.protection.outlook.com (mail-francecentralazon11021074.outbound.protection.outlook.com [40.107.160.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FA7606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 19:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19FA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=exaion.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exaion.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=exaion.com header.i=@exaion.com header.a=rsa-sha256 header.s=selector1 header.b=ImxEfsjW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WigYOdaK1Utx7oJtB7QjvB2rF3a0MBptGtQ4WaAg2BPJUIjEQRyauv8QoclBBtC2vCwtPRPUkIXOottZ6qCEXuwaHl2eVDHNtQTtpK/DaGBWQTmorxViBGuE8qXzjRhdzwV+CrAw2wlZsGMHbPO4WU5eWb5Tmw/sgZtJMDLQF4EajDjzUNm0efgXF3Y8yLFmdeMHYyqG9yeYb4Vh/mulZfvr3DQYj0N4/SQqgwW/7vO3A3p/jIY3ozErS1CIDe5hHK39NLvs6Cl4tqOGFdSXSa+Lp1em+d+hyiedKQ0+Zsdn1coGtFKYI9ddOdmgJQOx+vXbcIrH4NPBDvuQe5pl6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nsPm1b7sPbbpZbyN2KU1nxjK3HWQcGx+V4BOmR1+kL0=;
 b=Bd169XxcC2ALyIj/x53BvHsjkr8MiJL5tRGSIIE5LHigVqhJel4O8swlpWxxr440gW1+BjqFYQZXor8OQFVle+YZqDTzI7PsyVEaFIe7WQtnM06j92iLR9T0xh63QPgqjv/sAa4g20df8lR6ix0CWhb/324oYf+RCr2iqkJVHxbj6xmBFtQMGHuxPi2xd9IfpLj5T3ySzsGjsmW4aWLNMISSDU3T/7B0Hl7VlFY6VO2OhqC4v/CiYj5xz62SFWrOWJUxiJkftKMs07PO5pbE60gA4N+swF3Kplc2a0j4pHMOf6m5rwbIokxXf6v9idnsWLgZnUqsO35agcuApTUBHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=exaion.com; dmarc=pass action=none header.from=exaion.com;
 dkim=pass header.d=exaion.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=exaion.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nsPm1b7sPbbpZbyN2KU1nxjK3HWQcGx+V4BOmR1+kL0=;
 b=ImxEfsjWbdIg1WMz9NC4Ixfwxjg5QIMpfT5JWa+1YHJSubpuovODizS9voJFHC6nTZMvkAI3zChQx2xs3ZnFD61bgeogm243EAnxXet6mHHi6OOHqa8UnTaOuZbnhyloS42kc50WzyckFU+51HXt5Sj/9iDw/DBBd+mSiYWMxhapNQqEvtS/EE63U+9AUbLKjjCmwuY3sh8XuJ/T6ists9eeHJ5jH/ENqCEqKSRohrva6ABTwl3BDO+LtBO5wLUSxuh8bdUOEPUK9LtsRClK7EP4u2oEyKN8p4GtAQ5FwicgADzEl+a5+lmc3Ndl7AYSiHLrehJjcPPgtRk+p4AbQA==
Received: from MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:5::16) by
 MR0P264MB7245.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:a5::22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Fri, 11 Dec 2026 19:12:08 +0000
Received: from MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM
 ([fe80::f988:149:3a18:b5c9]) by MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM
 ([fe80::f988:149:3a18:b5c9%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:12:08 +0000
From: Josselin MOUETTE <josselin.mouette@exaion.com>
To: Mario Limonciello <mario.limonciello@amd.com>, Tom Lendacky
	<thomas.lendacky@amd.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
CC: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
Subject: Re: [PATCH] crypto: ccp - Continue PSP init when the HSTI query fails
Thread-Topic: [PATCH] crypto: ccp - Continue PSP init when the HSTI query
 fails
Thread-Index: AQHdiaFYtKAeBGKlLkuPUgfTt9kDj7dYL8yAgAAD+IA=
Date: Fri, 11 Dec 2026 19:12:08 +0000
Message-ID: <39f3de4b8a81536b3dd0e785556055d42408190f.camel@exaion.com>
References: <388faa0301678e490570cf7deadba92a1fc50364.camel@exaion.com>
	 <fb1fc7b8-7f28-4b3c-9d6a-a8eefe9c699b@amd.com>
In-Reply-To: <fb1fc7b8-7f28-4b3c-9d6a-a8eefe9c699b@amd.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=exaion.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MR1P264MB1764:EE_|MR0P264MB7245:EE_
x-ms-office365-filtering-correlation-id: d09238a7-3a14-4f6b-dcc4-08df57baa6e6
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|38070700021|55112099003|261022075727099003|261022105027099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|18002099003|4143699003|6133799003|22082099003|10067099003;
x-microsoft-antispam-message-info:
 pMtX/uwT04gdssnrLG8oImgTCUR0JYdBNZw2UnpZQ9qgNO0NDL7ilSo9Wrd417+QJvQ/pBqPu0m14RF4GtKgrJMcj1GgX0dAobcYvQrFxDTgq2cngjFn7mchc4nfbHjWQxFRfy1dyCf6v78sJ1B5dwpM9KzPwAIdl308eXJaV2oGqPhH1kag4cmv7489R7zGLuX4tjyEXr4eDzTCIgyLXUIuKR2CONsenkLieRUGo4Y3/ABtF7pT9WWFrYNgf395IP2qpOTKayy4eNeq0mCvSen7l6hiEb9o/4xj+R4i3GGrx1eeXOq+KXNDU2sVlvahg4bxci4oyJBV8JZJy3ljC3xt2TMWkFfMEAl74rmKyZ/Ot9TmEHJ0rXjnMpL1dX8Xt1v++TCVyAOjQqDxejqLPPgBhL2EQA8hMxIScIheI8yMfG10OHuiK9lSJVFklvOY35g0KXPHnkqIYLhIc34OmBRTShNQjwJa1RF0yjLWufh+eg/6awGPB1V5BYoX0e+ItRvVCJqj9e5MZgX49P0BsDmyCoLeiJH4S7w5bhNiaVYBDFllJ5rJnIG/xYB180LlrWyTjBNnky9ba51MeYZPB1Xqd7WNYj/TuUjOdstUTZ57rv6hNC/HMZ2JFfY11HL2xf87rlqnUhsFEIF3kTGiOKQOgu4kViDqfwj4NRmRzBC3nRpVTw9RinenEkkRfEEws0Xm26mVIi0YzCxmgupQFGZ90LXuAbB0/WZgdY06rKs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MR1P264MB1764.FRAP264.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(38070700021)(55112099003)(261022075727099003)(261022105027099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(4143699003)(6133799003)(22082099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TTlha2JLNWVoMGdIam04bjZXbTZxSjBEc3lNcVV6bzJhLzVKTXNvTkVidTVk?=
 =?utf-8?B?cWFnRG4vTlJnR1ZUT1ZVakhoWXBVeWphUWhiNmFZMjZnT282Z2V5aTRML0Zq?=
 =?utf-8?B?TERlemFyd0hZbkl5dXZ3T3p4WXZiazZKb1J1eXFTUGk2bEhJUHBPZnRCRUdv?=
 =?utf-8?B?Rk1XRmovbjVZZ1A0YzdsZTYrNjRUUW9Xa3RveHl6c3lPM0p3VFkzN2ZsR3RC?=
 =?utf-8?B?ME1kdWY3VEREdXlIejNnWElyNnFxazZzMlJTczRIdDJDMHNCNGdRVGZBR3kw?=
 =?utf-8?B?MitrdHZCSlhQN3I3ZU5PVS9ENjB4anB3TnpBSXptVkFnN1o0NHkyY1l0dDNR?=
 =?utf-8?B?eFFCeFVYdnlIR2NzbG1hRUplQllmenhVbGdFZ0g4V0l3VDJReTY4VmVTRFZh?=
 =?utf-8?B?c2U3QWdmejZlemFqMWdZWVZOQktLQjIrcENyNmlrdllBQ3hVd3Q2b2RUVGMz?=
 =?utf-8?B?Qm95bGZXM1pIMWF0S3NSVWFDb2h4N2djTHZEMXR5Mi82L0o3U1VBZ25Temts?=
 =?utf-8?B?SEZvSG1wZjBHTzRxdWU5OStTZzY2czFyUnRFQ0NvSWczZkZWZDZabVpoeEFB?=
 =?utf-8?B?bE1pYWhvTFEvdG5aOUordmp2T25CWHg5b092enhnUG5hVUI4UDhEK0kyVGNQ?=
 =?utf-8?B?SCsxbUpFZHJIVmlnRnB2VEhZRyt0dWo5WkR6WkhZaVpRNlhEZkNCQ3JOR2Vk?=
 =?utf-8?B?VmFOaVo3Nk81anBFUXVlVUw3RWRLQWoyTGNWb2dWTy9sOVJsVkhsYlZIZlhK?=
 =?utf-8?B?MExHc2VPYVM5OFlHUzh5N2JVNDFVOHV0ZWdKRjg0Nm9Mei9QSVoydFByeUhm?=
 =?utf-8?B?Rkd2cTZwL2NLc2JaYjlrbG8ra2Qvb3pLRDEyVTA3OGU1akxZMHZ3Y0p0b2dB?=
 =?utf-8?B?cjc0b09QQ2pOSndlZ0I2clZaeXVpd01rUW9LVEk5U3dpRGlFUGR1QTkxUzU3?=
 =?utf-8?B?TXB2ZXQ2L1ZGSGE5WEltemVPejBYWnphMDBHNlRmQkRVTlc2Vi9rQ2N3emZB?=
 =?utf-8?B?UVhjSjJ1MGdBeGVxZGozZzlzS1NCWEVleUt5T2FOdGk1b3pBT2FldjRZeGhj?=
 =?utf-8?B?RTc3K3ZKT1VVZFVIdlZMRnl6SVRucEJRVklRN0VsTno4OXQrTGZHUXkzM0Ja?=
 =?utf-8?B?MURjVEovM2Joa1dLUTU1NkRCTTZjWnRiVDJ1VWFZNWxQN2xQd0N3V1gweE0z?=
 =?utf-8?B?Wm1iWDY3cm9hemNPam53ek1Lck0xMTdTcXJveUNoZTVKeGw1Ump2UHRMdyth?=
 =?utf-8?B?cmsxNHdvQlhJa0V5MytrNFp6YmFPeG0vSjR6d0ZnSWFOaEhnbWZxczFuY0Ev?=
 =?utf-8?B?bEJRcmwxMDhmRXB4TCtQU2ptLzI2WmpoaGE0NjJjOUpxN09NVWNmeHJLcEta?=
 =?utf-8?B?ZHVRTUZqbVJkVWk1UUtKS1k4bUNERDc1Tmlva2pqQkhIeXBJM2REVDF3ejM0?=
 =?utf-8?B?QlcyakNaVTV6RHhZL0dCS0Y1NXkrd2RSdG9sNndFbGpWNk1GNkY4N0J3YmtE?=
 =?utf-8?B?TXN1UFJBZUNTM3JiQkx2RmI0N0xXQ0QxZUhPY3I2SEplYnRvaUYyckRsWGls?=
 =?utf-8?B?SGYyVnN2SStGVlhNa0JZbGVWU0d0VGlvVm1CcFBIZlgrSjMvQ0lvRnpoRmVj?=
 =?utf-8?B?SkdoRkRsWFlPM0FWZmRGSlIvZlZ4ZlNpZnB1MTJpZ2VPWG0wQmV0dGJFTVNO?=
 =?utf-8?B?dUVjQ05Dam0zd25oKzN3VTVxU2FobHVhVEFNVEtkNmpHa29iMi9rMUZOeHAx?=
 =?utf-8?B?ZUNPRlNsaXNwamM4SWVWbS9BL0ZNWkRZZlR4S2wrZnZSclhQNWJnWEdHMk5w?=
 =?utf-8?B?bHBzeG82UXJ2bTFVdHNqUXBjdGx4NXlxNlBLRlhTOXJuWTBpZjNmbTFLdGlM?=
 =?utf-8?B?SWtYQlNHZGNaWXQxNytRcm5HWVlHQ212T2Y0Vk10dGpSdjc2WDFsRGR1NEFS?=
 =?utf-8?B?bEM3ZEg3bjcvYkM2RDF3UG9DdHJWREV3eWlRS0dySFBqa2VVamZsNDZPRFkw?=
 =?utf-8?B?WkoyNkZNMVJ1NmFOZjJweHFrVWdySmdhZWxzU0pFblRwK1RkbmJ1eGFuY2dN?=
 =?utf-8?B?bHYvdTRzWit0UUtXemd4cW00RllVTG80NS9WOXc4QkM0VFVrUzRYK3dMalBN?=
 =?utf-8?B?UXE0dGRCY29DTHdzSWVlR1oxYTdjUDM1RHBLeVNEWGpWRnUyd1RnUkVSOWp1?=
 =?utf-8?B?aDJ1R1dBb0pVWHhEMXZxckZGSEdFL2R1R0pNWVRXN1pPdUlhSnR5aHRBYmJl?=
 =?utf-8?B?bFpWVk9lWnU3VXc5UjJWQmZPblRsKzZwbXlLSU43ZmtJczg2cUZwb1Zkbmdk?=
 =?utf-8?B?WWtYcDE1VlVGL1l6Y0JPWlJhQmw5RUV3QXVPTXNJYllaYW1waVB2UT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <FEBBCF342A64D745B2A5C11422B0D536@FRAP264.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d09238a7-3a14-4f6b-dcc4-08df57baa6e6
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 19:12:08.5108
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 87b11aa5-cb7c-4f01-9139-7344888cd688
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JuGhLnqN6iKjAQXUlzfsU7w9gb8/crbsBsRASAWd66RC2i+HFfqxAoNbgfo/UGqgqtNi1z0sxBfl6sVdVlPP+5AlCp6Nell0/NeHJMa2yT0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MR0P264MB7245

TGUgdmVuZHJlZGkgMTEgZMOpY2VtYnJlIDIwMjYgw6AgMTI6NTcgLTA2MDAsIE1hcmlvIExpbW9u
Y2llbGxvIGEgw6ljcml0wqA6Cj4gCj4gQ2FuIHlvdSBwbGVhc2Ugc2hhcmUgc29tZSBtb3JlIGlu
Zm9ybWF0aW9uIGFib3V0IHdoYXQgc3lzdGVtIHRoaXMgCj4gcmVxdWVzdCB3YXMgZmFpbGluZz8K
CkNlcnRhaW5seS4KClRoaXMgaXMgYSBHaWdhYnl0ZSBHMjkyLVoyMC0wMCByZXYuIDAxMDAKQ1BV
OiBBTUQgRVBZQyA3NDAyUCAyNC1Db3JlIFByb2Nlc3NvcgoKU0VWIHVzZWQgdG8gd29yayB3aXRo
IExpbnV4IDYuMS54LCBhbmQgdGhlIHVwZ3JhZGUgdG8gNi4xMi4xMjEgc3RhcnRlZAp0byBleGhp
Yml0IGZhaWx1cmVzLgoKSGVyZeKAmXMgYSBsb2cgd2l0aCBkZWJ1Z2dpbmcgZW5hYmxlZDoKCmNj
cCAwMDAwOjQ3OjAwLjE6IG5vIGNvbW1hbmQgcXVldWVzIGF2YWlsYWJsZQpzeXNmczogY2Fubm90
IGNyZWF0ZSBkdXBsaWNhdGUgZmlsZW5hbWUgJy9kZXZpY2VzL3ZpcnR1YWwvbWlzYy9zZXYnCkNQ
VTogNiBVSUQ6IDAgUElEOiAxMjEyMDIgQ29tbTogbW9kcHJvYmUgTm90IHRhaW50ZWQgNi4xMi4x
MjErZGViMTMtYW1kNjQgIzEgIERlYmlhbiA2LjEyLjEyMS0xCkhhcmR3YXJlIG5hbWU6IEdJR0FC
WVRFIEcyOTItWjIwLTAwL01aMjItRzIwLTAwLCBCSU9TIFIyMyAwOS8wNi8yMDIxCkNhbGwgVHJh
Y2U6CiA8VEFTSz4KIGR1bXBfc3RhY2tfbHZsKzB4NWQvMHg4MAogc3lzZnNfd2Fybl9kdXAuY29s
ZCsweDE3LzB4MjMKIHN5c2ZzX2NyZWF0ZV9kaXJfbnMrMHhjZS8weGUwCiBrb2JqZWN0X2FkZF9p
bnRlcm5hbCsweGJhLzB4MjUwCiBrb2JqZWN0X2FkZCsweDk2LzB4YzAKID8gZ2V0X2RldmljZV9w
YXJlbnQrMHhkZS8weDFlMAogZGV2aWNlX2FkZCsweGUyLzB4ODkwCiBkZXZpY2VfY3JlYXRlX2dy
b3Vwc192YXJncysweGNlLzB4ZjAKIGRldmljZV9jcmVhdGVfd2l0aF9ncm91cHMrMHg0OS8weDcw
CiBtaXNjX3JlZ2lzdGVyKzB4MTc4LzB4MjAwCiBzZXZfZGV2X2luaXQrMHgxOWQvMHgyMTAgW2Nj
cF0KIHBzcF9kZXZfaW5pdCsweDEyNi8weDI3MCBbY2NwXQogc3BfaW5pdCsweDg3LzB4YTAgW2Nj
cF0KIHNwX3BjaV9wcm9iZSsweDE4YS8weDFmMCBbY2NwXQogbG9jYWxfcGNpX3Byb2JlKzB4NDUv
MHg5MAogcGNpX2RldmljZV9wcm9iZSsweDI1Yi8weDI5MAogcmVhbGx5X3Byb2JlKzB4ZGUvMHgz
NDAKID8gcG1fcnVudGltZV9iYXJyaWVyKzB4NTQvMHg5MAogPyBfX3BmeF9fX2RyaXZlcl9hdHRh
Y2grMHgxMC8weDEwCiBfX2RyaXZlcl9wcm9iZV9kZXZpY2UrMHg4NC8weDE0MAogZHJpdmVyX3By
b2JlX2RldmljZSsweDFmLzB4YTAKIF9fZHJpdmVyX2F0dGFjaCsweGJjLzB4MWQwCiBidXNfZm9y
X2VhY2hfZGV2KzB4OGYvMHhlMAogYnVzX2FkZF9kcml2ZXIrMHgxMTIvMHgxZjAKIGRyaXZlcl9y
ZWdpc3RlcisweDcyLzB4ZDAKIHNwX21vZF9pbml0KzB4MWEvMHhmZjAgW2NjcF0KID8gX19wZnhf
c3BfbW9kX2luaXQrMHgxMC8weDEwIFtjY3BdCiBkb19vbmVfaW5pdGNhbGwrMHg1Yi8weDMxMAog
ZG9faW5pdF9tb2R1bGUrMHg2MC8weDIzMAogaW5pdF9tb2R1bGVfZnJvbV9maWxlKzB4ODkvMHhl
MAogaWRlbXBvdGVudF9pbml0X21vZHVsZSsweDExZS8weDMxMAogX194NjRfc3lzX2Zpbml0X21v
ZHVsZSsweDVlLzB4YjAKIGRvX3N5c2NhbGxfNjQrMHg4Ny8weDFiMAogPyB2ZnNfcmVhZCsweDE2
NC8weDM3MAogPyB2ZnNfcmVhZCsweDE2NC8weDM3MAogPyBfX3g2NF9zeXNfcHJlYWQ2NCsweDk4
LzB4ZDAKID8gYXJjaF9leGl0X3RvX3VzZXJfbW9kZV9wcmVwYXJlLmlzcmEuMCsweDE2LzB4YTAK
ID8gc3lzY2FsbF9leGl0X3RvX3VzZXJfbW9kZSsweDM3LzB4MWIwCiA/IGRvX3N5c2NhbGxfNjQr
MHg5My8weDFiMAogPyBkb19mYXVsdCsweDMxYS8weDU1MAogPyBfX2hhbmRsZV9tbV9mYXVsdCsw
eDcwZC8weGZiMAogPyBfX2NvdW50X21lbWNnX2V2ZW50cysweDUzLzB4ZjAKID8gY291bnRfbWVt
Y2dfZXZlbnRzLmNvbnN0cHJvcC4wKzB4MWEvMHgzMAogPyBoYW5kbGVfbW1fZmF1bHQrMHgxYzAv
MHgyYzAKID8gZG9fdXNlcl9hZGRyX2ZhdWx0KzB4MzY3LzB4NjUwCiA/IGFyY2hfZXhpdF90b191
c2VyX21vZGVfcHJlcGFyZS5pc3JhLjArMHgxNi8weGEwCiBlbnRyeV9TWVNDQUxMXzY0X2FmdGVy
X2h3ZnJhbWUrMHg3Ni8weDdlClJJUDogMDAzMzoweDdmNDljZTcxYTQzOQpDb2RlOiBmZiBjMyA2
NiAyZSAwZiAxZiA4NCAwMCAwMCAwMCAwMCAwMCAwZiAxZiA0NCAwMCAwMCA0OCA4OSBmOCA0OCA4
OSBmNyA0OCA4OSBkNiA0OCA4OSBjYSA0ZCA4OSBjMiA0ZCA4OSBjOCA0YyA4YiA0YyAyNCAwOCAw
ZiAwNSA8NDg+IDNkIDAxIGYwIGZmIGZmIDczIDAxIGMzIDQ4IDhiIDBkIGE3IDY5IDBkIDAwIGY3
IGQ4IDY0IDg5IDAxIDQ4ClJTUDogMDAyYjowMDAwN2ZmZGNkOTMyMGQ4IEVGTEFHUzogMDAwMDAy
NDYgT1JJR19SQVg6IDAwMDAwMDAwMDAwMDAxMzkKUkFYOiBmZmZmZmZmZmZmZmZmZmRhIFJCWDog
MDAwMDU1NmVhMDAxNzljMCBSQ1g6IDAwMDA3ZjQ5Y2U3MWE0MzkKUkRYOiAwMDAwMDAwMDAwMDAw
MDA0IFJTSTogMDAwMDU1NmVhMDAxN2I3MCBSREk6IDAwMDAwMDAwMDAwMDAwMDMKUkJQOiAwMDAw
MDAwMDAwMDAwMDA0IFIwODogMDAwMDAwMDAwMDAwMDAwMCBSMDk6IDAwMDAwMDAwMDAwMDAwMDAK
UjEwOiAwMDAwMDAwMDAwMDAwMDAwIFIxMTogMDAwMDAwMDAwMDAwMDI0NiBSMTI6IDAwMDA1NTZl
YTAwMTdiNzAKUjEzOiAwMDAwMDAwMDAwMDQwMDAwIFIxNDogMDAwMDU1NmVhMDAxN2FlMCBSMTU6
IDAwMDAwMDAwMDAwMDAwMDAKIDwvVEFTSz4Ka29iamVjdDoga29iamVjdF9hZGRfaW50ZXJuYWwg
ZmFpbGVkIGZvciBzZXYgd2l0aCAtRUVYSVNULCBkb24ndCB0cnkgdG8gcmVnaXN0ZXIgdGhpbmdz
IHdpdGggdGhlIHNhbWUgbmFtZSBpbiB0aGUgc2FtZSBkaXJlY3RvcnkuCmNjcCAwMDAwOjQ3OjAw
LjE6IHNldiBpbml0aWFsaXphdGlvbiBmYWlsZWQKY2NwIDAwMDA6NDc6MDAuMTogQ2xlYXJlZCBz
cF9kZXZfbWFzdGVyCmNjcCAwMDAwOjQ3OjAwLjE6IHBzcCBpbml0aWFsaXphdGlvbiBmYWlsZWQK
CkJJT1MgaXMgdXAtdG8tZGF0ZSwgYnV0IGV2aWRlbnRseSB0aGlzIHdhcyBub3QgZW5vdWdoIHRv
IGdldCB0aGUgbGF0ZXN0ClBTUCBmaXJtd2FyZSAtIGFub3RoZXIsIHNlZW1pbmdseSBpZGVudGlj
YWwsIHN5c3RlbSBpbml0aWFsaXplcyBIU1RJCmp1c3QgZmluZS4KSeKAmWxsIGJlIGluIHRvdWNo
IHdpdGggR2lnYWJ5dGUgdG8gc2VlIGhvdyB0byB1cGdyYWRlIHRoZSBtaXNzaW5nIGJpdHMsCmJ1
dCB0aGlzIHNlZW1zIGxpa2UgYSByZWdyZXNzaW9uIG5ldmVydGhlbGVzcy4K
