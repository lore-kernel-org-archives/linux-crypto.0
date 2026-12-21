Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.156.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835177;
	b=Y5x0ww895xuTgHE1o0DEQaJyh/thQw5UAtR9T3dyBI1IdnZjCkmKtBZX2FSvZOtFkkrz
	 W00M3BYYqhtDbtmp6f9MeChqA7mtiP9is7xxHUfd5NVrYjaOLPcCMk7a/oexSpjQJcTQI
	 tmuBVacHiV6rLhnm+4hQ7Gf5lc5tIiUnukCVWZrjWXbvxjKeU2dVIt2moo1TMSfCztDfx
	 AAqr+dH0boeyBrhhahKvOCGSTRFVO+tmNojDB0xrqSDx9nYMRL8zxzq9g7CK/9fUovd/H
	 jPa3P0AZGq1m1cWZ+P1AYd3WrQbak+C8GKhZWolLXF21oU/BEc+z/8qzcSaDqBZADRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835177;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=hx2oLRmwVMWBtXTIWRxGIFNpxTsY3Y6fjDp7Zp2cSog=;
	b=l87ZZk+3+uBsCTqlkl9yjZOkvez69inpqOUbnxTuLxGCq7kkdEff06zWK2c60ppeW7IP
	 e4EMLpD7GNHfybGK5focgnLugehFCFBN3C/R1nOuTp73WYBQ8dRWQhUD0Yk+iR0fOgSzb
	 woQRzGYljWR8bpHnbLmkCA9iybKCjatdVrDth0XBckqp7Sz7/qXo8mI9qidHDvJP1d2yf
	 Rd/8bhV30MmyEd9VQwr4vYZ1S7cWrNrK6TQtz+67gJOYwiVIeJnsybjCZTdKmOjU83B+u
	 ddK1KFnHxZkNprlNDel2NJeS7s5zm79aRrVFATe9PFm96RFAPnnyoKvIa/EnAJ3xTjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=selector1 header.b=Qza72rum;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD24C606A31A;
	Mon, 21 Dec 2026 06:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD24C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=selector1 header.b=Qza72rum
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4cf5o685012;
	Sun, 20 Dec 2026 22:39:26 -0800
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11022109.outbound.protection.outlook.com [52.101.48.109])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jntan3e29-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 22:39:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kMe2zKHYFYtVDkfmcgdM4g5MluKRiB8liivOFhl7F3N/PBiqttNdh6Lj2B4o5Ap/CmpIIKuG+N1nowzOJwIGNdpUozoJrLlH1lrCYJp795lbuJG4J5BFWg+d7V1It6VnxLk20IDGP3pOb8/E/vH2U86b4bQKzOBqtwfv0GCnxhECtmCZXJYl+HZZvHatWNy40BbLyBAFhfirhVltkjXT9G175mbwG8UkpN2G+VhVPk/ZZAmAYZjG3Qb6z9rFFfpcgAWiepaizn7HwSFEGSMPYNU7HT0J9e93QQbe0z+A5fjuwYGBvSavvOZwNthy8D2nbv2UcR9SmZmdPBxmNirLBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hx2oLRmwVMWBtXTIWRxGIFNpxTsY3Y6fjDp7Zp2cSog=;
 b=tNSYI5upr0TCt9mmLTjumJeS/ZhjXwoFAZuhRk2ijNeSwEp0X08OmkTFLTpS+YEE7F+pqYMS4ix1En4yo7SKMKCEiSdDJsJs/j+7Vj9ezQPLbcl8iArpvEdLlWevbJmMN9m35h+5UBb2DcubLoAvHc8OEjr/Gp4+M9fOeDH+ojC0kHBBPnSYkCX9WZWNRSA0PtCm9y9oLJPFQ1G3yppf9WniSAWdDtudbFrvWWvRB8xigBnW2l3+NGajeyu2U3yA1/AhvxFy8BAZhb10wJDGsR8IKN6N8JtfFcvGZKBUwrKsKOiIGnTVJRlaxZG0PI6TmIPJDjMfGWsqEDiOfuCHOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=marvell.com; dmarc=pass action=none header.from=marvell.com;
 dkim=pass header.d=marvell.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hx2oLRmwVMWBtXTIWRxGIFNpxTsY3Y6fjDp7Zp2cSog=;
 b=Qza72rum5LJTGKdQyFH1JXOctQ7zK/qbgn1AWzwerqan4Wb3GMc6xeNvtOUd8Zcdz/TnYJlBsAuMDfg+ZqBIK3PrmhY5HDPJjjgFRz48z3l4G57QjHCjX6MpYhiUXohc+jaJedyfI13wPxwQoNVcWIRqKbkCvknyoG6PB/cveTU=
