Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236138;
	b=09skSt9HxkakCS0DrLDcJ/3M30YOzc9IJBGjEbf/Ah9OdFtRr6/7ss8T3KF/OIgzD6Er
	 JHmFvxeRPBWV4rZuNV0plhnSMyj0cKHxkG2FvJIIYalbiWxuMKnshAepqL0PYJAhajTJl
	 qvlBeLQYvdyEPWIuzEhUaG0d3LxEQ82w5eI9XGHFyk7jc7jgGv35DEqzXVHD1o8Brlihv
	 wvG4jdqzkbkKGcyxAjS/CDb1yB1aF6OLjujJLA7iiqJKgmobdb+qANT6OxjdrubiFnDS2
	 3KqS73kioSeR3V5KuTOjAILn+d9SjWXJUBKl6+/98BnCrujT3/GKJJO1cBTHC9+J+lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236138;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=U9kHKbOXjD59Eua0BBVA3lI2V9oodhCemkQt3wIn2vk=;
	b=zPnT2fDKodI7RvY2BsX4uzPDyrkBAKmMJCH9/uTTbu27AsNoIrOU1SBF0Q1g6AhEL6C6
	 ssFVcKWgoj+ajoOiy0bBbfIuZDJe34PQ+KT0EE9SqIYHWNYcmQGvk9NNU443mUzMCGWVb
	 zXO3APbITa3VDnvafcj69GsWeCNeTuvni62xhoZLF6uW4+P7eXICrackzb0byNDzE713x
	 Oe191WQZUKuXUmAMRBU3OtlH4Y0HFrp6hrEmtI5wN/251BVnqYc/cg3vHK/5db25k/HUX
	 7x1hbGlDoAeb//rTTCx5IYMmswopnpcQOhCLrWKHZIL/T62BTLZs+3RqbwMsEdejR2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S5U3rleJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.25
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012025.outbound.protection.outlook.com [40.93.195.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA66606A31D;
	Mon, 14 Dec 2026 08:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S5U3rleJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uOBEnOgS6lIBQSHMG7Rl2ZgPdYlu6SrxGUIXlywMI/o47NAVy7W8VR+FtoVKGZl7vxbmoNdsZamwfDO3HJymRc/nb5O9jtzG8WadumCBZRDeORJhnCz27uiFdntKhClQ+jm8st/Itpb1AyOD14+k7M16lnnGWEqE7kInM4+5NSlvWscDrrLN825VGMv2c1v1zoDH2JiGvG/BYYPQ6RraWPs7WY4WC+NPhkVDkzHMBHugPFYOYHayW9NdnGqCL0Eo3ZwQRa/wD8R8iflHwkFGCZZiGa5G5X95F1P3HhKVEx329deqhznYGYn6sP+sRPaRu7i+Hi/lmrqLATJ8U5h+Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U9kHKbOXjD59Eua0BBVA3lI2V9oodhCemkQt3wIn2vk=;
 b=Jbi6hxYFqxZbW+t0eXiOm6jT4M99KGaouirf5Mj+0n+SCzeZn1Le2YWbWHDWshh1btYC5lvAdEzp7h0c46Px3kkWSa8Xbf/bmmC4k777pn5y6YICLnfneBuH24t2N5vnulRocMDZoZiUz2bpBncthsK/khooyfPcynfmGifII7mqelXmNv5Jf83yA94Zrzk+XsquFzGg3sLTNvFZ0ONQtI5NpGtBRtyZ60iaB69BW4Z/X2Blmkvsxh+YKSAhJ8cXXBkS/hpUeCwiBCFtDIMpHDz/clI4Oz/EGVbhvUL0IIVm7WushA4a25vzaC9HsAfu20MfM/B2iO5afh332RF8TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U9kHKbOXjD59Eua0BBVA3lI2V9oodhCemkQt3wIn2vk=;
 b=S5U3rleJo2vJTw5ZeuqPtvQ/t5lksr6MTvnVzoddvsXVLNi3qldFojJl8Nb08JIA0yaeP2CaEbZlUb5cJDgRFIDpPVRB5etbUKeRuvxL3PG0l0HNruBh7fqWkcQJdMCJlMtNA4J8TVGdssIYkCuh6/m/KFyJZHPe5thdAGnCzrw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by MN0PR12MB5833.namprd12.prod.outlook.com
 (2603:10b6:208:378::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 14 Dec
 2026 08:15:32 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 08:15:32 +0000
Message-ID: <b1557d90-4586-4622-a78e-a93fa12a0ca5@amd.com>
Date: Mon, 14 Dec 2026 19:15:20 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH kernel 2/4] crypto/ccp/tio: Do not ask the TIO code for
 the SEV-TIO command lengths
To: "Serge E. Hallyn (AMD)" <sergeh@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
 linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Jason Gunthorpe
 <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>, Jiri Pirko
 <jiri@resnulli.us>, Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Ashish Kalra
 <ashish.kalra@amd.com>, "Steven Rostedt (VMware)" <rostedt@goodmis.org>,
 Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
 Vincent Donnefort <vdonnefort@google.com>,
 Randy Dunlap <rdunlap@infradead.org>, "Tycho Andersen (AMD)"
 <tycho@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
 Eric Biggers <ebiggers@kernel.org>, Michael Roth <michael.roth@amd.com>,
 Liam Merwick <liam.merwick@oracle.com>, Pavan Kumar Paluri
 <papaluri@amd.com>, Joerg Roedel <jroedel@suse.de>,
 "Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
 Santosh Shukla <santosh.shukla@amd.com>,
 Scott Soule Cheloha <scott.cheloha@amd.com>,
 Ackerley Tng <ackerleytng@google.com>, Fuad Tabba <tabba@google.com>,
 Xu Yilun <yilun.xu@linux.intel.com>, aik@ozlabs.ru
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-3-aik@amd.com> <axvv1XmLo+r+1qZo@hallyn.com>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <axvv1XmLo+r+1qZo@hallyn.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0175.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:249::26) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|MN0PR12MB5833:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e37505b-fd98-44e1-e301-08df59ba6c24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|1800799024|366016|10067099003|3023799007|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261026121527099003|261009223027099003|260925022911599003|4143699003|11063799006|260925021311599003|260925021911599003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	wSUwUofHWeens9lUnZHGzi4bDIz3z1/+/Kz/vF5jbeG3oi8y1tQUOkTrf2VE2lU6yObc2a4RLdk8GixDkHkujGJyecc8L8miem0rx0vuyEkRTrUYC1a/TNTxJJazx1IbE3a2VkffPhaXaHpcp1nle2BCIESbYb4Wg7lzqVx6QP0SIK+LASInz71XoG8N6PGNHwD9qQVmIIBei7V4XPbvXYpz6YaIc/c4f1i+dHVdIGMxOzxGrO5GJJR1S982X5pm5BIGeSK2O3qMlqKlG6/qhEYhNkeQHq7C9k7bzirPbny7JdQ6J2ERHuiFXGdxaj6TflpxSlgFEYx+yf5KI1LBB9m1MX0kOnxmJmMCG/7VZLSfTnG5MxLt2dapPx2q5GqbB4dAbJnxBHFRerBNWa8UeK2kvhzJH7UWcgasC/dcT9rgsMKLcTD90rZ1bNuILnVRLlrA1kokXKTh4q3KGblBRY3qjg8LNw8s0Kn7NlPNkel90Jm92vmrqTZoGoQyGhf1tOvoKUtKVO3kMbEirTUzOEFFxLfY5ginbU2EBA//kFZJiiSveANHHyZ5BZtvmVV0KQFdlWV6jjqD6wnvSaRFJz50HQ9V+sO7GikBHJxKXlRDVg9UTKqZJwisAqFzkxjvRNcO8TSMdj+tdboW2yNFdSGGnEogEGB3ABMXV3cfRhw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(366016)(10067099003)(3023799007)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026121527099003)(261009223027099003)(260925022911599003)(4143699003)(11063799006)(260925021311599003)(260925021911599003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?elNlanptMmhXM2M2NUpBMis0eWJ4Nys1WmM0eGdGZktqMzNWTy9FQ05MNG5q?=
 =?utf-8?B?eTlVOElnZ2tDc0g2N1lMQXE0ZEYyc2cvcXYrNFVUZ2o2WmNhTVllaUhJZ1NZ?=
 =?utf-8?B?cUY3MElTaSszME1vTDYwMmkxdzlEV0ZlRlV5SDJWOTJhcXNrWE11WlZsaHor?=
 =?utf-8?B?SXp1OWltYkMyMG5xNEVJSjB2aFlZUnhmNnZzLzJtQWlDL3VZNzEvQXNvckky?=
 =?utf-8?B?NEZER1VyakZsS1BZZzdxZXRGN2p4K2FudFVGdGkvMEVCMHEwaUlCQ2hGN3l2?=
 =?utf-8?B?dDNSYkZGQktaNmxsYjdycXExMHk3Y2ZwUmRHZGN3UlcvdzUxdSt4Z3JwMktn?=
 =?utf-8?B?Rml3ZDRmbWpLTkV0M2RHeVBWcG1WUmRZWFhKTnF3SkNEN2RPRHUxbkp6aW5v?=
 =?utf-8?B?NmIrRCtZTjFIYkJ6R0dYanBMZGhJekNXNFRMTFJOajM4cEROYXdzdjdtQkpT?=
 =?utf-8?B?TUFVbW1aKzF2Ky9SZitndG9FSHIwVWN4TVpQZ1BwdmNXaFVzelUxQ2JtU2ZE?=
 =?utf-8?B?UjhSZm9mQW9xS3VGMWd5eTNxWUxsUktQZVB6MTRnQjkvZEM5K09ORHpwcXph?=
 =?utf-8?B?dVc4YnpERXR4TisxK05DY21lbWdXV1ZmSmlsaGMwc3p4L3NmSk5zbnVoS0ty?=
 =?utf-8?B?Ry9Id3l3UWVFaWZndnllR0VkYytsUUx6ZllSaTBKK0ZKWmhkRzAxakxYY0hs?=
 =?utf-8?B?cmJJbUh3cDdKYnUyOVNQQkNBaTdMWC95RHJra0FXTDV5V0x0cm10Z2QvSDZr?=
 =?utf-8?B?eVVOMjlnQWNyT09kU3pGNytWcTVtWGlLVlVVaTBCYmRWUXZlSGd0WHIwbXNr?=
 =?utf-8?B?RGRnckZZdnJQS0paQmd1M1JJN1Z0MTlRRU1lUzB3S2hSRU9ad2p1N21XNUhw?=
 =?utf-8?B?Mm5ueFZPejVyN2xEa3pPME12SHBCRkpNLzJQMDZFZGpsU3pnMzJnTE1iejA4?=
 =?utf-8?B?bko2cU9MNEtvdEltVUpHSnIzcXhCVTM3b3NyUHpad1BKYVNQZXl6WHptRXls?=
 =?utf-8?B?TTlMWmd2V3kvS1pSbFBIdE9WWjlzTjU0Yytrd3ZvaWpmbXJ0OTFidWxxbXZh?=
 =?utf-8?B?ck9qSXNwaE82RDVFVnVPMGZrVW50MGJJY3E1VXhHQk9kRTlPTFhTdGE0YnM1?=
 =?utf-8?B?dDQ3cXg2UlJvTmNhTzFEakJoUmk5ZVIyTGZkNVpENHk5NlZkbER4cStwaTZB?=
 =?utf-8?B?YU1UQUZ5aDUzaCs2ZnVrOU96UDJObGloODRWTFhROWNjOVpDSGwwVTZVdkJy?=
 =?utf-8?B?eDBZR0t1Q3J1UjZSaE9GV09qby8velJkdGxqQllnWkRkWlNFVm5xQWVmZzBC?=
 =?utf-8?B?V3ZHTUZ1RExqV3M0MGNOWGwxMkFYdWVGeVlWTUt4SkdlOWx3N1g0U081a3lL?=
 =?utf-8?B?Y1BKVFY3VFFRZlRiUE5GcGFWbkdIdUJlL0xGcjJ6OTUzYWJtME1Ua21MSXQ4?=
 =?utf-8?B?WG1ib0FrTmZrTzZxcFZDc2oxb05UeWVLM2VaaWhLSGJiNmlwVmx4Vk5SM1FB?=
 =?utf-8?B?Z2JZKzhwU1FiajJyN1dkckpSQSt2YmoxUzRROEEwNjJHWmFiVEorSUhxOVZk?=
 =?utf-8?B?MlBteUVxTENoMWtocEd6bW0wOEwvZ213eVVkVkFpaDloSEQzSk84cVNwc2tJ?=
 =?utf-8?B?emcxQTVFcGR3bEhENVhoWUFweUYrK2tEN29hMit4Q3FoaEdSZWhqRWEzVWx5?=
 =?utf-8?B?REJBeE5ZczJ0ZlZLN0VCTXgrcWpucTI2dCthb3lheEhReStNbER6RE0yalgv?=
 =?utf-8?B?K2ozTDFRWDRCaGRYOUlsK0hiYnhEYTZQUkwrTFFsSnF5SFhWS0xNWVd0Mmpq?=
 =?utf-8?B?akZuZ3RnV3RlVlc1cHpKUGkrU1FzR2FlY3RaZzRDR0g1ckNndlliS3hTY3hP?=
 =?utf-8?B?VjVJV2YzMzlFOStibDV5UWhUNUpuY1k1alN2TEdqTmMyUHBNMEJFajNHb29V?=
 =?utf-8?B?Qno5VWozdnc0MjY2VU1LeEFjQWh5Qis0UzNnU1oxNGgzRnV0NktxZzl4L2V6?=
 =?utf-8?B?aU1xdFo1YkhabnJhcUtKa2NOeGZmL2NaeVY4eUtSNkRTUkI5SzlGQ0pON21N?=
 =?utf-8?B?YTdXVE9qajFObFRiWjVJTXJNOXlKbHFlM0NhVW1wY1EzUDJLelZCcjZyZXRR?=
 =?utf-8?B?ZnQ4cEIyMVI2SnZBbG5Fai9MVFYzbFdNNm9oMUpOQWM4aXZQL0NySkx2WU5Y?=
 =?utf-8?B?Q3JBQlBjenJYUE1GMW4rdVpsSG9YcWZMQ3hSSVd4dkk0Vm9qTkhjZGdZalUv?=
 =?utf-8?B?Um4rMzhNT3owQm9STjFNalJhWTVFS2VzVWFxM2s3WXI0cWdqVGFDVklELzdh?=
 =?utf-8?B?dXZYUUJueHFkWjBPZDBnS0cxNDZUTWhEUGc2UDluY3RFOXVJTkEzZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e37505b-fd98-44e1-e301-08df59ba6c24
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:15:32.4067
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8WWjg9XbBqES3DRJPzPLyZISwmqxEXUE6KCqTlN5KP8cHB0sF6UILon443I+5GIKwaYI0k6yNWTI4O3TLOh4Cw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5833

