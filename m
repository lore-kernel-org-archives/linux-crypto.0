Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240883;
	b=SmJK07euXZ5IPLp+RWFhWY6bK3qOG/42A8M4CnsgBToVXt6pDw0goz8ai7Bk+KYUU/j8
	 gDbSw+JwtH6Y2n+N0oTEINV7r273pRezqJ4DiXccWJOXU/VPyU+XfF2BbDG/ePoLQVZuM
	 uekGUJoq/AcY8JnzI4P0qtOQWtaY4FqbHZHQrDTDR9hqRa7juo4uyaDN6Z/th80gRG7H3
	 iQUjn7jxFjSdQy3GA64vcPvNvZj+bFDyK3LuK/Oyyo9gfIlBqwX8+QuDAJSmm3MzEyUgi
	 T4vLcDDF9BjQNcvE7IVg/E1KOflW5UFHNHRyfg9l/fsLk40/KaIgcnkm3IqObfp7EnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240883;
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
	bh=XdbqUhI2Sm0rHHr3JrHYdYNndfCUDbvgMyrmRflTX7s=;
	b=wxAWC87Xfqbrs29/0WCQ79/T6SyNCzd43n+iCiu6UYZZXBW1Cpu8OEyyunu3VRULoBFk
	 tbWVMFu/ouR5c5EL0r1aYNSoNyZCFHrhI9fFQJ3vCx1snXlkExvg2+2otXPQZsY16LQMG
	 oD68qF9mw3JixYrUzcKJVLgLxxBHwZNePRvCVbtqQ+Fg6IqKKM/a6pJPZksvKl3m2Fni4
	 EONnVrUG1x0OHKi/ZC9cEpoMrGhkypkwJaclRP/X8hCD0YVs+W8N7JJLZKq4z6+YLeFaG
	 8WfORhq/qk+S+n+CmRwTVV4yC6tnlOTbDCj6ns1EK0s1z8LTHpBv4IGZtEidVG2fhFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="h/u77ZQZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.24
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010024.outbound.protection.outlook.com [52.101.61.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C1E606A69A;
	Mon, 14 Dec 2026 09:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C1E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=h/u77ZQZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kXYK7oMhxdCqH8/KS3/YIhuOaGuuyy3Rap81WGTj/3UuFOzhfj+jws2/1p1v8SiMureea9thYIkm+HYZ0R2ex3JWdGPv/2fUUMo6J/RV9l0IzzPnDO4A42MPooz7QWAOWWLznzPnqQjmEU4GN6xhihI794k6keUsZvDU4HDZ32EXDH+qq1yD9cDZR2N0l6qE3VKUVrtj5gqoneRYbz9KHjUKLCEWK0Jw3wthXBHfWYDeTVmh9N5/KSwzd6Q2K34Udv1MrCvpXZmA+petk2nzU8jFrhOvTiiSSHPxRTf3+eapVPu6ZLDrf4lNRdwAkEA+x+KJkLvd/RkQhcEci7U7Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XdbqUhI2Sm0rHHr3JrHYdYNndfCUDbvgMyrmRflTX7s=;
 b=KBdLRAioXfsg8OTRAEp+AYXodcB/KPm2v6O1Q++YzKImUndRFC7K43EOG4mlfYgfC8Y25FWtcsVlpTesJC4QvPv/wXpLngzfEWbx20xwOjvtwTNAdaz0MSz01fQ1yyIrbPcEEfSoJ8/sgJQ+tfai0XcM6rW+JPIZPofW8tTRg9TB962fz03h65u/XwqUKXtPRAK4d1IJ1TG9YiDN2YLG5xopZ96tMukIc1Sj2TCdmKpG43OiL9eEk6VM+0CWIwfIeHb15N5cqdwygY0hKe8rumXR/91xjj6Bbx/HXpohMngxfkX9PhYaZ3Gvi1SmWKzKS1/yOPgvLxmbxDMnsbpgzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XdbqUhI2Sm0rHHr3JrHYdYNndfCUDbvgMyrmRflTX7s=;
 b=h/u77ZQZzAOmydvYmA2+t4pCwoBdeKNNHyHErE4v1NccxQfbWg/ZKScuNOZne2U/Iv7ByYxCXS7tPb6yPRnTmn6A8Pil10lzjrgdK8HMD4MBeOx9iySIbQuqX8jFZRGtRP4sO63RCTxLc1LhVdD9udwdatjZ4MVh1qpw3ui48C0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by MW4PR12MB7143.namprd12.prod.outlook.com
 (2603:10b6:303:222::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 09:34:38 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 09:34:38 +0000
Message-ID: <6317bee5-4c01-4aca-bcf6-611539d3e601@amd.com>
Date: Mon, 14 Dec 2026 20:34:25 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH kernel 3/4] crypto/ccp/tio: Let KVM create and destroy the
 SEV-TIO host TSM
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
 <20261211103813.3880585-4-aik@amd.com> <20261211202649.GI2497031@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261211202649.GI2497031@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0044.ausprd01.prod.outlook.com
 (2603:10c6:10:1f8::7) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|MW4PR12MB7143:EE_
X-MS-Office365-Filtering-Correlation-Id: 3763d4c5-1354-49ce-4f14-08df59c578e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|5023799004|56012099006|11063799006|4143699003|6133799003|3023799007|22082099003|18002099003|261022075727099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	E76UKrHzTUndaS6oCn/CtyTI0QtP7DBabF9ZBdfShgbENhL7T7kPrVjpERWNx/6QuqANsWr0J3srnFuupAfwh/6uaFfSltEx1yDbM+nmcJkKGVeDrEtKiNXyLK8b3zYZ4s5CB2YHNysG9Yo3Fjzw4/yFZcrK+B6Qj5IOHzBpAcpiV6vn/mEtdRfket27UgLNt03usxDe8UZNhloN6b/57WEmVVKMRC+mNzAx9Qd7a2dWXRoBLk6A4C/cVZUorYZARD9kDUDmQf8EVSqPRymm2cErbFDYImTg9LglWKwk+zFKNVMBWIXZ6cFD0fiOK1EHodhogJypD9+opUsKvvXHYoDsF3robidmjoz8QBgqhgRcEVtp8a5tzzcMRdemkcN0FJHPFJY6KWsJc+Rfm63anMQ4S4NPq6pnOAiIYNWWXez7Z3iEd70jopddSYszTMSHGYsucUuhhkLfpsJ21zsoW3A7fg6hGk9XRh0M1hs0OqvB2rWDRnxG/++aYiPrvvJeJ8e92H6xsQgPwTHVeF5KOms/iTCSRX1fPjaDqetqpEKt/fz/ocnic/MpPvzV3MGMWBeNP2uH2alRgMD3jnTPkDMxsiP92OsytkcUPCgOsUh6hmmbSK3T51a6Fh0WrXyUuvYYU5nnj564ygfk3F/s28wcyaYbW2iq99293F4/eMs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(5023799004)(56012099006)(11063799006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MVdVa1IreDgzQ2daL2RjeFBDWjBERFNvMzdveEljQlppMlRxM0VlSkNhbVd1?=
 =?utf-8?B?bzlVcEloM291ZEUxdUV4RURhc3F2UzlaYzBXVFd2MC9HUzJPTCtEbVcvOFlM?=
 =?utf-8?B?Z3l6L3Y5bGhtRjErWGkzUmx6SkFpOEVsdXdYdGY2Q0RLTWZxOVMvemtPMkdJ?=
 =?utf-8?B?Q3RtaUhkMmdhM2ZnT2hrVUJidC9rV0RLN1hDL0hlcU1pVDRJU0ZndzBWQzlE?=
 =?utf-8?B?SVBicVF4VDlIVGtENVR5UUNNeUdsQTY4MjYrQi9tSWlYdlRlZDhZWWN5V1Vu?=
 =?utf-8?B?d0lRVWlzY2NUMmpWTU5GUlh4eU5aMTF0U2R6L2dMQ002MU1jdkhCSTBsZ21i?=
 =?utf-8?B?MjZ6WFZxTEZIWEY4VXEyV3crWVNReGE1OHpReTRtQ2wzT2dwM2c3NUl1Vzkw?=
 =?utf-8?B?dDRoUFgyVEZyL1lBOThUVkdIM1BUWkQzRjNQSXpsL0hiYzhUTnNLREZjcmxi?=
 =?utf-8?B?ZVU4VDZhZFIwb0dudnR6eUdzcGhYNzI3dE1CVVpyUm15eDRTWjMvam43cEZG?=
 =?utf-8?B?OWRNNzN5QUt5eTlyYXArWmlPd21hZy9DclNzZk04M0xHLzRQQjEvZWlqV1lj?=
 =?utf-8?B?M3M3OGhYdXpIY1I3M0h4UGEwT2YvV25Bd3BvY2FtSzE0eWcwdmZpOHN4KzI3?=
 =?utf-8?B?N3kyQVZGTHUzb1QxanN0dVpzK2l0NDNqUmlQdktGWlhtUGRlMHUwUzhPVmpX?=
 =?utf-8?B?Y25zUGVHMjlOSWdWbnZrM1VkTVJZVmF2Njdqdi9FMTJSNXhNbWtoTUd5ZVcv?=
 =?utf-8?B?QXNwdEl2dDgyVm5nQ0x3Umc2K2lWNml2OVhWRzlTcy9GOG1SMzJ4Mk5MbUVO?=
 =?utf-8?B?Qk9Ua3FoQ1ptOUg0OS8rWWtkS3lsTnNhRkI5K0pmZXdlOHkvL1ZYQ29XQVJU?=
 =?utf-8?B?MlhYRDA0Sm8wbFI0ZXpjcmYvSUozRWRoRTl4dWh6TDd5a0dDazc0WlVGOHd6?=
 =?utf-8?B?dzBITGNiSVI4RldVbFlSSncySHVuMnRrUnFRRHlwdStuSG5QZmk4a2Y5QS9p?=
 =?utf-8?B?cnlBS3N4eXlwR1YrVGhGdk9FYlRvRlhLMHFTblpkSUFOWElnT0p3YlNSYkd3?=
 =?utf-8?B?dG5DY1ZDS2lVMlZPTWEzUkN3MG1Vdk5UUitmMWpkMnFlTCtvb2o0Qi8vN3Yz?=
 =?utf-8?B?bGpyZWFGeU5FMklnK3dSOVg0SE1sai8xZWt5bXRBRlVQT3c4WjYrb2daZFN6?=
 =?utf-8?B?Nm52bDRmaDhBZjI1dk1OcWNRMjVjRjdRdkdCc2lVUEtGeERRSU9lalM1VTh1?=
 =?utf-8?B?S1RZZ1NPWmtMR3pxTDFrbElMaHNRY245NHhwSUphWjArN3gxbm1mYVZHR0lN?=
 =?utf-8?B?M3N4cG4yMWZjNzc4ZGQ4N0lZVW1XL2hsQzhORE9MK2wzWlVPaUdJY2xiQUxZ?=
 =?utf-8?B?Y3RZUzR2N1JKa2tqd3lqekR0SDNGNmNlN09hYmlDQVQxWEZIcWVXd0o5dkhD?=
 =?utf-8?B?YldQQTNsODFCUnJJeXBTNVg5R08vWU81U0pveUJsQjZLVzJQYStNaWpRVmcz?=
 =?utf-8?B?UlBQTDlMNyttN0RrNEdGWDFWNytyS3FxNFRrNFFzSkhqcHgyODZ0cVJuZ3pq?=
 =?utf-8?B?bjJ5N0hWNU5DdmdlUS94NFdXYzFXVDdNc3ZKSndCaW15cGdqK1hOSEV5bm9X?=
 =?utf-8?B?Q1lVWmFydlFkMTVLdGhuYzMwQmUyaEEzS2VoVHU5RlRyTzNwNm9CdVZyWnVZ?=
 =?utf-8?B?Y3B6Wm10VS9nZ2hVTFhsSDlrZVVIS0plUkQ4b1JmOFZzYWF2UStCSlF1MDlL?=
 =?utf-8?B?ZHVxdnN6djBlb2U1ZlVuQ2NwMzRwdkJBbGJMTFppRzNEMDVzL1RTWitZZGk1?=
 =?utf-8?B?UTBsQXp5SjhQSjJWWnkvRElxZlcxbktsODVLdEhxaTJ3WHR1M2JmWFdlOXo1?=
 =?utf-8?B?d0Z3UXdCWHFwa0VyYzFJVzhyRExuSE0xc2VWNUxtc1FUa0gxeEVRYzdjcmFH?=
 =?utf-8?B?OU5BNGQvT2l5UndQYnRWNE9yWWRzSUxqZjFKTlFUNDhyankxd2J4ZHd3eERN?=
 =?utf-8?B?YU56MnBWMklZK3BnVmczL3RYSlJ4SDBBWitwNVBMaEJSTDlyczdwTFFFRFcz?=
 =?utf-8?B?UHFzVnJXZmpTU2FEVnBpSlV3T0RMbzRDeHUrekFHdnExS3VnV3ZCSjFKWkk5?=
 =?utf-8?B?YU9ac2tWL3UzRjdERU9NeW9FWXpDZkw5Uy9aL1NEbTlERWtDaE5ua3NTV0Z3?=
 =?utf-8?B?TWFjaHZrdFROdzlJeU9KNEU4ZXpxNTZteVNhOE5GaWUyL014WXJqYjN2YmJM?=
 =?utf-8?B?cFhCc1ZHdUt5TmU0VGZSYkZrTDE4S0dtYmpmUU9WVzJrTUtxSnh3dXpCZXRk?=
 =?utf-8?B?L1JoaDdKaGVjZUpKQjh1b2JqNnNFSzJjVGZkZVJ3YW0zenRVUWlzdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3763d4c5-1354-49ce-4f14-08df59c578e8
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:34:38.2899
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sj909qvF1oQZlJWhLrxmGD/CAMQtfT5EoQDNNuwVZDNhaVzONvITfTvGtJHoR6tdDObAVZcyVsKWOlwDu3hCAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7143

On 12/12/26 07:26, Jason Gunthorpe wrote:
> On Fri, Dec 11, 2026 at 09:38:12PM +1100, Alexey Kardashevskiy wrote:
>> ccp creates the TSM device from __sev_snp_init_locked() with sev_cmd_mutex
>> held, so the TIO commands have to use __sev_do_cmd_locked() and the status
>> page has to be allocated by a special path to avoid a deadlock in
>> snp_reclaim_pages(). The TSM is also destroyed from sev_firmware_shutdown().
>>
>> Make the creation and destruction an interface of the TSM code instead:
>> sev_tio_host_init() and sev_tio_host_uninit(), called by KVM from
>> sev_hardware_setup() once SEV-SNP is initialized and from
>> sev_hardware_unsetup() before the PSP is shut down. They are called without
>> sev_cmd_mutex held so the TIO commands use sev_do_cmd() and the status page
>> comes from snp_alloc_firmware_page(), and the init/uninit calls are removed
>> from sev-dev.c. sev_tio_host_init() does nothing if the TSM device exists
>> already, and sev_tio_init() does not fail if TIO_INIT has been done already
>> (it survives kvm_amd reloads).
> 
> We really should not be directly linking drivers together like this
> with direct function calls cutting across all kinds of subsystems. It
> is especially strange that arch kvm code is direct calling into the
> tsm driver.
> 
> If PSP is offering a multi-functional command interface then it needs
> to instantiate devices for its subfunctions, not just cross link
> everything together with direct calls.

I can remove sev_tio_host_init() calls from AMD KVM and rely on modprobe(sev-host) instead and make it fail to load unless SNP_INIT_EX was called (by drivers/crypto/ccp directed by arch/x86/kvm/svm/sev.c) so there is this modules dependency.
> With some AI help, if we start from the Secure Processor driver, it
> looks like it gets split up into about 14 different subsystems. That
> seems a bit extreme, I'm surprised this has not been brought up before??

It just evolved too much over the years so now it requires extra time/courage to split/move it :)

> So, can you think about in moving toward that direction? Look at what
> ARM did in drivers/firmware/smccc/, that might inspire something?
> 
> This seems to be gently moving in that direction as we get a cleaner
> compartmentalization at least, so OK for now?
> 
> Jason

-- 
Alexey

