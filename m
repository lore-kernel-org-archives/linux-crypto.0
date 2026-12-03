Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796299815;
	b=nxi4Ds0xFldkEbBaOyD0pOODzaskmCjQpN+ogCFEASrshhps/kvnhsRJt7P3L5D9BYUk
	 o4jHmNd1X2riougJTc9IdToazpf399GjqtKc1jJVdUk7mFPwFNb80dYVyPBkertM79OHg
	 Fpr87xbUtxd3EypKxjdKl+s31Pt6qa2QUcTSBcS8dSD5LapfK6rDhM2jNW747F0zn6gQw
	 iwqWM9wt6fBXL9dJbMl0dAKASQ3QPdqQWs+IA4F3/XomFohmlrlI4JQwDV/I51ODp8qwJ
	 pW4Zi2MUdA9nknZ6WQ7WgU5NeBbyy2XCCdONsN4sw1/l4rOvW6rL/YdX9S5gsTyy5OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:Subject:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5amW8D5wCkmRXA1rdIH5Sq3d8KfI2GgrdRW/JWJkEP8=;
	b=UnuuwFXloNEy8uWn8swr8DQAkMJkialMGl7DN1iLP7Cqcw60PsVWJPkHFEMYLkVClzi3
	 SDCdz39pQC66wbA1KQE3Db8LUYTQcr53Ns62PSwbYEpL0pfkygNxEOaRsbVVnLYzHJbU+
	 qY6qJD8YSLnhnlLGYaeodlySiprjwvPqfXj5t+NWPfTwT3dHMk540CB3jOgSAwqhUbUkP
	 RhgBCnvlRRHJnybu0ITsT7bXKtRuZrfj46c9Q4zRaj2pbSbxCqEGITF1lnsaceUlbbjs+
	 dSOcjV+7tvG7yqEg80AAB0SwO5aRCKRdg7TazxMpLV/UhUspHARyFWw+z8HzWATi1VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=us.ibm.com;
	spf=pass smtp.mailfrom=us.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=quMFrMC8;
	arc=fail smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46AF606BCF2;
	Thu,  3 Dec 2026 12:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46AF606BCF2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=us.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=quMFrMC8
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AYjac1893436;
	Thu, 3 Dec 2026 12:09:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pp1; bh=5amW8D5wCkmRXA1rdIH5Sq3d8KfI2GgrdRW/JWJkEP8=; b=quMFrMC8
	h1egR1VT0H5uKAfxpEmwUVRhKy2uPv7MbEcGtEhCJ61DW4Im0XU3XIrOvZgdKVvR
	VLZfTGjd+w/NqM+WzKIjKUHCj+SAgyYLb4PZWFJy6LaeVybKAQiF440p1rzr/YQU
	Q5XmjewQdisr8dN0mi9MTJiKFun567+5ZuPJcEmtZvp3fC/77d5PUjQPjhmtkaHf
	elyRvUtBQj+F3M4OreCn4Nz0Ng9HIP+EJSLoVrNaDxCmnPRPBOUppw/o4zPhXaCJ
	gnUlWMLJwVxrZrJ3jiNQ9tVMKVjm2MqQ8SnUg7i7x8HPl2FCtE+6YkaqwsCCqTY1
	DL4MgkuPN0Cy2g==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010060.outbound.protection.outlook.com [52.101.201.60])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchxu95-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 12:09:52 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UCB39OC9mroCu3ON73LJFh1n/ekMr+txpXirAuUUQGSj5yJbYMSQs4rECL8QUI1lgudurb47zYo2PAnmxh3tgIOQOw8Nqrm7HC+ewdAmtJV1SmFQC7Yr/6GXKNtt07HVA7NeGKXDHwwjKWxfx39jUpzfLcOmVOH3DmiWpM+OQx/HfXK7e8BLu8v3xd2ffZ2wnNk50pC6ughUz4ghqGyvhXwmBI4/XNraneaAMaXg41CHJs9cA70QoOCgqs30LnqtMFLf7p67AoeE+A4AXxpmHlX8Bqyfje9Jg/0qcFEN9Oe3CqAae4dXksNJ7Rl04dxXfnR1HcAsRwUYPQeLgp/zMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5amW8D5wCkmRXA1rdIH5Sq3d8KfI2GgrdRW/JWJkEP8=;
 b=Qv2Hjr2zknqPCoBK0PUq84cI27dAn94xy5HDEEtaE869TA7WvoXF3y+iYIqmg8uxzgx0wNlEGINL4WIo0JdTOk7UiOnyihV9SZ+NfHi/u3BSw/JmtKgtxn6X3eg7udPFgc6ESkgwp8U8cATqOLPj3kWFnO6ydweY7A8p3O6h9lHisFvvrwI5H8qCuYNoFmy5ZAiktaRUJDQ8MxP+p3+DwpbkZd/zmcW+DomYz4v2xgkX7k4MY9zgXFYdqMx5TjssTE6WeGTAz6I8ohbiTVxpoPeST7xmQHu2u01vH2m9+XtTM4zAAhGH0bMyLaSB2A3QwmzlmC0KVGQYKdoqoselQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=us.ibm.com; dmarc=pass action=none header.from=us.ibm.com;
 dkim=pass header.d=us.ibm.com; arc=none