On 11/12/26 23:43, Serge E. Hallyn (AMD) wrote:
> On Fri, Dec 11, 2026 at 09:38:11PM +1100, Alexey Kardashevskiy wrote:
>> sev_cmd_buffer_len() asks sev_tio_cmd_buffer_len() for the size of the
>> command buffer of every command it does not know, which makes ccp depend
>> on the TSM code and its list of commands.
>>
>> SEV-TIO commands start with the length of the command buffer so take it
>> from there. This is done only for the SEV-TIO commands, i.e. up to the
> 
> Oh, that's scary :) , so
> 
>> new SEV_CMD_TIO_MAX, as the commands which may be added later are not
>> necessarily SEV-TIO ones and may have no parameters or length. The rest is
>> treated as having no parameters, as before.
>>
>> Since the length now comes from the caller, make sure it fits the command
>> buffer page. Remove sev_tio_cmd_buffer_len().
>>
>> SEV_CMD_TIO_MAX is added before SEV_CMD_MAX which stays the last one.
>>
>> Signed-off-by: Alexey Kardashevskiy <aik@amd.com>
>> ---
>>   drivers/crypto/ccp/sev-dev.h     |  1 -
>>   include/linux/psp-sev.h          |  1 +
>>   drivers/crypto/ccp/sev-dev-tio.c | 13 -------------
>>   drivers/crypto/ccp/sev-dev.c     | 15 +++++++++++----
>>   4 files changed, 12 insertions(+), 18 deletions(-)
>>
>> diff --git a/drivers/crypto/ccp/sev-dev.h b/drivers/crypto/ccp/sev-dev.h
>> index affeacb154537..7e288c499a270 100644
>> --- a/drivers/crypto/ccp/sev-dev.h
>> +++ b/drivers/crypto/ccp/sev-dev.h
>> @@ -79,6 +79,5 @@ void snp_free_hv_fixed_pages(struct page *page);
>>   
>>   void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page);
>>   void sev_tsm_uninit(struct sev_device *sev);
>> -int sev_tio_cmd_buffer_len(int cmd);
>>   
>>   #endif /* __SEV_DEV_H */
>> diff --git a/include/linux/psp-sev.h b/include/linux/psp-sev.h
>> index fab62228f9817..4f8060931517c 100644
>> --- a/include/linux/psp-sev.h
>> +++ b/include/linux/psp-sev.h
>> @@ -150,6 +150,7 @@ enum sev_cmd {
>>   	SEV_CMD_TIO_DEV_RECLAIM		= 0x0D3,
>>   	SEV_CMD_TIO_DEV_CONNECT		= 0x0D4,
>>   	SEV_CMD_TIO_DEV_DISCONNECT	= 0x0D5,
>> +	SEV_CMD_TIO_MAX = SEV_CMD_TIO_DEV_DISCONNECT,
>>   	SEV_CMD_MAX,
>>   };
>>   
>> diff --git a/drivers/crypto/ccp/sev-dev-tio.c b/drivers/crypto/ccp/sev-dev-tio.c
>> index a424fc4a9e9e7..c8c00e4acc1a0 100644
>> --- a/drivers/crypto/ccp/sev-dev-tio.c
>> +++ b/drivers/crypto/ccp/sev-dev-tio.c
>> @@ -847,16 +847,3 @@ int sev_tio_dev_disconnect(struct tsm_dsm_tio *dev_data, bool force)
>>   	return sev_tio_do_cmd(SEV_CMD_TIO_DEV_DISCONNECT, &dc, sizeof(dc),
>>   			      &dev_data->psp_ret, dev_data);
>>   }
>> -
>> -int sev_tio_cmd_buffer_len(int cmd)
>> -{
>> -	switch (cmd) {
>> -	case SEV_CMD_TIO_STATUS:		return sizeof(struct sev_data_tio_status);
>> -	case SEV_CMD_TIO_INIT:			return sizeof(struct sev_data_tio_init);
>> -	case SEV_CMD_TIO_DEV_CREATE:		return sizeof(struct sev_data_tio_dev_create);
>> -	case SEV_CMD_TIO_DEV_RECLAIM:		return sizeof(struct sev_data_tio_dev_reclaim);
>> -	case SEV_CMD_TIO_DEV_CONNECT:		return sizeof(struct sev_data_tio_dev_connect);
>> -	case SEV_CMD_TIO_DEV_DISCONNECT:	return sizeof(struct sev_data_tio_dev_disconnect);
>> -	default:				return 0;
>> -	}
>> -}
>> diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
>> index 06f09d4dfe21a..07dc237bcdabc 100644
>> --- a/drivers/crypto/ccp/sev-dev.c
>> +++ b/drivers/crypto/ccp/sev-dev.c
>> @@ -200,7 +200,7 @@ static int sev_wait_cmd_ioc(struct sev_device *sev,
>>   	return 0;
>>   }
>>   
>> -static int sev_cmd_buffer_len(int cmd)
>> +static int sev_cmd_buffer_len(int cmd, void *data)
>>   {
>>   	switch (cmd) {
>>   	case SEV_CMD_INIT:			return sizeof(struct sev_data_init);
>> @@ -253,7 +253,14 @@ static int sev_cmd_buffer_len(int cmd)
>>   	case SEV_CMD_SNP_COMMIT:		return sizeof(struct sev_data_snp_commit);
>>   	case SEV_CMD_SNP_FEATURE_INFO:		return sizeof(struct sev_data_snp_feature_info);
>>   	case SEV_CMD_SNP_VLEK_LOAD:		return sizeof(struct sev_user_data_snp_vlek_load);
>> -	default:				return sev_tio_cmd_buffer_len(cmd);
>> +	default:
>> +		/*
>> +		 * SEV-TIO commands start with the length of the command buffer,
>> +		 * other commands which are not listed above have no parameters.
>> +		 */
>> +		if (cmd >= SEV_CMD_TIO_STATUS && cmd <= SEV_CMD_TIO_MAX)
>> +			return data ? *(u32 *)data : 0;
> 
> I could be missing it, but you don't seem to be checking it here, and,
> 
>> +		return 0;
>>   	}
>>   
>>   	return 0;
>> @@ -863,8 +870,8 @@ int __sev_do_cmd_locked(int cmd, void *data, int *psp_ret)
>>   
>>   	sev = psp->sev_data;
>>   
>> -	buf_len = sev_cmd_buffer_len(cmd);
>> -	if (WARN_ON_ONCE(!data != !buf_len))
>> +	buf_len = sev_cmd_buffer_len(cmd, data);
>> +	if (WARN_ON_ONCE(!data != !buf_len || buf_len > PAGE_SIZE))
> 
> here you don't look for buf_len, which is a signed int, < 0. 

True, int vs unsigned :-/ I'll move "buf_len > PAGE_SIZE" above to *(u32 *)data.

> So caller could
> pass -1?  Is the caller trusted?

The calls are from another (TSM) driver so yes, trusted. Thanks,


> 
>>   		return -EINVAL;
>>   
>>   	/*
>> -- 
>> 2.55.0
>>

-- 
Alexey

