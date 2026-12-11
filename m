Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797015483;
	b=lwvWOzL1NWVyuRXgwSV1NzQ/BHxxgmIz9DY/q2ztelviTQLgpPT9OGDSZqQBMcoa043p
	 Z/U9FAPDtSkuyToidhTESry+tF0yFgO7GYMHoyubL8us1CVJtEFptHXo0IDqjN4Z9WT4f
	 3UXPNVMtjzKjGVXag1q+L/o+CKYNWaZ1XBQn2cVWlHT8Yjo+TGTvBB20IbHKm1GJSpWxF
	 nRCurj/RkpGIH+tnhNVg93ngjW4vqf0iMu+38f0OD0gIQvRw3u7xs85kPxTZjzmRBYSYg
	 7FuTUUWhtV3Wwwq2r8lU+U9ofJpgUeck9FszWOQpMl/9zb8zSCXo0h2MzhXpQnHgnSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015483;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=I1bg5ewlbj2pZ6DB4qYfSJlqZLAsPHMgkSnJPKmMSDI=;
	b=nVfh3Ewnx03wKHvDHZMF2gjz3vmXzhTwv3uipsujLShL2+GI8qbKITN90c2eQmrBewkg
	 jF6PNZT6WbQ8yPPTfn1eLORncJz/rEIMM+OpWmtYO6pN5TDVZpuYkleGjK4AuN9z1WziX
	 o3fvuXc2ijQ1Klel65zDx7srHTi4w3UWC0jZvz8FCpNebVTPFdr9+isYjYvQY3Jz9QeWN
	 g6DJDa1w3/PSPJyEs3zgnjU92pNN9pqhCYGXkF5z8QxEqVZPrWuYSjrXOAt8oz2ndIyLU
	 xcRK1gtX5lg1e2W/YCbJawmKEtd1kmmpK407J6ohDlViIvANLbvQ5GDjRCjUCEBvTig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T6GRobpl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.42
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012042.outbound.protection.outlook.com [52.101.48.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB88606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 18:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T6GRobpl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DxjmcLjUPV7zJCf0GREQfGJ8Rvv9AfpewBBKGRWZa8PPi6Ozvu4KIsJf7DPc+EhnR+vN+hx7dWfpChpZxBDCWGmycuBUt72yNMtNRu95NALkN7eOgjGoZLBpXXa4d9+g+S9qA3cPJBSCvvxb6HGCIMCZ+tEHetk+XlQtQzgxU2u0BFT3t8wXM85zOVfxNr/wyrlCXAfZi7xwp+Ayt2acoFfGoCmMhhRaVUBDPufOvVJB7T4mht4WJ2MbW9fk/ZJsyl31KWbOxz+86ucKfaoIA/XlpNRWI3wG7UvRoE+U//odRXNWR5j1xRHt6SIjE32rGr2AUzqFcc2uJP1QGQUszw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I1bg5ewlbj2pZ6DB4qYfSJlqZLAsPHMgkSnJPKmMSDI=;
 b=q92PRfoSYnThjONSh/4pLoU+/jmaED81bMTy0mirdqZyoAqzjvUixEDYANXNAebSWlB+PKxgkLkpb+mq2PBU0a3LmFcklfTSRipjrYM67XmOwawfFEMj5tXktIvB8X9+qYkHoCnai5XSCwRpEAZ22KhBGEPCmcf/Arw5WGUG6hAoZQewq9Q67gZoETFWY5sCWVquMXpP4LwLU0AmHtPsQq0Yml3Qc5JkbGwyXmdzrZtpP0AizAeCnoBbO/g0UeJ/uMF9iVK2PLqR2xhKiobBEdO+aqP69PAwq3H+LKlbfdkiU/JAUaKLg7QrA1HKmm6XoLzF6lJ7GybcLaid72zMOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I1bg5ewlbj2pZ6DB4qYfSJlqZLAsPHMgkSnJPKmMSDI=;
 b=T6GRobplAk1qPHWmg1S1tXRiXb42LNs4ZPEYmExSzeiIdsqLQpTIKiLQ4h5XmEeuVlZotTxQgImoSKY5+gxITdaK03siKj7Z8YYOAAarld/Ib6uPzMtyd4H3Gzut8JCq3do7zEwOrO927WidV1ZtTu1vMHaqut9voPEqvpA7LEA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5852.namprd12.prod.outlook.com (2603:10b6:208:397::21)
 by SJ2PR12MB8010.namprd12.prod.outlook.com (2603:10b6:a03:4c7::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 18:57:58 +0000
Received: from BL1PR12MB5852.namprd12.prod.outlook.com
 ([fe80::411e:64fb:ad4c:b41b]) by BL1PR12MB5852.namprd12.prod.outlook.com
 ([fe80::411e:64fb:ad4c:b41b%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 18:57:58 +0000
Message-ID: <fb1fc7b8-7f28-4b3c-9d6a-a8eefe9c699b@amd.com>
Date: Fri, 11 Dec 2026 12:57:55 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto: ccp - Continue PSP init when the HSTI query fails
Content-Language: en-US
To: Josselin MOUETTE <josselin.mouette@exaion.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>
Cc: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
References: <388faa0301678e490570cf7deadba92a1fc50364.camel@exaion.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <388faa0301678e490570cf7deadba92a1fc50364.camel@exaion.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA0PR12CA0005.namprd12.prod.outlook.com
 (2603:10b6:806:6f::10) To BL1PR12MB5852.namprd12.prod.outlook.com
 (2603:10b6:208:397::21)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5852:EE_|SJ2PR12MB8010:EE_
X-MS-Office365-Filtering-Correlation-Id: bfd1fb59-2be2-4fb5-71dc-08df57b8abc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|56012099006|11063799006|5023799004|6133799003|22082099003|18002099003|261028144727099003|261022105027099003|261026121527099003|10067099003|261022075727099003|261009223027099003|261021123027099003|261009221227099003|261021121427099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	//aRpfecyOtjOXfQfjNQNab6VE1NinTE6iXi64vG9EYE49edV01laxl2QoPqY1h2MRwBHzt9d4BpA3/RVfUJKTGM1mkyK/zCbrfvDzI2E+l+M5fJ7NN6FYEB1oAJlZJnhO9H6bAKse5w6roL/35kyh3B0LPyDRSrXsXWSoGov96s/lVKYCT/d/hVgSUJknvHSqqA0JmAaoRxlMyz0llE57PQxCIfn1XvVeUA4Kkit73gcAmCJu2lgR7sXFpizwME/Ily6a6Fjsr/t35SsFRbuIJpR/kbuNf0bUClaehNf+kDlu3msHsyec6rFPLH2or7bc+qWtappy5f/rch3PEe2bEvcxophB89YTF/g5uFpCQkj3d3o8WcPS051kpncImSJQb3C10/1KnjAat2x5DyOCecu58Cpj+wv7yp06RtScfFnb1wNsFyTNtObYBVXsepG1zaO2i9QfXvqzLuqy66N6k/usDAKvuTeE9KI81MjDZs3Q4UqzUnFohzxcCS/jpR4yefE61+pMD1AN2xHJKn0/Y2e+KcnAjVaxt/m4gecHL9J0Ts0Jf7SZVzG73oCjvpgSmRVPYVrvUGbQb/y03mghbJ+Di1XOhNozW8lu07nV+pL9mL1VicaGxcqlXRezTx4i9f7wKxftYyovQN+5lbrsqjEQfSjch8KsY994hxykc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5852.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(10067099003)(261022075727099003)(261009223027099003)(261021123027099003)(261009221227099003)(261021121427099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TWdabHA0ZU9objJaWm00RmpjUXM3S0tzV09mTjJZY2FVL1VBVm1CTFY3WWhp?=
 =?utf-8?B?a0ZJckcvaFFVWGQzK1Q2NUJWOGR5RVhKRzJxRnp0M1I4U09DOGRSWGJIOVhJ?=
 =?utf-8?B?VHJWR2d4amFYYzdXcjlRZVFBbjd1SStZeTF3VG5CbndqUHNCdDVCWkpkTmhQ?=
 =?utf-8?B?aEduSFQrNVNBeEN1bXBIZWNTOWpLMnBzOE1WL3ZQNjIveUpQUFFHYWJhRUlP?=
 =?utf-8?B?QW1IOUFnanpTb21GZEFsWm9hTWljSy8wdVBzSi9GTHRZRGJWY3hYYmNTcEpB?=
 =?utf-8?B?T3pxNG1wTFBGZ21QUGxRVkgvSDhTSWloNTljTnRjZ2pBcEQ4a0VUNmRRa3dK?=
 =?utf-8?B?Z1g5VUZCb1Q0S2Z2QTVwSTV3ckdjN1ozRCtPVG4rVmROSWJVSEFnK3BBd1c4?=
 =?utf-8?B?K050MFhJdWs5WnZVc3RXMHREUmVYQjR5SmRKSkErOU9kbTdjMVhkb1duclpu?=
 =?utf-8?B?a3diSVJXZEhxbVJvUzVJeFVkS1JGZHBQUVZXVVZWWklSQTF2QjhNcUx0S1I4?=
 =?utf-8?B?TEtIOXM2KzNpMllzNHRia2xMekRlbU5SaDZRUWh6STI4WldQOXBnZ2dKcjNt?=
 =?utf-8?B?V2U4Z0ZXZ1VkdTJQRnR2bGlUZXVHYkFlcERUUnh4b05ZZVh6ZlhibVNUVDYv?=
 =?utf-8?B?d0kvS3k3V2pEL2xYVVowMkRKbmcxNjJRaGY5d2QxYStSb21hbDR5aXR3UHBH?=
 =?utf-8?B?dThkKzdzazZ1eW9TQUNkb0FYeTJHZnVhZHRGYUtlTHhsOUF5Q2pqK1ppeHli?=
 =?utf-8?B?aEs0NjhPc1FwdGg4UUlFK2ZCcEk1enZIQTl1a3dFQkp4eFZYQzBDdVhJc2lC?=
 =?utf-8?B?d1Yyb0o3YVNFOHRmSmVWR2loVkt2bEVPMUNPZFQ5dnRvZzU4bU5jWGtVZnZY?=
 =?utf-8?B?anNocTVEQXpIYWh3SFJzT0ZBU0VsU3I0TFpFMUFYbzNPTFFuc1pkT0lKYUdJ?=
 =?utf-8?B?bC9rQW5VNjM4YUZJVGlqYk1yb3lnc05ZMTM5RnlxWVhkVmU0NnV5S2k4c0Ir?=
 =?utf-8?B?VGpqN2t2cGphWWdHYkNKRS9OUExjMTAxUmE5S3ZwOGxYTUVtUmpnbE5CQm1q?=
 =?utf-8?B?cUdFT1R0VWgwRko0K051Nkk5MjNIMS9UbGdQTS9SVkkzamhuN25lVnVsQTRh?=
 =?utf-8?B?ZTlyTkk1M3dxak15RDNIZmpZQ3hlQW84b1Job1NRVjlLMFdxQmh5cUFHTzJK?=
 =?utf-8?B?UWhDK00ra3dFNmdMT2ZQWjlxZU9rQzVDb3FwRjZXTXI3bEl1MU1ac21jejAy?=
 =?utf-8?B?RkpBK0xpUC9ZQkZTRTcwUHJuTnB6NHBkVkpHSlUybkpiT3hkbVcwd3lHK2t5?=
 =?utf-8?B?SVlzKzJiYTJFOUZ5RGJxZU5SVVNIOGwyc2ZqZmUwRlE1QUI0V0tEb3ltRVRB?=
 =?utf-8?B?Z2lUUzB4UGplOC9ncUgwa3N0YVJCK29kS2hkdFJ2bVd3TEVwSzA5eVg1UE5M?=
 =?utf-8?B?SEdNVjZxWmprMFVERTVPTTk3T05GRTdwaTNKenhvbDJMdG5mR1M4Z2xFV09Q?=
 =?utf-8?B?cC9aKzVpemU5dlZtWkE3ZitlZ3BXaXdORE5mNGJoZ3dnektiYk5QK2RNcDBQ?=
 =?utf-8?B?UlkxQWVyR3VPdThmM0ZVcXdQMXRaZHZ6OU1yL3huWGp6SlIvTWhvcEZvSFkx?=
 =?utf-8?B?eUlSMXh0eXNEQS9saWxEK3FkV3A3RGUzbUkwRnMzRUwwY3hXTld2NVk2R0do?=
 =?utf-8?B?a0t3U2ZwNllraXVSenNSOUtlUk9Cc0wwMmpTaHV1c215dVhSQTQ5WEhFalhq?=
 =?utf-8?B?WXBwaGx2NkJvc28yTXNWRWdlelFicDJhSDM1cGRKOFdhRW05V2VnSHRCenE2?=
 =?utf-8?B?WGFaSGlWQWQ2dXhvOXpaMm9xeFVUN3VKZGlpY1I4b1BiRWdnbjg5MnFwSFc1?=
 =?utf-8?B?NzBzMFlWRy9hZHBnSk4rNW8zcy9PMUd1SUpaajJxZm9SazNLRDR1VDFpdzZM?=
 =?utf-8?B?NEFrR0tQeVBTRVB4SGo3VGpzSHJhYmowRGVRSUZ3aUhCQ3VNNUF5RHFLQmhD?=
 =?utf-8?B?TFNTcXlES0Z3anpSS1VGa216V3RPeHhmZ1dqbG1qS3BZZzBuMEU2em4xTFBj?=
 =?utf-8?B?RDdxSmhTTnZxNnlGRXB3blFaUjdacGMyL1RQM0JCVEhFcEk4d3VielNncElh?=
 =?utf-8?B?MC81WUQzTjFCekRvNlBXT2RGZWQ5V2UraTJPSW05NTRZMmtWR2J2SWxyUFh2?=
 =?utf-8?B?dmcyTllLRGI4TEk4OVRBSjhrcFJMWmhzRFF6RHV4WlhmMU5KSHhtSGs3U1pR?=
 =?utf-8?B?b056MkVuWk1CYmtaNkIzZktZRDV4bTJ4cUo2K01ROURobUR5ZmtDT2hSOFEv?=
 =?utf-8?B?RDhWM2k2SmY4QXhvNnJnMTY5SytNYmNCc0xNa1BWakhqVkpyb0Vydz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfd1fb59-2be2-4fb5-71dc-08df57b8abc6
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5852.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:57:57.9949
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GQktivRDMCNNa92nq5MuAkibgwcYMGtEXhJ5RkpGJVKMHtlS6hJUWgS9LuK5FVMgw4IvijyNt7NIVTkhF8xFOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8010



On 12/11/26 12:56, Josselin MOUETTE wrote:
> Commit 82f9327f774c ("crypto: ccp - Add support for getting security
> attributes on some older systems") made a HSTI query failure fatal to
> psp_init(). PSP firmware that does not implement the HSTI_QUERY
> platform access command answers it with an error status, so
> psp_init_hsti() returns an error (observed as -EIO from bootloader
> 0.24.14 on a 2nd generation EPYC system).
> 
> On such systems the entire PSP is torn down during probe: psp_master
> stays NULL and SEV is silently lost - kvm_amd reports "SEV disabled"
> and /dev/sev ioctls return ENODEV - even though the SEV device itself
> initialized successfully.
> 
> Log the failure and continue PSP initialization instead.
> 
> The root cause was diagnosed with the help of an AI coding assistant;
> the fix was verified on the affected hardware.
> 
> Fixes: 82f9327f774c ("crypto: ccp - Add support for getting security attributes on some older systems")
> Signed-off-by: Josselin Mouette <josselin.mouette@exaion.com>

Can you please share some more information about what system this 
request was failing?

> ---
>   drivers/crypto/ccp/psp-dev.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/crypto/ccp/psp-dev.c b/drivers/crypto/ccp/psp-dev.c
> index 4e64217f8c2d..8166899b8b84 100644
> --- a/drivers/crypto/ccp/psp-dev.c
> +++ b/drivers/crypto/ccp/psp-dev.c
> @@ -233,7 +233,8 @@ static int psp_init(struct psp_device *psp)
>   	/* HSTI uses platform access on some systems. */
>   	ret = psp_init_hsti(psp);
>   	if (ret)
> -		return ret;
> +		dev_warn(psp->dev, "psp: HSTI query failed (%d); continuing without security attributes\n",
> +			 ret);
>   
>   	return 0;
>   }

