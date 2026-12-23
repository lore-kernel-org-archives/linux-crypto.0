Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798070106;
	b=Kjmtzagrf15p7JVGlmlpbUJuQQsxWDKeYkMwm/MrMvk2iNAzie/Rzfiz0qBKtFQa6F6w
	 JifiuPuDN8yceCxxTsRElvdCbxW7eqzFcBA6rcM4JOZ/ktrUkJJuOBlffeRFUdSOF92kE
	 STeNDE8iwH7QfitO7wqLaUEIMuXLFraURGubmytM1HMuvmT9Mi+/YlEHkYnQWdQDmTVeG
	 W748j9ZRdXheXgC1fvBYgdhOR5qFE6fUFLg1yjR5lE9vrIO99NTKbYUmogsNwAKSw2/1C
	 J/8c0UHBXOhV7tlmwn8vGktQuZgP+ZxZhOUyPbh9ZP7Tqj3ofFfM1llxnujVNe+3r1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070106;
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
	bh=gtu2cSRpHtePKTHfqY6JiCtMo3Fggs171luWLxF4LMw=;
	b=l9JDwCz/l5RuCvYFT+mOnyseipt9D23ezCIstv2WcftgWRug7FmyMne0YYPePmSqF72C
	 Sz5CkbfawDuJSJXOtpttz0WmhHRolWmYdAi2g24bNPgCQv+U0MSU1Dz43H2gC6Mf0s/8J
	 ro9G320H0zbCrJ/pPQ+JSG6HUN6RiFbJp7GwJVXYKqfhvE7QF1ghGK+fMZrnCdbMF8ygz
	 uXewVmeA5l63JEkCYdl+C9HTmWZK2l+pcqMqiJjjTVL1ci7RA7tKCqHKNvw6byY4bBxGk
	 mWi5lg8/m9ZBvUZedWLQ/J0qW+Jyp1QKbxx8YNXpfN0bOPlQm6B6iYJDec/ALKPG4Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ec0tvxrX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.15
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012015.outbound.protection.outlook.com [40.93.195.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B18606A31A;
	Wed, 23 Dec 2026 23:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ec0tvxrX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HaC+VBysBFNQeS5f31LzDBnA47qg39QzVYMj4h31JIEiNVmeOy5FXBdRY/tuhC9o5bWjlN21wWULdL3KegM+l14B2jbLAVtv2if1Tl0hAzGwUTFHiwsOc6PyJsIRALtgbcoobtThH9JIB1q/tpzwAILfHuxhzmQSg8vOc3e0Y4bNH+aRKOCIKejCNkah5ZuSrR6prRcUYP8fsDiKFbT0+cPRd3f5yTxhqHX6a+FiiqT5J/sg33YVojTGvZPpOQyof/jqZFW4em1Rfrm9jjmHTHYqFBrMtn1F/wDMgowFVvzAvsYtE1aLqfhUdWT2UmetCZRJNiYf2SJGSOIHMDf75Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gtu2cSRpHtePKTHfqY6JiCtMo3Fggs171luWLxF4LMw=;
 b=sOtFxm0QA6w2aKeS/aOhHI1sEIGzJYmGh/kmBVTa1eJimd1zpCldzlz8gkmglxN8uGb6BVY4+pXNJWj4333eQ0w7XcFkuL1+sIjuW+HQmkUOeQcfniR9GUhIHm8ttMNtlB6TLtgFPj3jkbZoDW4I/r/5RKU5Jv5rFqQAPpoPO+LkcpIp8pYeDLq3mOeWtp4todksC7QdJLSyxS8AHoPps97p3alrwr4u1ayLhbLExJHgZJSMmPSMcWAQiYOiWUWZ0PbmYvPVKmw8s2ZpYDPTer3m0erJ8lNlajuOBkCQwnkYQJOXDItuqB7o9HMFUzIJFIwUp9p8VeWKAa/e4j8Kow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gtu2cSRpHtePKTHfqY6JiCtMo3Fggs171luWLxF4LMw=;
 b=Ec0tvxrXGTIuApm/14mscbBaS6ku1xMRGxmmWEIiAW3no6hCvpWO54WxPoM5QJAjW2VFjSMxzyjCyDFhKeCJj17waP6mfa1bYiLzw1umA3bontjv5rb1bMHTk6xYHGiMnAv7ZZczieRgphVCCV/GKH3W0zpD1tse+qBr9tujpzo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by PH8PR12MB999274.namprd12.prod.outlook.com
 (2603:10b6:510:40d::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 23:55:01 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 23:55:01 +0000
Message-ID: <3a596cda-88a0-4e76-b813-a5f8a0add4d5@amd.com>
Date: Thu, 24 Dec 2026 10:54:47 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH kernel 4/4] crypto/ccp/tio: Move the SEV-TIO host TSM to
 drivers/attestation/amd/host as a module
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
 linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Lukas Wunner
 <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
 Tom Lendacky <thomas.lendacky@amd.com>,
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
 <20261211103813.3880585-5-aik@amd.com> <20261211203031.GJ2497031@ziepe.ca>
 <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>
 <20261221200153.GH134039@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261221200153.GH134039@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0107.ausprd01.prod.outlook.com
 (2603:10c6:10:111::22) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|PH8PR12MB999274:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e7a12f5-7a53-4ff4-56e1-08df6150284d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|376014|366016|4143699003|56012099006|11063799006|22082099003|18002099003|6133799003|3023799007|10067099003|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|261102130727099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	x3o2ihmQSD+Ya1hn8k5XOBdKlpe3ov5POhW6K8q8DXS90gRXTebYVnpqFsf83DxRaUQTPqbsPQAoGfDhUmo6VqOL2DfCAlqf6Qlzwv9RFV9QxBSHetqX0YUuIhZpy1Ti1DirSU/Kw8CY9ZAxV3XyX4jEUZow5/q7x50k95fSycdTxR850CKgJwhNXD1rB2C3l0uALbIoWQ7AfZmWZDu5CcS0kgyK1rg6ZAD3dYDC6WBHGW6zVj6ubBff+w3Pfpx7E7Qyu0yIsh/hzZXoqWVhLX2PAZvkMbwWzlTCQhnV67sVr/BSjH+54/PbtgcUJSTUwEPqWVLx7hvgejmxepPlZJRG7QLeyvXQoR5Pm8tjdfv3imiFJAcL2dVReFkeoOEF8QdG3ljz2bhXBqlPyLu81yohV8sPYY2EcTRo8hhNudyc79liyWTjg7CVRqAuqwn+sNxKttcuMb/cAjgkE5Iut9DdKnL2pxALkwCRwKQuMM8XwSqfakPS9JCzjj936g/u+8WHZ3URBg9KTQCNxxPl7vZ6QH1WLq8gIc0tBO7cJeYtjvO6ecBx1ifSXklwuN4f433OsbcRVJYrpmty/Vx7XEbaUViQF4+4XXwAnyueWcRdfch3pJE1fRb1CaN2hzP4WAYwd50h5ln5Fzx8SJ4nQ/n+Nm/K0f43x5woPZ+FJug=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(376014)(366016)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(6133799003)(3023799007)(10067099003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(261102130727099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aFZCamxaek42YWZFU3JxY1dDTEFXU3c1MlNFTzFIbGVVKy9GaWRoNWMrQjho?=
 =?utf-8?B?Ly9uNDR0VkgxK3NDSmdQblZUTWlRL3JlV0ZnR2I1emVWK2s4eCs5YTFldURI?=
 =?utf-8?B?TnlzR2N1cmpSSmlRUSttM3B5MkdDamNvaEwvbUFDRGQyYk51QVQxd21uQVEx?=
 =?utf-8?B?V0ErWWN5Nlpha2RWTXlwUHBXZUhrai8xZ05MV0hnU0U0cHlTZkFEUGY0Rm9w?=
 =?utf-8?B?M3huRE9WZE1mTU5QeGtodzJ5RjdYVzVBa00wOWZMQ0ZIQkJPRmtXQ0NwWEo0?=
 =?utf-8?B?RmZvS1dVOS9tR0h6VEtpSkFoTXgySlFzanRYaEpzM3BoYUhCS0xjVUVwRzRH?=
 =?utf-8?B?VElNRTdubDVSOTB4YllGcmpGSzJLVllha0srUHk4elcxT0dxN1RhTVJzT21k?=
 =?utf-8?B?bEV5MWlMOVcrUHlRZkNhNndYWTFuU1ZmRGdXUzNWbG5vTHlJUWNQMWZncmtn?=
 =?utf-8?B?clpGWXNQTWM1eUtSOVlpMWZpMEcrTWJLdHpKeG9DVHMrZTlTNWlLODd3aVlS?=
 =?utf-8?B?aXYvT1dzQlVpOHlUeitXOXgzdkhoZkM4K1R6azVmd3hZSWJPNGVMVCtoeXZI?=
 =?utf-8?B?OWlkbWl0cTFFK0tzUUpTUFdJdDVHckZTT0gvM3IveTFrR0NkZ05ydDQ0Y3JM?=
 =?utf-8?B?ZmdTeE90ZmorMlBPc3dlbzNaekZacnNIN05VUFpNOVBiZVQ5NWF6akgrd3Bo?=
 =?utf-8?B?MTY1bE1VemxtR3NGU0o3L3VZM1RObkptWEUwTlpyT2JUNFBsQWJZN2ZKNWlj?=
 =?utf-8?B?N2dhYTVXcFJBNGRCRkZ0RmdxVWJSbk44QXI3c0Z4K0QxRDhzSWVEWE9ySWJG?=
 =?utf-8?B?WExsUVU0Z3pDbFQxL1U5WkxKeWZnbWVqTFlNK1VOc29RUnowQXlTUVFHbitQ?=
 =?utf-8?B?SWpKdnZDY1FFQ3VBSVpHcmliVFcwdmF3Uk9OQW9yWU9VcmxHeUZjbVFMRjJp?=
 =?utf-8?B?aTNRd1E5NlBFOG5TYkFOVTlHc29FV2NrbzRHWHB2dWJUN0c4VHVTOHkwZWxp?=
 =?utf-8?B?dE9KOEVEem4rQkVoMDdMZHYzOHpYZEwydmptMEJsWlhDN3IrQXp3SW1udkph?=
 =?utf-8?B?S2JndDIrNWtVVGJyUm1WandXelliWVB0cGxJbUVPSkxIYVlVcGpEUzZ5N2pI?=
 =?utf-8?B?TDQvOGJxVWxqTUZyUTZqdy8ra0RtMWdOOUpTcld5SDV6aDR0NTlLZTlBMVA5?=
 =?utf-8?B?M0lIa3liUkVVdnFFb0lWRU42aUN5aldKTzBXQ0h0cFVNY0dkWTdrQXVvNDVk?=
 =?utf-8?B?TGlUdXBEUVcxdU9WVi9vdzFiMVFuRzFIVEdiOEEyU3NPNi8vSzB2Vy9MTEFt?=
 =?utf-8?B?bU9Bb0xWcVk5SkQzb05EdURJS3d3N2FrSm9PVVd6QlZZRVF1b1dHWmpBcmZV?=
 =?utf-8?B?YWp4MEJmSHBRenJrZENYZVdBY29RNTFiMHlLRk9lWWhOTWwyNzNURXBzeU9O?=
 =?utf-8?B?ZzVLZitJeEpYRnVzSTFybkZaQWgrdDdiM01xNGY4LzlOMmNhbXNhNFRvRlFG?=
 =?utf-8?B?YmlnTjVMMHVDbmtkSU9FRmJxUWNhYzRZcHNtVzRYNVgvNGVjMGM0ellEV2lB?=
 =?utf-8?B?RTRKMjg0MGlSa0JtMnRsVzNlV0ZrdmRmMXovRnVKcDhmNDhGUFdMVWxpRHZL?=
 =?utf-8?B?eVZNRW9JWWcxbk5UMTVmL1hJQXFwVFB2QXJYM1lGaWFuZUxFRE1jaXoxYzF5?=
 =?utf-8?B?OWlNdjJvYzE2ckJidjNvWWk2K3RNSkVrOG9FaWRIbHpEN0daaTY2RmkyWDNC?=
 =?utf-8?B?dFYrRmRYcnhRTVNSTWJicFZBYmVXN2cwam5CdXcvd0ZKNGcwa216cFhFVVVp?=
 =?utf-8?B?RmgwZTRncWwyUlRuSUI2YmdPZ2lHUk1DcTNkUStwOFpNWnE0NmlKaEc0d0ZR?=
 =?utf-8?B?enhIMUd2YS9kaDdENWtTZjBzQmVqdXQxOXkxbVZ1ejA5bWFmQkROc2JscVU5?=
 =?utf-8?B?YmM0bTB0NzJwU3BtNjNMN2RPN1RBcDVscTA4SEM5b1BQVDk5M3locGRFRHNo?=
 =?utf-8?B?QnFDdThqdExCeS9oSlRnTWJMMUtPUkduRk9STmJyMnNTa1pwNmxGeDBuVEhr?=
 =?utf-8?B?NytqeTZacyswSGMzMW1aRVJzdHBxZk40bWdiVURqSFRxVDRhc1lFK3VBYjZj?=
 =?utf-8?B?dkhFNHd5OWc2b2RtaVlXYU9xTHFxRVhWWVhiT2ZiVEg3NnQxMDlZN0dqQndy?=
 =?utf-8?B?QXVSb0I1b1Q1aUkzY0NxM2JSTmZWN1lSZi9nT280TUNSR0VWRWZHTDBBWW9s?=
 =?utf-8?B?emN2RlQvMUVzVWI4MnRGaTBxWEQzaXYvV2oyTWsybmkyME5ia3ZLK2M3dkoz?=
 =?utf-8?B?N2xiakpkS3lQdlllM2xUem5nU2J6WG55MXgvWGVEWUhRWkt3UWdmdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e7a12f5-7a53-4ff4-56e1-08df6150284d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 23:55:01.2544
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hB11VIrwI/ZWmjTRq9tu6L+xSan7m0YX+Zvf8FN5emTuIW5gp2TXinL4tJ1civDT2mNOLzHphIqPtr7BeXUwFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB999274

On 22/12/26 07:01, Jason Gunthorpe wrote:
> On Mon, Dec 14, 2026 at 08:00:52PM +1100, Alexey Kardashevskiy wrote:
>> On 12/12/26 07:30, Jason Gunthorpe wrote:
>>> On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
>>>> Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
>>>> headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
>>>> as a separate module, sev-tio-host, instead of linking the objects into
>>>> ccp. ccp does not know about the TSM anymore.
>>>>
>>>> The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
>>>> snp_free_firmware_page() and sev_get_device() which is exported now.
>>>> SEV-TIO commands start with the length of the command buffer, ccp uses it
>>>> so it does not have to know the structure of every command.
>>>>
>>>> sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
>>>> KVM calls them as before. The module also tries to create the TSM device
>>>> when it is loaded, and destroys it when it is unloaded. The state of the
>>>> host TSM is the driver data of the TSM device, the module finds it there,
>>>> it does not keep it in a global.
>>>
>>> The module init/exit functions seem really weird, can this exist
>>> independently of KVM or not? If we have to wait for kvm then kvm
>>> should be the only one to init. If we don't then kvm shouldn't be
>>> involved..
>>
>> The module init/exit for the built-in KVM (which is allowed),
>> otherwise not needed. I moved the setup calls to KVM to make the
>> cross module calls simpler (like that now dropped
>> __sev_do_cmd_locked).
> 
> You can't have built in kvm calling a function in a module, so this is
> impossible.

I could make the SEV TSM module register itself in the TSM code with init/uninit hooks though.

>> In general we do not init SNP in the PSP until KVM asks for it, and
>> TIO is initialized by the same SNP_INIT_EX call. Which would not be
>> really needed if we wanted baremetal IDE without SNP but this is
>> what it is now.
> 
> So what happens if I want to do SPDM but I don't start KVM? I think
> that's going to be the expected flow from the initrd?

It was not expected like that before as we were aiming to support the virtualization case only so the host did not rely/require IDE setup. Not anymore :-/

> It sounds backwards to me, you should have the shared cross-functional
> SNP parts in their own stuff and TSM can init SNP, or KVM depending on
> need.

> 
> Jason

-- 
Alexey

