Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797016468;
	b=x3SB/GDhvaBdD06w9GYMpE25G+2/xhH/otae7nePlJQF+LkZ6JpMPCbKSIqor3YEQ7ZX
	 oBLyBTMSX1fAMmo9PCsVSnNKb2gQ1vjuaUTyjHjWoGKdDssTLiVGkskNy3ZqlbayX324t
	 2dXMT/xkM4yYb7TgmPPsCk8uKluOeNZsoA20aVut/awWNnglslOsZDgS4zga9KFuTZaWT
	 4o0H8VoDoPgnAgfxt8sTHHWnpaaicMuwDDdkNC1PGz8adTb/f8nS27GqGjKgCda9rC6o6
	 fCsFe+U0YJ8R9JM8ZfhW0MAgmaDb+1SJIhK7osWoazXPYiZ+35RzZnT/XsBGM6t5juw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016468;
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
	bh=Xv2aqcJkYaZDf1zC383we0agc2/EPrs2kzQK0LsrEas=;
	b=SH/ciy0q2oyPdUTHz5oyXm9osWQsZr/+BqtMUDoZ5qY6G74ibiX7FSPM0HHKsGpfaN3k
	 RYDrp6lWpvAJA9W9UXH7JY7iObihYBS5tLBrZm6pXtPWF31CN823ww0JRMMKHtfjEGg2j
	 kHyYMV/CH70xBGFOqBTTvlC+TAEzVNk69Pq48mAzZRcyDprjh9pqlYq2FZq/ljLlsfuhw
	 8/vJlhuszxMK1XPsajrOElPcvQG13AgS34K7NMVStWV35/YRILXzOiZCgEz5w2nqDayr6
	 SQuo2QYnFTnpmthGYLWU4dQMQi/TznWq/sYrAC47iOFDmWpAhyZ+EU+bpuGECpeEJCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=defBB9hX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010026.outbound.protection.outlook.com [52.101.56.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7953F606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 19:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7953F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=defBB9hX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U/BcH3Zt0JuRyHkh6Zds8iX75Zu46dSg01fxeFDJtGiTF66dirsZ9ZiOVW3EIKp7BCZfsXCfkpNBsdqWh/grEx69QSvAg1a8kDBxzZmK+vu7+1yefQ7gfqyj32VaFN9sNgL4UOAc5TEP9p9zQLjyuO1nMD5j/Y+njH6JMxRrwogHxRbq1MBPPab7368sPgN29cz2xVU0pf+xcLXB71/UklJJcpmGpQIQwfTbZX9jE7He6fp9ufGmyCNi0jHnkTxGizwiL4WvRdrrOlkTylD8+LGVm7r+58CwzjdQKlFhbhoJT+z4Srm25ZYwMoyl0PYYiesxWfJaodMMxDedgLnUjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xv2aqcJkYaZDf1zC383we0agc2/EPrs2kzQK0LsrEas=;
 b=luoRuZ1MhfksyhV2FCrAdmbkANvTdcS29oxb5D9VTAVu0a3krjkYOKeLI60Qivl2FxGYhgJuqBjfT7Je0iW7q1ao9Oamt/MA7ZpCc5ZQ2QD0EklOdke1KC5+MBhT+02uCIW/dRaBiW1aSIO7Zike2zpzQct8InNuP1zrmY2lK/buUHJN6ZflL/crPO5+dHlhgy2uBE3Ac5VcWUvHgTT1hdURGzL0kQTirl0+P6Rz7Rikb3GyzjhaQvRMTq2mIP/9Dyo1iqc6On9AJY/UAnr3q3msN+RLw2oJ8LD1IbheFhh2Ae62O5bWzXfyb1EplBToPtmShivC++26ZhIg+Soybw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xv2aqcJkYaZDf1zC383we0agc2/EPrs2kzQK0LsrEas=;
 b=defBB9hXQw6anx2/ieJQu1zax+oeDM5zq2/XV5rdKz7EDL8wn9/SWA1TaUTCO6NpanSv8JgWyih3sNqE/suDYsUBQwx1ACzbBaCjRrXoQkDGUtSspmJA3H6bREVuEms7vFPNWon1wEab6ryel8coMdTOHt4vMdkmajTZwHTSK7Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5852.namprd12.prod.outlook.com (2603:10b6:208:397::21)
 by AT6PR12MB932818.namprd12.prod.outlook.com (2603:10b6:170:116::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 19:14:24 +0000
Received: from BL1PR12MB5852.namprd12.prod.outlook.com
 ([fe80::411e:64fb:ad4c:b41b]) by BL1PR12MB5852.namprd12.prod.outlook.com
 ([fe80::411e:64fb:ad4c:b41b%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 19:14:24 +0000
Message-ID: <87215592-cc3e-4b50-9481-faea15053d3c@amd.com>
Date: Fri, 11 Dec 2026 13:14:22 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto: ccp - Continue PSP init when the HSTI query fails
Content-Language: en-US
To: Josselin MOUETTE <josselin.mouette@exaion.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>
Cc: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
References: <388faa0301678e490570cf7deadba92a1fc50364.camel@exaion.com>
 <fb1fc7b8-7f28-4b3c-9d6a-a8eefe9c699b@amd.com>
 <39f3de4b8a81536b3dd0e785556055d42408190f.camel@exaion.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <39f3de4b8a81536b3dd0e785556055d42408190f.camel@exaion.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FT1P222CA0015.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:170:19::20) To BL1PR12MB5852.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5852:EE_|AT6PR12MB932818:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d353d72-7171-4f47-f8e6-08df57baf7f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261026121527099003|10067099003|261009223027099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261026140227099003|261028144727099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	lzMjiafXD5W7NnoRGp9ytzAAxuPjjZz9C+ODoi6tNfUhtq9XxC7sskjL0JmMaNOsUBLOiIdVPBLJsfB2laHIUhkyzLidkYTWahtSkFoGXIOqZ71xLkcr2tpoAeltSBF3duyG35f+ACBoGPt4+ISMRAcxmwnGDAgm+mbiEbmtxbY/baHVwOkNqHfkzcEX5UvXyFdXIAWLcenBbSPF/8/C2z8Y6mqpHwLus+deIvbOBvwCoxettQORe/WhrB2MeEf5kqGCbJi+m6160VKUevI8Fyeem7+aEsrdo+8WnB6VZ8uapmhJ608+3dTT+qwyKRebYrXN8uBQ4HK/UBVUppYRzK5br66mdbCQm5hkzjubIMQwpZVNAhfgVGZE1lv80f0sFHLBOCrhDF1ULnkeFxJkQHwhTZ3CxlzQ6Y9MmHHE61Lzn7tMaNI/aLi7YcDStUuZ1fN6ttMNtiwTYDo6Gt/G3m8mFrxhfZBSgbpbWNGhUbm7/WKlS5zY+on1F/J1N4nFT2D0zFC4guQFGoPyyDo+bzI/i++8rSQmkw94bVuyN19J4468myL1SBo6Aj67NhwZtpQD6DNm0Gjgw5Osd3oltB8mFP2+dRRiBVTPgpYPI+uaggVoNqN6nahi3/dJs+Ovb+tmGqniXL7Bls/Ypy1++RZy011LKGgLWGfMP5hwXqc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5852.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261026121527099003)(10067099003)(261009223027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M3JnRmxwU3NveEFyRXo4Y1hmZ3Nkb1FsbEc5c2lHRmtrcXp0Qk5jNk9oSXA0?=
 =?utf-8?B?dEZNREkrenozdHExTEVrcTJhTEZWc1JtRUs4YmM4Y1dCSE4wWkRjamU2a3RN?=
 =?utf-8?B?OXg1WkRLalpXQlFNbnhZaWZsdFh4bnhVMzZCTndxZ2FmWGV4ZVNvY0YzK1VZ?=
 =?utf-8?B?QmxXMEZmUmQ2WlJtaVU2Z3BYVk9CUjdta1ZHbVU3Yk55a0Y0eXJVRXJnaG1j?=
 =?utf-8?B?MnpSRFJhbU0xa0V2QXVWZVVKblREV2RoZWwyOFdMR3g5dTlNU3p2SXhldkMr?=
 =?utf-8?B?bkdhcDFkZTcxZlEwa3VzWGNSbDc4cHBrQlpvMmFzMDJ2NVNrOVpwcVRYZmlx?=
 =?utf-8?B?NUVvVStOZDIrdGt2b2k1c2lySWwrbEQrRDRHQlpxRStNa0RQMWRieStnV1Fs?=
 =?utf-8?B?dVJEL3JxOExkUXNPZUdnc3Q3Ly9oNGJPa2p2bWQwdjBEVzNJWUtxOUVIOWRs?=
 =?utf-8?B?dDJuWjhTa2NlbnhUOVRMVUZFaS9FNVdsbFU1eTlXSEtLWEZYRjJHeEJqNXNQ?=
 =?utf-8?B?Wk85NDVURlFyemtWK21mazk5Y1B6amNWNmFWbWc4VGlIMUl2c2JXbTd5QzR2?=
 =?utf-8?B?ZkIvZ3pFcEUyUjE5OUJyWm03bzhEbXpWTTB3YWdsU1NpQzUzTFVFbUhOMjI3?=
 =?utf-8?B?S1g4Uit6UGluamlxb01lcDJRazRrNEYzOEZQaThZV3NPZGV6aU40SEZmaWp5?=
 =?utf-8?B?MENzd1l4U0ttU2JmSDh0cjdmZDJqSFpRRkZwSWZaMVFXZGFadDhtNjNrNFZk?=
 =?utf-8?B?bXhQOXA5YU10a1RUclMvNk9aVEFmNzNDbnljMzhkVXFjb2F3MEk1c2szUitj?=
 =?utf-8?B?RWF0MDl6TFNlVFNkUGRXZFRIaGU0dzh4MjgwUGlmTWQrdHN0ZjZkSDM2ek9x?=
 =?utf-8?B?MERpd2E4NG5BZ3RKOXNwWG9NZHpvQXA2YkYzd1k4RXRUY21VdEZWcjNDZUIw?=
 =?utf-8?B?UytqTENyQlhaNGw4VEZoQytCUDh6blhKTU9ZQytubWRXWm5LU1B3ZVYwRE9r?=
 =?utf-8?B?UERqZ0lWdTY2ZWJTYXpoZEVhMWxnVFhMb1FqSFRONVBkaXVOUWVrSGxLSkNX?=
 =?utf-8?B?Y3Z6Q3p2RFJYTy9LMTB0UlZBenRMelVxaC9DeTFQek1xN2k4MFJCUkhnczhO?=
 =?utf-8?B?MFcwZU1RS2lzK2VvNUFoNklkVVJ2dHE1cnJyWUFoRzdlWnJKZlZNV0YrUDdG?=
 =?utf-8?B?NmRpTGh4ZkIrNTk1Z3FmdU9WbStyTEF5eWdYS0hidlVZMW5mbkNZenZxSEdm?=
 =?utf-8?B?YTZjOXpGcEkxVjE5TFhRWmRYZ0l3OWU1QXNSazZ2a1Z3RUhGdlhTaGNDTHdU?=
 =?utf-8?B?Nk9LbkNnRjJzd2dxa3k4SXBCNHR5OTl3SVJMZjUzamRYN1pUYUxLdytiMldX?=
 =?utf-8?B?ZndNeS82a29Rd3lKcXpRaDc3emFzSHU0SGxsOHdYMmpaNkhjTVc4T0R6dmlW?=
 =?utf-8?B?c2pmbVpsMlpwTHZFT3RnRFJ2Q1psY0NuQXBDKzNOa3pJSVFSYzNVL3hxOUc5?=
 =?utf-8?B?eXl4a09KeEluMUk4bGFvN210K2xBY3k3OFRSdU9uQkpwTVdKYzdFUDV3RnNi?=
 =?utf-8?B?dmJCeVlIUGI5WS9NcGZ2YTM4TmFtL04rdHV3L2pKc0hxZzlhTk1yRTNJMVFm?=
 =?utf-8?B?dHpxbTBGb0pCUURRSDBPUUJvaU5TK0d5Yzl5ZHhqV2duaWM1UXk4Wjc4TFR6?=
 =?utf-8?B?bnU0ZG1Ga3dweUVBOWRWRXdmemFjeGFFcE0rZ1Jla2xpYkRURTUwdWpxdzZn?=
 =?utf-8?B?NE1HcXZveWk4Yy94U2tFUlJaVjJiMngzMGE2SHJLZ2FtL0dsbVVWSFk2bUdC?=
 =?utf-8?B?QXZLcUF6RjBkZGRZcjFzTWJKOEJTMFp5SVJRZW5WTDg3Ym1HSnNmL3ZyQTJj?=
 =?utf-8?B?aHQ4VmVKK1JVN0RtWUdHbklHQzRtSkEzeXpyY2Mrc0NVMzl1RFhNRmY3T0dk?=
 =?utf-8?B?dG50WkF3cGRza25nU3dpRGNrRnNyZkpidHVlMHB3cCtaYnFVTzJjS2NCeVVY?=
 =?utf-8?B?K0MreCt1QnRhUjMxOFRHTzZjRlJNSnFGZzFsdUJ2aWVKZ3UvT1dzeWh4emlV?=
 =?utf-8?B?V01iNndZbXA0K0RtN0RsQUVkNXhubm9qYVYzYTQ3YnlyYjVMMDcvOHYxeWI2?=
 =?utf-8?B?eEZQT2gvc1FSZGNTUk5qSzU1Ry9uV3kraHk3UW5ybk1ZT3FFSm5BWXFEMG5k?=
 =?utf-8?B?Tm1vb1NMQlpsVFpZRkFNUzdYaVl6UkJGMnJod3RBUGpTb05yT0NiRmc1dk5C?=
 =?utf-8?B?S2k4U2Z1VWFPMUlYRnFubGpNVUNackZERHN0MFhTTGVlOHF4bUJrcTFtZUV1?=
 =?utf-8?B?azZnOHlUaDFKUGp3SWtNWDZHdHR4Q0p6ckc1UjY1UkhRNEhnbnRqQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d353d72-7171-4f47-f8e6-08df57baf7f1
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5852.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:14:24.6581
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SPMyD/ujz60q7TPj5mGyfmVADziIi3ibIYVF/lQN/2Av6I7C6UWs7SOffFcIutRGXAsgDDHXkoZd0xaZz8PFGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB932818



On 12/11/26 13:12, Josselin MOUETTE wrote:
> Le vendredi 11 décembre 2026 à 12:57 -0600, Mario Limonciello a écrit :
>>
>> Can you please share some more information about what system this
>> request was failing?
> 
> Certainly.
> 
> This is a Gigabyte G292-Z20-00 rev. 0100
> CPU: AMD EPYC 7402P 24-Core Processor
> 
> SEV used to work with Linux 6.1.x, and the upgrade to 6.12.121 started
> to exhibit failures.
> 
> Here’s a log with debugging enabled:
> 
> ccp 0000:47:00.1: no command queues available
> sysfs: cannot create duplicate filename '/devices/virtual/misc/sev'
> CPU: 6 UID: 0 PID: 121202 Comm: modprobe Not tainted 6.12.121+deb13-amd64 #1  Debian 6.12.121-1
> Hardware name: GIGABYTE G292-Z20-00/MZ22-G20-00, BIOS R23 09/06/2021
> Call Trace:
>   <TASK>
>   dump_stack_lvl+0x5d/0x80
>   sysfs_warn_dup.cold+0x17/0x23
>   sysfs_create_dir_ns+0xce/0xe0
>   kobject_add_internal+0xba/0x250
>   kobject_add+0x96/0xc0
>   ? get_device_parent+0xde/0x1e0
>   device_add+0xe2/0x890
>   device_create_groups_vargs+0xce/0xf0
>   device_create_with_groups+0x49/0x70
>   misc_register+0x178/0x200
>   sev_dev_init+0x19d/0x210 [ccp]
>   psp_dev_init+0x126/0x270 [ccp]
>   sp_init+0x87/0xa0 [ccp]
>   sp_pci_probe+0x18a/0x1f0 [ccp]
>   local_pci_probe+0x45/0x90
>   pci_device_probe+0x25b/0x290
>   really_probe+0xde/0x340
>   ? pm_runtime_barrier+0x54/0x90
>   ? __pfx___driver_attach+0x10/0x10
>   __driver_probe_device+0x84/0x140
>   driver_probe_device+0x1f/0xa0
>   __driver_attach+0xbc/0x1d0
>   bus_for_each_dev+0x8f/0xe0
>   bus_add_driver+0x112/0x1f0
>   driver_register+0x72/0xd0
>   sp_mod_init+0x1a/0xff0 [ccp]
>   ? __pfx_sp_mod_init+0x10/0x10 [ccp]
>   do_one_initcall+0x5b/0x310
>   do_init_module+0x60/0x230
>   init_module_from_file+0x89/0xe0
>   idempotent_init_module+0x11e/0x310
>   __x64_sys_finit_module+0x5e/0xb0
>   do_syscall_64+0x87/0x1b0
>   ? vfs_read+0x164/0x370
>   ? vfs_read+0x164/0x370
>   ? __x64_sys_pread64+0x98/0xd0
>   ? arch_exit_to_user_mode_prepare.isra.0+0x16/0xa0
>   ? syscall_exit_to_user_mode+0x37/0x1b0
>   ? do_syscall_64+0x93/0x1b0
>   ? do_fault+0x31a/0x550
>   ? __handle_mm_fault+0x70d/0xfb0
>   ? __count_memcg_events+0x53/0xf0
>   ? count_memcg_events.constprop.0+0x1a/0x30
>   ? handle_mm_fault+0x1c0/0x2c0
>   ? do_user_addr_fault+0x367/0x650
>   ? arch_exit_to_user_mode_prepare.isra.0+0x16/0xa0
>   entry_SYSCALL_64_after_hwframe+0x76/0x7e
> RIP: 0033:0x7f49ce71a439
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d a7 69 0d 00 f7 d8 64 89 01 48
> RSP: 002b:00007ffdcd9320d8 EFLAGS: 00000246 ORIG_RAX: 0000000000000139
> RAX: ffffffffffffffda RBX: 0000556ea00179c0 RCX: 00007f49ce71a439
> RDX: 0000000000000004 RSI: 0000556ea0017b70 RDI: 0000000000000003
> RBP: 0000000000000004 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000556ea0017b70
> R13: 0000000000040000 R14: 0000556ea0017ae0 R15: 0000000000000000
>   </TASK>
> kobject: kobject_add_internal failed for sev with -EEXIST, don't try to register things with the same name in the same directory.
> ccp 0000:47:00.1: sev initialization failed
> ccp 0000:47:00.1: Cleared sp_dev_master
> ccp 0000:47:00.1: psp initialization failed
> 
> BIOS is up-to-date, but evidently this was not enough to get the latest
> PSP firmware - another, seemingly identical, system initializes HSTI
> just fine.
> I’ll be in touch with Gigabyte to see how to upgrade the missing bits,
> but this seems like a regression nevertheless.

Yeah I guess the warning is fine in this case.  But are you *sure* that 
both systems have same BIOS and kernel?  That's really weird it would 
only happen on one.
