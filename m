Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705386;
	b=goKidkMLQkhOIUdK/9MHVivHuAkhpcV6cY/M+DEnLSSg9zPAGhNOW7smhVyaPiCGRtWl
	 NWUcBC6LLSuQSVPbkXlnG4cyUWE9zI2N3s4fcSOT1kssskG+jG1np3QMtP5Y7zMwmbJuw
	 uEFccbp6AHst+nBNZ9BXX9c1Lc4IqGrD0YKQt1Ny+nql/X8J2LXatSDasy1gpSXAvbkzI
	 RKFuO5OAwDOHUxq40iytVF6QYXfgEcPTIpWsx6BTvV2Ar2+J9VWgpba6etwk6Oe9TZ9kk
	 icNH/+YmkIiYw/F/JH8pzLQZK2ZfOJRaxVqTOicTZw9DHfI1nsy8q/fthW32zEYMNRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705386;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=2eTSMzoDZ3Fk/KvKghlvdC/xDhvIB31tTSZxTVttd9U=;
	b=cQ+sH/U8tD4USNVFDndXqHssVg2lHpTVl6GSO5ZqWC1N2s4q2YwVGKl3UpSO+AFhePih
	 1NyhNz0kvJkD8ZEZyic1IRCSFjLOtroXuvJXlbuaUIQz+d3RLKlkpqC4eK7X3OW7qjK9J
	 IhfUA6L0nSEhAKJ2huxpDvm3ebOm4dcikcjh9T/6fmBumRM9yoTkBjSgOCkV4LsS7eDSY
	 Z/Pni6jWcXkIhf/gI+x3t6RgVemb8GJWT+UdyWfPSvW4dcOMN9un/EkS6a2yix5owQ2hO
	 +mzfV3CYzLNtii2D9hltt3iki8KdRQhEOjiorV2XlbcxQM9gCFkV1582xWKURJkFsCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2KogmpUF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.50
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012050.outbound.protection.outlook.com [40.93.195.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194BC606A31D;
	Tue,  8 Dec 2026 04:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2KogmpUF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x9qNLlTmPkCTgviqdRBB3z95JTs2C1hd2VnbEP0sCY1kwUaBXTGMvBZeeDRLCl9pVk0jfCXE/6XgGDyGKHx8fmt/T5+SJN7h/QIU2vx+YLzdscNXEbIJb69ECwhDiPtiG1QPATxrhC0U4lDEFc6CqmHPsd5FjzIxXiJCgvkNbLRsPZ1lZII7QJe9llFqCUVMRQ29WlBCkZVw76/dOn7UjVkFiaUcAb+BjEOeHXJR6T6NXTI/EXOwglatK7G5OuFV8I2s/hgi0aJuMVm/e9PuVWBmCBS0UVz4U4KqOA4MU1K8fvAl7+1caWXPlwagiZFBV1LLjUDdnpjkJrPp48TfGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2eTSMzoDZ3Fk/KvKghlvdC/xDhvIB31tTSZxTVttd9U=;
 b=lf/M35uhpo0c/bul5v3adxa/RvZga7V0a8tq+PAUs1yDKcoe49S8W++v3oQHkujCdPN5hs15swgeum2NeufJHzTMTradTvoK3bfeu+fK+xgAnWU+oBmP//st9Bej6l62ZKCNGMqdQiVS9yzRdww7rZkKgBlZ4S3LtN12guFGPBCoYHpHZTIX2iMfrq2jm9MzOtFA5W+fPCYwJbrKSSjtRX84yWL1S9YbHsJ3vmr3wM2GBQUlqfRqOmpiCUVIBRwi7VLRmDcmWb+97cu7rbWqKNE01A1Z0JcYtaH0f//h0q2rd2FQD/ev56mFg7Qit5lCtZrbgpZ4cSqnLwHkrej1NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2eTSMzoDZ3Fk/KvKghlvdC/xDhvIB31tTSZxTVttd9U=;
 b=2KogmpUF2//A7DcNJcDJMj0fU9aAsWYqt9GDvijH6+WRna5zx8tesAO04ajNxmcAEUuqeif6crJJ0I1VN57Ust8qm6ao0qAjehqrlGNli5dlF6VcJooysrXRdO2zWCsCheZCIAXnifSH+OciphDiTFuURolLAcIWMKF8fCL1cq4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by SA1PR12MB7368.namprd12.prod.outlook.com (2603:10b6:806:2b7::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 04:49:42 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 04:49:41 +0000
Message-ID: <1cd89793-4700-4f5b-a22e-ef41e9c1c587@amd.com>
Date: Tue, 8 Dec 2026 10:19:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] Fix SNP shutdown failure in amd_iommu_snp_disable()
To: Tom Lendacky <thomas.lendacky@amd.com>,
 Ashish Kalra <Ashish.Kalra@amd.com>, Joerg Roedel <joro@8bytes.org>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 "David S . Miller" <davem@davemloft.net>, Michael Roth
 <michael.roth@amd.com>, Borislav Petkov <bp@alien8.de>,
 linux-coco@lists.linux.dev, iommu@lists.linux.dev,
 linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796672218.git.ashish.kalra@amd.com>
 <e9527617-deeb-4999-a911-a566e240e9ce@amd.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <e9527617-deeb-4999-a911-a566e240e9ce@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0278.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f2::9) To BL4PR12MB9505.namprd12.prod.outlook.com
 (2603:10b6:208:591::16)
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|SA1PR12MB7368:EE_
X-MS-Office365-Filtering-Correlation-Id: e737751b-fb40-4cdf-4a70-08df54e6abf9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|261021121427099003|261022075727099003|261102123227099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	yHbwbygiR6gxHdfZbCv/Xj78XGJaFQzkAnmj7YXp+82AvLDsR+tHxbpIgrF9QHpMsnOyyfeL4RErVrLQSgn+UIWXhg04G0UVRUHjkAUpS6GMZwXyV5LJwwmnUtjnDeanKlANGe8lPSfKnDpVymDNVAHQXpQW+k07szJCWefzRWTpi5oEUwzdyv1L2W+7hTBMdRnmJs6c19tOEi6fSmKJb3u0CpW39sqB9stRexMsIr9tA9KjFHb3lK1ZeU+wiIW+JUdk51jlMkXg9Ia8jDUFjF8Y/y29yt1o5o/H2UiXtwFaRpztkmggjc1r5y8IvUqCKXs+mOfg7SVI6lNBtQbTFM7+ROe/0/HVABVHyiqx1eQLZuputfyJhYzpCXvesyqZ4nU27ta1O5MrkvfaooC8ic+ZSeTTUzf4sHygYpSng1W29kR1VM9/TS0yzpNeQs7hFqt4OrYrfb9D6Mz4pQSy/HNy77Hh8Ix2o5TIKOHPa61rpbrUu0SLEdi0OHvKxzupcQEltUt9SQlCrtyQqYSUykkaFikKlKT+qdwS4SlNY1x6I342K+2vA5rNWhBMifWKWa2UZX74iMSfKsLjJZpxZVND2thPTYjjRoGD9TG1YAuE8fmzBAN/UnFL00LGCrI4bq0qDBSq3K1gyKdNcje/WpQi/jYvf4NMkKcAwQT+k8g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261022075727099003)(261102123227099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dFB2d0Z3dG9jcEEwZjQrbm5PL1JRbWwwWkJyT21BMzVPOVhheWg3T2oxV3I2?=
 =?utf-8?B?MHk5aW00RzVneUpXY2tZakRSUFZqaTVhbk1jcUJPUmJpbUFYaWtOQlNUUjV0?=
 =?utf-8?B?Ny8rSkVsT0VQOThyM0pmRUdVcUpnakpRKzVKRkJIQW5RVjJsclJJeHhVV0N2?=
 =?utf-8?B?NURtam5mRjR1aU1qd1MzU3hPTUZyclJVY2U3Y2pTWjVyKzBiclZ2dXduWkdS?=
 =?utf-8?B?K0VVcjhkTTZjaEVTR3RkTTlRVFUzY1VUYnZQMEI3dEtqUDd3VDEwb1N5dmNV?=
 =?utf-8?B?WkU4Z2RJK0I3VnQzWjlmRHZENnFNNUU4amlpU0JFWUlwa01BbXdlZUdYeEZo?=
 =?utf-8?B?TjZ5MVRsYW1UWnNRY0NjU253VlhjaXdBSzZFZUk0UnpnZ2huejcyM0E0bGQ5?=
 =?utf-8?B?SDRmUVFQZGlLNlVMbUdJNFJGdERzZ05ORGsrc0Qzdmx3N3lVU3loY0pZUmNO?=
 =?utf-8?B?YU1nN2NIRVdRWFFHb1hwcGdFTTJmMlhwTXFKTTFvK3JTRUU0NXlpWjJreVpu?=
 =?utf-8?B?bUNQQlphMUtPSVBVRG9ma2E3VGphWXNDRnVuckJETGpUWUtMQmdmNVFvQ0da?=
 =?utf-8?B?Q2VyVzRBR2xaMkllLy8rRGRzajVLaW1XRFFTMWNReCtaRFh1Z3lrWFBxRGd5?=
 =?utf-8?B?bHVVRnQ1bWlIcFRjblNPVkVnYUN3RCsxTmswZi8vVjFyK2ZJei9ZQUxJOS9U?=
 =?utf-8?B?OEhrU0hQVU81RTZscmZyOXpsWFNGOGV4eldiTGhiZFpYWFFDSkxOdmI1TFN0?=
 =?utf-8?B?YkVIZmdsL3RkbWQ4SERHOFUrRGpoWUJJRUFCM0wwUVcydWdIemZ5WnFPNnJh?=
 =?utf-8?B?N0twZklzeW80eDFxQnB6VE04dEFXMzI3VC9XcU1XZlhDMmVmQlRIdnNibXFv?=
 =?utf-8?B?ZkQ3U2dUTWZMOVN4TjRWOUxDZCtmSzBEd2pSeEtweGhOczc5YVViTnVkZmgr?=
 =?utf-8?B?UVlzeWdIMEtRajI0M0N0SDE3L3VPWllMamVZUTV2aHo2TVR4WUcybzloeDdY?=
 =?utf-8?B?ZjZPejNxYmVtOENzR1NyY05pRUs3QTVnRnFwL3lDd2xnMGxLamVxR2RWMWRC?=
 =?utf-8?B?MzlDdmd6R25sVUxqSGRZU3RUU0xnUEpiRmJPVGREVUtpd01mcTZRSXBoWXNL?=
 =?utf-8?B?N3hTNUtudWNvT21PcURKZHFOc05oQVRyQnE2aWhqWmRiU3hGYW9TbVROcnhh?=
 =?utf-8?B?SVk2SElDQ2o2dElNME5nQTkvMVNIUFlTVEs2UnZBVkR1K2VtUjh0dDczSnNJ?=
 =?utf-8?B?RkhlckZLNmdIZkwxT1pyU1dqVE9ldGNuVjcxclpMV2xwblY0UTJEMno5ZUVv?=
 =?utf-8?B?UHk2VXFjdGc2RGtHZWtpM2JJRk41cEE1SFNJcE1pSWdtNUd0V2FaS2trSGlS?=
 =?utf-8?B?QWtVdGZxNk54bzZJNzhBbjZVSU1TS2dxK3lTcDFlanUrQlVBTUt0Z3ZTK0lm?=
 =?utf-8?B?VlliamZUb2tlVyt1a1d3MHZldU4xdUQzOHhTU1JTMmZsV0NCZnhYeE9oc3ZT?=
 =?utf-8?B?TkliMDZZUVZnV1hYUmxJUlk1T0F2eGRqTXczMXFJaEhVaXR4OHJ5dzYyWGtQ?=
 =?utf-8?B?aWo0ak9TTXJSWDNDUFBQRGViUnUxZjdveUl1cUQ2M1dMeWp1bjdlWmZBYmFC?=
 =?utf-8?B?aHpXNTNSbkZOZStCVDc2U0RsM0xoekFsVVl0S2NWUnZxU05ibndQc2hOUUk1?=
 =?utf-8?B?K2lieVNRWklwVU05TXFzMW5sMFR4Q1R3VnEwZmpOaTFRZmM0bGRuZElxaWVN?=
 =?utf-8?B?ZzUzdzRtQUtFcVJPM1M4bFRaYnZTSUFkODcraVBmVU9SbCszcnMvSUF5K0Fp?=
 =?utf-8?B?LzFCK04xR0dac2ZrYlppOEx3QkNOK1F6YURYQ2JLUmNLWCsxSGRvUTIweW9K?=
 =?utf-8?B?U3dGUW5wMERuL2hVd2phWFZUNlk4U2pqYXFWeGFBSnQ4NWIxRUEyVTcvbUVp?=
 =?utf-8?B?bjNNU1B3QWFRVTM4VWVCQWZUVVN1MnZDbXlDNmVzVUxRdXhnSE5nSDNwTWtN?=
 =?utf-8?B?QWI3TTNVcExUYXNicDhVeDBwODBOSzcydVFSQmt5aWpNK3ArUytITG4xYktx?=
 =?utf-8?B?MGdNYS9VVWFDQUZZTWxoMnRTOFJHdnhiZ2N4YSswUjV3R1pkcFFDeHpPK1Bk?=
 =?utf-8?B?OSt0bUpVa0FZSStlb3VSdm5KUGNsM3lscUJ1U1ZXb2JGdW9EYll0TWRPU250?=
 =?utf-8?B?UWZKSUxxai9RSlNhRnRTaTJoKzZvZWlRL0U5cTh6MWdtN0hyM1h2ZnFXNmdB?=
 =?utf-8?B?YVpUVGJZUTA2R0ZVcCtLRFpTNUd4WWl4U3h2RFlXbnBXRkxTbDU4Ykp1aExk?=
 =?utf-8?B?VEcrbS9JN1gxbmNvZGlMOFBKKzVwT25tMjAyU3VxdWdJNmEwei93Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e737751b-fb40-4cdf-4a70-08df54e6abf9
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:49:41.8342
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QUg6AWl4qPNYcpc67SFTeHdweosW+KT4QErNW4VRpBzD/LyApD883TWw9qG2RpgtkYKW9a37KVGjphZH6jnPfw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7368

Tom,


On 12/8/2026 3:56 AM, Tom Lendacky wrote:
> On 12/7/26 13:52, Ashish Kalra wrote:
>> From: Ashish Kalra <ashish.kalra@amd.com>
>>
>> On systems whose IOMMUs support PPR but not guest translation, SNP
>> shutdown (e.g. on ccp module unload) intermittently fails in the IOMMU
>> step:
>>
>>   AMD-Vi: IOMMU PFN 11b800 not assigned in RMP table
>>   ccp 0000:01:00.5: SNP IOMMU shutdown failed
>>
>> The PPR log is allocated on these systems but never programmed into the
>> IOMMU, so the SNP firmware never takes ownership of it, and reclaiming it
>> fails whenever it happens to start on a 2MB boundary. The failure also
>> leaves the ccp driver with SNP marked as initialized and the SNP panic
>> notifier still registered.
>>
>> Patch 1 only reclaims the IOMMU logs the firmware owns. Patch 2 removes
>> the RMP lookup and PSMASH, which are not needed. Patch 3 completes the
>> SNP shutdown cleanup in ccp even if the IOMMU step fails.
>>
>> Tested on Bergamo with repeated ccp/kvm_amd unload/reload cycles across
>> multiple boots, where the unpatched kernel failed intermittently.
>>
>> Ashish Kalra (3):
>>   iommu/amd: Reclaim only the IOMMU logs owned by the SNP firmware
>>   iommu/amd: Remove the RMP lookup and PSMASH from IOMMU page reclaim
>>   crypto/ccp: Complete SNP shutdown cleanup if IOMMU reclaim fails
> 
> For the series:
> 
> Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>

Thanks!  Should patch 3/3 go in through the IOMMU tree, or would you prefer to
merge it via the crypto/cc tree?

-Vasant