Received: from DM6PR15MB3768.namprd15.prod.outlook.com (2603:10b6:5:2b0::12)
 by LY0PR15MB782904.namprd15.prod.outlook.com (2603:10b6:404:218::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 12:09:50 +0000
Received: from DM6PR15MB3768.namprd15.prod.outlook.com
 ([fe80::c41:afce:ea18:2369]) by DM6PR15MB3768.namprd15.prod.outlook.com
 ([fe80::c41:afce:ea18:2369%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 12:09:49 +0000
From: Mimi Zohar <zohar@us.ibm.com>
To: Eric Biggers <ebiggers@kernel.org>, Dan Carpenter <dan@pereq.eu>
CC: Andrew Morton <akpm@linux-foundation.org>,
        Herbert Xu
	<herbert@gondor.apana.org.au>,
        Nicolai Stange <nicstange@gmail.com>,
        Karthik
 Bhargavan <karthik@pereq.eu>,
        =?utf-8?B?Q2zDqW1lbnQgQmxhdWRlYXU=?=
	<clement@cryspen.com>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "stable@vger.kernel.org"
	<stable@vger.kernel.org>,
        "linux-crypto@vger.kernel.org"
	<linux-crypto@vger.kernel.org>,
        "linux-integrity@vger.kernel.org"
	<linux-integrity@vger.kernel.org>,
        Roberto Sassu <roberto.sassu@huawei.com>,
        Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Thread-Topic: [EXTERNAL] Re: [PATCH 0/3] lib/digsig: fix some bugs in digsig
Thread-Index: AQHdgp+7hAGNMyb/uU+oyP1YMvmaubdK1xaAgAAHMYCAAFrbAA==
Date: Thu, 3 Dec 2026 12:09:49 +0000
Message-ID: <dc14dcfbd1a0ff17aabc36593276341fe78e3cf4.camel@us.ibm.com>
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
	 <20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>
	 <axEJzXaPNmEYtgSG@stanley.mountain> <20261203064437.GA69004@sol>
In-Reply-To: <20261203064437.GA69004@sol>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=us.ibm.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR15MB3768:EE_|LY0PR15MB782904:EE_
x-ms-office365-filtering-correlation-id: 3a94e764-1253-408e-3c59-08df5136547b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021123027099003|261028144727099003|261022105027099003|261022113327099003|261026140227099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 4qt9DRPhOJWDvteTac2t4tmOp8LPXl3Yy3daZVksBSnPZMVVmcgw0PDQLu+oZfunuHJBo90834V8O3+Mko4UtN3QbeZNVICNClpuM6cX6EgbBPAS1YTxikbRGRArtxQY6ZTfRTwMC1s3yDrutZHGbtefLj+H7TAt6skkuw95UFbGnxs2EEhoR8HL+q+heEBdsFrPQ229JX8cuYrEbQWcnW17Vibm8+gv+D6XWcwcLKl9g1ui2t52FieMyvdoR0jTE/y280nmCf1V0L8ouspYM2CFoPVJ2SM8u0BNrw8BFgVKAxH4U4gzHS7gFKjJ+Pt761UWpWNAB1pkz7nJAm5h8tX6ScPL4hcPU4MFWpl7fde+A/J8LCjmMKOMjwvTeAY8wLfPt1PR+of1JZsvsGN2CmUykPiljnFf28Q770mF40NN/L7XClgKXGyT1LmJvMMbBymj0O1Bpr6bBert0VS65Ew3wOlWrT3Tyon89TbwCyGUEsNpXFNmka30LrDPrWQX81y8/h4G42zrexQvvXYDLy8lfO5NzDxw6CVq9hF90XV8T+ZbM8+LPqj+ComF3rZ04htojKB09iNigKQT1vqZtenfMq3ftNrHDfA7rJu69QzhnCaoz6P4vN+VyymepHi6SEWL5XZuCxoFh8xuUOBKsuDQFDQ/z2cQc21KH9VO5v8n5zzo3AynggOwGgseAbdtZErCwv64X2HNkTmjMcH4oTxv/YHLiJorc3XISM4xU1c=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR15MB3768.namprd15.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261028144727099003)(261022105027099003)(261022113327099003)(261026140227099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?V0tCblQzejRBTUxiZnJwZWw3cnFpbHh4M2RxTnF4b09rWHVzUmR0SHRpNkE0?=
 =?utf-8?B?VUNwK3grZ3ppT0htai9USzRPMW0rbXJzNVlITnlFZzJDUmI4YmVuY0tIOHRW?=
 =?utf-8?B?ZW1VL0tVb0NMUkxybiszLzZReVdoZnQ0UDRTaHptN21UUFZxQmJBSXB6dmZo?=
 =?utf-8?B?bVE5TDJQVGZYYWlKNndRWENLQnpvcy9WdEk3ZTEzYUF4dEhIemFvUHdSMUwr?=
 =?utf-8?B?cVBzdVcrdk4rck5CSmtNZFFmZ2Q0T0czeUl3OHAvelRWWEpmamp1cmJpalZi?=
 =?utf-8?B?T2RUeGlhaFNQL2RFRnMrRmdROU5PdElLck9JbGFiNDMzUFVHZzdIU2VVaVlx?=
 =?utf-8?B?MUZlaHMyRjlURVp4NHhMcUZiaGlzVlh0VUlxVU85RjR2L2xzajhyakZiNGMw?=
 =?utf-8?B?TkRZT3FFazF1dURGdUxlU24yMUhteEl5cXJYVG1JcjNUUy84MW4veUJFMlg2?=
 =?utf-8?B?TEdiUGlMOWRwaVh4QmZ4VG5HSFExNWFEQnZ0K2pyYkhTUFJSRUtOdzVsdW9a?=
 =?utf-8?B?SEJSWTFRR3FueWdZcUEzcWEzcmZBZG4xWkdnc24ySWNlQndrcHRML1NJZXJo?=
 =?utf-8?B?NDJBaldlLzByc3czOUZYa2RoU1FzUkNFc2Q3bjJaMTdqVkkwRWpES3ZwdFRW?=
 =?utf-8?B?aGxTaUtNaFY5UjZUVmQ5eWJqS05BUEZnTVpkVjlZTW5JMHgvWFAwTnVOWXBG?=
 =?utf-8?B?ZitRelNuMUhYOTJsSCtxUXk4Qjk0MEdPdnozR0tzUDNkbW8wQWMweHVURVpT?=
 =?utf-8?B?N0Y4bW4vSU56NzVtOFpwV2d3SmtUZUJ0VTYzdUFmNnZuUXk2bStCZU5WZ2o1?=
 =?utf-8?B?MlJQb3h0UGkxdjF3T0dLV3RSeGZiT2ZTK09PRkx6TWw4Y3FDVk45dE9ieFVX?=
 =?utf-8?B?cG14WUo4VkV1MEFnNUNLUVRtNytjQ21jbmdVRjhPaiswcUdiZW8zVDNheVB3?=
 =?utf-8?B?TE1JVkRUVERydy8xRXdaYXpuOHNGWThuWlJJVFBKK1NvekIrbmNFdWRpUWZB?=
 =?utf-8?B?b3loUGNZdTVJUjJiWWM5U1FkWEw0eUlFSndFb2ErMk9MVlpSRWtER2RxdHN3?=
 =?utf-8?B?VmFuU2xtbjcvUExsT3VqT0hmU0tYZWVGT00vM1E2bVBIWkZ4MkF3ZkxPaWlh?=
 =?utf-8?B?NUNYaXd4cnBjNnE2VG4zb05vVXlKdy9QSDdNbUh3aXZ0cmNOM0RPYytYS1FE?=
 =?utf-8?B?d0VKTWcxYXZHUE9WVU5Pb3VQZ093ekg5N1ZDZnF1cjJ1VVJQdm8rSkZLbENQ?=
 =?utf-8?B?WE11ai9nWkdnb1FvNE0xVE45QUlXWVRaWTBvR29iclMyYmRnYytsQUkxZDl2?=
 =?utf-8?B?b3Z0V01tRERjYWdrc1daWHJzbXlzT1llM1prRkNqU0xSbmdZUmk0SjNONGFn?=
 =?utf-8?B?RDBHMlgxUThlUFRUSFhXeEY2MlI1VkFWQTF4Z2h2VDBDcXU5YzNFRmpvQm92?=
 =?utf-8?B?RkFlMkhjYXpyNk5CZjdsWmt2VDgzY3FMUmdDcWtEbVYvbTZRdW9qUzlXVERI?=
 =?utf-8?B?VGtlb25jTExabzFCeGsyWkNNYTJ3dU1JZXY5NDhvTzNpc1A2SDNjek10eTZN?=
 =?utf-8?B?eTdpYVBtcEVkSkVlY1UzYzhhMGh3VzE5Ni8zMUR2aDlTZWFFVWh5RVlHOE5l?=
 =?utf-8?B?YW5BZVVDNjdlSGx4bWVUNkNNb0lsZURwZFZvVDA3c3Y5RmdCck15Znp2Y3Nx?=
 =?utf-8?B?QmxPUTk5RmhYSGZmbDRjNk9tQk9jNzFWaHVFSHJ1dElHRGsrWEc2N0Y5ZW5a?=
 =?utf-8?B?ckRmb0ZhRkp6K1l4V21lMUYvcXBaYnVDeXFvUFNsUDYxTTRCVUlUQlk0aGt1?=
 =?utf-8?B?K25MZU9BTGtJYW8wTk9RWGs0VVZtNml5bkwrS1lSK0pONnFjRXJybDNvV2I4?=
 =?utf-8?B?NEdWZ1FLc2Z4NnVJODcwclNCdGJTcm55aG9uQUJIN1FtdU1tL3VXVW5oUFFo?=
 =?utf-8?B?RGJjcDE0NUI5ckMxRlVudVFGUEN5a2JKc20xQzVVbkdBTFFQZDZmbTBsRWdJ?=
 =?utf-8?B?QnczcXQ3ZlhJNXlra2owS29weW9xdi91RlQvWHE0K1VsWmNTbWdHMjM5VU1j?=
 =?utf-8?B?QUovZzJmaHcxdkw0R1NneFVzVk1JT2pJM2w3RjJhSC9BcHJNRk5iOHlkYTUr?=
 =?utf-8?B?M01ZWkFINFZBRGtvUUtkajhwTjVvNTJ6b3RoR285MUM4WmFiYjJJT2E0bFM3?=
 =?utf-8?B?YldqMy9qWXY5MEFpZGtkL1BPSWZseEhuMExyOFhkT0NLK1NzdWRtenRTb3Vv?=
 =?utf-8?B?WldidEhjaGFpdi8raXlrc3ltNUl4Ukl2clVaZldWMFVrVG4ySXVQUkRMbmI5?=
 =?utf-8?Q?xz4cK8w97K1ulzf4Ot?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E0871D54EA3594479550B391B0E592E5@namprd15.prod.outlook.com>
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
	KfYXMwlVjuiZZ49EV6p5ElPJwej21gXfGMzvwjC3ovE59e51J5N3iYaTOPLZqswCFT9Klq+Ym+SRHZHLooR2Gq+PRHgfvO5fE/hOfKFK8/jefivs0+rXBeUVIwImrI156E/Bpf6SgqporsgYs6AsTj2UFP2PqPYPtj07ODFI/dOLr0geASXRd9rmFQe7abFbGCgwEo7X5MP50UqSiO0ZwuexZDb6xxr3gs2CQXqJPVsNKwXnutXl2hdh0O/OwNfzReZF7UjCA2jqCH1QhexJ8NTsvAQIeAr9XP91Pq13WN27rdpDdkax5F4XiBR7IPopZ2oguLI/TGDHUQhGG3aSnQ==
X-OriginatorOrg: us.ibm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR15MB3768.namprd15.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a94e764-1253-408e-3c59-08df5136547b
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 12:09:49.7052
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fcf67057-50c9-4ad4-98f3-ffca64add9e9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pzNC4TDD0q8QHI8XSCwKg0CNefVRWx7VfTBed0j9c2s/QkSNJOJB9yHxo1jdazjPiDF711Xk0ifU+Pv9iRlKpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR15MB782904
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX2nlIwWxvy5ib
 nzQVgkEwoTZVw8lDuJExY+zUi3g7y9piSHs2HCjE6Q1xoULd5Rg11Yiz6ZXayk8mvFetKu9/6+n
 Qlp/1mWEUN1pqbevPRACv3S0aHSi8a8bvrdspVvZpeyr896b0AvvetRCfEIRCWIQWJa8BJZ1uhA
 JHjDbwBOF9mwumDGltW/kJ5ER8lmyDpTpGS230UwLcb0jUnGJrHMJInI7txg0V2WMhhGRgYkw6G
 nGa+137yCG70FBROFlSqy8Wu18V24FO8KyGUkKNf/6cgq6rMRTOFv2/KBFExt/KnrEff/aP5vwm
 a+7FeUo1oIvTq63nJ2+w+79fjqo/fA4375bv+BIyKDp8Bk/GiurZmJ46JdHYAn37wNxsIxxb5sA
 S+daUnILkumBGxa9Ehx8XOKzUpLxUCk8VzOXaN+jLcXph9oO2uojq0IRfM+pRV5gsTXjwcH++kB
 X0r0bjdlJAwbjEraXHA==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b115c10 cx=c_pps
 a=I+0LS1SYtwz2bRPArqNViQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=9T-HPDOZAAAA:8 a=Z4Rwk6OoAAAA:8
 a=PqDS8bs-Mb18FUvZr6AA:9 a=QEXdDO2ut3YA:10 a=PONNgiUjRR_v8ZwuZ4b9:22
 a=HkZW87K1Qel5hWWM3VKY:22
X-Proofpoint-ORIG-GUID: dG72_PliMSgkT3XRfQZPxgGt92cjjHOY
X-Proofpoint-GUID: Q639yZIKSaDbadujUgkcrfog2tdsSymB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX/gdnuAcAHNsh
 uBFjJzP6hhy8f8fR8glzQLdITGqp1PEquTmQpP1t04cwS/zEToJ2TLTqp3HP05uA3DKmj6QX7vz
 Pq1Em40D4s+axArY9QjAKKYJ/1OoA1k=
Subject: RE: [PATCH 0/3] lib/digsig: fix some bugs in digsig
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030046

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDIyOjQ0IC0wODAwLCBFcmljIEJpZ2dlcnMgd3JvdGU6Cj4g
WyArQ2MgbGludXgtY3J5cHRvQHZnZXIua2VybmVsLm9yZyBhbmQgbGludXgtaW50ZWdyaXR5QHZn
ZXIua2VybmVsLm9yZyBdCj4gCj4gT24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMDk6MTg6NTNBTSAr
MDMwMCwgRGFuIENhcnBlbnRlciB3cm90ZToKPiA+IE9uIFdlZCwgRGVjIDAyLCAyMDI2IGF0IDEy
OjU3OjE2UE0gLTA4MDAsIEFuZHJldyBNb3J0b24gd3JvdGU6Cj4gPiA+IE9uIFdlZCwgMDIgRGVj
IDIwMjYgMTU6MjA6MjcgKzAzMDAgRGFuIENhcnBlbnRlciA8ZGFuQHBlcmVxLmV1PiB3cm90ZToK
PiA+ID4gCj4gPiA+ID4gUGVyZXEgaXMgZG9pbmcgZm9ybWFsIHZlcmlmaWNhdGlvbiB3b3JrLiAg
VGhlc2UgYXJlIHNvbWUgYnVncyB3ZSBmb3VuZC4KPiA+ID4gPiAKPiA+ID4gPiAqIERlcmVmZXJl
bmNpbmcgYW4gZXJyb3IgcG9pbnRlciBvbiB0aGUgZXJyb3IgcGF0aAo+ID4gPiA+ICogTm90IGlt
cGxlbWVudGluZyB0aGUgUkZDIGNvcnJlY3RseQo+ID4gPiA+ICogQWxsb3dpbmcgZ2FyYmFnZSBi
eXRlcyBhZnRlciBhIHNpZ25hdHVyZQo+ID4gPiA+IAo+ID4gPiA+IEZpeGluZyB0aGUgbGFzdCB0
d28gYnVncyBpcyBqdXN0IGFib3V0IGNvcnJlY3RuZXNzIGFuZCB0aGV5IGRvbid0Cj4gPiA+ID4g
YWN0dWFsbHkgYWZmZWN0IHJlYWwgbGlmZS4KPiA+ID4gPiAKPiA+ID4gPiAgbGliL2RpZ3NpZy5j
IHwgMTEgKysrKysrKysrKysKPiA+ID4gCj4gPiA+IFRoYW5rcy4KPiA+ID4gCj4gPiA+IGhwMjov
dXNyL3NyYy9tbT4gc2NyaXB0cy9nZXRfbWFpbnRhaW5lci5wbCAtZiBsaWIvZGlnc2lnLmMgCj4g
PiA+IEFuZHJldyBNb3J0b24gPGFrcG1AbGludXgtZm91bmRhdGlvbi5vcmc+IChtYWludGFpbmVy
OkxJQlJBUlkgQ09ERSkKPiA+ID4gbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZyAob3BlbiBs
aXN0OkxJQlJBUlkgQ09ERSkKPiA+ID4gTElCUkFSWSBDT0RFIHN0YXR1czogU3VwcG9ydGVkCj4g
PiA+IGhwMjovdXNyL3NyYy9tbT4gCj4gPiA+IAo+ID4gPiBTb21lb25lIHBsZWFzZSBjaGFuZ2Ug
dGhpcyEhCj4gPiAKPiA+IFNvbWVvbmUgbmVlZHMgdG8gc3VtbW9uIEdyZWcuICBTYXkgaGlzIG5h
bWUgdGhyZWUgdGltZXMuICA6UAo+ID4gCj4gPiBSZWFsaXN0aWNhbGx5LCBpdCdzIHByb2JhYmx5
IGdvaW5nIHRvIGZhbGwgdG8gTWltaSBvciBtYXliZSB3ZSBjb3VsZCBwdXQKPiA+IGl0IHVuZGVy
IGNyeXB0bz8KPiA+IAo+ID4gcmVnYXJkcywKPiA+IGRhbiBjYXJwZW50ZXIKPiAKPiBsaWIvY3J5
cHRvLyBpcyBmb3Igc3RhbmRhbG9uZSBjcnlwdG9ncmFwaGljIGFsZ29yaXRobSBpbXBsZW1lbnRh
dGlvbnMuCj4gCj4gbGliL2RpZ3NpZy5jIGlzIGEgaGlnaC1sZXZlbCBrZXlyaW5nIGNvbnN1bWVy
ICh1c2luZyB0aGUga2V5cmluZ3MKPiBzdWJzeXN0ZW0sIHdoaWNoIGxpYi9jcnlwdG8vIGhhcyBu
byBkZXBlbmRlbmN5IG9uKSB0aGF0IGltcGxlbWVudHMKPiBzdXBwb3J0IGZvciB0aGUgSU1BL0VW
TS1zcGVjaWZpYyBvYnNvbGV0ZSB2MSBJTUEvRVZNIHNpZ25hdHVyZSBmb3JtYXQsCj4gaGFyZGNv
ZGVzIFNIQS0xIGhhc2hpbmcsIGFuZCB1c2VzIGEgYmVzcG9rZSBpbXBsZW1lbnRhdGlvbiBvZiBS
U0EgUEtDUyMxCj4gdjEuNSBvbiB0b3Agb2YgdGhlIE1QSSBsaWJyYXJ5LiAgT25seSB0aGF0IGxh
c3QgcGFydCBpcyBhIGNyeXB0b2dyYXBoaWMKPiBhbGdvcml0aG0gaW1wbGVtZW50YXRpb24gKG9m
IGFuIG9ic29sZXRlIGFsZ29yaXRobSwgb2YgY291cnNlKS4KPiAKPiBJIHRoaW5rIGl0IHNob3Vs
ZCBiZSBtb3ZlZCB0byBiZSBhbG9uZ3NpZGUgaXRzIG9ubHkgY2FsbGVyIGluCj4gc2VjdXJpdHkv
aW50ZWdyaXR5LyBhbmQgcmVuYW1lZCB0byBkaWdzaWdfdjEuYy4gIFRoYXQgd291bGQgbWFrZSBp
dCBiZQo+IG93bmVkIGJ5ICJJTlRFR1JJVFkgTUVBU1VSRU1FTlQgQVJDSElURUNUVVJFIiBpbiBN
QUlOVEFJTkVSUy4gIExpa2V3aXNlLAo+IGluY2x1ZGUvbGludXgvZGlnc2lnLmggc2hvdWxkIGJl
IGEgbG9jYWwgaGVhZGVyIGluIHNlY3VyaXR5L2ludGVncml0eS8uCj4gRG9jdW1lbnRhdGlvbi9z
ZWN1cml0eS9kaWdzaWcucnN0IHNob3VsZCBqdXN0IGJlIGRlbGV0ZWQsIEkgdGhpbmsuCj4gCj4g
TWltaSwgUm9iZXJ0bywgRG1pdHJ5OiBkb2VzIHRoYXQgc291bmQgZ29vZCB0byB5b3U/Cj4gCj4g
Tm90ZTogYXQgc29tZSBwb2ludCBJJ2QgbGlrZSB0byBmaXggdGhlIGtlcm5lbCdzIFJTQSBjb2Rl
LCBpbiB3aGljaCBjYXNlCj4gZGlnc2lnX3YxLmMgd291bGQgaGF2ZSBzb21ldGhpbmcgYmV0dGVy
IHRvIGNhbGwgdGhhbiB0aGUgTVBJIGxpYnJhcnkuCj4gQnV0IHNlY3VyaXR5L2ludGVncml0eS8g
aXMgc3RpbGwgdGhlIHJpZ2h0IHBsYWNlIGZvciB0aGlzIGZpbGUuCj4gCgpUaGFua3MsIERhbiwg
RXJpYy4KCkVyaWMsIHRoYXQgc291bmRzIGZpbmUuIEF0IHNvbWUgcG9pbnQsIHRoZSBvcmlnaW5h
bCBJTUEgdjEgc2lnbmF0dXJlIGZvcm1hdApzaG91bGQgYmUgZGVwcmVjYXRlZCBhbmQgcmVtb3Zl
ZC4gSXQgcGxheWVkIGFuIGltcG9ydGFudCByb2xlIGF0IHRoZSB0aW1lLCBidXQKd2FzIHJlcGxh
Y2VkIHJlbGF0aXZlbHkgcXVpY2tseSB3aXRoIHNpZ3YyIHRvIHN1cHBvcnQgb3RoZXIgaGFzaCBh
bGdvcml0aG1zLgoKV291bGQgeW91IGJlIHdpbGxpbmcgdG8gcmV2aWV3IERhbidzIGZpeGVzPwoK
TWltaQo=
