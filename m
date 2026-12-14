Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797238868;
	b=H6Nxkcufg33F8vvkTwp2jwGr/8efX/bSAGhrdaIgEMrgCrvbfVGwFCKj5HyGDFp2kpL2
	 vhrM4olWIOBQQYMNyS29s7DosBfdb7Y3TOhLprpGR+kY2T3RNRqR7PBXVnXcABHbgs2IC
	 cBMMb/ZTqrk8gm6hxsThLF2BrmPkvJduh2hty98kNNmD7WbOwIUE8cO+tuRjW9GQ6T0gA
	 xzlUTdJuIbGlnyLZcymU9dhoK4d8XC/D6pUmn3v1HrlauHc5m4yvv77jjlPirG8WNJMmd
	 Kto4pZiYztFjjvZuFiwWIR9iLJTjMAnqqu+hz+1hZGpOmW6gs8diRAdI6D9YE+ZON2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238868;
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
	bh=lReSw2JWlGcQqtYKrI21kL7Khw2MsHArG+1GUeZBbDo=;
	b=S/raidjrkZ4kBcCIly+Fa+D2sUj2bmCfmlkh/swjGiaK4I93M8cVR8qyLb/XY3YSTXpp
	 uy8oF/1Pqz+ZqdBkU3teWIkZg11RPSxmK7fjXBdfF7MgnbISqh4MRO6AHPPJ3OkPqh/E7
	 GkGst7oJMrEzzzSgY80+LaVwWYAfGFsGJnl4Ch+mDAtc+0I49lMq9LsiRizYxnW+j7MbS
	 Y/ceyM6DkY+Idu3npe4m3V7WZ0G2iHhgM+C4hFr2qNoRSGSyxZDsh1zA3qx6kO12yrjMT
	 JCZ7Rej23cV8HlHj8cc2sUeTVsDF1yO6nCS5bAGlr2a7DrRaEImrqpXngpCtsmib05A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5O1ZBIkE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.10
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011010.outbound.protection.outlook.com [52.101.57.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7946606A32C;
	Mon, 14 Dec 2026 09:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7946606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5O1ZBIkE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qQtTeNOUgsxfanmmiKag/OnZZ7vZI4AzevRfVMQV0mWrPNa5c5opvWEoCLMyXakVz698WyLSPiwdiz8Ym++kV0iyYJDn3GQ40ZKkHKbWQ+X0q0NqbrFtR8tso5EoSD3InjZ7a3oRaOtWKF2lVRAhTVSyDFGBOJImgD9q2q4NdywyLBYpNaN8Zl96ITGJ5WQ3lYGHRhZIjJrrLEPZl726NrtYjqz5eL7ke4mENS/+1xkwxVu2m6my+WP9LTaRs0oUFwB4SuTQz/vsPfFIj3WUSg1w5duMpSewr5x6t98gXXkq5PArwtNfTaXW8KbSgRUHyMIQ9RLtynrNzYgLFF1HwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lReSw2JWlGcQqtYKrI21kL7Khw2MsHArG+1GUeZBbDo=;
 b=P7s0Zs4FF36+84Sw7KgrTLI3jG1vVl5+J8lPK8yjN/cmdHkvbXSn9uGN+pjo/muLw+L8+tkxcCO9MsWoX5Vmkpe0ZAk4QYuhrKQMfYi1+L3ejJPCUvBAxSDfveGcfnw9jTFO99Ipi23LQy2v4VYQ4ntCnAWc5dNnLoCwKvwY7gzh0AVc4NNxx36XLrrCt3wlcMFJGEdCgbtVfYh0Y+SKhmKT3pv0xLmskmc/IXvpJUjeSQ4WN/l63JfGwXO3rHenO3Q0YOS0ydpqROAQ7a78CojTAj1dd/4aW0WdYbSZedJgPK3rEx1E0A9/QbWiPKsJS+9pmHaKP2vWOU9MhxWDOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lReSw2JWlGcQqtYKrI21kL7Khw2MsHArG+1GUeZBbDo=;
 b=5O1ZBIkES80+6wNHPSYjTaoFwv1E3xRfwmitC5i6dzue23ROX7Qr2RgDrmmmgUURor7ZH/mtVHyE0YwcfnqRlBa+r7SQFXf3HRFoNvH6bfbvhxwA4k4EUzXcnzMM4BjDhHaEheAwI53wgIUWHKFtSDhP9U8Be2pN+8p16yA1lAo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by SN7PR12MB7933.namprd12.prod.outlook.com
 (2603:10b6:806:342::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 14 Dec
 2026 09:01:02 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 09:01:02 +0000
Message-ID: <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>
Date: Mon, 14 Dec 2026 20:00:52 +1100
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
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261211203031.GJ2497031@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY8P282CA0009.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:29b::11) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|SN7PR12MB7933:EE_
X-MS-Office365-Filtering-Correlation-Id: 48d55d9a-ba93-4c56-680a-08df59c0c787
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|4143699003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261022075727099003|261102123227099003|261102130727099003|261028144727099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	I+jwp0dS+tYaWFbmnzRlYaOKpKQnDL+F8Rz97Rm4EMJxCzV9lo7jz8VwI++k4ok2+/lOg4xrTqN/Q81LXrJow6gyAFpz1vyWO3WDweHLo1jWSAxv59yQYaRBdh8HuVGlc8VCiW0ZtxCDT0CYVpW9cWUd6CnawBjLWAqRYEuvr1fFzDr/d7v2IiFOgM+IDaUCagva8n4Y1RjgsaZxW5yylGA65hsqhWhfRJlJyBwrVJHToGGhTtRCTmv9Wot8lTCQHz1j33CJkH2DS1YCzv+xSbZMFwuWxkOAPr1LVQMdXMIcbOWEzVJ6T2fSRnyw/SEvPw2Kf+a5kEjHYZ/yItVN2TjKCIW5rLWLHa/yChHEdBDXvGcpyVhMm+X3KsUvca6r5fQMXHQAbPwPbChJkuyeABJBgpEq4hZU18NMV5PCtpdjRbZA3wisBDziwK2pp6KVjUFcZtsQB8mT4E0XcfdbBSj/gn0nXnyQSsL4YBinDkvZqivxdCKDEaULxmFyvJqzZwrcFenjV7YgAy8RQiFnMD5N1/k7vXe7HiAUqpy3GHANcTp+E4Ow5G845jMI86alBD3qPvy1mME1Vv/lXGOhDjR9WtutPPKyi5Bhr89FoTvQMStQvoDHANVbcvITmrZ7XDihjxRrFluDvS+aWZd1LswJWtgui2H5rFhY9sYyAVo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261022075727099003)(261102123227099003)(261102130727099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RUxyWGF5Ynp5RVJsc2JSSE4vRVQrK1RlUDk3Q003enQ3NTl1SEZ6MkRVVnZX?=
 =?utf-8?B?RmFRRFIzVmZFaWd0bEp5enl1M0hvRzQ2Ylo1VGZnVm5LeFZCd2NGd01Zc0pR?=
 =?utf-8?B?YTZWTEpFSGQ2ZDRQTTNoS3RpR043UmpOcURkOTFuMVR2YlZWK1o5MzdqSkFY?=
 =?utf-8?B?SHlSMVNPSmpYYzQ4R0lOZlVNQU11VFVkWlBSUE4vbUtkRlpQK0w4a08reEE3?=
 =?utf-8?B?NjZtWmJCL1hOQmc4aFQ5SmZZbDl5VGlLeUd2cytYN1B6cTNCYlBBYXFTZFky?=
 =?utf-8?B?QVVLS0NuU2krNlRuUVJVTUdSVmYrZHYrYTdLMkZKS1hlMGl4SE9oVTk2ZG5X?=
 =?utf-8?B?OURENTdpTHRjTWRlWHVtc3YzeU15SlBvVFJ6Yml1ckRlMUhiSEIvZjhJSXpv?=
 =?utf-8?B?Z2Z2OFV0bnA3Uk5qY29QTWVjYVM1c1lZVTIzREM2VDJ3MFNZbGIrVjBCMmVy?=
 =?utf-8?B?MzI5K2lpR3NLR0R3cG10NFdKbDBLcU5IM2dqZmkyby9IdlpnSTJMTm9OWmNi?=
 =?utf-8?B?NlBVT1ArN2MybklTUytYKzRWNTR5UUx5REkvUGtCRHFQRE1VVkZpQnYycHVI?=
 =?utf-8?B?MWQ1NW12U0ZJcGZSTHhFZmpZdkYvc3l0eGlQbkwxb3lqMHBGZXk4QWN0OEFS?=
 =?utf-8?B?b2ZHUlRETHVpcHEwcWRiSzREcTdBRWJSbHJNMmNtVjByNGpnOEIrLzZyYnlB?=
 =?utf-8?B?Zkw2VGZPdE10M09EY09BU043SFBrTWoxYTg2THJKNlczczFLQUlTNm5hRHh2?=
 =?utf-8?B?aDhZSzN0ZWxrb2JCdlYxZllXVGNqVmFlbjdmVzREL2FPVjQxajl0bVUyZXZK?=
 =?utf-8?B?ZWhsaURyai9NUTFLR3VEZ04yMGhQTFhpMnNvNmFUdTE3Yi9xTDBqOWVKa21l?=
 =?utf-8?B?RUhpN2ZLTVhjTWVId09Rb0ZxOVZHTlhib085ZXh3RzlQRFRBbjRBcWcwZFkw?=
 =?utf-8?B?YlRRdlFtYUxBeGlac1lUMGhnbk5mUlhPU2l0TFZGcVhRM0owUDBUUDFuNEdO?=
 =?utf-8?B?dU5xOFdReFN4OUNIUTZocWRFejFrNzEwQjhFYW00SWhMQlNKbFBTa1dPVUxs?=
 =?utf-8?B?Y0dPdkVqYkl4c3VkTk9WaG9VSEYxNHl3SktGd0JDNjltVjRiWENLTnFCZith?=
 =?utf-8?B?bko0THVlNkF1dHhXYXNxSUtzcm80VmtlcVYyZFdnY0EvbExIUTFTa3E5dUxq?=
 =?utf-8?B?RVczc0hqVnZhSVlWV0FYS1p1N2hZMVZGbjkySEliTFZ5ZFhNMGxSWDFjZGVs?=
 =?utf-8?B?ZFRRVGJ5U0ZkcUJhNm9rSC9yVm4xNUFuR3BwVTVVT0czMVlPWkdESHRqcTZi?=
 =?utf-8?B?bndReE9QRlNOYkhEK0oyclREZVdBdS9sbmlGSUszeHNRM091OEZpMUxqVnVr?=
 =?utf-8?B?aVNDOGJTWG5PLzNIYXV1NVhPczllU21VS1cwOVNsR1pxSHVqSXQzQVRjbTNL?=
 =?utf-8?B?WTltMlY2Z2hTR1pJUEV2ckJNL1h2aUUzaEt6TytaRWlWaDJkMFozTktLUDd0?=
 =?utf-8?B?WXpSN0tGZXR1bkNkdzkyZ0JqT1JOcllCYlVkeEduUnpXWU5XREFaWWpCVktZ?=
 =?utf-8?B?cVhpUEp1d2c1dFJHYTdwSEJwQVlyNEZ4WWh3dlZLTlZGNWdHSUw2MTI3bGFI?=
 =?utf-8?B?aXhJVCtwaWVzV1RSUkZ2M3AvTFdjL1Rra1NwVDJHZGhLT2h5a0tRNHJGSkVO?=
 =?utf-8?B?QWlrNEdEcmVSWHYrcCtFZVBaVEowTVFrUWQ3NzRVaGNYcy9BUVJyc1NIWXh0?=
 =?utf-8?B?Ny9YNFpMeHFzRHdRT3RMa1hUQWxUNUlaWnFwM0w1UDlHV1FDQ2orS1ZOd1ZD?=
 =?utf-8?B?MGRkOVRKRXZqVjg3OW92VjllUkdrSDk1WUx6UGFpVnNTU2VRc01nZ2ZlaEN0?=
 =?utf-8?B?K2tIbXY4Y3d1ZGNzTU1KYzhjc3J5MDB2ZkoyTEFHQS9hcm44WEF0TnpDYU1y?=
 =?utf-8?B?STdwU1FYemxRZ0hjeXJqVzFId2ttN1hYWmVWTnJWTFNUMFVXa0pYcFNHaGF1?=
 =?utf-8?B?SUtsZ2h5M0hhK21OZ01ZcklKNXNWZ0M3TzcrSStYVFBDVGJnbENmNldEUVNW?=
 =?utf-8?B?dEtOZkpiSlNlWTFFU1lmd1lEOXB4OEFMYjFFdWZ5TlZEaWxuUDd2bDJjeFBm?=
 =?utf-8?B?bDd2QlIzdnhqcFAzVkdEMU5jYXFCYXVRKzlia3E4amVLekFubEMxMkh4Z0JX?=
 =?utf-8?B?c2JoUVhTNDJqT2FQQUZGRFNhQXVXb1p1TkE3Z2UyR0ZmV2xvdW8zazFlNUFq?=
 =?utf-8?B?Mno5RFhodjdBeWNqclJKTXpIazhXcmVOditHcThLenJvdTdlZ1Y2YndaZ1B0?=
 =?utf-8?Q?3V5qGkL4iWtv6cPFnd?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48d55d9a-ba93-4c56-680a-08df59c0c787
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:01:02.6819
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jZ/hgdEsGmb5veZ+kPFu9hjyK9VBSX63tFQeiv+zrfECS82xXRnjpG2ZsTR68nBsZprYzDsfDENHLc0uqJ90NQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7933

On 12/12/26 07:30, Jason Gunthorpe wrote:
> On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
>> Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
>> headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
>> as a separate module, sev-tio-host, instead of linking the objects into
>> ccp. ccp does not know about the TSM anymore.
>>
>> The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
>> snp_free_firmware_page() and sev_get_device() which is exported now.
>> SEV-TIO commands start with the length of the command buffer, ccp uses it
>> so it does not have to know the structure of every command.
>>
>> sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
>> KVM calls them as before. The module also tries to create the TSM device
>> when it is loaded, and destroys it when it is unloaded. The state of the
>> host TSM is the driver data of the TSM device, the module finds it there,
>> it does not keep it in a global.
> 
> The module init/exit functions seem really weird, can this exist
> independently of KVM or not? If we have to wait for kvm then kvm
> should be the only one to init. If we don't then kvm shouldn't be
> involved..

The module init/exit for the built-in KVM (which is allowed), otherwise not needed. I moved the setup calls to KVM to make the cross module calls simpler (like that now dropped __sev_do_cmd_locked).

In general we do not init SNP in the PSP until KVM asks for it, and TIO is initialized by the same SNP_INIT_EX call. Which would not be really needed if we wanted baremetal IDE without SNP but this is what it is now.


> I think this series is a decent step forward toward establishing some
> modularity here.

Thanks!


> 
> Jason

-- 
Alexey

