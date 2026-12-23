Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.156.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798019833;
	b=p4wJgJ55MqWIFfqp2LuK1tD3j6Q3okpSQDG3JkjtqOQjSaIX0PXrUf9slVfB4HD+roWk
	 Ko2XVQwJoe2fMFdx9tOUDcDAWkn8NsWec48RsS5T0LlgVsL01RuyEfKxhgVjlJOJT/cEL
	 b/qBmoD/NzyiZL+OBVt6r3hF3GSjaDk37gHb/qGwmCTBnaq2TwEXw5SRKnAMIKo/tDJzi
	 agO14z6s4YyOVAtZInuYbp6gvlRKFjLR54bFS/bnEhb5Rebl9GJjj7dOsA/iiIHa28+LV
	 c90v+iM3WjkTW7CYe1EPl7FiImhm98e/JndmElr7cP00Ej6WSG4jzTmM+++ZOCmQHqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019833;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=4H+Z3Qfz8l7r+y55v7y75VQaGq0NuEUdTER5w+V2JNk=;
	b=buBU0HHtIm5RUUby/2y7PNGvIVjjspIU5Ic4wijM+eb5WXPOoliCgDZUiWigT2uM3+2r
	 J51aOfquNtEjLdqfibAExGcs3pzdELPKks6yd8M4jbN9ROFEc19Y0JZJqLBmVFJvf2fAS
	 42wWDE6oI7Bupk1D9WZb71OunU7h2imn8bT39tfQBMU1vSk+qd0oGi7mr7EkQI1lXqUE/
	 o/1thElxrGEOn+kllGnC7fAfewixpfXg/J8VAQ/A+aKC4YyGtgpzfWONYyQVHfBblrTz/
	 kehsUnLkZU429BSmGeEFJ7E2x/mD2kGA4SueCUzntmalqD8R+R+nLZe/9aE0rYaoUUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=selector1 header.b=q9+YoEKB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6272606A31A;
	Wed, 23 Dec 2026 09:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6272606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=selector1 header.b=q9+YoEKB
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pL0c2423864;
	Wed, 23 Dec 2026 01:57:03 -0800
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11021119.outbound.protection.outlook.com [52.101.62.119])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jqpcdv333-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 01:57:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BTu4ifZQaWVfLR3L7JcjhNXACQ61x15E+1ueH4ZVROeckgLNDKw/kLfXiduPFzmfkHGsCDcEf/a2sBTQGJPWVuMSaOU8Rw4s/68pDFwbu60YM/JSgOwivTqjFBq5K4WCgOWetOjeePKXU9RcWk4dz7GmMcCOMMO54YW16Px0lAkr81LLt53NuKT/57/X98SxgW1tzxjxsCKRFqr4SBXHlYL21qTmPzZRm/M9m56dyt545+TCuJx+Q0KsoroVfPsF+d6fPC+dPToKU8bkebAXZyH1KHxhKC/BdmzfBIN3S+9uRpXQxIJd/TC2pq88XhsANUnDCAt0uYq6ByL+4kCgzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4H+Z3Qfz8l7r+y55v7y75VQaGq0NuEUdTER5w+V2JNk=;
 b=yoVQSxr3yq38uixUI7qhrnMnk6tOryWg4NoXRcFFizbBdpXceauZtBUh2AhIRDfg0uD9sq8QawQrMfqGcTPPoJAdOjWbCmsHYUUNrkVupkD+PKLsGsbsycYbORm+ftMpFt9TMUG3bC1tV84Yy5ydT13gpXzKKjHZOtkWPhTEC6JfCzWSyUiUom9M2gNx0/2SatJ3MSLxB2JGlDZIL/b9BIWzmjG412GA4myoUGfTXlJlyZGqbuK0thwixREERF526nzVd9bJogy1NTbLUwp+u28D541wPpggkN9lAs0YSTHVTJv+ne+DAKRcd+EJ7i2mgW1c92fcDaqI36NY20Yy2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=marvell.com; dmarc=pass action=none header.from=marvell.com;
 dkim=pass header.d=marvell.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4H+Z3Qfz8l7r+y55v7y75VQaGq0NuEUdTER5w+V2JNk=;
 b=q9+YoEKBFGGWwKQjfHS1P/usRopGh0IUBOr/3wxwXWpkspc3d3UQZbdoyNwKceJiE0oX0L2lHBrXGIrkgtZORel60b50ckGZzo4TFb2PdlU5gmpyoTEN1qQfZHMrd2I9JpAnRTRVSdIWrfDP663nPZrfhG+rGpH/yPZ9Hid6GoI=
