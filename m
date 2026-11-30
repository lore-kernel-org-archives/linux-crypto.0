Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037460;
	b=4KqyY7DlZ8DkLqI/f98pR/zvJYFkZIRScnwtPWl5FToZBwxzBPwMsOzoacrrlHd8V9t2
	 n7W1AcXdpRO6N3K2uB6CNY7+YPscmiqlmQ0KX+qBKGrJpg7u9FnclY/Zkd0Lposl1aWod
	 dDFyTVnUxEAalu634i6Y+uru188HqLiQkO9Lur14xOhDiC2Ckley0RsTCHh/xKXHGWuIr
	 Xw973Co1EJkaoJ6oh4s7syrFljQ8vIAYNPTW8SB4j8xmjhjAhrLeqY7Up+x155EXgBYt7
	 MG8cclZOSgV7q14jaG902m04hM9ZlpI+xY7FDpEW0HXsPdOEPsC+nSeCuH+OV2uY7DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037460;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qKIxTTcKNMnHXOZM4/ZAh7oflm2dboLcOuM+QzE6YW4=;
	b=DP2vMYy89XXyUcUhyjJq88fvwiFTGZNXIKHNLU4KUhl+bHgxW3OjwZ67ALYADFIQImo2
	 x1jUZJfuu1FSxzPKr9FRNQejZpMwuviR2PAWKc5tcvQ6ZYtjpUXueKX+EWMTd4DJWX1YZ
	 fht/6e14ISFUTWHX8UxdVunD+ktvkBpIRAUYLVEUDrP0967RTCc0pBy73VacEgxjKnmJg
	 s8KQufMe1+WZn8vuyYrAtycw064Ztpwv4Rp9wou9JHc+aXs9Mudm6nf0RBjU/tUf9UkPn
	 eBur4yz/TyooLIq3Cf+igcPankdjy93SHcrGvBoqdsPPI9FKT5sO3xNjmef8zSOJNeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=m2vfcqzn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.1
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013001.outbound.protection.outlook.com [52.101.72.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E31606A320
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 11:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E31606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=m2vfcqzn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DbOkJBSGi1fnqw+fiW1gNvCc6LGf9iPznItGplhIB57IKVTFdON4sFYS7Qa1RScrP2K9iMo4gs18KVFT6gqjnbSd7bjfBkRirfCkfrYX8AMaajLZVrnjxSg+EP4cMgFruHoLBadP1qyBdWZ5ND4u8HX7ks5wf2/TNGSuAxk7lOB8xYbyEmmVrPzzGFG1dNR4pPQiK9A6sTsWmGBHiBEoimW7eitlHMm679vAfVAmgvWEqSjUAUeWO6EDYWAuHe0PLs3GwW20pJEF9KXq4WGePvH4XXS7awNEQffPYhsuiCBVbAZhTajvuyz5XsDxfaRsl0rzazftRnqXJlaNCQLzMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qKIxTTcKNMnHXOZM4/ZAh7oflm2dboLcOuM+QzE6YW4=;
 b=SDelwaPWqChCtOwto1apN5iwcrI7uPS3bEDEdCZdlm8JCBAoCMULPNWD83a/soJXxY8NwLFT0NP2e0X56D28jDg244lDKy3XvAxfuGwoAa81zQG81P/eK5MbEnO6sDSktIy6/C5xdXRkXLyUYsrxBl9G1P46k0iQQhfPkhKxuVAex4TijRpwvMMXclwjDMbDYlGEWQ8N70OvvGW3LfmMmJo5RMYOEaMr940harwUKJpLTWomClXGsyO6zphRPyyP79jHuD2yYA2svTgayBa/aBYgMQXxqdtcYZ3jpBnxaM//B1E/N9cbZBF0AaaTJ0hxYLAHYAMYoiJXw8f4jTTAzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qKIxTTcKNMnHXOZM4/ZAh7oflm2dboLcOuM+QzE6YW4=;
 b=m2vfcqznXUs73qGNFCftwPmLAHcPwT4L+6/t0VCultWmRv4/pZMHosHOlOC5DWPTTZv4wUi/VCvCbBW8qbnw6LcqPMXRVjB2bVJm9O/GsCQ4FrVALByjMB63EkIAK2cgimk/PPklyzsS1ckewwNeV3+0pcq8fRVj9RT7apWWOVIq+6EzAN7eo0P11c7U6rpceUwXMRSnbo/GrQQRThINRbBkWwCV7cJAZ4nsIEj7zm1Tnie3+Dzc7RnoBKtA1TsZYrGsqrVVeV23lu0PWfCYmvGNXiLTpYgvSEgcaVsesLIMGmucpXW/IUAivH4YfjAeZNwQTPL83mOD3Wfwu0943A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com (2603:10a6:20b:4dc::19)
 by MMZPR04MB350073.eurprd04.prod.outlook.com (2603:10a6:190:52::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 11:17:35 +0000
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4]) by AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:17:34 +0000
From: Sahil Malhotra <sahil.malhotra@oss.nxp.com>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	kuba@kernel.org,
	leitao@debian.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: caam: Fix double free in caam_qi_init()
