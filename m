Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269531;
	b=qg0zGmTlh2w7pWQyADCXMcZBT6XZf+25PsD9e80fn8hh4rvz528+B36kXNMZ9bqlsL+b
	 yTnAr2h+MMmfzcZvdE0Eo2d+s9KmuKjwnnzUl61pm+bZcvBK0BZb7I/lfe5lWQ7IMTfUb
	 zbqwyxG1fXYBTh1+4/xwGa3joaLNsp7ixUXdWBgbkew6auq/jIj5QG1/p4F4M652sdkZ5
	 iMmazhQP1Bqxv7Pr55RWxFEJuj5Nsdm6XwTvGAs/ashurCxXaeCBjsKWzI/Yvd/YMhgev
	 2EnTS+va1YdKFpN5KOY9R+M2hp6mP7r3VI0BZZ0cYBoKYgDmn/qdF0YvrV+VKuD8u6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269531;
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
	bh=hP4xyM+f4nOu+bqNDY1iK/8VNzvFCWiSb5Eg8XgKlb8=;
	b=IjW4sn9KdIkfot6cwhanZwAMBe/lfey6VvF8O98e6tk/14IPnw6IBu9iT+i4ISdL0BOF
	 77Jy8pRJato5nZERGlH4f90WmnnSARQ/GM4dfDVfYRkLRh6qBzvodeSk6Xm/DDGNCr8Gc
	 po0hrTN3SilbEnOSKFRWAFCfHy4/y7GeycPSI0S2w4+FB1L5URiw1VlMkaKtEfayWvfCG
	 0inkvftSJNzDqeZABDZx3xHdr263e4NrXtkSVK82VIyv5K6oNG0fs1JCmsIbifP4on3mH
	 BEQwdbeEU+r1JUzSW0CEWmEC4CAw6t/7i2++xDlyI15PyIDisL678rnNJ5vYx1bTNLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=02SbDdAS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.64
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012064.outbound.protection.outlook.com [40.107.209.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F33606A31D;
	Mon, 14 Dec 2026 17:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=02SbDdAS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eec2/NgeONjLEbpfS9mnLhZdKHbgkb893d3w9Jve0rV5Qvs57dgVlVgLADoCXGQe8kc9xdEjxPkS7JH+yzlqzkGYs5lmYCMReI4niLe5EFyOl8sxt5oCOmDr9hIb2jzaAO+UQJC2NCZnTXPqmmVYxhjDUpPgHoJ+4tVrz0J0z7j7AjGwtN7rSWJr2OCpGwB1TPqf3qN2kF8PgZYtWOMh1cup4OVC5o8+oz32npGeMDm+eEL/IvVUfoUZpX2ou04CIhxA3rpGkmQwxwlQ6g4aiUZ7la7Z8TznYPWSA3Qc7DKR4H9umP/grBUJBCZ9uEsOtQYVhCrZQ68qtZsKgaCEcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hP4xyM+f4nOu+bqNDY1iK/8VNzvFCWiSb5Eg8XgKlb8=;
 b=yti4fbziBAAvTzr5dp9FUoZUoRM+DYNQ4ocJa/60QKFJMMJVl18Rgk0tble9AA0nevqHhwrJ0t0SYkzrH9Arx8IZ7BPE319kGFj/b67OmOynDJYlTi4WGORAy4b2Sv2uh607M08vPBMTdyfAN1y8HgkZnO/umTwYo8erm1ixoN4/hMF5whe8M5AHQ2woKmXM0Fp8yagctKL0xbPNwfOf+pJojmiiGIzeqVwl4gyV6JJ++yu1ThXhXNURIOdPT1o2FYkTAIYye5HydWjK8Q/K52nK8cNT+mJ6LRnov/C+FJI19BDCmJmdC4TbWG/NO0kUfUZvVtcQMsbwfpWGJJ60bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hP4xyM+f4nOu+bqNDY1iK/8VNzvFCWiSb5Eg8XgKlb8=;
 b=02SbDdASuQTpjLjLcwmkJAl1RmgotzxdrGSS9wAEjDmPCJiZwTc6/ZY+VAQLMYTIFKngIgq0999G9fZ63/3o7SMZm1iXFRfexpnJmWueJE5sFCoJ6OnGaaT7UqtVqKKNgxH5ITzppkxUXzGUCV0tbrhsPXN/NYTdnn6Qc89xoYA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by PH7PR12MB7115.namprd12.prod.outlook.com (2603:10b6:510:1ee::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 17:32:08 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 17:32:07 +0000
Message-ID: <cde9ec6f-f8e0-4840-9a2e-9f35bcbe10a8@amd.com>
Date: Mon, 14 Dec 2026 11:32:05 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto: ccp - Add the remaining SNP_PLATFORM_STATUS byte
 03h bits
To: Connor Williamson <connordw@amazon.com>,
 Ashish Kalra <ashish.kalra@amd.com>
Cc: nh-open-source@amazon.com, Herbert Xu <herbert@gondor.apana.org.au>,
 "Tycho Andersen (AMD)" <tycho@kernel.org>,
 "Pratik R. Sampat" <prsampat@amd.com>, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214141659.22177-1-connordw@amazon.com>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261214141659.22177-1-connordw@amazon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DM6PR11CA0045.namprd11.prod.outlook.com
 (2603:10b6:5:14c::19) To SN7PR12MB8131.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|PH7PR12MB7115:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a3a34ba-00a8-4355-7f22-08df5a082d4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	b4GOYkHiTQ+LiLVwyRC6dEcpm0TiYz9Ki3UAjQ1C58H7hXY8iksQhbirHHjLobylkT3DGpirX153iq3NmYaJInOhhHYf83nzndUVVr3U8KMdNwIfEe3bWcynNF8yJRqIadrjawgka9BxaqKNFwBKi+6/jRcmKgftao+4QBT/cmIuDjAv2iAAS7TYBDCKr/WOEfIsoJPoQmIm6Gi53T72Ob+ZuaxLt4/tTLhOQM6OwXzqOcg/ds2zSeXsbsejGsR58+EHcznWcU0iWq/jhjJkhdg6z7YaX1WTGRyN1SDXXW9GXL7vKscXRw+oLHnDz8g/SOe806TmpAuHr7pWIyqQEVW72IIY9RqOrmvKmyJB2F6xDGbZsI7AGweJvs03Vj1nmKnpwOI4mCCWg6lYMJFE2pT1g5oGHxwVwldWrX1UEd7oGwyiR0yo8XRGV3dJekQ2yxc057XXPQ8xq/jjhN71ZSPn8xtTDCYu7NuD6PAW4n0pcc8NGg3YV09h9sW1gvUcfdBos1D2x7CY+81iwUU1Yd6jN1hPt5cRwMGjY/wJ8IgE0Eu4XTHxl77BrKGoWe3ohAOEsVdj6Hbst58nTRy09V1NnFJo7iMGzIap824i4MNQepqfNto9unj9ueZ9LQc8huk+NjErvLmU356kztPk5zx9KZS8bDPTz8Z0xu8+u3Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U2JaVFR3UFNxcFBMVndZQ3hXVXJ3TFpwOWxQanpqM1JrdThUNlFHK2xnOEJY?=
 =?utf-8?B?eUlKUVcxZEE1NjNyajA0bllnQ1hGd3QvcXNDTFJQWVNVbm8wdE8vOGoyNDFV?=
 =?utf-8?B?RHAvR2dtNUNVUzJ5NFpLaitSOXJMQ09FVitIR2ZGWVZhNmtFUkNSMHV1OVc2?=
 =?utf-8?B?emtuYnRxWUMwK3NDTGptS3RId2ZCWlMyTUNCUHc0eGUrYW5Gdm5MUStjWDRS?=
 =?utf-8?B?ZnZSMy96N1Z6Smc0d1pmdSt2S3RZYzljQlF1QkdMSFcwSDQyZWZOTWprN0Qy?=
 =?utf-8?B?MU93dWwzY043Z0hhelovbEtjblFLMC94REcyajhBL0xaNTlpR3U2WXEyK3FD?=
 =?utf-8?B?SGxPTFRsTWRUbzNrT2lhMzBjR3VPWEJKd3NLb3ZFRWZyajZWU2IwbFc1M3J4?=
 =?utf-8?B?dllwL0t1VjhFR2h1aWxXdm1QUXJiTGJ4ODBTV2g1d3h2bVZUNlF1UW1pSlIv?=
 =?utf-8?B?Y29SRExWa1RFQU1xcUpTSEdEakh6Qm92alk0SUxydFI1UlIyVmdXWWthR3FM?=
 =?utf-8?B?VXdKMk0xTUVwUDA1bUxNd3REUm5TWXBqT3hMckF1TnBjbVB5VGpQQzNGZkpQ?=
 =?utf-8?B?OFgvOGdmY1lhSUUxZkJvS2JGV3lDRlpLRkpMckR1K3FiLytrTHhXNkRLUGxQ?=
 =?utf-8?B?QnBiSmNDQTNERG9kbE5RRysxQ1Q3c3NBNjJzN0tERGxDL2ZmbmcwVnZJZXVW?=
 =?utf-8?B?cExxamk3MWpIeVdvdWNabitZTVRVeithb3ZUNWhVSEFFaFJyeGdMV0NmRm1q?=
 =?utf-8?B?NXVtWW5oN2UvNEQ0YkEzcFF5ZEpFMzNDV0MrQzNFVlB6NHBpSEt6NExONEJE?=
 =?utf-8?B?TTk4RzRodTAyOXcyeXNGWGtERGpBUFJ2enFYR0dtRjBZMFR4TFBONmVCb1o5?=
 =?utf-8?B?L1dQYW9UWndBNTVJNmI5cDc2MkhIMmliRjlNQWlSdzZ2dDZZWlAyaXJqZ3lN?=
 =?utf-8?B?Z2VabU44N1hocWZuOTBpUkxsY2xtWll1c0RmandQRlIrNlM2WHVCazEyaTNs?=
 =?utf-8?B?RGVXZ00ycGhXeXR1ekFKVXdwQnJzbk56NXQrek5IWnJ1TkdBdTMwOVFCdjFL?=
 =?utf-8?B?SEZTWDB0Q01oS2VMNG5NK1VhTmxUYmVOVWVidWljenhxaldyK3FZSlJQcllZ?=
 =?utf-8?B?UFBlcDJVQ2pRNVdRWmNjenMybEZNZzBPTXNrbXBQYlhmYmRpYWxhTGVFVTRQ?=
 =?utf-8?B?bWFKQmV6Q0wyMENPYnVIQWppdkNGaHZ5bmNveVJrQmpaVktJSUlGYmREUXNo?=
 =?utf-8?B?UGpiQ25TUVhzQzZ0WWxzUjd6ZldnT0FqMGd2VEcyVnpES1NRbzlHaHd4VEti?=
 =?utf-8?B?ajR0QnFsNFovdnc3KzdmRTdsSmc5cDdRZVMxM3lUN01ZUXBXSHlFa0lJbW5Z?=
 =?utf-8?B?R012bFQ0Q25OYS90N3o3K1N0ZTViQklia0F5L0xDNUlFTld5R2c2OE00VEdz?=
 =?utf-8?B?cGRnbHliRm5jUlpYSFlTcTR4SDZ5elEwa3dWWTlRVldTeFg1K1hiWnE0M3dy?=
 =?utf-8?B?TE40OEl0elFnRUxMTWMzb08vN3VKakZIQk10bGtPZGFRRkJlenkvNHFiSnJN?=
 =?utf-8?B?Mkw5RkloTkI0YlJ0RStzbGJWbS9qS3J2SW81V0cxenlpcFptWG1tM3lUUjdq?=
 =?utf-8?B?dVE2dUZXWENqR3B3ZE9IaE5INDhRUHZnMVJxT0ZiOU9oNUlVdDFYVExwWncx?=
 =?utf-8?B?NmVhc29pU3Z1UlFuUW01RlJ3ei9mN1FFaTF3T09XTnFldHp1cmRhZjVwZkw1?=
 =?utf-8?B?Sm1ueGxxSi9nR0RlanBwYUFETkNIYVRXZjZRTlQwZDZIQXpDQ1NFMkZPOTk4?=
 =?utf-8?B?YjZ6Uko1RWJvK0V2dzl6ZGVrWnRGeE5DUnk0VVRVRm5ERkpQTnRRRkc1eWM2?=
 =?utf-8?B?QlhRY3dQV09CSGs1M3oxY3Q4eFZPTXMzOU85VzEwS0xBL0hYMEx5SXlpWW1w?=
 =?utf-8?B?YzVaM250QllHc1c3NHB4Mm5md1NFRHhUdEFWNmtsVHF3WmhNMmhySUVxTHQ2?=
 =?utf-8?B?THJHazFjZFNMaGlFOUYwT1ZGTzV1bngzUDB6RFB0Vmx3dmd5RlowZHY1VHVk?=
 =?utf-8?B?bDFmazZYTGdMMC9EVWM2b3pBUWJhY3FMNEZUNjB4cjFUTFV5MEQvMkx1TURr?=
 =?utf-8?B?c2phMDBLczVBV29qai94a0hJMVg4dFBYK1RIYmdDWEg4Z1FXSUdjY1FwOU1k?=
 =?utf-8?B?S0RkZDBMeXlvNFFKbzZ5SkJ3YTlTWko3Tmo3aHZ2YXlSdDQ2MUl4b2hZbHJU?=
 =?utf-8?B?Y0ZPOThxZDJtcXFQNmlobXpPdG9YQlBJRTV3VkQ1WElpeEh6aE52cHZoekxn?=
 =?utf-8?Q?2s0+Is1c70gxE8JB2G?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a3a34ba-00a8-4355-7f22-08df5a082d4d
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:32:07.8463
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mz+EzPz/kjiQ4Bxr4IL8Aah/T+B+A/FmqVJOYyiwm5p5Oc+2jF89bZ4iB+wHFeqHhi2RpG6ZJ/pAn8O+M+iqNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7115

On 12/14/26 08:16, Connor Williamson wrote:
> [Some people who received this message don't often get email from connordw@amazon.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> The SEV-SNP firmware reports three status bits in byte 03h of the
> SNP_PLATFORM_STATUS output, next to IS_RMP_INIT:
> 
>  - ALIAS_CHECK_COMPLETE (bit 1): the firmware has completed memory alias
>    detection since the last reset and found no aliased addresses. This
>    is the mitigation for CVE-2024-21944.
> 
>  - IOMMU_W_SAFE (bit 2): the IOMMU write buffer vulnerability is
>    resolved. This is the mitigation for CVE-2023-20585.
> 
>  - IS_TIO_INIT (bit 3): TIO_INIT has succeeded and SEV-TIO is
>    initialized in the firmware. Cleared by SNP_SHUTDOWN_EX with IOMMU=1.
>    Only reported when the firmware supports SEV-TIO.
> 
> All three are currently part of the reserved field in struct
> sev_user_data_snp_status, so userspace has to decode the raw bits
> itself, e.g. to check whether a host is mitigated.
> 
> The structure layout and size are unchanged.
> 
> See SEV Secure Nested Paging Firmware ABI Specification (#56860),
> revision 1.60, section 8.5, Table 47.
> 
> Signed-off-by: Connor Williamson <connordw@amazon.com>

Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>

> ---
>  include/uapi/linux/psp-sev.h | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/include/uapi/linux/psp-sev.h b/include/uapi/linux/psp-sev.h
> index 536626abe6db..5c552ba8927f 100644
> --- a/include/uapi/linux/psp-sev.h
> +++ b/include/uapi/linux/psp-sev.h
> @@ -196,6 +196,10 @@ struct sev_user_data_get_id2 {
>   * @api_minor: API minor version
>   * @state: current platform state
>   * @is_rmp_initialized: whether RMP is initialized or not
> + * @alias_check_complete: whether memory alias detection has completed since
> + *                       the last reset and found no aliased addresses
> + * @iommu_w_safe: whether the IOMMU write buffer vulnerability is resolved
> + * @is_tio_initialized: whether SEV-TIO is initialized or not
>   * @rsvd: reserved
>   * @build_id: firmware build id for the API version
>   * @mask_chip_id: whether chip id is present in attestation reports or not
> @@ -215,7 +219,10 @@ struct sev_user_data_snp_status {
>         __u8 api_minor;                 /* Out */
>         __u8 state;                     /* Out */
>         __u8 is_rmp_initialized:1;      /* Out */
> -       __u8 rsvd:7;
> +       __u8 alias_check_complete:1;    /* Out */
> +       __u8 iommu_w_safe:1;            /* Out */
> +       __u8 is_tio_initialized:1;      /* Out */
> +       __u8 rsvd:4;
>         __u32 build_id;                 /* Out */
>         __u32 mask_chip_id:1;           /* Out */
>         __u32 mask_chip_key:1;          /* Out */
> 
> base-commit: 33ef9b450225bf0e6d6578849a4491476db4c232
> --
> 2.47.3