Received: from DM3PPF7732E70AE.namprd18.prod.outlook.com
 (2603:10b6:f:fc00::6af) by LV0PR18MB555924.namprd18.prod.outlook.com
 (2603:10b6:408:602::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 09:57:00 +0000
Received: from DM3PPF7732E70AE.namprd18.prod.outlook.com
 ([fe80::21a0:a0d2:6bf5:daa8]) by DM3PPF7732E70AE.namprd18.prod.outlook.com
 ([fe80::21a0:a0d2:6bf5:daa8%8]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 09:57:00 +0000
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
Thread-Index: AQHdkQnlJrjn2wtgR0ST9/7keQdHBLdnBylggAFWPgCAAgV6wA==
Date: Wed, 23 Dec 2026 09:56:59 +0000
Message-ID:
 <DM3PPF7732E70AE19E69CF121E03DCED2E9CD27A@DM3PPF7732E70AE.namprd18.prod.outlook.com>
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
x-ms-traffictypediagnostic: DM3PPF7732E70AE:EE_|LV0PR18MB555924:EE_
x-ms-office365-filtering-correlation-id: 29dc3e40-f7cc-419c-d1e6-08df60db166c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|10070799003|1800799024|10067099003|3023799007|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|56012099006|38070700021|11063799006|4143699003|18002099003|22082099003;
x-microsoft-antispam-message-info:
 LwnYBbYMwgkOg6l/6Zhk+oVP/TwY0JQMINaMaH0vDfuaObkVpmTMCDv5Hut5o/WYppPtvpoidSECADj/RnEf8Ae5swWsf9k1QMWrNhMN+AegInAf7KxFvd//TbmBqBxy8ltO0qaPLS76uaxF3bnEhG/9NYI5qLjWEiyvx1iYHmAdR8BIoOj3K0NfwhGOnzsoxh1Uk/6/IYzq9gC9btIqtxqzolj4KYa2FiVut5XFzDebKuQ4TvuFi2cp9bK0lgnactJ651t4bVVsRT++gFUX1bQ1OPfh8BJOeex+CFArwnx25MuuhiaRtF9Xyo9KPzx3R5xBscyA8UgrseoS3GnGHnr1qvFlC6LTuYa6HSjXDZbHoq2ibP7uF4GGJ4iEW7YWrfJs7Mb0M0RgX0aVZYnjVQohCYnZCeRO1kFG3pRWAMR07L6lTmexDb7J0sdNq4B9VMECS7zDhIK3XBn16GJp74Fokkef08KZxFEAHcX7FMvwbW9bCzpuSTJchDxymEPmb5b+wqZOFGBEpYIprqBzkAo/nnx9yaVe1HKGMSRRMe+6kBsZ4aNDONQJcuja5hgpSnASCjPNVSVlwecOEx/jyHIr86Aqf5GNcbXBhjeMuuVyH3MeGHEEAonxuHr6fl1PEjyseStLqxEyzFaBc68mxo5+pQ5GMbDN570J+UBrwCqjdKGFOs8uf3aiLveQy1CZWDPnEWvJkLt92NOqBon2gA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF7732E70AE.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(10067099003)(3023799007)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(56012099006)(38070700021)(11063799006)(4143699003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NmNOY1FYZnNqN3Z4RkNSN2JCaEYxQjdLM0NOQTR2VTRIS29uYmFYY0NCM3dR?=
 =?utf-8?B?TVdSNkpiSTFZN2k2TkJKNTFFcHI2VVIxWjVGcDY5cnFkd0h6TDREU0VzR1Bi?=
 =?utf-8?B?ZVpSZWdnVncyVmUwSlFQY0RVYktpemROa0RCZThIbDJzY09HMjB4NjExTHpN?=
 =?utf-8?B?L2I4V3Q5R3YrMzZVMDZKbW9LSTZoY3NJcVNPWS96ZkRrbW9ZSXRpNkdlejJD?=
 =?utf-8?B?azlTUzFqQmswR3lMYXJvV3Qrd0hwNjN6UTlkbjdBU1grYUdWMXkwL0t0UjZ6?=
 =?utf-8?B?Z3F2OFh0RG8reWwxOGtzeUd6ci9MOW5RdDNhVUVZcUJwdEg1djdITzAwbzFW?=
 =?utf-8?B?LzA1OGZWVlUwSjdqbWpOaU84MHh1VXNVYWJCdmhLNjdBclJiOTc3QlZ4UjB4?=
 =?utf-8?B?YXY4RklLb3Z1TXZJNThlMXBESVAzMzVZRVFYSnREdFBPZTB3c0owMDQyT1NV?=
 =?utf-8?B?WlEzSCtmKzdtTTdmZGlkeWgyMTBhV29GVWRPYzdwd2tGMXA4dzBJTC92M2Yz?=
 =?utf-8?B?VzBOYXhTTWRIMDdET0QxejVBZ2RvTVVIMDVEMCtKMkJBZkhJd09WeURiWllI?=
 =?utf-8?B?WmRyeGdMRnhOMnRXemxJTkVDUk1LRW93YTI4bUhEazVnNXNKcy9HVlhFSmJx?=
 =?utf-8?B?ZzFFdVdkdWl2WkxxN0I0ZUIvaXIzc3VvVStjbGxEckE1RzZiRTVqZFl3S1U3?=
 =?utf-8?B?djhzbkVVTUkvVmI4YnlhUFR1bzkxL1dPQ1krWHRGa1VEWEVVWFN6cG5VMTln?=
 =?utf-8?B?eGUzeVJpRTBxclcrZDQ2ZWYzVndjWkVveFllODc0NEdlQW92dHJ3THdtMDc2?=
 =?utf-8?B?TlkzbUQ2bnVXQUYrNzJ5OU82d1JSeTdaUXF3OEovTXZmWTlqQjI4NVowTnpn?=
 =?utf-8?B?MVJMQnptelBVaitSNlhmSlRtQ1RGSk5SQUNxRlNWQ0NEM3ZRU2NQVEJXanN1?=
 =?utf-8?B?eGRlMGZRT3lsOWNmMSs0bEZJN08yS2N1WExmcWhBWEduZFMvSEV3QXlmUlBF?=
 =?utf-8?B?emF2QStoV1daVkRPODNNS2lGRmdrU1g4VTl5WGxjdEVRTUJZdXF5T01IcGxq?=
 =?utf-8?B?VDhqb1owYk02Vkd4U3RvbGoxMG1aT0Q3Ynh1cUhNS0FRa0cyeThvV3hBUUpH?=
 =?utf-8?B?WnIrMVJ4cUZOY2s0Ny81d0tNcjNZMjlnME1laVNha0tpU0t3OXNrWTV3MVFh?=
 =?utf-8?B?SnU0azY1SFlUTCs3dWI4dW8wYy9nTWhTSXBoSnRDN0dONXFkT3FnOWs4TWpz?=
 =?utf-8?B?bDZoNUc2OVJkamJsSU9Lb2h2VCtyNldVc2NaQU5zQ2VMeXBYTHoybTVjcnVl?=
 =?utf-8?B?am9SKzloeDZ1OFp0OU1ZMWdWTTlQNmlwWjREVmV2Vm5xV0VNL3NDNnkzWmg0?=
 =?utf-8?B?UVgwUVRXNlU2b0RrcUJ6d3IwRWFzc2sxOThyT2VJYnJBa01yeDlKNWQrZjRD?=
 =?utf-8?B?M3BQQnNROEJYMU1SVmNnNWxEV3dmaG0wVm15dHZKZ1dFY2lzRjlxMUk5a0k3?=
 =?utf-8?B?S0gyQ1hvOUlWbjl4MW5sYlhMYWdnZDIrTEg2SUNIdHNEZmRsejU1VHdheUVs?=
 =?utf-8?B?dDdBUmFtYWxvQUxqZUU2NFROelNUSG9pWGt4SENCYTczbFZsRDdPb3h4bTcy?=
 =?utf-8?B?VEZlRjZETEpHcE44VXNPOHQvdUZJTXpMK2g2ZXY5NzNhclFHdzh2bzdsTnFK?=
 =?utf-8?B?bmprUzJ2alJqNURwSlZ6NEdnajN4UFRxVEpaajV6clZEd25RT2NQN3lQdTZy?=
 =?utf-8?B?Qk9DQjlSQ01jRjlsMWIyTXhWWTFmc2dBQWVJV0xBaHQ0OEZNVGExNEM4Y3B4?=
 =?utf-8?B?V25jbjFyb25EM0c3K244ciswVDN5aFFkcTFaV2REQkJhR2tsdmlTTUZ2Q1pa?=
 =?utf-8?B?a3RmRnQ4eHhRc0g3NWx3dGFsaGtMU0cxbUJMMXRCbDJkU1JwNFVJbHd5Nyt0?=
 =?utf-8?B?RHhpU2VuK1Vjck1zWUdBNWxWZ0dGcHJPM2xSak5vZ09RNENBVDM3ZXM1bzZh?=
 =?utf-8?B?alhBb1RtMzNmN1o4T1UzM2RFb3ZOV2hGbkhKRDhNMEE2T0xHeEZtaS9qV1dy?=
 =?utf-8?B?bVZvWG1CdEJZSmplVHBxTkNCK2JiMkdDeTlVMVY2aml3UjF2d3hwQmtweWJk?=
 =?utf-8?B?elp5V1FlS2xuWWtsSkU3TmpJUmZkTXRiYlF1d1FTRWdoUW52MkpHdndxMDgv?=
 =?utf-8?B?RytEelpKR3U3OU80aUsxRVNPVzFCaVUvTEZDbm4vSWg2NFRiVjEvcUMwVDNa?=
 =?utf-8?B?Z09JZnVSVkFyaXRldmxOTUZNcHNKS0IvOWF0RlpaNCt5eFhqNlZvUThzQ0JS?=
 =?utf-8?B?SFhIYkxWUWVBbG5JTVd5NzcrMmJUMkdNUzdhRWFTQUV1VUtnUjFWbVZrbDZP?=
 =?utf-8?Q?y1vlRDzuhMxA/YeiGwEaHGZ5U2m7jIjsIUTaB?=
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
	ea6el1szis32S9XKVID1fqIsYaiGxfsZ9t1NEPICJPxSm6cwzUZiKu+joq25pYuwU7i3B0TI2EyfMWhIM/QumqBDPB4izQQxrouVr6OYSzM0QYLte6dDl939T+BBPUJN2mEFb2JKURrtjTedpbwe41MkVejGolSd/eNO32HEHRHb117gBkF3IESenpYTgJOtPYv/O1O160l8RcAj1xiHZL+ERwFP1N3sz8A35obsDQbs6wEKx8rgpNDK53SDVR19lki6Tnc7O3yxK1sEsxu40SOZQq8OXdre+g95aE2MxrpQNd/iS/mtXBKyNS11p5cuDcSFVQXUKCNXSI8VM99xkg==
X-OriginatorOrg: marvell.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF7732E70AE.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29dc3e40-f7cc-419c-d1e6-08df60db166c
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 09:56:59.9269
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 70e1fb47-1155-421d-87fc-2e58f638b6e0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uU8LohRnqioSbkF66URSCEaKR1/FYh3Vmz17sar/OdIP3JMn6gjLtqyEQIhwEG3r/ErxWKGWl62FO74bi0fPZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR18MB555924
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNyBTYWx0ZWRfX9RH2ZWhHQ4zp
 fPX61dxAnofZaVPUm4npN9ZZNPqWDkOzPNkh+xBAX3paO5bKmV8hJAAIE+rrTdOnNhNHroEVZT5
 nFWBj39DgWZ/kHMa7GlVDXKgfTNKxk0d5IRZski4FXWOO7th5lv0AiO4nmX68Mz3CccqKxPjjd5
 F07jL7vT3WzQIEryDuZv6CAx8JNwwSRe/CadFxzbP+OhG1k2iLSpuxVgG94qPC1ARMpjbLrBFYe
 SEOa4nrC+e6ib/f+fDzL0pcuq3Raoyjx+cajVV+jOinXicnMn3cXIg86g0vGuKNWJPQvhIvhHc0
 DGsB+Eor6rqJCYefQpi5A1xEl2ClT3v5CPnsHjrCND1Rc2pV4ekWIFQ2svWsAhwuJqpf8VPI4Th
 u8KMN3iUe+XUgrqz+8zuwUm8pVyd2O1GOboYqedEzAx7WdAilu7JI8JbAt6S7cYTrL6AaelGmzk
 Z0MdNPkCNoq7ZMtk7xg==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b2b9aee cx=c_pps
 a=fuywEW2rJM+swHk9bKZl6A==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=-AAbraWEqlQA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8
 a=VwQbUJbxAAAA:8 a=QIMC0PhdOOVgYWNezm8A:9 a=QEXdDO2ut3YA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: yDaQu3Gv_Tb3HoPNIR-0QfDSwqwWsFTO
X-Proofpoint-GUID: yDaQu3Gv_Tb3HoPNIR-0QfDSwqwWsFTO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNyBTYWx0ZWRfX+gMCmCYmJIhH
 F8HitWni6FzK0Jz8Fl9E3j5HNamYVyV96paNCFvE5ih3wH0frf8zycgR49ryakJR4btA5FsgAg6
 ondvJ4NAH2o0cNgCS7sLK1uJaJqj0xQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01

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
bWFya3MsIHNvIEkNCj5sb29rIGZvcndhcmQgdG8geW91ciB0ZXN0IHJlc3VsdHMuDQo+DQpIaSBZ
YW5nLA0KDQpXZSBkaWQgbm90IG9ic2VydmUgYW55IHBlcmZvcm1hbmNlIHJlZ3Jlc3Npb24gd2l0
aCB0aGlzIHBhdGNoLg0KVGhhbmtzIGZvciB0aGUgcGF0Y2guDQoNClRlc3RlZC1ieTogR2VldGhh
IHNvd2phbnlhIDxnYWt1bGFAbWFydmVsbC5jb20+DQo+UmVnYXJkcywNCj5ZYW5nIFdhbmcNCg0K
