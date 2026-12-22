Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.148.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915174;
	b=DPSToHDA9H56w6egpy6jgWoqskW9Pr6d1VIqVjLNK+Bd+635IrPeJ06ubKnozZm6Wwdf
	 OMCZZUNikrhSkpcyGvM0lV7lqqv6ObUnf24Sh/wmIc1OKfj+80CVfCBcQbf7wTlmMs2Pp
	 MwZc/cciU+r2pFuWr0awNIaeJIno0SZOqPCQyv6QgqmYQJwSWz1nLYGn0k/WEnOvhROL+
	 LzToF+UVWCDF1QEy0tDpY1dlwZve0OZ1Ms/fRS52o1y9nKdmJDvArs5Rju7XDMnyzirYz
	 uIbD9ZzgPINCWjYCxv83Wr/MK9IQsngHzmImU09X/i69qedxV2ztQstjx8A08PZzjOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915174;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=eBE+IdXE4tcf+1r6jKkHDPjmM77p4tr3Dtx6jdrVnqw=;
	b=yK43C51hXLyLVW5P+vmtdxuE9MdxJX7KGlhwuKUFqEowLVCTwAgAMRlhXzcKLo89hxt/
	 AZabzqhb8pJgEy7YYFgkl2K9TUG3dphRs476x5PaV9J1eo4g3yoNuyJKOtcm8EmbU9MeE
	 JS1mQHEZno///OHIt7K4QpnK9HmYFlC7n7ckEiNlNIdWVlROwpXiZcsaedqa9+JiZ6rcl
	 0tmaEvcR5F0b9LhrugnBiiy16QTqFg2ma+13qAACk+I68vPtkZ3homS6bgVyjyUR4rv4x
	 oqPAoEd519d8Uwx1UrEreR2EOEqonCc43jK0tGDHTne9oAErKBpS6FScsjUOmEaqE4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=selector1 header.b=PKbtkczY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C783606A333;
	Tue, 22 Dec 2026 04:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C783606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=selector1 header.b=PKbtkczY
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0mfiu2623447;
	Mon, 21 Dec 2026 20:52:49 -0800
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11022109.outbound.protection.outlook.com [40.107.209.109])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jq0bsug6n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 20:52:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G3YTspZEgXfOhPyKnLFvKamCCrSBgggg62TMmSyaXcOTvqHLBmuG6b+CxGpme/2m6jQFQ2F4Z0qjd563cUY7+cSVfdXrV3zb5DMwD0NBm2KbkvHZoqyIYLJEOQdHueNObvGZ9j20LmFgHWo6itap9o/0m/oAdSt+YEBLBPijhZHkDfAglgw5MPm9DiTCqCK7SUL93lvBvgbIMkBogIimZHt+6D/6ax++pfsodtV2yyJusSMVs9a58h2+BVkPZwcH8I/21EXzIo5z/V0Ek2aAI6Hn/C15qZn90MTC+0OphN9TmhBsskU2IWxD6qnMdSmHmvU5ny7Cy4/ugsgPHyKo4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eBE+IdXE4tcf+1r6jKkHDPjmM77p4tr3Dtx6jdrVnqw=;
 b=qxaoacwKB0h0518wGX3w7YQs0hiUYHKfHjYaO5NqB9xobX7nP63e+AspH2+Fd1pKoAbRB3CYycnF0HCFgXAlgNUFNYdoCromePo9zQU0e/EFSqqFvaIHTyTTZm4EuXYSilvv0W9ckwuejtihpmVdjnWfjeQKaPY3jPhkSMllhlbd3RfXkCkqoFC3pOyWeaaZw8uaTfxLVche1YaqDMMsUqrp3X+UX71lovYa+ti3/1Cz3OaetWgfqnHMVNMTVSghwYCt6uUdCokzmL0sHU/oSlD5nsCC1cfwFxU9mLb+5nxb2c3iTa28c4c1kBHatc7VOfeh00o51KUUNZgjtXR7rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=marvell.com; dmarc=pass action=none header.from=marvell.com;
 dkim=pass header.d=marvell.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eBE+IdXE4tcf+1r6jKkHDPjmM77p4tr3Dtx6jdrVnqw=;
 b=PKbtkczYKrXd1e6P+HzR78tHZl5Fu2fLF+HYhbA+ii6gyZ1512rd8Dh2XbUYa7COAxF8WPsK0eH8OOIgD090qQXAI0/oq/JzyX3Sqd8bUmwKg8Nmmir920lB5iewr90UrH60twJdmjoYXHSb06vjSbCHKOPXc8b4MftAoxi9KsE=
