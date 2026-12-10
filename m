Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892547;
	b=ggG0FuRgZnivtKHe6pveCioAjVl25rwQRJNj5MTRZPNs7uTXi+V3l6EYr4wKxbLvbT93
	 jK7DyWzTJ7Yl0Hff2ZpjPADnMoXrHtKM51d8Ngo2AI/erEhM/fiy3eXKcIcQ5d898vauW
	 a/HRjeXjyyGsxLGjdJuGiDtlUFPgsPH3gYH8sZoxurGTK3wMr1KOTy4X4tuRRnuY4Ci/r
	 p3cFF5zyau6qwIcM+zoWISi3O17gcLbfw0dBGQwNqXlBHBZyfDfD/1cAoIJJ3gyMeC7c2
	 pO64ALfnpAWKsNnmYr0i/DX/J8XGnTuAH+7d4xySkB7c7SO3zAlbjp3CyvusGif7jKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892547;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=Z2foOpEKo4zF6y7C0glLUyCpW65cNUqGKh0qyj5FZQo=;
	b=3DAkkxcSlSwcsTgINNhifOtjo/unvvsHJVm6NoILNXe8AdoWuYgYPKaR/Kl1H0M3M5y3
	 T3tPan4n56bTIGHu2uHADJ7nKEYEGeh79DEPk3BkPzJh7IafhqTTE0sYcX9FKBfTCx5dI
	 QUMDMWI7StJIM0l+nzsSX6cDF+r8cw6TEMTXvFh7O7xBxsZA8yewK9YVEwiX7nDsUPjZq
	 qpKzfUbA4/ygiVcuiWqj2cE5yOa/2dRFagREQo0THkEgs32Jxj69N2/jas9CvsyFVi8w6
	 5qZXlr/4WY0fRM7z/u/J9XREW/LtDjNzrWwPGGIPX/ABVrlNfXoYp6/UKGr4IDCgS2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=iTcDdskg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.9
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010009.outbound.protection.outlook.com [52.101.56.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281C3606A31A;
	Thu, 10 Dec 2026 08:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 281C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=iTcDdskg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mYdQxEEh0Hc1uqLsx6XEhvnhKKEHPgBQvL5VRaPgJXjgUgRhlp4ALW2wc+cu7k4KHpjSd1Wy0CQ71Eux8izp70oTNSOmTIiJ+vYmH9r/YcXwq/wjoMA56CDtB021YXK9D36wY/k+lpfkHu+nfWlvnfNOzvDpssO3IlzPJMW0qZSNCmx6Te23U2Kvll027qWe/nr/mGv7WCLHGhIeZ64HuYbBtCkzEcKZPdMk5xP+kVvKAUqOTkhtpmbMYSH8mIiHGqyUgNM9qG0vK8HiHxzRUXy9mnjl1lhbKzTV9g/9SiRE/7Cx/iihedRynvrWVSkl9NskIOmBA16eIc0Bej/mwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z2foOpEKo4zF6y7C0glLUyCpW65cNUqGKh0qyj5FZQo=;
 b=bqbtOhD/FqWcYb0h5XHXyCkeDm7BEwmmZxjy8mDu63xhrGOkQIPJNopb2E8BRnqJskxAfXfWt7S2scCVxRVaAnMvpYQCtqkGsNwDnpigOjCCClqL8BDwBn9nnsw+AEV9J7u2rmYqhPAlPzf8NUrHF6BtHTt0qG0IWMZ/q0W/P1IxWHj28wtUdux3uBK2Pat3VGcgW/wtu4NmhuUjnEJ64NtZ/lhXhYaRWuQjCR8+MzA5B3PQq8mV/RQyKOozDMeqmHFHfVHnMn9t2BXX32WJiTeJ95ZSxfvdvDl/xo5Z0k+jTr2MRn7TWRu8UvDWv/mT07jjMZ71hACXhwN5L2AkWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z2foOpEKo4zF6y7C0glLUyCpW65cNUqGKh0qyj5FZQo=;
 b=iTcDdskgFEA5MmqyzmPex03foISPpatMLC6ROd8PVgStzyW7CWKeFRB7lW7ecYRzBSZBb02+dpucnfjM82k1g5SpUsLhWkutgfLpK1emaxCc5XagqXIUJ4BK6xqMUu/DYhX2/lA0vXS/mV7RLZf8hTfQsRnSB6ssXN3KF9o+BljKtq4Hv+JTXdMuhi/hfWwLy2Po/Jt05NE5JMjOX6vNfu0bgc0Gh1SwWYN4/+gVF8EL7VjWzwoDFwdhz6MecGi+Kly/UrUptPN541nKr8Cv7WntHMU1+GdGvAGvV+Nqpe5AVP9azH3QLnqO4IYXowPj+ZAkEb9nblTvLuiBq6HBsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by BY5PR03MB4949.namprd03.prod.outlook.com (2603:10b6:a03:1e8::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 08:49:01 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 08:49:01 +0000
Message-ID: <b15fe1d0-5666-4d93-85b8-63f6ebe90421@altera.com>
Date: Thu, 10 Dec 2026 16:48:52 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] Add FCS Random Number Generator (RNG) driver
To: Eric Biggers <ebiggers@kernel.org>
Cc: Dinh Nguyen <dinguyen@kernel.org>, linux-kernel@vger.kernel.org,
 Olivia Mackall <olivia@selenic.com>, Herbert Xu
 <herbert@gondor.apana.org.au>, Miquel Raynal <miquel.raynal@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Frank Li
 <Frank.Li@nxp.com>, Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>,
 linux-crypto@vger.kernel.org, muhammad.nazim.amirul.nazle.asmade@altera.com,
 tze.yee.ng@altera.com, chee.nouk.phoon@altera.com,
 genevieve.chan@altera.com, adrian.ho.yin.ng@altera.com
References: <20261210044711.21178-1-hang.suan.wang@altera.com>
 <20261210082130.GA11936@sol>
Content-Language: en-US
From: "Wang, Hang Suan" <hang.suan.wang@altera.com>
In-Reply-To: <20261210082130.GA11936@sol>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2P153CA0054.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::23)
 To DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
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
X-MS-TrafficTypeDiagnostic: DS3PR03MB097838:EE_|BY5PR03MB4949:EE_
X-MS-Office365-Filtering-Correlation-Id: 66f563d6-9867-4e52-f987-08df569a6fd3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|22082099003|18002099003|55112099003|10067099003|261021121427099003|261022075727099003|261026121527099003|261102123227099003|11063799006|56012099006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	HmXBZNjtfOmBvYl2Og7x/PyzxqradYo39yF+kSX9Uwyyc3V3Qrh8OPbedEbLTRrjkBe1xY/cx6PR6tobctaTNYDGJH38MUw61eOKGi9p0h6k8XvhKMYKarohlkkrkOSOt5UUZ1Iwl1dN9PiWnj/zqfDvRbrN9Y3fRhvCbFqOqoWz6Ke6QGIx+hGFdaFJoiwrC5hECDYiTRFUt+liwAX6GiYehYxANFrdpfaUdPa6vx4TFnAgq4LlyLJC419jMYh8ay8cQE12ZwlXq+ooGub9jNICDDX2uAFeEwr9RdvUrZjqOF0U6xTnx1L1NoXmyGgY7vOj9vlaeOVREL6MIvc8orF6yPByZU/mFu2mO2EA/MuTOY4QVUcGBbs8GKNhGYROue/pTmVnAgWk7Xqt2kaVIUMMzxTr2JSnQDhEMGIA8BgA8IyPIBZZ7g/WuJhsAl2ceTcpy4TMnw3Ksd6WUIukagispqMy/Z8LVhqO0m4rl03ejNl6/MkENIQeA2eWS+RG6sbcf4RPOu7UQWAxpmAFJz6N4qgu7UWGsRJbVTWJYo39Njhelph6wRAVzXC3sMYYWL+3gIk9e4GCIdx4Z8HU1j1cbzEf6iuWIvbRigBxaQYoPX/0ZgyVXeACbb6MRErSoo/I2yoiT0dT624iw1pyt+WSGMXHvnBfeZFfWxe1QK0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(55112099003)(10067099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TEI3ZFNBUkVZWlBNTCtGK3YzUWR6M1hRU1pCQVZGaGY2ZUd3R1l6cmVpbExQ?=
 =?utf-8?B?RllCS1k4SDRDRUpzQm5qVGpheHN4N1Z1ak9hWUxWeTlQVVdBNFEvRnR2c1BP?=
 =?utf-8?B?MzVocCtHdUUvRDc3TTFEQ1EwRFRiYmRxd1BJNzd3QndGS1RXL0dBTlZ4NVlo?=
 =?utf-8?B?MDRMZjJuM0JFQUJia3hkbTBEKzBwbVVEeFZLeHVTbm00YzZKUHl6azlGRzVV?=
 =?utf-8?B?VnNPaUhPenU4Uk4vNGZWRmpsTnN1NTk4cGlxR0dzWWtXUHk4Q2dNUlUvNlJV?=
 =?utf-8?B?N1pIRVk0cTFESTFXK0tSSlhDb2owK0dJWW9NbTlrQ2huemdQcmhidlhhYmNY?=
 =?utf-8?B?VWF2S0ZYNDdYbFQ3cnpuQzlnMWJLenNDVVR2SjZmZDZJcW52aklGNGU4bGJu?=
 =?utf-8?B?RC9UaEdYaklLOFVXVmpYb09yWVlOVWJVblRhd2M3Wkw4cWFjREVjaVQvSzJT?=
 =?utf-8?B?RUhwYW5BT0pKaFkrcjF2b2dwOHROcysvWEh2ZUZ6SHdmYWF6ZmRpRGRaNFlZ?=
 =?utf-8?B?RVZTU2prcUs1NkpGekNTMHkxaEtQWFRWSUQ2ZVBjb2ZGVnBscG53Ly9GMUxs?=
 =?utf-8?B?bWFRWFpra084QlR0cDY3U3RWOVBPaVhoNjY0RkNSVUJPUnZtdzJoRGVnS3g1?=
 =?utf-8?B?RlNDK1cxQmhvMmw2M1NqRVhtWGk4bmZqeTYzZ3YvcmRRcVdlSkE1WkwrTEJL?=
 =?utf-8?B?SDI5T1hwc2pUVE5TWXJTVCt1ekJkbVBHZnFvQXFacmdVMXNxQVpCLzZaMVFk?=
 =?utf-8?B?R3JxbU1Xc0huRjJKS1NGVmttUUtKT0FlNXU2OXRUd1haV3FPZnVhTDYyT1V3?=
 =?utf-8?B?dzlKZVVsU05mWk5KdWpTTHhFa0Q2c08ySW1tbCs1UkFFOExIRWUzRDB3VTVn?=
 =?utf-8?B?bVBZaWpibEtDZ3dUWFdsT2pUTDlKdUNYakRyNXUzVFhmSWVKOFZUZHFKaE1F?=
 =?utf-8?B?M1pnVjlrWGltOVdxMk9qZXdtNlRGWEpuK2ZYMXZ6SlJVWXR0eXJ6dXNXUUZI?=
 =?utf-8?B?V3VIaTVDLytVUGFLdVhjOXN0SWFCMUFhSGJHZHRvdjVIRXQxUDQxVVBKYWVm?=
 =?utf-8?B?SlNHblRVTkk2TTQ5dlZJbk5KaDViYWtPRXZsU1g0Z2VkT3pGZytXelVxSTJj?=
 =?utf-8?B?THcyZTRYQzVIcXR6YVA0OWNyb2szU2w4K2NhM0xUUk5HVSswZ0xhdHFyR2lF?=
 =?utf-8?B?NUlJTGF2bmNTZk4yNEVjODlrQ243aXVQZHpqS1pYMHlpcWFMbjhvTERybi9U?=
 =?utf-8?B?empvMjBoRmpWQU1halhHUG9Zd3RnWFl3Q0d4RXBLU25WSGFURFY1MUhNWm5D?=
 =?utf-8?B?SzlJWjBIMGFodjhkN1JON2tJNE9uNHFFRmVIR0xUZWJSd3JXbFVWOGpST2Q0?=
 =?utf-8?B?WGpqWDdOcjk5dnBBRXNyeFNxNHNBYWs5bXpweUU5OTVhVDNURnVIODhZMEhI?=
 =?utf-8?B?Nm1hYkY2WUVFZWJLM1N1QXNDaTRIZk5HTENhcUZDdlJnUm1uM3hYcUZJL3pO?=
 =?utf-8?B?MThBU1hUaE9MNWZwWGxLUFpvUmk4ZzlIVStqcy9wektMc2x0WGdMYVJmVDFJ?=
 =?utf-8?B?TWtSdWNXY1FpdVRibTZZcTN4RkxSRUVESEJaOWp5YmU2UE9JZ2RwSC85WUo5?=
 =?utf-8?B?R1gveWVLRHhnSCtreW5SdWVuc0ZEZEtzZTgrclBnS3NNWUdYeVE1b3M1MWhk?=
 =?utf-8?B?Si9DQWFmL2ZNVzBOczBWQWhOSCtkS0FlNllRNlU4VEdSeEhkYnlWT1VRaDlt?=
 =?utf-8?B?RFJ3ZmRSWTZmcmJxeEZEWGFrVFdweVdlb0VrVjhMTmVSNW93eFRDaFFXaTAw?=
 =?utf-8?B?Q2NOazZMSTJFQ0pMTFZhZDg3cjc3ekk1OW9jbnZqRHp4V3FvSUhrVHZQOFk2?=
 =?utf-8?B?bGc4WmN5Z1Z5RTNVa1RLZ1ZsUUFHTlllV3NoSDF4QlVDU2JtMGZocFk1bWNt?=
 =?utf-8?B?MXdBdUIweUZORlRDVzYrY2Ivbjc5Q0lqb050TGZJVE12MkxjaE5IMmtMWGdH?=
 =?utf-8?B?N3F4Ukgyc3hJK01Rb0h4akgzZEdKSThWTXpIWVkvR1hyNkFPSmpyQ0JDckpN?=
 =?utf-8?B?Rk5JTVZuelJyNUdYN2IrVFZ1YUZOdk1NL2YwakZHT2x1Y3FzZE1tZStldjNw?=
 =?utf-8?B?ZnAyaVloTjRUTmlsODdVWHBpbklSam5WbTU1b0t6cW1DZFNWTHVYMU1PemVw?=
 =?utf-8?B?OWdjK0xTTFliY3c5azdKQy9aejcrNzkwYjdEZEU2MWFEOHc2UjVyVHVHUUNL?=
 =?utf-8?B?OGkxMEgxdUFUZmZoTytjNHNUN1VWRVF2bDhyeUZBaFlXdlQ1QWpXbWF6U3J0?=
 =?utf-8?B?M2QxNW5BQVg5ZjR2N3QzNWRXMVFlR0MwZ212RlJYSWREdWNVSUF5bzJ4aC9F?=
 =?utf-8?Q?eATI57sDwxdZZ8bU=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66f563d6-9867-4e52-f987-08df569a6fd3
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:49:01.3646
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hn6UHE3wKByIiPZASAdavK9Wg+qPbyTQL2j/3MtL3hZQplnhnNs6Cvoj+6wHWhRwK2n7MPUY2R6CK8yOEXpUSdMJ6/9XK2nqd8p6x2M2uA0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR03MB4949

Thanks for review.

On 10-Dec-26 4:21 PM, Eric Biggers wrote:
> On Wed, Dec 09, 2026 at 08:47:09PM -0800, hang.suan.wang@altera.com wrote:
>> Unlike existing hw_random drivers, this RNG produces data only while an
>> SDM crypto session is open (for example, via FCS_IOC_OPEN_SESSION on
>> /dev/socfpga-fcs). The session belongs to the file that opened it, not
>> to this driver.
> 
> That will need to be fixed before this can be added to hwrng.
> 
> - Eric

Understood. On Agilex 5 the session requirement comes from the SDM
firmware, so the driver cannot remove it.

I will drop the hw_random driver and, in a new series, expose the RNG as
an ioctl on /dev/socfpga-fcs next to FCS_IOC_SDOS, where the caller owns
the session.

Please let me know if I have misunderstood, or if you would prefer a
different approach.

Thanks.