Date: Mon, 30 Nov 2026 12:17:33 +0100
Message-ID: <20261130111733.4088498-1-sahil.malhotra@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129073903.1614904-1-haoxiang_li2024@163.com>
References: <20261129073903.1614904-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM0PR10CA0032.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:150::12) To AS1PR04MB9358.eurprd04.prod.outlook.com
 (2603:10a6:20b:4dc::19)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS1PR04MB9358:EE_|MMZPR04MB350073:EE_
X-MS-Office365-Filtering-Correlation-Id: 10ff3573-6b73-49ed-afd6-08df4ed3888f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|376014|23010399003|1800799024|6133799003|22082099003|18002099003|11063799006|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	qwZRRu9Quvh+kgMsZsgld5XqYXyV0mpDSq0maLYU81z74yi8x45Okfx9PL+K+cZPz0V8MofPUhH6W5ocbB4XI4x3h+di/J6Zo31MjSj5ebStFpGFmo+VrawnCucbft+cWAJWZB25LF1qCb4kJlHVNYTANlN5L9jPO1s01XEvS3IUc13mmshpSHBBvV6hSQTZHPAuLhTt+QgFI3ZzxESjBUf9IcbwIZDXpK8IJMuKzfwAOJti/2BDYm0m1u49ytUSh+MpMNoeXf3dQOP6jjIkYuDxoDItQZbYH4Lb/P8al0KMZ+EcyR8+nCffw3+mG7/Z55sigoQLUrHaKX3cyVBAKns1hj3hseNtKDQf/df6yXvuU2WQKmPIDl6zadfX3kwUJ8byIOF/EippQn/YIiClSCil4/L1cgdbfW7tjZN8XIwwBaC6ZVewF1R9qw2esoCapTJfTcBtQY9Ig4Zc6XkCRdaLszrZGV9M3p3AuvdHDU0Hld7+ELs8b25c4dxODF/G9UR3NBqALi9jYJsbgntjDD7C2eExe4UHcTyC2MvC9fnkuXs3Jh8hp9v2KEHFx+emz2WisOTQOKjLoSQpOVpp/G97Y8hxcQVkNLHmxqA/UOdq8BVgAQbttWz6uwhvEfQQI5eb9Jnhs41bguuen69tZ6fuDy4AnKg36fPSopLD/tg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS1PR04MB9358.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(6133799003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Nm5tWUl1cnFDZjVFUnBKN2lWalowb2g3Z3FqN0F2OWpIemFibHM1Tkdjc2hQ?=
 =?utf-8?B?QzhzZ0h2WnQ3RjBmeXRKMzdudEJwelBCQm9oU2ZzMWtVdVMxVmx0ZDNuTmox?=
 =?utf-8?B?WjF0U1hyYkhneWJsNE5HZEZteDg4eHcxUU5CUHNjYk5JOGRQcTZ3NWl3Q3Zv?=
 =?utf-8?B?YW9FME4xOVlYbW9NdFZBOWg3U1dKeW5pSm9MV01KZnpCMmZYNXVHQWdUWjRr?=
 =?utf-8?B?N0JjZHA2RFg4R21xNnVYZHJvSFlPZEg5clI5KzBhb2tZVVorTS8yZzlFRWVI?=
 =?utf-8?B?cWJEdm0zSlh3QURqRWt2UGl0dXpWTzRjNFN2ZzcxQm5qNEVzSyt1aTZneEpS?=
 =?utf-8?B?dG9rbU1qZ0pvV0JFRy9uQmNOdFltMEZ6bjNtWFpySFVpblJMQjV3NjRCYnph?=
 =?utf-8?B?M2I0cWY5Q2JFMlh4NHJkVUpERTVBNEZINktPT1hoVDFlS3hTQjNvN3pWbUN6?=
 =?utf-8?B?TXhtYTBycGppbnh3Z1NCSGp1enJvWVlDdTVQazdDV0FUUFpoZ3lXcEt0NjlZ?=
 =?utf-8?B?VzJsQmR3cU5xZ3FPaVhieU4xcWVBbUk5Mk0vM2FxSzlId2JDUyswWk1vcmVi?=
 =?utf-8?B?b054ckx1VjdKWUo2Tk9KQm41SnlNRHpxV0duSkkyNWtocms0N1NLS2FDWmZH?=
 =?utf-8?B?MUhzYWdscGVlRmhGZDJpdlhLNXZINkd6WmVWbkpQOCtHM1JQcUhjdzMvMi91?=
 =?utf-8?B?WWhuNm1EUFdYNWpjeDdPQ0F6T3pOZ01jRlp3ZG5qYTNnUTdJKzJ3MUR4ajY2?=
 =?utf-8?B?Rlp4WjVlZEU5T0N0VzNlcXlpbnFGWWpRcWNnZm94eDVNRUJsbzJCalFoeW9N?=
 =?utf-8?B?S3hKVTRFbTNWcDJ3L0J2RTZrcnFnOG0reFJpMHVKR2l5MFJ3N2hFdk40NDBy?=
 =?utf-8?B?Sy9YMUNwV3VMeEpYVUw5RDlYZkwxQWtqbFRhZXhFdms3MjVsTVQ2VW9EdzZQ?=
 =?utf-8?B?WndLZ2VmV25kYWNPSFl3MExJaWRxRGloMHVoLzRRSWx1bjVXQko3dE9ZdWFE?=
 =?utf-8?B?Zi8zWlRxVUVTOHMzLytscUNzU0cvdnFiaWhja1JHTWJOdDkzbXhrb2QrdTJV?=
 =?utf-8?B?MHJESG03aDFtOXM0a0FZdDZyREx3MlhldG1QRmIzbHBZS081dlM2NFU1VnUy?=
 =?utf-8?B?bWxNSUZjYzlQbEVVek0xYUdHMGJyZERzVDVtSjY3NVI3c3FXbTVLeW4wOE9Y?=
 =?utf-8?B?UG9XOFZlWU5RRXFjclEyNU1qTVJ4VXdBVWVRTkxUZ1pHZkFWV3pqVjVUM2Jl?=
 =?utf-8?B?ZGtGYUVqNTllRVFMcHplTDRpR3ZSaHpEUW1kazhmQUxoRTJEZC9aSWgxcHAv?=
 =?utf-8?B?MUVBcm5PTEs0QkNtKzNsc2lJb1lzTlpQc1pKUWh1L3dtdVJ2TGp3UGhKOGZG?=
 =?utf-8?B?S3g2TzVXaVF6NWNrWHloTjQ3ZVkwWHpQWnpzYzdYZVFqbkRCZExNeTRGRUdj?=
 =?utf-8?B?aVMvMFdhY25IUmZnSlFsZ0NQUkFnakNxS2U3cWhUT1lPRmdtdWNPOG9VYXJE?=
 =?utf-8?B?RGE3S1dhK0x2eTI1azhtckVxR0Q4UC85MzdzWXF3Y0wxU1RLSGMyeGE0Q3U2?=
 =?utf-8?B?Vlgwd05VaFNrdXVHMkVXcHZWYWh1cmdkYkxnOEROZ2NHYU9WaDJTUDJrSHVY?=
 =?utf-8?B?TG8yUU4xeHMxQWpWbWJOWXlwRk9oc1pmMFdYVXRXNFVYNmx3U01naFdaQ0RF?=
 =?utf-8?B?YWduR254L2NuaGNvQm9JSXVpMHd5VmxtUTl2allkY3hrOFNaNExIeXd0dE5Y?=
 =?utf-8?B?akI3M2hQVjlZdVIwdStHRFFqRmpPOHdXUnRoYkxpVXNpZDE0UFhPMysvNWI2?=
 =?utf-8?B?RW5Vb1ZzS2dHcDhzYlRIMk13MEJEZUFoVXUrb2lFVmhhZ3NlZVkzWjlMOFU2?=
 =?utf-8?B?YWh2K3plblZxRTlueGF6bGp4QUJxYW9pQ3ExVDgvSXVLdXJWTXhuOGV0bnFI?=
 =?utf-8?B?SU9MNVUvbG9mUE5GRWtSVFhZSTNjQnhSdDgvVWFOemxUUGZaVVVHVVAvSzQz?=
 =?utf-8?B?VWRNL3hUUmlsWUQ1bThtUDl3WnR1TXdoU0phbW1aQjV5Y1lzQzdPd2xTbmpw?=
 =?utf-8?B?aUJ1ZFZpbFNiWHRTVTZMNUVoK2Q5TXhJVm1NQlRXQm9qS2M1c1Z6UGVpa3Mv?=
 =?utf-8?B?Q2xqbHJzZ2NydEYyV1FWd1lDSXlBQXYrSmFiUHhhTWdmbjNwakgrdDd2aGV3?=
 =?utf-8?B?VFJIa2pkZStXRmppZWRGMkZ0QUFPeWhYSkRqNnhBMlpLQkJpUXpJSU1DdDF6?=
 =?utf-8?B?ZXQ0eWtoSHB4anNtNGxPRUQ5ZGpyNVJBM1A5cFJrS0dxdHoxVmVacFlTWGtx?=
 =?utf-8?B?WmplMWJLbmRodDVFeEc3MTA2OTFDMTI1K1k1VTNSRUY1cEdmUHZxcVZGdE1C?=
 =?utf-8?Q?OG7RG0e9fpxn+XxP4ItOBnqGuwvJX8rTUz4bo?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10ff3573-6b73-49ed-afd6-08df4ed3888f
X-MS-Exchange-CrossTenant-AuthSource: AS1PR04MB9358.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:17:34.8346
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tlL4qZxgI3b2Q+mvMmv5CqySmHib+vlZi6gzoom6FYOs9Jf+0Ol5x/4BhnpBn65fPxsROH/4xFxqc3jsrjoJ3qZtwMEGYZouUo/E19SR25WInOYa5WyM1xTcYsHOGne9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB350073

On Sun, Nov 29, 2026 at 03:39:03PM +0800, Haoxiang Li wrote:
> If devm_add_action_or_reset() fails, the error handling
> function caam_qi_shutdown() would be called to release
> the resources. Jump directly to the temporary cpumask
> cleanup instead of releasing these resources a second time.
>
> Fixes: 82c81e740def ("crypto: caam: Unembed net_dev structure from qi")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Hi Haoxiang,

Thanks for the patch.

Agreed. On failure devm_add_action_or_reset() already runs
caam_qi_shutdown(), which kills and frees the response FQs, frees the
per-CPU net_devs, deletes the CGR, releases the cgrid and destroys
qi_cache. The fail2/fail/fail_fqs unwind then did all of that a second
time. Only clean_mask is left to free at that point, so jumping to
free_cpumask is the right fix.

Reviewed-by: Sahil Malhotra <sahil.malhotra@nxp.com>

Thanks,
Sahil
