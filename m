Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059307;
	b=a32/YunFnkUM5jnEzz/12ulK9c8daZmWPt1HA2zaKM/uLAlp4ZCB92FvDEGhFnROb/1i
	 VjnyrqJUnO313jjzr4RPXpTPSq76MGGQPwhXP5YlzrOEXCWhhvEjc6kb6BYR3yq4hzLUN
	 prHz2nJyg4zdc7Ve3H/t6WSVWKnGX1eX2xbNlnU+jlWLkFfOuDLdIuI9uxtrg9+Se5A/X
	 BYXdadrhJ6qTQ/iCiINsTyGOUL5avOuz6m9TOz5Dme/veQUnp1eBysXmI3cEl6t4rYYK4
	 Mrqv/k9mVYghgm6YPZntJo7zBBf0trHoTLglr1hf4pqdAXbkzgBMb/g9+fJxXsMiyeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059307;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:Autocrypt:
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
	bh=VDtoGFO5VkTdiqWavS5SOhaBU4pGGjXsJLZI0kjJCfg=;
	b=uMqrflYhDM2Ms/QuvvNr7a1B1YGuM4bRaCQuJBOCinPkcnBQzO7FA9Dwxib+2JWO3hm/
	 o1N/ePL27+J/av3DziZvLFafYlsipixeYSi/XBSJUcIYOsA+l1h7eQlxCOCLhG6M0xCFS
	 JAP91+0zLu7w8sanIRKzqaHgDeqRveQ1itsq12KEJFH9x1J2NyteHTTzQM5q9JUrQQc+N
	 KYXNHm9/ykjvXAkAhIu0b/so+ZAxOVp2++a3Wpso5b6yhXI9OVobrhBit4ZDz+1RhOvTX
	 Vndq70LOOnwoCSapkcS+Frk9FSjlBI+gjGqYpAD+hiooXzpUNI2kY6lnZstmfKkTBow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Rdoyb6Dr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.59
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012059.outbound.protection.outlook.com [40.107.209.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF844606A33D;
	Mon, 30 Nov 2026 17:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF844606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Rdoyb6Dr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MFp9+HByaKEBdExOkLoN6p7+6/E/vgWsPfJ/xzFM5w2V+J+XXmpwSnpJJzanGAoGjkEseYkH9aKj7wNe0TLDiSvVtJDn2+r3Bdef9y4uVB2z0KjDn1CVbgu4R8xe8aR8TQGXMnNuSMbJ67q1avAF+3AGLf7e2f1zEAnYR5xfsKiOY1l7UAjfMf+E/OKNHbtWddMHsx3Gn7Uh+etiWHSw9DwzsC5lYk/BNacPv+NSx+JoGEAYbXVRnDqG/iKozVkVgoq/ts3S2MF2ApOlJXhOCfV1YttCORrt9/5BgAvddX/TQhMQJKiVVQJ8nw/sZg+2n0iHkZSxZCIxvn5nqamCSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VDtoGFO5VkTdiqWavS5SOhaBU4pGGjXsJLZI0kjJCfg=;
 b=FAhD3AAy1LuyWrkfK6ZtRizRTnXWgNpSk0ZAmoO3xWXWujsa0eL7IyMpTlOwaRXvSkNhXZCIO0rVvO0yOPBlcG35YSNBb55j77zp//4P5uK4TITOkJ0CR6x6tZ0KIR3m3vCsnSYISoqQHSjICf63Y/03nRfPtJe8tIfgw+MNMVa/y+TRqsGdpI+3tWxGgdMojMXVxp/JEDSfWgl7dNxREW66rlZywPUDm/Y0nBKUU4EPSx6rL4ZCQLGKqCyBKrOvkh2BGmILVqBK5LrQRdBdb/6Rxw+pKn7aT+LkvrXZPbET+gIDv0WjvJuUV+/Tz1g3LAg7I0rVab+94gTUhGeV9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VDtoGFO5VkTdiqWavS5SOhaBU4pGGjXsJLZI0kjJCfg=;
 b=Rdoyb6DrBMsfKjx/w05iQVH3lVXLMA3II1FkLT3DMvbfeu82DC2fdKhAl0K/Iv9TaoQCSc7+gPC7dlk9JWrmI22g7tHlr3K8ZyN7I3rnchdiXhr9LKaESyYJLEOOd/BV4FeVx+irzoWvdVJNi2b2ggNaU+/rTm1RPoFLTWKPWxM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by MN0PR12MB5932.namprd12.prod.outlook.com (2603:10b6:208:37f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:21:42 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0662.004; Mon, 30 Nov 2026
 17:21:42 +0000
Message-ID: <c99f69ed-df60-428d-a562-cac449ff0ca8@amd.com>
Date: Mon, 30 Nov 2026 11:21:39 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto: ccp: Require a writable file for SNP_COMMIT
From: Tom Lendacky <thomas.lendacky@amd.com>
To: shyckless@gmail.com, ashish.kalra@amd.com
Cc: linux-kernel@vger.kernel.org, linux-crypto@vger.kernel.org
References: <20261118-ccp-sev-v1-1-76894536031f@gmail.com>
 <b221201a-2e8d-427c-addf-91bccf05249b@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 xsFNBFaNZYkBEADxg5OW/ajpUG7zgnUQPsMqWPjeAxtu4YH3lCUjWWcbUgc2qDGAijsLTFv1
 kEbaJdblwYs28z3chM7QkfCGMSM29JWR1fSwPH18WyAA84YtxfPD8bfb1Exwo0CRw1RLRScn
 6aJhsZJFLKyVeaPO1eequEsFQurRhLyAfgaH9iazmOVZZmxsGiNRJkQv4YnM2rZYi+4vWnxN
 1ebHf4S1puN0xzQsULhG3rUyV2uIsqBFtlxZ8/r9MwOJ2mvyTXHzHdJBViOalZAUo7VFt3Fb
 aNkR5OR65eTL0ViQiRgFfPDBgkFCSlaxZvc7qSOcrhol160bK87qn0SbYLfplwiXZY/b/+ez
 0zBtIt+uhZJ38HnOLWdda/8kuLX3qhGL5aNz1AeqcE5TW4D8v9ndYeAXFhQI7kbOhr0ruUpA
 udREH98EmVJsADuq0RBcIEkojnme4wVDoFt1EG93YOnqMuif76YGEl3iv9tYcESEeLNruDN6
 LDbE8blkR3151tdg8IkgREJ+dK+q0p9UsGfdd+H7pni6Jjcxz8mjKCx6wAuzvArA0Ciq+Scg
 hfIgoiYQegZjh2vF2lCUzWWatXJoy7IzeAB5LDl/E9vz72cVD8CwQZoEx4PCsHslVpW6A/6U
 NRAz6ShU77jkoYoI4hoGC7qZcwy84mmJqRygFnb8dOjHI1KxqQARAQABzSZUb20gTGVuZGFj
 a3kgPHRob21hcy5sZW5kYWNreUBhbWQuY29tPsLBmQQTAQoAQwIbIwcLCQgHAwIBBhUIAgkK
 CwQWAgMBAh4BAheAAhkBFiEE3Vil58OMFCw3iBv13v+a5E8wTVMFAmkbaKgFCRZQah8ACgkQ
 3v+a5E8wTVPFyg//UYANiuHfxxJET8D6p/vIV0xYcf1SXCG78M+5amqcE/4cCIJWyAT3A1nP
 zwyQIaIjUlGsXQtNgC1uVteCnMNJCjVQm0nLlJ9IVtXxzRg0QKjuSdZxuL5jrIon4xW9hTJR
 94i2v3Fx5UWyP2TB6qZOcB0jgh0l01GHF9/DVJbmQlpvQB4Z1uNv09Q7En6EXi28TSv0Ffd1
 p8vKqxwz7CMeAeZpn5i7s1QE/mQtdkyAmhuGD12tNbWzFamrDD1Kq3Em4TIFko0+k5+oQAAf
 JFaZc1c0D4GtXwvv4y+ssI0eZuOBXapUHeNNVf3JGuF6ZPLNPAe5gMQrmsJinEArVYRQCuDA
 BZakbKw9YJpGhnSVeCl2zSHcVgXuDs4J2ONxdsGynYv5cjPb4XTYPaE1CZH7Vy1tqma8eErG
 rcCyP1seloaC1UQcp8UDAyEaBjh3EqvTvgl+SppHz3im0gPJgR9km95BA8iGx9zqDuceATBc
 +A007+XxdFIsifMGlus0DKPmNAJaLkEEUMedBBxH3bwQ+z8tmWHisCZQJpUeGkwttD1LK/xn
 KRnu8AQpSJBB2oKAX1VtLRn8zLQdGmshxvsLUkKdrNE6NddhhfULqufNBqul0rrHGDdKdTLr
 cK5o2dsf9WlC4dHU2PiXP7RCjs1E5Ke0ycShDbDY5Zeep/yhNWLOwU0EVo1liQEQAL7ybY01
 hvEg6pOh2G1Q+/ZWmyii8xhQ0sPjvEXWb5MWvIh7RxD9V5Zv144EtbIABtR0Tws7xDObe7bb
 r9nlSxZPur+JDsFmtywgkd778G0nDt3i7szqzcQPOcR03U7XPDTBJXDpNwVV+L8xvx5gsr2I
 bhiBQd9iX8kap5k3I6wfBSZm1ZgWGQb2mbiuqODPzfzNdKr/MCtxWEsWOAf/ClFcyr+c/Eh2
 +gXgC5Keh2ZIb/xO+1CrTC3Sg9l9Hs5DG3CplCbVKWmaL1y7mdCiSt2b/dXE0K1nJR9ZyRGO
 lfwZw1aFPHT+Ay5p6rZGzadvu7ypBoTwp62R1o456js7CyIg81O61ojiDXLUGxZN/BEYNDC9
 n9q1PyfMrD42LtvOP6ZRtBeSPEH5G/5pIt4FVit0Y4wTrpG7mjBM06kHd6V+pflB8GRxTq5M
 7mzLFjILUl9/BJjzYBzesspbeoT/G7e5JqbiLWXFYOeg6XJ/iOCMLdd9RL46JXYJsBZnjZD8
 Rn6KVO7pqs5J9K/nJDVyCdf8JnYD5Rq6OOmgP/zDnbSUSOZWrHQWQ8v3Ef665jpoXNq+Zyob
 pfbeihuWfBhprWUk0P/m+cnR2qeE4yXYl4qCcWAkRyGRu2zgIwXAOXCHTqy9TW10LGq1+04+
 LmJHwpAABSLtr7Jgh4erWXi9mFoRABEBAAHCwXwEGAEKACYCGwwWIQTdWKXnw4wULDeIG/Xe
 /5rkTzBNUwUCaRto5wUJFlBqXgAKCRDe/5rkTzBNUw4/EAClG106SeHXiJ+ka6aeHysDNVgZ
 8pUbB2f8dWI7kzD5AZ5kLENnsi1MzJRYBwtg/vVVorZh6tavUwcIvsao+TnV57gXAWr6sKIc
 xyipxRVEXmHts22I6vL1DirLAoOLAwWilkM+JzbVE3MMvC+cCVnMzzchrMYDTqn1mjCCwiIe
 u5oop+K/RgeHYPsraumyA9/kj8iazrLM+lORukCNM7+wlRClcY8TGX+VllANym9B6FMxsJ5z
 Q7JeeXIgyGlcBRME+m3g40HfIl+zM674gjv2Lk+KjS759KlX27mQfgnAPX4tnjLcmpSQJ77I
 Qg+Azi/Qloiw7L/WsmxEO5ureFgGIYDQQUeM1Qnk76K5Z3Nm8MLHtjw3Q7kXHrbYn7tfWh4B
 7w5Lwh6NoF88AGpUrosARVvIAd93oo0B9p40Or4c5Jao1qqsmmCCD0dl7WTJCboYTa2OWd99
 oxS7ujw2t1WMPD0cmriyeaFZnT5cjGbhkA+uQGuT0dMQJdLqW3HRwWxyiGU/jZUFjHGFmUrj
 qFAgP+x+ODm6/SYn0LE0VLbYuEGfyx5XcdNnSvww1NLUxSvuShcJMII0bSgP3+KJtFqrUx9z
 l+/NCGvn/wMy6NpYUpRSOmsqVv0N71LbtXnHRrJ42LzWiRW2I5IWsb1TfdMAyVToHPNaEb0i
 WiyqywZI5g==
In-Reply-To: <b221201a-2e8d-427c-addf-91bccf05249b@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DM6PR07CA0114.namprd07.prod.outlook.com
 (2603:10b6:5:330::29) To SN7PR12MB8131.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|MN0PR12MB5932:EE_
X-MS-Office365-Filtering-Correlation-Id: e99d4d50-6760-4d7c-f8cd-08df4f06666e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	1dnkkGDWI3+3ZMa+JEbl3bXgGdPaJwNZ8Ds9ELDwTOUj422QPrK1EJc9OdQNo4O01cnVQVH1u5e45aZGv7ywrsnpSNRsggX7l2mHqVP8sZF4UT1mLBUkDVBUkd4PdOpXBqbzOgkKPMJZ815w2TtDh6dcpj4xA1MqBp0gaPI9TtPdEbfVf0SAMBQOaYDVs40ZD9dvz+xQhnfWDQMFgn2+RIwMfBp7dTICoeEbHKRFQHj8FkWGL5YpcN8/sihmeW98v6EimL0kNaLe0cryHe5El0Cgl5fhbAUql+tuN9GMvZImamWSZ1ugPdRXqZ+G0jE3WyutpHVSgGm+C+74RrMh4P47vs41BNlmJg7ooFqQzEnQzYP3s6HllfLCKTr4AN409u6Am+4AbWGvxt/MvyDK5CZgCqViCQ+60wUkCj2CRKNGcBTiqoNAJZjs3uTi5qrFclrvdRvtJ5nmdrL7JzE9ghfyO9UyDNwUIoo/p2ongCN3LmE4PlI20i83n5ukDHlN5eQ2DtY39vNwbUunoODJAfab1ck+Q9NrbKNbyd2o8OJXmuVEXsaPAPb73Cw9QgRPDV4dUM4zL2RXT8czMxnvIW7NzrZSkya8YNasgtIlfQK2Q+rWCqH/i4OJ6qCAvJswbms7foEI3WzHlh+1iRZdZRr7wtFdrW3PiCXiU/DEtaQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aUZlaXc4UGRrMHdZZHRBQnNYU1JXQVJpbzV6YTRhZmRyYU5xY2NmYjZrUzJW?=
 =?utf-8?B?Q2tHcDhJV0tVc0FYeXdvUEpOVnhycnQ1RUYzWUZWcmxmZlp4a1RiM09Zc01w?=
 =?utf-8?B?UDR5T2VDdjJUd1o1bER6R290aFMxaHZ1RGV5Rnc5UFdjTVEyZ1ZzbkxuUXRI?=
 =?utf-8?B?VklmcURNa0phbXU0a2g4aVJFR0tvVDdwUS9sb1pOYU5rOTNwVjlmQjdtMFF0?=
 =?utf-8?B?akYrVzVWL1k0M2lhdFJGOFgybHU1VW5uR3Z3K0hQNEJ6MFZxQmgwMC9UQlIy?=
 =?utf-8?B?TThzVlVmUmZ5QmdTWmdHSG9BejVrczBXWk9vVnd3djZwUm1MSGViWUJEVDhC?=
 =?utf-8?B?RlcrSzZJRG1CaVl3TkVXVjNEc2IzdWxhNFVjZmNzbFpWVEZ4dHYyOUlpOE1H?=
 =?utf-8?B?cktIdzcrZE5FQUNIOXd4NkZ4bXp0cFlmMmZmRllkekk3SVlrSGhiT0ZlL0M5?=
 =?utf-8?B?VzNIaXJLaWJ0M0loTVFNUDYrVHRGSTlGVEZUWGRLVlM0TG9TYWYrR0M2Q3A0?=
 =?utf-8?B?NGR0dHM0WEZYaTdQZWxFNzlEdE90WmxzNmVobEV4VDVaVHp6cDdSVmw2T3ZF?=
 =?utf-8?B?ZHo3Y296VFJhV01vV3lkWmljU2Y2RExxOFR2WUVLUWZaVGd1SGtmUm13WWZs?=
 =?utf-8?B?ZXpOWmgrTnpHZGZZK243eXY2QjRSUlNLeVZhSmhicFlsc3pRS05ZaXl4dUU0?=
 =?utf-8?B?cWFRN29BSU5UOVBuSjlNS0Jwd3Z6SFd1R21KNStWTCt1T0w5dTlmRlRBbHhZ?=
 =?utf-8?B?aWp2Y1pLdHMwNWtzM1F2R0tMMEcwRWcxM2tpRjFBWE9XMWtOQUU4a2M3VG9j?=
 =?utf-8?B?SjQ3bXpRSTR2a2pjWnI1aEtSOU5Ba2hEV1VNclY0QjlsUG5Hc1BnRDlBL1ZZ?=
 =?utf-8?B?SjUwK3orbkxtUGlaZG1QWit5UjVIYnNuZzBRUEwwU09HMW42YWEzNDFGbGs2?=
 =?utf-8?B?NkY2cDV6SlFwNGpQdHNhdDVMeEVzY1VueVRUSi9BOVh0Wjlpem9obXdDWVlu?=
 =?utf-8?B?MlU2dXl5RTZ3MmUydzhrclpVTFVXdmlwck5pZjJTWGRFY3JEZWFXZXJXNU80?=
 =?utf-8?B?K2Y5eTJxczNaZkpHRVZBSlMwK1FFdWFPZ1k1ZnFCcWVhK1ZGY2JMT2RtVmNN?=
 =?utf-8?B?cGJzODFzWHdhNTNmenVQbkJDUDZ1ODlqMEMrUVVFK3Y0ZzVjOVBQZEJmcU96?=
 =?utf-8?B?cmhmVmxaOUF5dmhEY2hWM1FWdDFpL1QvQUJGanFCQzkrS3JCc0hJelc5WXRJ?=
 =?utf-8?B?NkJzOFpySFZNWEI1UFdjd3RnTFYzb0JFMEhCMDdXMDU2NElVRU5pL3NpV0RG?=
 =?utf-8?B?dlhxeGFtT0pQOWlqV1lxbGhJV3V0TVZmVGIzcWVyTmVudWIvdkdFZS9IdzdS?=
 =?utf-8?B?R0ducm5EQU9Na1hpb0ZlOENoRURELzNBdmk2ZDNKd0cxU3QwLzRLTjQ1d0NQ?=
 =?utf-8?B?VHFXSFQ4YnIyYXlzTWJ5ei9sQStHbTBKQ1RxQ1JmYXd4Qy9oeG5oWGN0RExt?=
 =?utf-8?B?M3U2eFIwL0FKY1VHUzBJSGNIdlpFcFUxZFg0am8wWU4zOEx1UUhRUWg0dFRt?=
 =?utf-8?B?YTZQdHNjM3BPSDlSVC8zRUo0NnRsNklxUG16NGtZSFFFZTZnYVNCbkVSYWF2?=
 =?utf-8?B?LzVLSUE2dHd4SHo3NUxvcTdiMlhTelRIeHcvRXd1Ym1ocDRiVS9GbDFSQ3ZW?=
 =?utf-8?B?b3FNSDhMWmIxd081Z1FUbkZoazI1WFlZMkNmRDNjOFl4V1lBNi9qY3dkaFhX?=
 =?utf-8?B?ZlJRNk5zREQzbXZSUlhaV3VPSjJ6NmRHTkx2MEJxb0N2eGVuYTFibjNSUHhz?=
 =?utf-8?B?K3ZIYktvb05BMDY3SmszeGFCTWt6MUwvSVgzYUFTWEd2TldyMkdPTnNJb05q?=
 =?utf-8?B?c3k1ajZ6aFN1NTdGK2RRbStVbFYxaG1RemdvR2RaeUFKT3VqUC91ZVdtaUR2?=
 =?utf-8?B?eWcxWjlMZ2pKTHRYR2cwT0wwTkpBZnl5SUozME1tTU5oQXVFWmlhem9jVVdS?=
 =?utf-8?B?dHplMDBGNm9aT2ErbExRenIyc0RoMmF5eC8zUnhPV2dqOE56UmN6eWZtUXB1?=
 =?utf-8?B?Y25QY2xDeEtxMEh6UHM4b0ZhN29xMk1VMGhYMmNLS0hGYlQ0VkhuUlJMUDlX?=
 =?utf-8?B?NXpQT1dkSUc4ZzFmN01tVEZ5cnovSE5DOFliT2JKTU5IdCt3dFlPRy83cE9C?=
 =?utf-8?B?RjltTXNyWmVqcTdhdlozQ0NFU1V1RXR3OUtlV2lPSWtCdWVvK3lHRS9EdmQy?=
 =?utf-8?B?c1F2djhIWjczV0FVN3JIZHZHTXVRbjEwdC81alpLYTMrclhqZHEyNEE1NlhO?=
 =?utf-8?Q?+Y9ryGuYdpG3LrFEQk?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e99d4d50-6760-4d7c-f8cd-08df4f06666e
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:21:41.8830
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xds8/tIMoV/wAECAdYvvjHLwIjrIX9/WkAPcQcJzNdEfQ2DbthZAUSBCx6HoKJ+pR3IQRBBm2l0yzKIok/1qcw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5932

On 11/23/26 09:51, Tom Lendacky wrote:
> On 11/18/26 08:21, Suyuan Wang via B4 Relay wrote:
>> From: Suyuan Wang <stevewong@hust.edu.cn>
>>
>> sev_ioctl() works out whether the file was opened for writing and passes
>> that down to every command that changes platform state:
>>
>> 	bool writable = file->f_mode & FMODE_WRITE;
>> 	...
>> 	case SNP_SET_CONFIG:
>> 		ret = sev_ioctl_do_snp_set_config(&input, writable);
>>
>> SNP_COMMIT is the exception. sev_ioctl_do_snp_commit() takes no writable
>> argument and runs SEV_CMD_SNP_COMMIT unconditionally, so a process that
>> opened /dev/sev read-only can still commit the SNP firmware version.
>> Committing the current firmware updates the committed version and the
>> reported TCB, and prevents rolling back to a previously committed
>> firmware version -- the kind of state change the FMODE_WRITE check
>> exists to gate.
>>
>> Pass writable to sev_ioctl_do_snp_commit() and reject the command with
>> -EPERM on a read-only file, like the other state-changing commands
>> (reset, PEK/PDH gen, PEK import, SNP_SET_CONFIG, VLEK_LOAD).
>>
>> Found with a static analysis tool and checked by hand.
> 
> This will change the ABI, but I don't believe anyone is truly using
> SNP_COMMIT, yet. It is needed for the live firmware update support of SNP,
> which is still being reviewed.

This was recently committed, so...

Acked-by: Tom Lendacky <thomas.lendacky@amd.com>

> 
> When loading the CCP/ASP driver, the firmware update that happens is
> automatically committed, so SNP_COMMIT is not needed for that.
> 
> If there are no objections from anyone, them I'm ok with the change. Let's
> wait a bit to see if there are any replies.
> 
> Thanks,
> Tom
> 
>>
>> Fixes: fad133c79afa ("crypto: ccp: Add the SNP_COMMIT command")
>> Cc: stable@vger.kernel.org
>> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
>> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
>> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
>> ---
>> Compile tested only (x86_64, W=1 and sparse show no new warnings). I
>> don't have an SEV-SNP platform.
>> ---
>>  drivers/crypto/ccp/sev-dev.c | 7 +++++--
>>  1 file changed, 5 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/crypto/ccp/sev-dev.c b/drivers/crypto/ccp/sev-dev.c
>> index 52fb208b71ab..9d1c40a371e3 100644
>> --- a/drivers/crypto/ccp/sev-dev.c
>> +++ b/drivers/crypto/ccp/sev-dev.c
>> @@ -2666,11 +2666,14 @@ static int sev_ioctl_do_snp_platform_status(struct sev_issue_cmd *argp)
>>  	return ret;
>>  }
>>  
>> -static int sev_ioctl_do_snp_commit(struct sev_issue_cmd *argp)
>> +static int sev_ioctl_do_snp_commit(struct sev_issue_cmd *argp, bool writable)
>>  {
>>  	struct sev_data_snp_commit buf;
>>  	int ret;
>>  
>> +	if (!writable)
>> +		return -EPERM;
>> +
>>  	buf.len = sizeof(buf);
>>  
>>  	mutex_lock(&sev_cmd_mutex);
>> @@ -2796,7 +2799,7 @@ static long sev_ioctl(struct file *file, unsigned int ioctl, unsigned long arg)
>>  		ret = sev_ioctl_do_snp_platform_status(&input);
>>  		break;
>>  	case SNP_COMMIT:
>> -		ret = sev_ioctl_do_snp_commit(&input);
>> +		ret = sev_ioctl_do_snp_commit(&input, writable);
>>  		break;
>>  	case SNP_SET_CONFIG:
>>  		ret = sev_ioctl_do_snp_set_config(&input, writable);
>>
>>
>>
>>
> 