Received: from DM3PPF7732E70AE.namprd18.prod.outlook.com
 (2603:10b6:f:fc00::6af) by SA3PR18MB5274.namprd18.prod.outlook.com
 (2603:10b6:806:2fa::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:39:22 +0000
Received: from DM3PPF7732E70AE.namprd18.prod.outlook.com
 ([fe80::21a0:a0d2:6bf5:daa8]) by DM3PPF7732E70AE.namprd18.prod.outlook.com
 ([fe80::21a0:a0d2:6bf5:daa8%8]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:39:22 +0000
From: Geethasowjanya Akula <gakula@marvell.com>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>,
        Bharat Bhushan
	<bbhushan2@marvell.com>,
        Ratheesh Kannoth <rkannoth@marvell.com>,
        Srujana
 Challa <schalla@marvell.com>
CC: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: RE: [EXTERNAL] [PATCH] soc: marvell: octeontx2: add memory clobber to
 cn10k_lmt_flush()
Thread-Topic: [EXTERNAL] [PATCH] soc: marvell: octeontx2: add memory clobber
 to cn10k_lmt_flush()
Thread-Index: AQHdkQnlJrjn2wtgR0ST9/7keQdHBLdnBylg
Date: Mon, 21 Dec 2026 06:39:21 +0000
Message-ID:
 <DM3PPF7732E70AE59E4862F59EC564025A8CD592@DM3PPF7732E70AE.namprd18.prod.outlook.com>
References: <179782992656.3852368.5931671207507157862@otcaix.iscas.ac.cn>
In-Reply-To: <179782992656.3852368.5931671207507157862@otcaix.iscas.ac.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=marvell.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF7732E70AE:EE_|SA3PR18MB5274:EE_
x-ms-office365-filtering-correlation-id: 7aaef09a-5cda-47f8-4e66-08df5f2d25b0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|261021135927099003|261021130227099003|261021121427099003|261021133027099003|261021123027099003|261026121527099003|261026135527099003|261026130827099003|261022075727099003|261022115727099003|261022113327099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 Hfy/u94wgudy51ZpNST8+nRzkhUN4dKNY9INt50IbpCmeV6zLrvxpwt9jvT1NjodoLa90I//b7X/ECSFUdm3TfxStGCE7fp29nvcXNwfQ6Qm5rbDFSF9VDbeO/J4eOfIfwIBz2Br+/9jcbrQ2V+1ASDkJsGYLuNPyxudwM45rZutRJT6Efuo1isDwgFddbPftOL3zPST1NeXcLpV3DC0ZaVdeTRx0acyRuDIqeN9rW2eUU2Hy5W9DsJAu4OsIqDtNMsJw7MFYj99F8+SieKZs/9uf7wdL1egnsEUwgdWRuLW0LaQ6mzLdSk0eEA9SnRQofv6fDeKDYURJQfnd0fCti0yoPGCHAIIJDaSmo3Ap4VKGTk53yixYBcgfYs+WJK8XbX76LbdLcFbwTiZnCvm+a4/Hnp82XD9ypLVgcxzK3RHJl9MyaMMpOgfdaDXZoQsLNzZ0brXUcADfMJoeznT/xnbQjopoN0BNQMip7HXRJ/jnnqgPgP3yT1MEyRLbxu46Ob2fCcHt2iPtYNanLF1CJGIAKrzUgWHeVdNKQmzNEB2ln7YDR5DHJz1EYZXv0CXD5qw0bh+H3RH9NUsp8v2ueT+CTCyey7zfgsfEiWkA6pVuJu5prXxB+CBMN02KOb7Xn/u/oc/+qjUP/wxTtS9Sy6bDBTzQS443Ifr3WLOlcJG8579lvOuBm0EuxZNzMeNr0nc0oww6b+GpSMB21f9ngiP7eDCuPxabBsvhpflSSQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF7732E70AE.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261021135927099003)(261021130227099003)(261021121427099003)(261021133027099003)(261021123027099003)(261026121527099003)(261026135527099003)(261026130827099003)(261022075727099003)(261022115727099003)(261022113327099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SXJrRmR1NFhQVnRRZ3FPQnMyaGp1V1pQa1BmVUdJMmNVaWloQll0NUQ2Tk1n?=
 =?utf-8?B?NyttNjBiMCttS2NNWlFDL3d5VVJ1NVJ3RFY4bG1IdTZOTldiNnBucmxkdHA5?=
 =?utf-8?B?eEV6S1psS2wvTzMwMGd3L0JnZW1PUjdjRVJOVmRkSVBlcks5UUVxSTMwUWFa?=
 =?utf-8?B?d1ZKQU9SV1NwR25lcmViY1BscXlhV2FXSThRa3ZFZEhlUVp2b2NBRkVzS0VL?=
 =?utf-8?B?b2xJRFJjMXVFaS9tRm8zUEZmZWpFVTRaSVZhK1lldDRRMkZTdUQ2dWk4T2ZJ?=
 =?utf-8?B?NFErZVY0U3M5YkJKNklyTmgrenIvWWZFL01DM0swTGhEMkY3c2wvR01VcUJY?=
 =?utf-8?B?K2ZvUHlkRHJMYm9yTzdKUHFDajlzeEJOWGlFZi9pL25DWjVPZG9KKzJ3SkZP?=
 =?utf-8?B?Z1ZqZUcyUzkzRjVmejFERjZLSlJsQUVXUzkra1JrWEp0VWRxMjZTR2dhVVky?=
 =?utf-8?B?Uk5hcStrRVhCUU83c05FZEJWSjZXRHJtZ01BSVRKcVlEdTdBcGR2TlJmLzdv?=
 =?utf-8?B?QlZrSmtsN0s0RGtsNy8weU1aSXdURyswUmVaemFhQ0NzTVhFN1lUVVlxSkdX?=
 =?utf-8?B?SFRkUFdVZ0dhM2FjWGtyRVMwQ3BSU0k4RDVYVHd6OWxHSER0a0RhUEFaM2pz?=
 =?utf-8?B?WVBOekc3WlloQ1dqVUdVNW1kcGdEdzE0OUl1ak5VVFlGbkFtd2JWWEFLZ042?=
 =?utf-8?B?Vlg0ejR6S3F2SUpFODdOcmRDNVJRbnRwelhCZndqMlU0eDNHVm5DSTROcWtO?=
 =?utf-8?B?ckRwekFRTlRNeUFLVmhVQWFKYmhFR3FiV2FPWU9DN3loY1BXdWJIQ3ZhbG8z?=
 =?utf-8?B?bkhrbVNGQ0l0OE1ydFRvaTRYOG5DQW5pTFJSVHRBQjZrbHdLZFRjalMxMVkz?=
 =?utf-8?B?d2RmY0tFb1hhL3BPTDc5a0tQZFlNUndPdUQxUzlaU0xqWHNJUENBYlI5cHRv?=
 =?utf-8?B?eUdWY0RGbUxvR1R2L1RRbWRNWmVjakVrUit6c3NYTkNBb3dDV0hKTHNEaVNx?=
 =?utf-8?B?cjN2ck5SN3FSNElkb1lrdzA0T0FqWnVjWmZqQlNmOE0wTUozOHY4TncvRGd4?=
 =?utf-8?B?cG5FK09TeThGYUlVaGdURzh4aFErWEoyVnFPVkFPM1pQKy9RaGxURDlvSThu?=
 =?utf-8?B?SWJCdEtBMnB6Um1UU3hyUUtaMXhQekZGNnZWWi9RUDVPcUJwQTVYZnZ1NkhZ?=
 =?utf-8?B?TTdhQUxmbFh2WU5sd0RsN3FIV3owMjFleGNRekJKSC94UWpkV2I0WHcxNkVv?=
 =?utf-8?B?NFdZYnBTS0ZQQUVvdDlIWlpqWnFIcXprTFFkSHBzVjVTZEVDclZEVmdmY2ds?=
 =?utf-8?B?SVgwYzNxNTc2U0lidUxoRHFDd2V2MjN1ZG9IM1ltT1FIdXprN0ZoOU1ZazJE?=
 =?utf-8?B?UjVSTlpubVJCaW12SEtQRGVqR05FeTdRL3ZyUzU2dkU1N1pDK01Pa2RCUnZC?=
 =?utf-8?B?dXBPMHAwVXNadlY3WGl6MkZGUEhUQS9hMTVBdmF6MHk4NUFTd0kyV3FDK012?=
 =?utf-8?B?Mld4TGp6TmJkdExnRUFNZmxLK0JYUm5Ea01VZ0l1bWR1QjFxd1J4ZzhMQktz?=
 =?utf-8?B?eDhFajlZS2RMOTU5aktMTmdmaWVXV2lObkQ0ZW5RTEFuak13WkpGTTE0Q1dz?=
 =?utf-8?B?NHJXaGIvZzgyUmQ3ZDJtOUdoZzJaVU1jYWhTUmJuY3h2L0x3R2RhbGQ4QzlG?=
 =?utf-8?B?dFdZdlZ6RzNtMXNGTGZEZVlUeVNOUVRNbkU3UDdWNUUrSDN6R21WSHZOQU9S?=
 =?utf-8?B?end3ZDRiWTZJMFJkb2RYY25VS1RCVlUwTHVSZ2o0ODlhZG01amxxLzVqUjAw?=
 =?utf-8?B?clZUTDlLUXJJdkYvd2h6TWF4L1plL3BSTlhnZElMN2VmcFZ6NTVBeGNFcnU3?=
 =?utf-8?B?OEEzckxZSlNZekpKRkIwc1FhQlYrZnFCZTlBcFU4QnRubFlkeC9vYXg1ZDI1?=
 =?utf-8?B?RldTUTBxL0NVUGtIaHdIOGJ3aWhpU1R2cFZpN2ZRaGoyR1QyVUN2U3V1OGkz?=
 =?utf-8?B?U0dDTVV4U3ZNQ3lrZkpJcFpMYjdLVFRVbmt5amtTc2gwYUpFb0Nsa3BwU1Ix?=
 =?utf-8?B?Y2NOeVQ0ZkZOU0Ixa25ZNHVpZERLRUJlZHZwNHE2NnJzTlJEQ0pJS0Q1T25r?=
 =?utf-8?B?cUs3SmdpYjJ4dDJSaXFIRUp5WFRXNE1RekRBQmF4d1pSU2thUWwvTGw4eDF0?=
 =?utf-8?B?T3NKRmhUZmY5dWk2ditxdzRranlHeHY4amMyRDlrQ0VMdnVxTWZoZmw0UVFx?=
 =?utf-8?B?VTNEMURNUzhSMlRUY0NLK05lSVhjaVl4a2svSU9jMzhrcGhlV3ZxUTkwS2FK?=
 =?utf-8?Q?fp+17+eg/cKi1cNPO5?=
Content-Type: text/plain; charset="utf-8"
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
X-Exchange-RoutingPolicyChecked:
	YikF094Em1mY9hp2EI8CXN0GdGgh+6YPrV2PXTcpgwqQE3dNKxnOvGav3JusUZeyNO7Nf7ORwA6ea7DxA4BsfN/qMF47S6z9f7MOTnHweamKi/YkNzd4IQn7j/MGZP3zJOoeNuPCDj2GWb0OucJNLg0axNW/PnpQgPCXKYDlhANDGkY4KJF6UmtusN6NC0YR7xMWoKTf7UNPvCaPXF9/4z4EvAuQ7/FKxB3UitWmHMI2qM21uzXvAyIQd1iSrLAGVt5kaVjMcS6GYPwBPXogKKcq1p8jey2iXff7GDdG8tJ7kgzUczkDhw4zSLQXJ9bfrA7eVvJWaVGzi47mzRVkzw==
X-OriginatorOrg: marvell.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF7732E70AE.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7aaef09a-5cda-47f8-4e66-08df5f2d25b0
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 06:39:22.0155
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 70e1fb47-1155-421d-87fc-2e58f638b6e0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PYidIRWfaQ2TaV4dNwmH89ygVHD45jxEflvUd9FHC8JnSGLdXOF39PG8NyW4O/f/VoM5tTzRr7tSFwU9hSLDVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR18MB5274
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX48ED265nV/zJ
 OIdizVA+vzpZFh5EPSidIldtDlhEEo7xN8eBuU3fvmNOXJiaOmLO9TnFzofWmtQ2fbjfYWR61ZD
 A5aHpBrtzxGxn6+TAhhQukAAN2C9vE8=
X-Proofpoint-ORIG-GUID: K62ffOKV5LJWMVJAYU-rMkx4AahdC8Fz
X-Authority-Analysis: v=2.4 cv=dNAzC+Zb c=1 sm=1 tr=0 ts=6b28c99e cx=c_pps
 a=d6SuDfCU3ZZz3a5uGz2bWA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=-AAbraWEqlQA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=QXcCYyLzdtTjyudCfB6f:22 a=uherdBYGAAAA:8
 a=NEAV23lmAAAA:8 a=M5GUcnROAAAA:8 a=VwQbUJbxAAAA:8 a=vDAlxLJSJ9-hX4FV2cAA:9
 a=PRpDppDLrCsA:10 a=QEXdDO2ut3YA:10 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: K62ffOKV5LJWMVJAYU-rMkx4AahdC8Fz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX/wRL1JkbcCT3
 psRGYcsS6E3l6whLI6mbpRviQlFdnOSvr4gmuBzw0mrsFTSQZ55BIlV3KJj92GLo1/U5MdOSEI3
 eG7bHS8KcRQkV4NWLv9zQ11JTr8LCDtUjJAZtc8xkpT7ixAVcPcbpiZv7yfX+6YwZRLoHSXnR0T
 MSNvtxECeXf+XnSiEoo2thcDU3zxrZHKIiX5DDD+rVbn2XTvMlsVE2e8GTQcGQeXzWzphbMWa24
 RnS87VXwvbqSJjdvByfmnjAPdXQ52Rdewu+Nwiax3B+/4V0ncEWujQlEdCjDsNvaFZQ8P/mx7J4
 gsxxOObilE6u59qQXXbBy7ZiCFn8b/kX98XRZ81b1AwvfcfjDYXDMR+MIWSpnQn4vYkeFvEKuUa
 JjyV+jgM8dpEDwKPmJ1fzG+FrDwXctto8e/3tidOeyQ6d2CDraWtZKhieJ3NHJ7FxB1EjNYvIdX
 ycZf5g2hjpnUv6EmTfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01

DQoNCj4tLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPkZyb206IHdhbmd5YW5nIDx3YW5neWFu
ZzI1QG90Y2FpeC5pc2Nhcy5hYy5jbj4NCj5TZW50OiBNb25kYXksIERlY2VtYmVyIDIxLCAyMDI2
IDEwOjQyIEFNDQo+VG86IEJoYXJhdCBCaHVzaGFuIDxiYmh1c2hhbjJAbWFydmVsbC5jb20+OyBH
ZWV0aGFzb3dqYW55YSBBa3VsYQ0KPjxnYWt1bGFAbWFydmVsbC5jb20+OyBSYXRoZWVzaCBLYW5u
b3RoIDxya2Fubm90aEBtYXJ2ZWxsLmNvbT47IFNydWphbmENCj5DaGFsbGEgPHNjaGFsbGFAbWFy
dmVsbC5jb20+DQo+Q2M6IGxpbnV4LWNyeXB0b0B2Z2VyLmtlcm5lbC5vcmc7IG5ldGRldkB2Z2Vy
Lmtlcm5lbC5vcmcNCj5TdWJqZWN0OiBbRVhURVJOQUxdIFtQQVRDSF0gc29jOiBtYXJ2ZWxsOiBv
Y3Rlb250eDI6IGFkZCBtZW1vcnkgY2xvYmJlciB0bw0KPmNuMTBrX2xtdF9mbHVzaCgpDQo+DQo+
QWRkIGAibWVtb3J5ImAgY2xvYmJlciB0byBgY24xMGtfbG10X2ZsdXNoKClgIGluDQo+YGluY2x1
ZGUvbGludXgvc29jL21hcnZlbGwvb2N0ZW9udHgyL2FzbS7igIpoYCBzbyBwcmlvciBgbWVtY3B5
KClgIC8gc3RvcmUNCj53cml0ZXMgdG8gdGhlIExNVCBsaW5lIGNhbm5vdCBiZSByZW9yZGVyZWQg
cGFzdCBvciBlbGltaW5hdGVkIGJlZm9yZSBgc3Rlb3JsYC4NCj5BZmZlY3RlZCBMb2NhdGlvbjog
LSBSZXBvc2l0b3J5Og0KPmBodHRwczrigIovL3VybGRlZmVuc2Uu4oCKY29tL3YzL19faHR0cHM6
4oCKLy9naXRodWIu4oCKY29tL3RvcnZhbGRzL2xpbnV4X187ISFDUlZtWGsNCj5xVyFXanBGSEwy
eDAxLVNqaHBDMTVPOWhVRkpBS0o0NEEtNnFjMS0NCj5QWnFEZTZhdGtHUndBeFV4TTVjYmR6eHF1
UV9oeEQ4WEhkdUFkdUhmVlZMYzFNLUl2QzRMci1RJGANCj5BZGQgYCJtZW1vcnkiYCBjbG9iYmVy
IHRvIGBjbjEwa19sbXRfZmx1c2goKWAgaW4NCj5gaW5jbHVkZS9saW51eC9zb2MvbWFydmVsbC9v
Y3Rlb250eDIvYXNtLmhgIHNvIHByaW9yIGBtZW1jcHkoKWAgLyBzdG9yZSB3cml0ZXMNCj50byB0
aGUgTE1UIGxpbmUgY2Fubm90IGJlIHJlb3JkZXJlZCBwYXN0IG9yIGVsaW1pbmF0ZWQgYmVmb3Jl
IGBzdGVvcmxgLg0KPg0KPkFmZmVjdGVkIExvY2F0aW9uOg0KPi0gUmVwb3NpdG9yeToNCj5gaHR0
cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHBzOi8vZ2l0aHViLmNvbS90b3J2YWxkcy9saW51
eF9fOyEhQ1JWbVhrcQ0KPlchV2pwRkhMMngwMS1TamhwQzE1TzloVUZKQUtKNDRBLTZxYzEtDQo+
UFpxRGU2YXRrR1J3QXhVeE01Y2JkenhxdVFfaHhEOFhIZHVBZHVIZlZWTGMxTS1JdkM0THItUSRg
IChgbGludXgtDQo+djcuMy1yYzdgKQ0KPi0gRmlsZTogYGluY2x1ZGUvbGludXgvc29jL21hcnZl
bGwvb2N0ZW9udHgyL2FzbS5oOjMzYA0KPg0KPmBgYGMNCj4gKiBTVEVPUkwgc3RvcmUgdG8gbWVt
b3J5IHdpdGggcmVsZWFzZSBzZW1hbnRpY3MuDQo+ICogVGhpcyB3aWxsIGF2b2lkIHVzaW5nIERN
QiBiYXJyaWVyIGFmdGVyIGVhY2ggTE1UU1QNCj4gKiBvcGVyYXRpb24uDQo+ICovDQo+I2RlZmlu
ZSBjbjEwa19sbXRfZmx1c2godmFsLCBhZGRyKQkJCVwNCj4oewkJCQkJCQlcDQo+CV9fYXNtX18g
dm9sYXRpbGUoIi5hcmNoX2V4dGVuc2lvbiBsc2VcbiIJCVwNCj4JCQkgInN0ZW9ybCAleFtyZl0s
WyVbcnNdXSIJCVwNCj4JCQkgOiBbcmZdICIrciIodmFsKQkJXA0KPgkJCSA6IFtyc10gInIiKGFk
ZHIpKTsJCVwNCj59KQ0KPg0KPnN0YXRpYyBpbmxpbmUgdTY0IG90eDJfYXRvbWljNjRfZmV0Y2hf
YWRkKHU2NCBpbmNyLCB1NjQgKnB0cikgYGBgDQo+DQo+QW5hbHlzaXM6DQo+aW5saW5lLWFzbSBj
bG9iYmVyIG9taXNzaW9uIGluDQo+YGluY2x1ZGUvbGludXgvc29jL21hcnZlbGwvb2N0ZW9udHgy
L2FzbS5oOjMzYCAoYGNuMTBrX2xtdF9mbHVzaGApLg0KPg0KPlZlcmlmaWNhdGlvbjoNCj5gYWFy
Y2g2NC1saW51eC1nbnUtZ2NjIDEzLjMuMCAtbWFyY2g9YXJtdjguMS1hIC1PMiAtU2Agb24gYW4g
ZXh0cmFjdGVkDQo+YGNuMTBrX2xtdF9mbHVzaGAgcGF0dGVybiBjb25maXJtcyBHQ0MgZWxpbWlu
YXRlcyBhbiBMTVQgYnVmZmVyIHdyaXRlDQo+cHJlY2VkaW5nIGBzdGVvcmxgIHdoZW4gYCJtZW1v
cnkiYCBpcyBvbWl0dGVkOyBhZGRpbmcgYCJtZW1vcnkiYCBwcmVzZXJ2ZXMNCj50aGUgc3RvcmUg
YmVmb3JlIGBzdGVvcmxgLiBGdWxsIGtlcm5lbCBkcml2ZXIgYnVpbGQgd2FzIG5vdCBydW4uDQo+
DQo+U2lnbmVkLW9mZi1ieTogd2FuZ3lhbmcgPHdhbmd5YW5nMjVAb3RjYWl4LmlzY2FzLmFjLmNu
Pg0KPi0tLQ0KPmRpZmYgLS1naXQgYS9pbmNsdWRlL2xpbnV4L3NvYy9tYXJ2ZWxsL29jdGVvbnR4
Mi9hc20uaA0KPmIvaW5jbHVkZS9saW51eC9zb2MvbWFydmVsbC9vY3Rlb250eDIvYXNtLmgNCj4t
LS0gYS9pbmNsdWRlL2xpbnV4L3NvYy9tYXJ2ZWxsL29jdGVvbnR4Mi9hc20uaA0KPisrKyBiL2lu
Y2x1ZGUvbGludXgvc29jL21hcnZlbGwvb2N0ZW9udHgyL2FzbS5oDQo+QEAgLTMzLDcgKzMzLDgg
QEANCj4gCV9fYXNtX18gdm9sYXRpbGUoIi5hcmNoX2V4dGVuc2lvbiBsc2VcbiIJXA0KPiAJCQkg
InN0ZW9ybCAleFtyZl0sWyVbcnNdXSIJCVwNCj4gCQkJIDogW3JmXSAiK3IiKHZhbCkJCVwNCj4t
CQkJIDogW3JzXSAiciIoYWRkcikpOwkJXA0KPisJCQkgOiBbcnNdICJyIihhZGRyKQkJXA0KPisJ
CQkgOiAibWVtb3J5Iik7CQkJXA0KPiB9KQ0KDQpUaGFua3MgZm9yIHRoZSBwYXRjaC4NClRoaXMg
cGF0Y2ggYWRkcyBhIGNvbXBpbGVyLWxldmVsIG1lbW9yeSBiYXJyaWVyLiBTaW5jZSBjbjEwa19s
bXRfZmx1c2goKSBpcyB1c2VkIGluIHRoZSBwYWNrZXQgcHJvY2Vzc2luZyBob3QgcGF0aCwNCndl
IHdvdWxkIGxpa2UgdG8gZXZhbHVhdGUgaXRzIHBlcmZvcm1hbmNlIGltcGFjdC4gV2Ugd2lsbCBn
ZXQgYmFjayB0byB5b3UgaW4gMeKAkzIgZGF5cyBhZnRlciBydW5uaW5nIHNvbWUgcGVyZm9ybWFu
Y2UgdGVzdHMuDQpNZWFud2hpbGUsIGNvdWxkIHlvdSBwbGVhc2UgcHJvdmlkZSB0aGUgZ2VuZXJh
dGVkIGFzc2VtYmx5IGJlZm9yZSBhbmQgYWZ0ZXIgdGhpcyBjaGFuZ2UgYW5kIGNvbmZpcm0gd2hl
dGhlciBpdCBpbnRyb2R1Y2VzDQphbnkgYWRkaXRpb25hbCBpbnN0cnVjdGlvbnMgb3IgcGVyZm9y
bWFuY2Ugb3ZlcmhlYWQ/DQoNClRoYW5rcywNCkdlZXRoYS4NCg==
