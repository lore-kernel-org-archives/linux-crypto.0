Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286916;
	b=HTbWhftOJ9Bz+cUGbZPlBL3yLre6LS9/UZMUrybtEUZ8aEgiuFBUeQ9IAT6GcJ0SpYlG
	 NbS6+Km1EleOdTW6tgRU/mD1onKJh/k33rsNq5db+VIFXF9GOR3oqxjy6QHrylREWqcBC
	 0ixj03kf8MpS1YfIWPIG0J4CrBxedvX1j0aDazbyPzwBFKoOhAMmctU7+gQ6lc+f7YS5L
	 +vogG+LUd1pYJ3PFh/R5nFsnGw/si8x2A/4Up9D2lwKECeRP391lQglG5f+EJSC0BggcZ
	 KMJaG36Qqq5fxIM85GfShYYg36D+gb3pDWGSODj3h7+2kd8OV+3K7Wtz4BV+/wRTHfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286916;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=XM1calVAk9zosp3TQ6nE8zSU07/LfqUSis7aovV9Mis=;
	b=1q7Vl69YEzxDpi5ju7C0jNcUQsMBPz5LOXEPy/Xy5MKZr6yttl4t7rsrLyDKubXjkPGw
	 ebyHftKtDpVr1KS3QJQ0gEhGdfrVkUFBMdHAgLIunxirUrdwYougWELDua+TWuu2W5DOY
	 k0o3KpfP+8JzWEcTIytD/nYwfv8jvAF/b3C+1UsXd2qHM8WfKpYRkiRVJ8wLZX4y0l0Cn
	 /A7g/HB6pbMxqroSIJGUGx4gxMA8+9lLCWp5vS8z5qrj6uvNL0taZH6Y5gQuKQ17ukmqe
	 4FJVlDBJ8aRGlfuYIRjnSP1Wi0rGivjDtnZcDEpJ9cJD3LHTet9xfxRNnmGROOHYmfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AImVYiUH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.44
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011044.outbound.protection.outlook.com [40.107.208.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20D0606A31D;
	Mon, 14 Dec 2026 22:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C20D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AImVYiUH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FO0oRkkHl7E2/IO/W+9xhaUaSIW+sH1/ySzzZne6e+uZRataKuGRd5nGKdnl49oCh+e8JdYvlRqs2o7OAhmVeBmSFWE3IIEs7Z5bsb2EusyN6pfIcrI2EEryprgJxFw7Pe2kZ33MtAPk2rXNUvLx2KBgnW9XqCM0SGxcYgoiRdHk8A6XJnkaiocZXROkw60zpwsSGPPL7KJOxIfu0HgGz065pm0amp7+QQX6rUQ56pIiHDR+4xngVDMPzWB4sn+oeHlpDMwV2LwH15POX3AF63O1J6zdEIJn6OmJgYxLKE5bAzWRh1uslhc2tcQzMHKDmRKc4hoMfT592WGd4QHaxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XM1calVAk9zosp3TQ6nE8zSU07/LfqUSis7aovV9Mis=;
 b=IE6plGjpo+KOLwjET0At+qS+Z+1YzeVTZnBzTYRS/WUmnuaEF+i6rSUxVUYMaM0AnvDX0TakxcOLFXhnDV7Z+G7h0FuQGk4LJkHwf8OXFnKzMgMXmFGVgXpUn9eO4Y3I9L8c43Ph0TFD1NHyl3rj82oje+MpJlW3bJlz9uyPPWWi2Y5Y2iFkCn9y6Irxs/xqdY0BPvF0dKBFfEDlLut7Y2qcVKne0gwAlV1fIe6jRUyLQnUSzT6CKGF+KJVCWIrK6DFW+YH9oyEUm701U+n+E4b+fL8g8jlkSfTmaJE/cXniQULkZ50TzJUAtdU6m995MPgkrMITmbSQ+Lm6wWNEOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XM1calVAk9zosp3TQ6nE8zSU07/LfqUSis7aovV9Mis=;
 b=AImVYiUHsrCNNAkXN/yWN0w7mSP76ybICZ1mkRxM20rCOPG+A1YhswT884BcdjqvaqEfgpwMIJpPOQ4MMygyVRE7hyNqnKNFUILNb/9oggRIKwSCbizhXGGSUdE7/j3emXDnCp1yQvQ0Dy2JqNy7E2jdtwZS5SG120NycECQD38=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by DS4PR12MB9681.namprd12.prod.outlook.com (2603:10b6:8:281::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 22:21:53 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 22:21:52 +0000
Message-ID: <d24f1ee4-f6d7-4da3-b388-6074b6400151@amd.com>
Date: Mon, 14 Dec 2026 16:21:48 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] crypto: ccp - Add firmware hints for Turin
To: Tycho Andersen <tycho@kernel.org>, Ashish Kalra <ashish.kalra@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>
Cc: Naveen N Rao <naveen.rao@amd.com>, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207180428.1790508-1-tycho@kernel.org>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261207180428.1790508-1-tycho@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR18CA0049.namprd18.prod.outlook.com
 (2603:10b6:610:55::29) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|DS4PR12MB9681:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b6718ac-18d4-4b42-c601-08df5a30a68e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|11063799006|261022075727099003|261021123027099003|261009223027099003|261021121427099003|22082099003|18002099003|260925021311599003|260925022911599003|56012099006|260925021911599003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RiMvqMa623o9qnp7/CAfWVFIek7yDssJ3NssF6N/WblDYwVwJLT/Czm0AsBncbJLu+1Q8/Vt+cC1CuJn0byNhbz/CPuzLgwE6XdKstjdUAiGlDg0GaDzEauTqtzUNF2FpZtXJhN9U7fUtVw/KwMr7usHOo4UshvbJOWCSTiB2eEH43s9je4V7j0kCjl+RrFiaWhZB6jvHHMTdi5MFMAmPIM2Wj8P86eM4ii6qR983sZf8PS39sjJU95rOsdkbGDas4rBuScE+sdt+hsMftEdGUcPRRkfaAH46Vy50L0AHP+PglrU1MfiHZUSR4hrQkhlV/CEJJ8PvK0OhXIHM9GQY8T9O/8zpobXZfkEDLPSD/eH6eP1EB8nuKoF3/mbJQW1Mo8il6/B2+MK/QeGg2He5SadQeVI6SGr968B/rClcSZFk5g+wuBASRAvs2dbiRpz20jg+qF74Wia2izW3MkjRgUk77htbt7MSMKkq45Sj4adXdX/IRdRXtirUVWuU1tlnhww/jTFJgS8lOEreu9051iB0PuzDoCSbmqpFfr7URx/qPmolkFOM47/ksCj/9fP4LRQFr92JbG4fACmLOUpccYI226/7E05Et9RL9id+Sb0oldNZlun4vm2alSuG2TBhAEciZjdLxKYb6lKJvyG4R4iFoYrv7gymW1v7pUt7S0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(11063799006)(261022075727099003)(261021123027099003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(56012099006)(260925021911599003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ak4weDh6OWN6MFl2a0h3Z3E3QnlOOE10ajlRL1FVNEt0dkxSbDhJdXB3QVpR?=
 =?utf-8?B?d01pUDVDUS9TMnRaMTZzUHpGS0ZpMWR3ZlNNbDBkT0ZrWTVUenkxNUZubWYv?=
 =?utf-8?B?NWt6ZEVkQmlzeUU2RlY2NWZzNS9VL0FPTk1OZ2FUZGFTZzBOY2tQMDFoSkVF?=
 =?utf-8?B?WXl0emJ1eGxxQ3JsMHkxQmlqTFh4UmVuaFFtSUpLeW5lMGIvMmVDd1BjWUZE?=
 =?utf-8?B?Z1JaZTFwQUI3QTdKdUdqcmJyazByNExkeUtseGluK2F5TUFXYTB6akN5amJi?=
 =?utf-8?B?NW8venJHTWt5eSs0a1YrbFI2Y2lnenRvY3c4djlLVG9rS0Jod3pWSEdERDB2?=
 =?utf-8?B?SkJWYWJ3dVZsNzNxZFFEWkgzSlowQnJzc09KWG5kN1h5R3dLb2pBazdCdkt1?=
 =?utf-8?B?U00zNVdaZkI1Visva2hSWnd2U3hZRXZUU29PQlcwTzQ3aTdET2pSazlkZi8r?=
 =?utf-8?B?VlBzL1dRZzIvNnBpZitwZzA3SVJrL2FXSGVyZmNLZ0ZIZU13L0J3cFZKdmZ2?=
 =?utf-8?B?S0RjOWtUQW1aOFhTM0xBMkJGeXNIQjFtTlRpWTZoektheGtjbTNQVkVHTmE5?=
 =?utf-8?B?amV3Z0xIanlCeVN3bCsyT29sc0xvV3h3UU9Xc1FrbFcwSXJHTGN0aVA3dHNO?=
 =?utf-8?B?K3pXZXZHcmd0QUFuM1FLQ0M3S2MwWnQvaVpGN0pzMWVoNHJJN3FiN0FyTTBu?=
 =?utf-8?B?SDE0UlVRdGFwQXB5Zm9WcW55em1RZzMwc3Iza1ZKSlNlbkVJUjVJVnFmWm40?=
 =?utf-8?B?czdsc3BjY0h6ViswZk1taEFSVDVUaDlEaDcyLzVRNDlHQ0UvWUJuZmJObkNX?=
 =?utf-8?B?VE9LKzA1MittMG5TNlh3WkUzdk5xUEVjbUl0T1NWSWx2RENIamNEUDRTZExm?=
 =?utf-8?B?V1FSblo1TGlhWXZyZEM2YmFEMEFicjhTQWJ5akRWbnM5N21ieUwyd1ZZOUFw?=
 =?utf-8?B?cmROZ1Z6RVFLaENmbUROcjJmK2ZxRzZGbHdzbnptUXdaQUhmYmJuUlgwRFha?=
 =?utf-8?B?Q1FPczBjL05QVmFSLyt5dGxUVUd4VFEzV1FBcDVCRFlZV0JFMEFzbFlmRlVZ?=
 =?utf-8?B?enhjaVB5NDNnWFNCZUZqc3VuSUlnQTJNeDhYTmF2YzZJTGlYdzUvUHpoaFZ5?=
 =?utf-8?B?ZmFocC94NzBGbkNRSEJHeWJkdWtwMVNhcWtSL0RYWmNjUW82WStsRUQ1WTZp?=
 =?utf-8?B?d0xIODdIeHhjTWJjWVlaVGNlOEV6TVlCUmNva1V1Sm9JZGlUc1VDdFVIWWpk?=
 =?utf-8?B?MTNFSVhWempLdkRHS3FpRUxPeTFxMlQzQk9ZdEhiTjRXREl1ZC9Ca2FZK0Zl?=
 =?utf-8?B?UitGazUvbnBwWDZONUlmdXc0NngyL2plNXJWcGFoVkQwdWV1SGx2aks3aG9m?=
 =?utf-8?B?cjM0dVBTcS9yWDhEZUhIdE5Mb1FPaXVmREdLT1VsQlF5bE9mZy83d1ZoSG5i?=
 =?utf-8?B?ZGUxYnI4Tm1QVUNJOEU0VnkyL2dFYjA0UXRXSnYvbjBPaThzRk5kejJneFRU?=
 =?utf-8?B?RjVOUkhyRk1NQXhsbzZqYjRtZGo4Wk8yNEpldUt3YXpaSm1WMkdMdmVPS01G?=
 =?utf-8?B?eEhvd2QwSGpJb1RrNjBJRVpEYXdJQVpqeGpySm5oS1JnNElmRERqeDdsZ3Nk?=
 =?utf-8?B?UUtNay9xQ21ZNTM5SmRRdzB5WkRUTUZIUjNuU2xLQ3RsUzZ2cktLTzlkU2pq?=
 =?utf-8?B?L3l5Q3BMME93YWF3OFN3WVNML01WSFNha3lQQ0pBeDdoNTE1bkhjNHRQdVJN?=
 =?utf-8?B?aHNvK3RsMWRUcmwybTdHMit6Y0RkVG9SYmdMMjNPZjZpQ28zYjcrNWlsdGpM?=
 =?utf-8?B?T285UkFwemhOd0xLZ2phR0tDMzJKZFRkdy9Mbjh6OVhDR28vWDBReEhITzVK?=
 =?utf-8?B?RFFsNUEvL0FZUVVPY05DR09rbzBibU8za3NCakZ0SjBHR1BEREZSZ1ZKZjZy?=
 =?utf-8?B?WEhnOUN5QXlnMnJEZURCdHY3aTdTUG4ybTZRNEhzTHJCREVaRmYvZS9lUi9m?=
 =?utf-8?B?RGszeVNjWkdYbXZjZFIxaGhyYkNYNmN2UkE2b2d5SzdQbFdKTlFaM1EzNlpF?=
 =?utf-8?B?Nkl3K2IydUtYV1drV3JPZ1BaKzRKZnVhY2t3T2ZXYURXL2lUYy9CM1B6K1pn?=
 =?utf-8?B?RDhKUzdzVWZJQ2Zxc3I3bFFCRkpSNGk0L1Z5SUNmZzZsN3VQeWFnTExUV29R?=
 =?utf-8?B?d1I4cXhwZEZ0czN6ejBMVnlRR0VnS3RLR1BsYVVTOHZjbVZBRlBiSlZNWDFn?=
 =?utf-8?B?N3JDeUI3RlNZdU5qSlRXU3BqaXQybStZUUZNZHcwTENNZk1Cb3JiQWs5U3FB?=
 =?utf-8?Q?RbEiqD3bxAOY7JDjoB?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b6718ac-18d4-4b42-c601-08df5a30a68e
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:21:51.2322
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wNesmxj2ueku0TFtmzrEDiY54X8FFujo2wmTtpjcLqpSor/vag8htoCLYVawrQJixAW7cSTEU6gb/7ohVnK1aw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9681

On 12/7/26 12:04, Tycho Andersen wrote:
> From: "Tycho Andersen (AMD)" <tycho@kernel.org>
> 
> Turin has two relevant model ranges 00-0Fh and 10-1Fh. Add
> MODULE_FIRMWARE() for both ranges so that it is included in the
> initramfs.
> 
> The driver already requests firmware for these names in
> sev_get_firmware(), but that only works if the firmware is actually
> included in the initramfs (or if ccp is probed later).
> 
> Signed-off-by: Tycho Andersen (AMD) <tycho@kernel.org>

Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>

> ---
>  drivers/crypto/ccp/sev-dev.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
> index 8c2af8e24855..862ecbd0b8ee 100644
> --- a/drivers/crypto/ccp/sev-dev.c
> +++ b/drivers/crypto/ccp/sev-dev.c
> @@ -88,6 +88,8 @@ MODULE_FIRMWARE("amd/amd_sev_fam17h_model0xh.sbin"); /* 1st gen EPYC */
>  MODULE_FIRMWARE("amd/amd_sev_fam17h_model3xh.sbin"); /* 2nd gen EPYC */
>  MODULE_FIRMWARE("amd/amd_sev_fam19h_model0xh.sbin"); /* 3rd gen EPYC */
>  MODULE_FIRMWARE("amd/amd_sev_fam19h_model1xh.sbin"); /* 4th gen EPYC */
> +MODULE_FIRMWARE("amd/amd_sev_fam1ah_model0xh.sbin"); /* 5th gen EPYC */
> +MODULE_FIRMWARE("amd/amd_sev_fam1ah_model1xh.sbin"); /* 5th gen EPYC dense */
>  
>  static bool psp_dead;
>  static int psp_timeout;
> 
> base-commit: 4a0b86f8d3026460046cf6a2177527c85737809d