Received: from DM3PPF7732E70AE.namprd18.prod.outlook.com
 (2603:10b6:f:fc00::6af) by CHBPR18MB657931.namprd18.prod.outlook.com
 (2603:10b6:610:33f::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 04:52:47 +0000
Received: from DM3PPF7732E70AE.namprd18.prod.outlook.com
 ([fe80::21a0:a0d2:6bf5:daa8]) by DM3PPF7732E70AE.namprd18.prod.outlook.com
 ([fe80::21a0:a0d2:6bf5:daa8%8]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:52:47 +0000
From: Geethasowjanya Akula <gakula@marvell.com>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
CC: Bharat Bhushan <bbhushan2@marvell.com>,
        Ratheesh Kannoth
	<rkannoth@marvell.com>,
        Srujana Challa <schalla@marvell.com>,
        "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: RE: [EXTERNAL] [PATCH] soc: marvell: octeontx2: add memory clobber to
 cn10k_lmt_flush()
Thread-Topic: [EXTERNAL] [PATCH] soc: marvell: octeontx2: add memory clobber
 to cn10k_lmt_flush()
Thread-Index: AQHdkQnlJrjn2wtgR0ST9/7keQdHBLdnBylggAFWPgCAACBgwA==
Date: Tue, 22 Dec 2026 04:52:47 +0000
Message-ID:
 <DM3PPF7732E70AE53A6C5413DDB6B6A9C5CCD58A@DM3PPF7732E70AE.namprd18.prod.outlook.com>
References: <179782992656.3852368.5931671207507157862@otcaix.iscas.ac.cn>
 <DM3PPF7732E70AE59E4862F59EC564025A8CD592@DM3PPF7732E70AE.namprd18.prod.outlook.com>
 <179790806014.1290947.2548792887002697674@otcaix.iscas.ac.cn>
In-Reply-To: <179790806014.1290947.2548792887002697674@otcaix.iscas.ac.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=marvell.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF7732E70AE:EE_|CHBPR18MB657931:EE_
x-ms-office365-filtering-correlation-id: 117cd965-0811-4c91-8ad2-08df5fe76c74
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|1800799024|23010399003|376014|366016|38070700021|11063799006|56012099006|4143699003|18002099003|22082099003|10067099003|3023799007|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261102123227099003;
x-microsoft-antispam-message-info:
 fCM6G73lUj/F06+9j38hQHgK40d/0QHxVaXBldl6kfn6z0qVknD6cQDwEDqhwhbBt0VNPxsPtmDx8DbxynqoHRbgT+fWpyzk8ZvL9KWDlWnlTzE0aNFDZw5kIOpIIJKHKkFeVnwD7us4FaOqkpJh7tq7TXyVksko1Qo10xFM1jCI5pVpzWK74Qfz5qvwYp0UZ++yW3Wj+Iw0HpnPRfM7uh8XKM9oA2/Lpx/t+NUKzbuuNTRD9NeCaTx64rhXq5X3wpbzhIKfam64ZCRJfdYjOw4dLdttSfM8BXtxeTPaj4Hf6F6pet70vlYtK/CW2cvv5Bw9wYGpXFht+xuao2Vj6+q0Uh3nxoxFK0YGgT7gjC3Hy5kq0gRfrzwWb+wcvrsexKzl/jHh9y07eun4mFzvknjji9F9c1YUMvZYtotfpJQW6tIT1efOF9d3RsEHFk139U1FV7xGCsNEvXAj+Vz4oplpxe5Xdu1L/Te7byTuLk/qsVJQgLRzS2PctpZnJTcYrweYNQs855QO0//EA0SUiGFSvC+wo470JgVKz8fV6HEPuIdxmJv86s+Ji/fMFPuV1RunpUqm19u/ByuUq6JPv52pk5au722FwPUtRxVZ2CnaoqH5SQ1n91mMBJHzi7vJygpMiS9MPrE8qXN6nYClThu/aY2Y+sH3bVkQ13Jf063MG9XmUAuqMESvlkFFLx/nHLf+FxcpMTBQV9jqgciJwUZdTaAU4W/QBULFN2rGmAU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF7732E70AE.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(23010399003)(376014)(366016)(38070700021)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(10067099003)(3023799007)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RXc0dEpVSlkxc05tY25VczBOTiszdE9Wd0tjYitEZDBWV2FKanBoWjNTcE9H?=
 =?utf-8?B?R002ek94aGhkQUhrYUZ2UWVxQkx3WUo4ejRsYzhVNmo5OHp0QnlZcHlQWnRh?=
 =?utf-8?B?UFZwcGpPWjJDdzI0VFJNbEdHUnlFcE1NcUh4YVlyaEtsY2doeXcxR2NnYzRE?=
 =?utf-8?B?WURQdGdVcVFCOVNLN2V1SFl0MS9lKzFiOXVWaittTjVCaXlnMXFqL3FmS1Jp?=
 =?utf-8?B?ejZjcldlVWFaK2FQZFNCNnFodEhKY0psY2RvMEFPUk44YWwvWUxsVkhsQTRx?=
 =?utf-8?B?YWJVVldZbnhuWityYjlNMzVnUmI4Z0hUQ3F4aUVDQWwvT2NDU1hYeWpTQ2FX?=
 =?utf-8?B?NjUzdDgvQjF1VFdSRlZDWlRKRk1KMDgwYXpYMWJSU2JKZDBnTlREb2phWUlS?=
 =?utf-8?B?bmNPTUdRZmQ5c0VKOWRqTlZRQktKRTFscGp6NzVZUmxHMnMySEN1N3JpMXFa?=
 =?utf-8?B?K01OaE1jRjB6V285MWlNdmdiVER5NEFvUDZ6VDJGK0I5Z2ptQThOMjUyT3Y3?=
 =?utf-8?B?cEhjbllQZjBGYXVzV0NqV3o5NTdYd1EzZjVCeEx1OTZpOXRYODdMbGxmVUJU?=
 =?utf-8?B?RGF0QmNoaU9nNmJkR285ai9GUldIL0dOc0dJSzVIL1hSZW1HbWlmVTVsd3hr?=
 =?utf-8?B?SGhzOGhEVzl2K0duRHlneUtVQWhqMC8vckZLT2tMK1JyMnUyZzFEMWJ6THlS?=
 =?utf-8?B?NXgrQkZ0Wk03OTRYTm1wK2oxcXNTR3ZtQmxBRlYvb1VHcG5UUEFGdlQwbnR6?=
 =?utf-8?B?aFpvUUNDVzF6OTUrbFVUVmNWTzZoanhKcDVtT3Z6bW9XdVpzWnJUbDFZK2Na?=
 =?utf-8?B?VzRqREhHS2hSYmtkV3QrQktwWVRyUTBWOUppT1FwZEphMTk4azM2NDlWWmgw?=
 =?utf-8?B?WjNVaUZDK095ZXVLOGFZeFZuSzY2YTJ1YkZTNkV2V1ozc3Bqb29WL3dzbEM0?=
 =?utf-8?B?YkdZODdmdGVsZWVKUHhvMHp2YzJNb0dCN1d3dnp1alg5U2tLeWNjZlpXM0pX?=
 =?utf-8?B?eXpNZkhOb0V1SWwxS1RJa1Z5Qm5PQWZZN055emUwbzlDOGtBWHpCMGdzekVw?=
 =?utf-8?B?aVJKSkZnS3NBN0xSU29BZUpKNDEwVVBKdFYrZjE1UUpIVktseEVHTjhhL3lG?=
 =?utf-8?B?cVFaVDhnekl4S1JpUVRLSFF0eDRBa2hFdjZTZUhsaTU5SmpvdU9NUHo2Z1o1?=
 =?utf-8?B?Qy9UeFZKSnNuaDU1M3dnL0EydkpoMjUzUWhPb1llZ2ZxUFZYZVpGZ24vNG4y?=
 =?utf-8?B?MTF4UW5lZzhuN3o0ZlY2VlNIenVMWk5Gd0tlc1ZFTUxGaUZMZG9uY2d2cjJz?=
 =?utf-8?B?R0ZlZzVvU1VDZVFwWEJ2aHF4eDlwQi9GTUVXd0JsVFB2QS9XYzgyYUkvZkdQ?=
 =?utf-8?B?QTAwMGNIaHlyMHBIK2dVeXBqbXFwS1UrYmVtd1Zjd1ZOY2luTnhlUDhLblVY?=
 =?utf-8?B?U2N2SVpFS1J5Q1R0MW11ckJmQ0NjdVZIMjVzR3dtanVhT0hGem41K3pBYzlF?=
 =?utf-8?B?TFg2bDkxbjRjMnlIRVhoTG1uSzZsK2tXMVh3a0ExdnU0K3UxamtpUHJLZHpw?=
 =?utf-8?B?OXcvSHJ6N0lrN04yeDZ6bmUydlgvVndEMTdCeWpCWlhEbnVPYWhHWXFXZktP?=
 =?utf-8?B?VDB0WFdHN01iRlI3ZmVRSjRhYldOTlZsNmlZVm81OXZuTEc3MVhUOVVqUU1j?=
 =?utf-8?B?bXhBcHhsbnJHS2pBOEN6S2MrT1U3RGJ2YVpKd21SbXM2RzdjMHVOUjVtMmc0?=
 =?utf-8?B?VTNRUW9kRTFzUjRMNU9VQXl0SEgwUENXVGV0YzdQbEhMUko2anFKcnNqOVE0?=
 =?utf-8?B?WFZMc3U2TzEzdXlXb0VZeVV0VnpYUmRsSXh5WVR5OThKamJmRml2b0x1TVVv?=
 =?utf-8?B?ZnZyaDZaOGovTGg1ZWVRNXpaT1dxK3pURXJidEE1ZjFvU3NaT2VUbTQ3VlMv?=
 =?utf-8?B?NUFVb1ViUjlZOE5jS3ZxcHBlSVBGbUZxVHhjakxTMXNiRVk3ZXkvSWZmVUpQ?=
 =?utf-8?B?cFZLeHBIRXVOVFU0MmVWRDRVbU1WdDgxK3FWak1BbmdpTDVTb2pqdHlSTzVI?=
 =?utf-8?B?bnNhZmFRdXdMQUxTKzg4cFBtanVUWVpLcUtNTUljWlVUMXZHNlk1Tkhja3pW?=
 =?utf-8?B?YlJZUTc0Si9naTlzZGx4MDdmQk5BU0REa0dzYktvb0FoVTNLV2VJd0NOSEVN?=
 =?utf-8?B?ZXdic3NGL1BiUnNpc0t5bUd2YnVBUG1kVDVxcGl1eHFMSjQ2NmN2Z2llc25Y?=
 =?utf-8?B?Ry9kSk43Q3daOUJORnlqbGRqVVRnMUdlTzl6ZUNPVmdxWCtYWDBqTHY1NG5S?=
 =?utf-8?B?VS9MRXJlWDlQeWt1c21PUFd3cHRzd0YyRFRHVXJVbC9MUGVDZGwwV1lvQWt4?=
 =?utf-8?Q?xeERZTaJyJpXk46s5Hd0cUhbRVFPKvOehMaX1?=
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
	oL8QpIwG3gsfUydw2N2MX6XKMXNX7xcA0AZlOUvjzONWe/1uJ8PooT/TqETQP+HnQPH+WfhqIwP4jnFtZ3aFh/UEiWsyzibnXjSaFWMy2cTX3kfE4/VIE4y+V1rEVQPw4FQxHzHybcrw2RvvkHtqzxHEuErzcdS//ZXdnclS1/F0fwcEUNcSNy/7lfTJCkk6kcWXXMLURV2xYbjV5nupH8o5O++kwnoMLCucfXxo5hvyUfpPlBieoc5rPLMwhgcq8kMBxd9rokEXMj6oB3p6ZAiCNYeTrRzi0lPfPQ044UMcZiuZ7kYAjdci4Ep0mtulLg2ncH+e3XYUEBIeDGNigA==
X-OriginatorOrg: marvell.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF7732E70AE.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 117cd965-0811-4c91-8ad2-08df5fe76c74
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 04:52:47.1438
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 70e1fb47-1155-421d-87fc-2e58f638b6e0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6XJhVQuflzjxuDNSU9fVn+dTYABhbWHrb3XjtVnoQK4tORM+Smp0eXeSzUdPid8AN6d+iqiq/D43KggUYDjp+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR18MB657931
X-Proofpoint-GUID: FYWOHIiE_zqtaGw2_Jcoxh2Pup3M9c-5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNCBTYWx0ZWRfX9YlL5VGu9VLp
 ea7H9nUNQ8eksNgYt6Pq2KR4uUxocQNRrh11Lrp3TAEiDkKvyvsCXuXbRVgZTPGPJfwtX85fr6r
 YzyhAB+kGd+4wW7F7VVlYiM2pNkqUME=
X-Authority-Analysis: v=2.4 cv=crwOAF4i c=1 sm=1 tr=0 ts=6b2a0221 cx=c_pps
 a=EbZLtURYOTQ0fwzjyAv4Ug==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=-AAbraWEqlQA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=EAYMVhzMl8SCOHhVQcBL:22 a=M5GUcnROAAAA:8
 a=VwQbUJbxAAAA:8 a=QIMC0PhdOOVgYWNezm8A:9 a=QEXdDO2ut3YA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNCBTYWx0ZWRfX0QqXoNRmOC4P
 LqMX9sp/+7T3s5W62pgC/474jw8sYZP67jhR2NjiMa3F6j8mF/1SP0eLJG7HzTTWN0iKuad8zQs
 1y3Ko49NztCLtzhq9OLRpwbJ7EhEyvWMSTOEJGspiDU8COEV3NkSSC75UwAIS5jSKCBy2lnhudk
 f70AWgpmg5viZTW3GiJZ6xjG0kEWAA9moF1SHmidx9YrlZZzm9EfuOYmQriTaNR/CoUgpJh76ch
 PIru96ExPzOwFC1s/u7nGtsHpXzwdQiVs8Gv1j3S6DdFxm2VRIFQjJjMcz2HrGv6et1AXPgQrk2
 GoQzmtOerwCZKKQCrzc6FkIXXeqi7y1WchczCnZOLJ/t+BegoeQld6OIdmGcZmZ0Rcw7ZqR6v1X
 SLNioAJbMOrtv6EaZ/lB98IvGlgWrTlUYK2wQjT62pjmejMf/pF+scBkRN+3FM0IDii3kbCTSvN
 Y6V7C1I8NBkkxZldcJQ==
X-Proofpoint-ORIG-GUID: FYWOHIiE_zqtaGw2_Jcoxh2Pup3M9c-5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01

DQoNCj4tLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPkZyb206IFlhbmcgV2FuZyA8d2FuZ3lh
bmcyNUBvdGNhaXguaXNjYXMuYWMuY24+DQo+U2VudDogVHVlc2RheSwgRGVjZW1iZXIgMjIsIDIw
MjYgODoyNCBBTQ0KPlRvOiBHZWV0aGFzb3dqYW55YSBBa3VsYSA8Z2FrdWxhQG1hcnZlbGwuY29t
Pg0KPkNjOiBCaGFyYXQgQmh1c2hhbiA8YmJodXNoYW4yQG1hcnZlbGwuY29tPjsgUmF0aGVlc2gg
S2Fubm90aA0KPjxya2Fubm90aEBtYXJ2ZWxsLmNvbT47IFNydWphbmEgQ2hhbGxhIDxzY2hhbGxh
QG1hcnZlbGwuY29tPjsgbGludXgtDQo+Y3J5cHRvQHZnZXIua2VybmVsLm9yZzsgbmV0ZGV2QHZn
ZXIua2VybmVsLm9yZw0KPlN1YmplY3Q6IFJFOiBbRVhURVJOQUxdIFtQQVRDSF0gc29jOiBtYXJ2
ZWxsOiBvY3Rlb250eDI6IGFkZCBtZW1vcnkgY2xvYmJlcg0KPnRvIGNuMTBrX2xtdF9mbHVzaCgp
DQo+DQo+SGkgR2VldGhhLA0KPg0KPldpdGggR0NDIDEzLjMgYXQgLU8yLCB0aGUgZGlzYXNzZW1i
bHkgb2YgdGhlIHRocmVlIGFmZmVjdGVkIG9iamVjdHMgaXMgaWRlbnRpY2FsDQo+YmVmb3JlIGFu
ZCBhZnRlciBhZGRpbmcgdGhlICJtZW1vcnkiIGNsb2JiZXIgKGFsbCBzaXggc3Rlb3JsIGluc3Ry
dWN0aW9ucyBhcmUNCj51bmNoYW5nZWQpLiBBZGRpbmcgIm1lbW9yeSIgb25seSBjb25zdHJhaW5z
IGNvbXBpbGVyIHJlb3JkZXJpbmcgYWNyb3NzIHRoZQ0KPmlubGluZSBhc20uDQo+DQo+SSBkbyBu
b3QgaGF2ZSBPY3Rlb25UWDIgaGFyZHdhcmUgdG8gcnVuIHBhY2tldC1wcm9jZXNzaW5nIGJlbmNo
bWFya3MsIHNvIEkNCj5sb29rIGZvcndhcmQgdG8geW91ciB0ZXN0IHJlc3VsdHMuDQpUaGFua3Mg
Zm9yIHRoZSBkZXRhaWxzLiBXaWxsIGdldCB0aGUgcGVyZm9ybWFjZSB0ZXN0IHJlc3VsdHMgaW4g
MS0yIGRheXMuDQoNCkdlZXRoYS4NCg0KPg0KPlJlZ2FyZHMsDQo+WWFuZyBXYW5nDQoNCg==
