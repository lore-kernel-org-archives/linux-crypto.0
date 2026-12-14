Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240441;
	b=l/AeWwym2htgVZOFJZxdQs3zYRsCZd8UsZrd4/XxDRWaeKM0hi6jbN3nXf2u+lJ6Wd2y
	 Gi+mrLZ1hfsflh1naH8SdumR9b8od5tqUnWn0tEEanpwDAnOIDydBZCjLBJM5CJghhGPi
	 aBAtydHaaKbdfSMn/SC0MvTk5lzl3ohP6zoeQF7d7/NdMaD/FqBb5Z7YeBYIAVi7xbLZE
	 hxCW9d67c0ZMly0t/OuXVLTOusHdyeN9J28UqMsgCoSSmdmqrYly5BhlEeASO8ogJfyxF
	 YyQaYI3m/8ullcy3uSaC8kVX5COPYQ9TKJVwtbNW3Uf6EP7BqytYeT3xiY06qsq02Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240441;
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
	bh=C6D8Whr3HLdoXLxn+3KPiy/yv+Z68AJ7HjbihafnPUY=;
	b=fVE1UUYj5NkKVeWTigB/qUXmVhntwBaTRUKufCuVlyKgprVaJ2MgIkwn7LDPhPsOJ+o4
	 L8xDGMn4oD+GUQEVWdeIYFdFLlDerDgfjTd/WQjSkm/ZpArYjPip9vBQ49UV+5gZxQnfi
	 GwseIHrWTO4Wa74dcgoqKBPx2QCYbH7dU/0cytkLEBFz8oVti5UhuRxOKVUWjMldhUVB/
	 ghRyajbSLGJJqSRis1TvHFy3+pGot/RwkvHU/Vpz6Bb4YOSskK2gVHfRxGRIQsfwtlyGS
	 OJ2YNi1wRkhHEtS/hm86VkRg4NB/PGxTzAsCBMIsABHcbgcspIs8/5uDNjP7D/aQDBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ipuvFXet;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.31
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011031.outbound.protection.outlook.com [52.101.52.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D9F606A329;
	Mon, 14 Dec 2026 09:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D9F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ipuvFXet
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cocv4qU6GIMQLg/lWkAVVZ0IqXsPSzN/zmDTt9J/ZxV5bH0UY4ROwTOg/s6aWgpTywmEWAO+oYuENH30hXLFc46jL5VZxLckAwmHb+hT6HkhpY/2iKOe+PDik5lHNEZ4A7+w9bUqU0laW54g9D9iU4aRspA8DCynRaEVvDnkusU1Zc1aAm4prClZDBQLFQnqO1GCn8j/Dr5NoURwR3teDNiNc7JBKd6l4cxV07D4Rb06sp+/diiaCXtjT2F3SlapDhIosaE0pbdK2rfg+kJdGjLyG5BbZUj6i3D/ABkYH3pNUPdUNF8UXIbBwVDCcJYDDBAiPPulvAp9PAWIKBI5Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C6D8Whr3HLdoXLxn+3KPiy/yv+Z68AJ7HjbihafnPUY=;
 b=vqMECwxKgGQi+JQkP4Hto+921RHip7OzBs0ZVATLJVUP/bG1W+TEq74sdmMzzt0GtU7tGOdCf7PU/h2vOfRx1lZttHwZGykkmL5nTusYssZl4sRDvMEAlZzHr19c8bCy0g2fjla2HKKIWRgoLjFvu/ziH0rf8dEDGhn0iJW9KX5JfWuxKR1jDg8IPFQQ9jvi9aYs20RNj9yO/hHkW4371aqXWXyIh78fzM2YuOLjrDu3B+iCUtGamvMB+iaX438B1xKAE2iSFLylv72MtpWhBbvi6xRPBrFdB1yG7GFZUa6sieGigY9PYf5Qja3mkSTn0RdfaNUSWfYBSJ6Z0k1uxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C6D8Whr3HLdoXLxn+3KPiy/yv+Z68AJ7HjbihafnPUY=;
 b=ipuvFXet2uCUpEAyUACvS76I3xlF1vaqwXCG0tPfaQWjK13OgvwAx+v2lmY2/s/L/LgDX01XM+58JHWpO1Uwb3JyWJyIbC/AlaZZ4b1ruSrjc723sm8ZCQHenFwSqukd77WKWDSPDBI/Bxj2TYB2v3uflQFgwhHyALODkNx+Ufw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by IA1PR12MB6481.namprd12.prod.outlook.com
 (2603:10b6:208:3aa::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 09:27:16 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 09:27:16 +0000
Message-ID: <7b4ac8a7-141b-45f2-9a64-a30db6412f36@amd.com>
Date: Mon, 14 Dec 2026 20:27:04 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH kernel 1/4] crypto/ccp/tio: Keep the SEV-TIO host state in
 the TSM device driver data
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
 <20261211103813.3880585-2-aik@amd.com> <20261211195432.GH2497031@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261211195432.GH2497031@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0043.ausprd01.prod.outlook.com
 (2603:10c6:10:1f8::20) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|IA1PR12MB6481:EE_
X-MS-Office365-Filtering-Correlation-Id: c5d49919-36e6-47e2-c7e4-08df59c4714d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|376014|1800799024|23010399003|4143699003|11063799006|56012099006|22082099003|18002099003|6133799003|10067099003|261022075727099003|261021135927099003|261021133027099003|261021123027099003|261021121427099003|261021130227099003|261022115727099003|261022105027099003|261026140227099003|261026130827099003|261028144727099003|261026121527099003|261026135527099003|261009223027099003|261102123227099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	JnDQ6D9KAqhB++32yMmJV0V2unemvqtSwo+40Z7ew3kXZiRm9QlAta+CRkyYOxO083Alq4zdbQAZRv/quMszKlpgpXSrHMeYmGbiVXB35AbIjXzRd+OQTKJUlPGFD3NpxX66j0Yse4nliPeW2HrfI4qfSJU3jUao3rDd/+8DLqyVduO8bAHCNRs36djPI73KYbsfHQln/ZszisXFjgoL4t0kYqT0/s55hhdTsHOSmyXIR7J4O7tCnAMN1ph/I9p/TJlncD0RDWF9BrGzRXoN8054tG6M0NGe85uFJE2bSzKzkT82bsAuWq3KGqFDulP+dUznYNOuKUuRIW3Lqtj3sWzpHRoAtBBzF3nm8CFGB4jzxJcrFAadUENU93lxuxlBrSdScQGrN80OAH7iS1oLGWKbVw3XT8U9XOeoVzdCm/FcSAyXdHvUtbhKBzZC1hqpHMsVmEmAnJDWLlGrqu9Kc9QWUKTV2WWllvg4E9fowQeJfoo8+m3xxuJuB70ZxQuA+rzCDLRezGCEyO6z/+omxHtx9u02h963KRo3Vsyt7HZPmR/2emu3icM047Qb/KJEKoqHfGPh7fyZ3wWnTCFbFS8F2fwpGbcf17Q5SDtBS9opX1XhV6c1rO2zhGY3AVDilhfmitPsfDLeFzgHsCPMIy1yE890fL9R6yV9pOWm9gU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(376014)(1800799024)(23010399003)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261022075727099003)(261021135927099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021130227099003)(261022115727099003)(261022105027099003)(261026140227099003)(261026130827099003)(261028144727099003)(261026121527099003)(261026135527099003)(261009223027099003)(261102123227099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WDdQZndxKzQyWTlCaWViNUFGYkYvZnBLTFdubys2aDlaUFM5QUpHVEQ4TjNB?=
 =?utf-8?B?RGNSNFVmSXRoM2dObHRtWVJXc1IvWVh0OEl3Ujg4RTloZUhiUW1uNVRZZmRX?=
 =?utf-8?B?RFg0bmIyeWdNdnh3Y2xuWDQxVEFzK29GamY0TlBvOTNXcFdaTUZXd1lnR2Vz?=
 =?utf-8?B?MzF6VDIzdHBTd2drVVl1RkhWb2ZJRjdCNVpUNUhtMEpPSXdLQUdGcGs4YUpO?=
 =?utf-8?B?ZGhTMFFsazdLRm8vS0kvcUNYQkM2WTdsSS9CR1R0UVVuMGxzbkJDS0cyY0Jq?=
 =?utf-8?B?czk1SnRjTzJxcTZZeW9FT2c0RnkweXNSZGdsU1dzZ3NYMlZDUUl3cVlBQjZT?=
 =?utf-8?B?VFBLdUhXMXBIZGhWaEVFVWJaNVcxTHJsWWUzTHNlOUxoYWs0SU1mSWtuY0hN?=
 =?utf-8?B?K0phcjZuTVJMaCs1ZEgycENXa2hUTmVvQnl5Q2ZCdzFWb1gvZWVpOFRqRkNo?=
 =?utf-8?B?cG56Rzd0UDZBdzF4MWhYeExQZGx1bU5tVG16MTN3UjFlcnZTRUl0LzNHdlJw?=
 =?utf-8?B?ZTE0ZzkyQWl1RFFFS0pMR1JvQlc2SVQyZVFWWFBsend4azYrOGpFU3B0eG5r?=
 =?utf-8?B?R1p4NnF5S1E5M1JBL1JtMmhLTUhVUDRFUHFFelVIbDArOG1hVmJsS0dsNmVx?=
 =?utf-8?B?MkQzK21Nb2NOWGJmY3FsS3IrU3RGWU5IUVd4VEtacEVaS0hwc0ptT0V3aG10?=
 =?utf-8?B?OE5McFY1WjgxbXVvV0t6YWIzNW5YNWpDNmJQeEdFYmRMMkY0bjVYNFdEdUVy?=
 =?utf-8?B?SW5nSVJBUVFIalYvOGJlQ3FqbW8zS09RRW8rZ09UVWtYUjVDNkNBdVA4MStx?=
 =?utf-8?B?UFN3ZndtRkhGRzJ5Mm4ybVp3bVZrMTl6MVZUM2RZb1NLWS8yRjh5UjVYRFRL?=
 =?utf-8?B?N1ljdkZiUGx1cVR1UWlGL3puN01UbXh1akg2RTZ3OG9vM2ZXTklTckxBQk0z?=
 =?utf-8?B?S3BIM2FhazdjRk5CWjhtNHdpRTRBYjl4NU1tQVFWUFQ0aTVXbmEwakRGS09C?=
 =?utf-8?B?ajBwRjJscHROaVdCK0t4RVRVcDJKYnBNZ2ZZWDJUV3BHVU0zUTBiM2IzQU9z?=
 =?utf-8?B?eDBON3JmTXltbWQ2cHNkOFpjeXlaOTZwY3pSOEJCNHc2RHJlQVpIN0RncWE0?=
 =?utf-8?B?dG5ycHlXOUZBZDVJdFoxcEFPdVFHQ016N055b1B2UHNnWDgzR0w0dUJjRDBm?=
 =?utf-8?B?NW9SL3h4aU5semY2U1l2UGo1VzBjWDNGdUdUOEJNakxTZmltbUJmUE53L1M4?=
 =?utf-8?B?cmUwOFRWWFF3MnFjNEpFcitDTzI0VWRmc253di8zVUJHT2xmcTdvMVA1YVkz?=
 =?utf-8?B?bVlkelhJOTRDNEdIblpmTGxOYStwRzZ4NVZvSGNaQkswVWp5L1FncGFDb3VM?=
 =?utf-8?B?ME4yb0g3UytBd1NFYTJLajFOR25wdXBEWWgwd0tyUXNEeTZ2T05HSWZuaWJm?=
 =?utf-8?B?UjN3cXZaWG1TN0duU2NFcVV4S0RWb1A0eGtYaGFZaURtRm8rdm51ejdPOEIr?=
 =?utf-8?B?UjVIRDIzeW43aTRab3dvTzZ0Yjk4OUpzMkFpSFN2RDNEenlUNDM5QU5yRnNY?=
 =?utf-8?B?RzlnZzlYRm1FMWx3d0FMRGJva2x6YmVKc1RvL2R4SGd2K1R3b0dkbFZBWkFw?=
 =?utf-8?B?SjdtNFo0V25ML0wyQi9sajYvNjZScndiQVZ3MW8vYjFIRUJ4ZklkSkZJUmNL?=
 =?utf-8?B?NW9XRXcvVUxIWFY5aFdsMGNuRitHZzdaaVdSNTZmdWlMSTdmL0owV2ZULzFD?=
 =?utf-8?B?SExkYUZNNmtaZSs0WUZUNGNTaTNYZXRRMG9UMGcxK2NsdU9LN21MbVYyRFpl?=
 =?utf-8?B?ZFJPSmdmWm9aSGxXOTYwUEpqdHZaa29vZWhJVWtINFI3UkFKMmRHK0lZUzBT?=
 =?utf-8?B?V0NwN1lxOUdYQyt3NWZuUmpMeG1ZUkdxS2wva2FPVjBYYkZzU0tzZ2NVUnpP?=
 =?utf-8?B?RlNuZGQzdVBra01Oblo5Z0lPNWlOMVNSWjNNbEdSdjZaa005TWlLOWZjNnJQ?=
 =?utf-8?B?Zk9HSFA5YnBpdE1lc29iR25uRi91TlRqTGt5UW55UEw4ZjlqNUtSS3NQWE9Z?=
 =?utf-8?B?S0F2NjRTbml3WHR2cUtkSVdLazBSenRyOGNjRXFzeXQ4VXAwN0FuNTVzYjlW?=
 =?utf-8?B?SjNKSWY4TFh1QyttcjgrUnQrSklDNCt5ZjlZUUlXWEVkdStCakl2UGN5SC9Z?=
 =?utf-8?B?eWhJYVZETnFHM2E1cFZCVlh1RjF1ZDc1MWF0NjdDRmJ2ZUZsSytrV09HaFdO?=
 =?utf-8?B?WFlzVGZrL1AzSjhyTzF0bXdNSHF1V1EyL2c1bUgwSjRhK0YzUTAzZ2FQRUFa?=
 =?utf-8?B?cUxRY24vU0JOMzBoV0puM3U1MnJsRjVoeFZjNHE4Sk52N29ld2ZQZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5d49919-36e6-47e2-c7e4-08df59c4714d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:27:16.0270
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zObIJoGEH7kdpfaTPc6G8dfL79Z6OIFJW18DZHtzXHl174gb6Qehkhn9Z33Wo9siM1MEhMJkBgGrFN4H0SSWdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6481

On 12/12/26 06:54, Jason Gunthorpe wrote:
> On Fri, Dec 11, 2026 at 09:38:10PM +1100, Alexey Kardashevskiy wrote:
>> @@ -369,6 +391,13 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
>>   
>>   	memcpy(t, tio_status_page, sizeof(*t));
>>   
>> +	/*
>> +	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
>> +	 * the driver data set before the device is visible. Until it is set, dsm_probe()
>> +	 * refuses to connect devices.
>> +	 */
>> +	dev_set_drvdata(&tsmdev->dev, host);
> 
> That's because this is an anti-pattern for building a subsystem :\
> 
> The driver should own the memory that encloses the subsystems struct,
> and everything should have a container_of relationship so this doesn't
> end in troubles like this where the lifetimes don't make sense.


sev_tio_host_init calls drivers/virt/coco/tsm-core.c: tsm_register -> alloc_tsm_dev and the latter allocates struct tsm_dev so I cannot just embed tsm_dev into the AMD TIO's TSM device, hence this drvdata. We can shuffle these and, say, allocate the AMD TSM device and then pass it to tsm-core.c for setup [1].

The AI suggested embedding pci_tsm_ops into tio_host and then container_of() from tsm_dev::ops to tio_host which I liked even less.

> It is probably easier to fix that after this patch but <SIGH>

I can include [1] in respin of this, should I? thanks,


>
> 
> Jason

-- 
Alexey

