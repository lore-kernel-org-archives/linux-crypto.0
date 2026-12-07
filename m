Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682387;
	b=sedsDOCYitdILriDS6M6szXTj/OVyVIS1GPeORgia1wayL7OWRSewz2Q3rnyYh7vqA2Y
	 0yrwgGIiJicTSINhZaa8ZeRtsEivCq2srHsmI5k1mcnaWuX4issRTMppA3py4h5LPcTGn
	 IPHimWwY6dGWdSqnptESBiabyOrzoCWrHuG/D+YVNpSWpsMwJUqD+ug8WCx6OzZzAqwP0
	 YDAjjl/P6BXoMviwID4VoQddQblP1XE1lOV2AF660YaSb9e1AQfdcqQ7KcgfBx8h/ClsG
	 +Uc5OZgqngvtQZcGS06JTp/W66YZgPcUDeGddw7baOjFz0RRgkeGjmdJ4ePs8Dn82bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682387;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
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
	bh=FcZe3IE35oQ/koKwRdGGdYCYcY0tN8PKLVeYeq5wVzM=;
	b=pIMePAemkOwfzGv0SpmPrGcsU9mYmN0M43OwWMoQJCkoFrcxAiW6fr1lDI0EjDzwy7xF
	 kmLwD1RUem14tvSzOg0Lo6BQ133aZZ6gYU1WoYgDpFgYvs6oxryrtaqYL/V2ApoSivtjy
	 iifJBtaW3Hsp1Z6l7BVmyMaHvWQs40VaiaE6WgpoV4wq2/i7sjrcv3mz0VEBX01Wm5QBv
	 Vh0VaLfqcNI9G23HZG3TG5rEFep/q2ak0STCUVuquF8ffExUlvxMSUKEGaficDMNDBu5n
	 lID7SxoLaG458hmL6mgyi8gyTz55XdVuB2FLLQI+dmT96Kf7n/BYEilmWzhUmLJ09TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0UXejOKh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.61
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010061.outbound.protection.outlook.com [52.101.85.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E800B606A686;
	Mon,  7 Dec 2026 22:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E800B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0UXejOKh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VFFcNUgzLm7g9fPLBo/pBGgQgeiB8K4ibUOhvMGWQHlPln72c1SEdkIvo//nhQQ0JICucPMIpCMurhc1OEn83/PLuCxSbJJt5cnA5zEP0tpeMBiHvG20ATfiJ738q0bQ+6oVYQxGlMrzmpRQFTWZQCQXuxwr7rG6WpBYvW33y0vKN3dcVsZde4h0uf1LVf86/S3/6IIWSAsoFOr09k6qg1Dlt1bAxBxFga1wAb7hxp9CJOvWwaRGGZ8YzbQbhulDv4p8L1iA8/XfPwPmbI374yjNyUlU1aE2WOa+iqpKgz8NpfQ1v9cdISHxIwUzxIne/qhsUazf9FNCyMR9ca/1dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FcZe3IE35oQ/koKwRdGGdYCYcY0tN8PKLVeYeq5wVzM=;
 b=laLfupE3HtW/1yt6Wwas402wA9t6uXnGg+0quH07K2pSuZiTZO8anETC9/rqQaWsN1sDTfMV3DG9ZKMzPGKf4DZ9zWLbCGclJgNWVXVmSXLJVH9hQOBEShR0eEYIMggMaA1PGxfyDd47d3Ju53EXOH7x22tJf7HpbRgygA+vC8wuloYwTDcTwmdh+4FMPWb6zamGvWg2DvnxQ8myxm4b3eHOi6IIfwGuN7t8bhT01aMp9tJKgEOVjsMfPqv9yXjenaN0uiy3f14i43WzM8wx967og6nmFW+Kv8E99ye+pvS7oHb1Ti5xaEsQuBBQ5kPdMtmA7PeX+9ThxIlnAZ1Ljg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FcZe3IE35oQ/koKwRdGGdYCYcY0tN8PKLVeYeq5wVzM=;
 b=0UXejOKhXbYIN/LLa42WYinIlfDPhkwHAu6J1QMwGmgVmzWJ/GStHooW7habN4MShSHvLtuA8TwMKXVwmM9MNMfvpD9NI5rQ5qTEiOHMiI5ZZMJ1nerixQvZvN88Cu9qSI03lSK+1vSE4+IB1ahg5HzFMOVcePWWTSQrz4BLoWk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by PH8PR12MB7325.namprd12.prod.outlook.com (2603:10b6:510:217::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:26:20 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:26:20 +0000
Message-ID: <e9527617-deeb-4999-a911-a566e240e9ce@amd.com>
Date: Mon, 7 Dec 2026 16:26:17 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] Fix SNP shutdown failure in amd_iommu_snp_disable()
To: Ashish Kalra <Ashish.Kalra@amd.com>, Joerg Roedel <joro@8bytes.org>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "David S . Miller"
 <davem@davemloft.net>, Michael Roth <michael.roth@amd.com>,
 Borislav Petkov <bp@alien8.de>, linux-coco@lists.linux.dev,
 iommu@lists.linux.dev, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1796672218.git.ashish.kalra@amd.com>
Content-Language: en-US
From: Tom Lendacky <thomas.lendacky@amd.com>
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <cover.1796672218.git.ashish.kalra@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR14CA0044.namprd14.prod.outlook.com
 (2603:10b6:610:56::24) To SN7PR12MB8131.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|PH8PR12MB7325:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bdae810-75bb-4eae-ace3-08df54b11def
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|261021135927099003|261021123027099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+LcRZ9A7reGWeS3Xsv/9HqdDtCI7Jk2OMLIQDDNS7GcGoQRWZsXUHpdVhh3/52AIhLc/f2G8Fwz+f8pbffaqEOIKmxEAF/5V+KrsD2ott61OEh4Pr31ryolN9DmdsuDjT1kCjBdI1ZnUy7D0hja6TCc9TIfyu8s4+6J5t68f9fzttYPcAJ6VWmItYMrtN8N7CI1fY963GLV4F1AtGm4Es4J7JQBouguQkStQzbIFqqPqRxIP1NZdk1GN1TTcUGItPLsAA5WJ9HZjKIyAUsMPrafoFTRZkz1jGADKUDlCT9UMJMjiXSdB6iClQTtnVtQOFV+cBjIQKvT+bRxiLxtjo9aeSqPpjhzQw42HUwoXoGo/FUZEVr9MxVFTl8U6MBz+pf2XybNlKJAXsLjueArNmvqnLuWkWqACrjjyewahz8pePY5a7JUACS2/4+RA1XfTcIML0lZLTjG286KPCiW9uiTS+LPe9cQ1adlOdZbcTLFYmGZV6xwMiYC7sXmtzV+m2ijVxkGXFZdJk35QYrmiRi3HPT350XBgzlzPv1cmcDXkr86Bc6V5mxBhnJ7NxfNES3YlogQyAH7xfPZTtFGGJLL1Ru4YO5N6YIfkFuPW8SP82lznRViHBqVD4epjeXsj9c2H9xwbLMN451wY9emDN4DRljmX8QtZRVymFc166zQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021135927099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c0VLb1NRWHhIR1ZnVm9YYjJRNmhGWmZFN3lCQVJMZWxMalZPY1VpWGc4cE0x?=
 =?utf-8?B?MkI5djFGZGQyc0djRHkyRHJmcEpsKytqMHJBQnQ0SE5pWGNaQ3QwN3VJOUtx?=
 =?utf-8?B?UnlkUzAyRSsrWHplcjNsSVdZNEFCLzg2ZXlVcGprbHF3K3N4QTNRS2JLcjV0?=
 =?utf-8?B?S1Q3bXoxa0RXV2gvaDZNcDdTMVE5YVNobXN3NVJLR0prb2QxRDkrMnJXNGh5?=
 =?utf-8?B?eFB4eksrcC9MRzF6MXRmMUFjL1hubXZZZzRobW1KY0ZBYU05REs4alhvSUlW?=
 =?utf-8?B?TkFjM0Q3RzRGd0FEa3k1VithclNqNnJSY1NvMENvaFFTaS9VZXQ0OXg1TkUx?=
 =?utf-8?B?Y3p2d0oxNlYrWEttRytpelJ3QzhxSUlLeUdWY25LRU5TaExSNk8ramhzNEFk?=
 =?utf-8?B?bWZOZ05UUjYvc3ZXK0taZEExRDl0VVFOV3pYY0RaUTNlM0lMMERBSXphaHFi?=
 =?utf-8?B?OXRHVnJVVDBXa1c4MkN1R3I4K3QyeEEyb21VajYzdElraTdobzQ0bjZmLzVJ?=
 =?utf-8?B?bjFwVksvSVpIOXNwSnVLcVJ1ZFJYQVkzV01PVVRHMzNmelh1Z1hVODRKaTFB?=
 =?utf-8?B?aUZuZTBTL2k0S1Z0ckZxajhhbmRDblJEY0F3WVN5dXAzbllsSGhRQ0M0K0xV?=
 =?utf-8?B?UkJ4cTVUTElja1JZWDNWMjkxbEZUejBXN21CVzJRL2g3a1FFNDZ4REMzQzQw?=
 =?utf-8?B?SmdnWmt0SnU3R0t2dWxvaGIzRlZ2SEV2ZmxPbGtNK2ZiQTFuYkVqT1JZM05H?=
 =?utf-8?B?Ukp1MEJIVXdSMFUzS2MyV1hmNnJLMkFDbHFtZFh4M203cmlJMllVWVhGT2Ja?=
 =?utf-8?B?VnZhWUZaLy94eDhQOU5ZbVk2UnVPdE5GS2h5RnNsOGJQZDhhQUZWZDZWdE42?=
 =?utf-8?B?VmQ1MHpHcVd2V1FWK09mS05uaWMyanhJdWQ3YzZmcHpDTWVsQzYyMVNTWFFl?=
 =?utf-8?B?RVVaZVZnMVc4aVEyZTExV0g5Yld5ZS8yVU5vWGEvTWxLbkhqUFJkV0xHcStt?=
 =?utf-8?B?RHUrNkJZRFJBRkRENWZnd3NSRXNQblRqUDVVNkxoamVrbnV3SWZPaWN5cy9y?=
 =?utf-8?B?d0lwTGJNTlBFS3NJVCtMdmVqdXBKc1IzZytld2FZU1VpYXQ3eHlaMDdKZ1Bw?=
 =?utf-8?B?eUxVSW9IWktUTlNtTVNTL1lGcS9KcGJTUnI4L0J1THd0bEpSNDkvUDMwY002?=
 =?utf-8?B?REpPeEpjUHpaemQyWHhxVTZaY3FtNlN3czB2Vmg2TS94dW04aXFMUmlJbHBy?=
 =?utf-8?B?d01WeUg5RkZJMGRyTGFvYWk2d1ZJMzh6SXdoa0laVVV3SEt0MGtCRlFoVWh1?=
 =?utf-8?B?UE5hRTNOM2Y3dEdaWmtmdkhUcXhDQ1Rpenc1VzVrK1BUcUYvY3VYM3NpQWJv?=
 =?utf-8?B?YlFpZ0JUSU4xTXpIUTB1WVdib0RrNWV1Z0hYeVhtdjBpaHh6NnM0d3VrZzNu?=
 =?utf-8?B?VDBvdkVMTmtETWVHcHEvb0RBNlZRQjg2a29TWkd6Tkp6NHZpVkNCK3dLd3lz?=
 =?utf-8?B?SmI0eUF3VFhRT0YwN3ZUMk1pSGp0cDJvd0t1eUpjelRNaGhmMkFUYk1mdmxs?=
 =?utf-8?B?RlFQN3hNQ2dOcmZkK0FEaGc4UStQNzgyQTUzUnlRbHZseDNKOWp4d3p4Rkpp?=
 =?utf-8?B?U0tHLzlHekZUYkNMemxwM0R3OGREU2pnZ3ZJZUxNUU0wTGM3dS84UjZpeHRC?=
 =?utf-8?B?WWQ5aS91VS91NmNpV1BLSWpsYXhqN2dMS3RleTJBWkttZ05nTmNlQS9KVyt0?=
 =?utf-8?B?Tnl0djEra3hrYVZ6OW8ySk5xcVJzTmVMQ29hdVhBSGpMTnBJRnJvMnYySzF0?=
 =?utf-8?B?bVRaQjJoV0xqeVJIQzY5WWZTMXlGaENYVkFyNnZzRFBpUlRRcTY5OCsxQkVx?=
 =?utf-8?B?eERxTU5qZFVvK0tjRkQ5ZkVWRVAzVnhvbFpiSDQ3MFNFUEJ0eXZ6TEIwemo2?=
 =?utf-8?B?bmMxbXpQQU1rQnM1MW1Vdmo5V1RQQmREYVJldzJ3TjUybW5TcTc4cGdpdFpZ?=
 =?utf-8?B?eDhwWllwZFh1TitYb0ppRmE0QlFYaHpueFNEK21JN1paUWErUksxbGhlQmds?=
 =?utf-8?B?K0ZNanpteXhjWUR4bExMQTdUcXBmL2lsZm9xbGNiUkxzeWgrY1Y1aGZTamd6?=
 =?utf-8?B?aUUvN0NNY1BrSHBUZ2x6eHlaN2JsQzdUVWI0T2xZaTVIUmpUbk0zeVBwZ3Qy?=
 =?utf-8?B?MGF5N3I1dlVWOGVEZktwZDFGL2FIV1lyNDcrREVNa1ZKSTM2Mkp4UkpGdVBF?=
 =?utf-8?B?bDREU25qbWNSYXN4Y05qZFMrdmRLR0tNcnB2MkFwZmM4VDlVdWdpZXNVSHQz?=
 =?utf-8?Q?+W6yT8HUv4KcKzp8XZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bdae810-75bb-4eae-ace3-08df54b11def
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:26:20.0730
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bs4igSFX9SiIXkpZlmKXX1iSP64iBRSn2H+WoR53A5yobEqLwcRGetuzvqhoi0Es9SJBX3D06LJ/b9ywzT93ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7325

On 12/7/26 13:52, Ashish Kalra wrote:
> From: Ashish Kalra <ashish.kalra@amd.com>
> 
> On systems whose IOMMUs support PPR but not guest translation, SNP
> shutdown (e.g. on ccp module unload) intermittently fails in the IOMMU
> step:
> 
>   AMD-Vi: IOMMU PFN 11b800 not assigned in RMP table
>   ccp 0000:01:00.5: SNP IOMMU shutdown failed
> 
> The PPR log is allocated on these systems but never programmed into the
> IOMMU, so the SNP firmware never takes ownership of it, and reclaiming it
> fails whenever it happens to start on a 2MB boundary. The failure also
> leaves the ccp driver with SNP marked as initialized and the SNP panic
> notifier still registered.
> 
> Patch 1 only reclaims the IOMMU logs the firmware owns. Patch 2 removes
> the RMP lookup and PSMASH, which are not needed. Patch 3 completes the
> SNP shutdown cleanup in ccp even if the IOMMU step fails.
> 
> Tested on Bergamo with repeated ccp/kvm_amd unload/reload cycles across
> multiple boots, where the unpatched kernel failed intermittently.
> 
> Ashish Kalra (3):
>   iommu/amd: Reclaim only the IOMMU logs owned by the SNP firmware
>   iommu/amd: Remove the RMP lookup and PSMASH from IOMMU page reclaim
>   crypto/ccp: Complete SNP shutdown cleanup if IOMMU reclaim fails

For the series:

Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>
> 
>  drivers/crypto/ccp/sev-dev.c |  7 ++--
>  drivers/iommu/amd/init.c     | 64 +++++++++++++++++-------------------
>  2 files changed, 35 insertions(+), 36 deletions(-)
> 
> 
> base-commit: d40169131a939bd22f44888ff15c5ba96d59cdd6

