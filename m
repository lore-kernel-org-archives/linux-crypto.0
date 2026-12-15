Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332928;
	b=3NZ2mNsMquT47WQ6gT6iGOLVjNRjKDUMNhwu3oIcfh6X+YDDxgC6YjEyVozIWIyza7dY
	 DV4Qx31MhY/R6VbWW+fYDvCpzWHPuZ3PqtuUIKVEnKiF3s7ew8i/kPhJfvOpma0fD9b+8
	 q8WFkHdjq2FdzpJSYPOGITRGTwP/HxdUwbRzFNcoO5hp2nesX9QtT4CqtgD8xNs4Fg3tK
	 B+rIvh89CTJTCLhlctKrQl4v53XMETQ+OKBh2EriJ7QO3x2S6kYXDSI68wW9NksDN/8I0
	 3kLjPmlHSYPL2FEfs4SG6tu3XtaJ3dB8ugmKa9RGJAnLRSXyaCWMFV5YqGbrzmkHAHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332928;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MKlNQZODlE+UNP4MD8vRlpATkUSHtS9fWKMqyQhgiaY=;
	b=5fCuqOR87u87UjFY80qEu7NcQvTQV04ImPO9NBVk/ZMgbMKxiOjS0uKE8AeVFPs8WPpe
	 eeGphIvIi31gkv0hsWQ/eFJZIWROXO2L60JjIvJDL8F0CJ7Z2YFAs9G8+5TWJBAhP5SJs
	 f/nhWoGMxedWAEZKnMoKd99eTM1iqpgAw92P0YEjZzCK9J6E/mN+doIFfqf/N1973mdPJ
	 oRtO3mS2nJBQf/xYERJd2Oeoax3qwMmriioip35okZM793w/TesmBqmo03wcZP8twgq0f
	 nI8OjpNDNyccg3jWt8qtCmZsn0JAw34VYbru0DOTngCz7isxAIYa9d4OCYYwvCKovRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BTysztzm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.58
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011058.outbound.protection.outlook.com [52.101.70.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAD6606A31D;
	Tue, 15 Dec 2026 11:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCAD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BTysztzm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gF+TJynnN1GguOgxi9K16XUryGtreABr6/0E8P6/AsCcJcW5JqYGRQqsAR0NmcKulDQYL7vSZhiVlISQp30rDBzVeet2m5EjPsaelCh9OjEUAmxHKkVSp3RbjR1BASy91SO3NuLp7EB0NBXQSz4HNjJrH+BSotUGHsX/uOA4bvi4COR/nW36v0cC+8E4OeV3GB1RhTGa/9KWkguO6YQUPUHIYuOh4NDXiZqNkQ+2Ou26VcxLwRMeTyhDerOKTpIrgYKcyA66au1nEKZZAXV/EGnXmGJch0zxaQDLktcPlRdInCLabOq8Rr+ttHQpHkjvMxrO0ESxMySFHvi9e1hTOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MKlNQZODlE+UNP4MD8vRlpATkUSHtS9fWKMqyQhgiaY=;
 b=fDaJoXrX7dffpkXWECWdikYhD4eZ5i5pp99efMt9ql/PMDupCHsxNAgMbe9w03UAMTRaHzXCpG+5wob8bYczu5pEAejPEoQfD45eawcdT4KZZy7pgEiALz7UnbDjRM5oYLM2xVCX89y7F73AQJGwwqBdvu1MrZAzo+PH8JnLpW38Bb0V1WV8VonrXTyToogyYFtgnNIMWfbOIdQKP/M2TJ5WMRg56hmKf0h826LOMm1W3J9JpPf8nYq8NJDohu5A7//dEvXx0GpKMPUWE2Ev6IzaY1e0qwmZRSOA/jZdMqMQ4xSEzsIWfcoAzcItVBJdr0C8PHgDYXRz/0wbSsEnUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MKlNQZODlE+UNP4MD8vRlpATkUSHtS9fWKMqyQhgiaY=;
 b=BTysztzmuADlCF8QoZCcF4QmSx416Do7PLbLXPWD/JRzVZmSQT4V/DzPFHPkgrB4Ex83+M7oHyj/T7FkCRsR9I+2JVNzc8gBM4mEMuU1fA4E56+BVbmOuuEV4brWbNli0ZMqJwOpdJ7jzkKlRz3T7yjUJO+oJGrKwbUAiakIPl1LAMWLE37C67/gQpKnonrPv3oIWCYziWhGxitNwkvGIkJoMqxZ6bi3nusxHboqxykcIh8JIkiGWshKngaNyTtXZ2p6a32JB29D1kdYVAFV9DAFW2+g2hAF5g1gfNlIXWzq+eWmDsQqcfF72Lf5gXdzdGFVPnrQuurMay5JvkiHag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com (2603:10a6:20b:4dc::19)
 by DB9PR04MB8380.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 11:08:44 +0000
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4]) by AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:08:44 +0000
From: Sahil Malhotra <sahil.malhotra@oss.nxp.com>
To: Jeff Barnes <jeffbarnes@linux.microsoft.com>
Cc: linux-crypto@vger.kernel.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	changwei.zou@canonical.com,
	meenakshi.aggarwal@nxp.com,
	tudor-dan.ambarus@nxp.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] crypto: caam - fix in-place RSA DMA mapping
Date: Tue, 15 Dec 2026 12:08:43 +0100
Message-ID: <20261215110843.3397709-1-sahil.malhotra@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209172201.78203-1-jeffbarnes@linux.microsoft.com>
References: <20261119195948.816661-1-jeffbarnes@linux.microsoft.com> <20261209172201.78203-1-jeffbarnes@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM6PR04CA0005.eurprd04.prod.outlook.com
 (2603:10a6:20b:92::30) To AS1PR04MB9358.eurprd04.prod.outlook.com
 (2603:10a6:20b:4dc::19)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS1PR04MB9358:EE_|DB9PR04MB8380:EE_
X-MS-PublicTrafficType: Email
client-request-id: d5ee49c0-8133-4601-bd7d-ca509f76e393
request-id: a5f32a04-b9ce-4f4a-dba7-08df5a9bc8ae
X-MS-Office365-Filtering-Correlation-Id: a5f32a04-b9ce-4f4a-dba7-08df5a9bc8ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|1800799024|56012099006|4143699003|11063799006|18002099003|22082099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Uj2CivSF2VgaX22mQwrvNuXRLbG4v9KtLAXxm/FKuCGUMbVdcCnmnbkoqc+ggL0ImfOWOaMbBTwpcqlqK13OsbKRgPLGnZJocs0B3VVI4gstWjgArvzbK6plkqJ1gdHS14tTUsgsKMioimAZGIhH6vrM9TpDuSbv/uYPF8ejc0jlbRgreH/RCRXVbdLDOx9C6IkdyK3VFVx6D5zjxhoJBTdn1cUHr4ymlGz+kZ4hcRHv/cJdAxS8b+IcsWf4XOpvqP/wU9xWonh+gveFMxeK95wBnZR+zdhKe4tSucpP+mjSIa/co71cG5tOmtgblw3JWlk+JV5mJc9qDr9VY9pYpTfFy5PINL7AYLAbs4ZjW7q/BQHVQ7NTjPvD7554yMHyvAUfhR2frx6iZPqHeq/ei/9R8e5MfueqEBB+01Nd3lp10vG/m6jCtHq/KEcpO1bl8MRiuSw+yGJi4y2G00yiy8aYXNB8idfG7yRG95JdIw5o7bt3Vu7fyEqf+tJfAxh3cyT9NnaJi2GJzmRIwbyTK2vVmYsHH7byGdNMcYam13frOHfThqL4L5k+xZbOIVRgM7Rqal6cCjCZ/fJ9NNDhISp5pYsl5CDhteYuckXx4C1L7lnn+ct4oINElR0vLP1drRund5Gfu0q/LuMkbQKRp8hVuxmGux25kmZgIaszr+8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NzJwY09ZRXUrVHNCZi83V0ZqZUdvZE92S1pGMWE2azZyQTFiZ3NxOXN0ZTdX?=
 =?utf-8?B?a2dZeU1rVFhhQXVtdURRMjJPSkNvUS9uNGoyQ2dpdVc2UGttSHBFMVIwZW9E?=
 =?utf-8?B?K2NMMW9DTFhLYVFOalRCVjhEZGhCV1FFK0xzUlRmVmVSRjM1MXVjWEtrMkl6?=
 =?utf-8?B?UldLMmhpZ3piaitXTk94Z0dMY2JCOCtTOGphV1paa0pWZ29Sbjg2RzEyT0NI?=
 =?utf-8?B?clpvU2ZiOGpFR0ZyQXMwUFByRHVpWEthcVgzR0VIK1oxRFVwdTk3REJaTDN4?=
 =?utf-8?B?SzJkV1ZVRHdtSjdUd3dPclBHV3RqaFRIdEtHb1loN0Z2RUo0MzA0bTdCZmI1?=
 =?utf-8?B?eExLcHVTeCsrSGoxMzhTK2xPRjNCeGM2dnZRaEtuYkIvOS9XTnAwejh0RmlY?=
 =?utf-8?B?ZmovNFphZktwU3h3eHgzdjVaSHpBVXFpTmNqSStDTi9UeGtrQ0hmTjZRZGJy?=
 =?utf-8?B?Q2MwbkFicUxXTXVMeUhpN3lMazM0VFRiM3hjT05NekplV05qS1A1UVJIclVw?=
 =?utf-8?B?VUhwUFlsdEhnclRJWGpMOHpzRUhVa1FCQno0V1ZBbXZ1TXdjL1g5a1drS0JG?=
 =?utf-8?B?WGd0c2hDTjlBVFI0cFpIQkZDU25Vb29ncXlRTDNWVWtuYmdSQU5DUjJLM2Zs?=
 =?utf-8?B?NFFWVktORE5MYmlwd1cwSkJpa1huMTdmNjMrOW1vYzYrTy9hanltM1daQ0sw?=
 =?utf-8?B?dHZRQmZ5ckxmRUFRb3EyaFJQZE56VVdXTjRyQlE2Zlp1aE5KN0pVLzA0d1RO?=
 =?utf-8?B?YVhCYlF3SElRd01BQWxWdTR1T1Y1UGVyZFc3WDdyRnNyUDFMUU1aVjhNdGNi?=
 =?utf-8?B?aXk5d3B3MVRtUW5SVTZvRTlXTjVsR25ySm05c3UxaUpWZkRhREZvaXZVS3NR?=
 =?utf-8?B?YnZXNUJZRmU0ZUIydjNKY2RWb1U5bWVCMGlNODZOeWZpUDNHc3pnQUx4aWZi?=
 =?utf-8?B?eUUwWkJTVzVpb0hBNFRFSnVrZjhpYjhVQW82NitmMElkS0JCR3AzZmYyOWpR?=
 =?utf-8?B?R0xubEtiTjZWVC9FM1FpamRjNGkvZkNucXNCdWNIVCttMHJQTDBheVBnNUhP?=
 =?utf-8?B?NlBoLytqZk1UNFRWTUNDTC9rTGtXck9wMGhJanZtR3dXZkNiQXJLQVBjVHIr?=
 =?utf-8?B?QSsraDFJY1dMSk5RSHVPYlBCaWs0TFY3VXRPYmNCU1VraG8xRUEvY2xDYVNF?=
 =?utf-8?B?eFVST1hXSGRvVG9BWkw1VnFvTzF0M0xTSTJsd2cwZEp3RkR4bnpqeWVjMTd5?=
 =?utf-8?B?Z3R4RGh6Z2hYNEFFME5NRk5lUXRaaHU2RkFDV1NKSHNZOHYxeWg2NXRERG9K?=
 =?utf-8?B?T2l4T0paMHdFblFqd29aUXI1MkN4OWdwWXdIU1V0WmQ5cDNGci9wN3U2UHZ3?=
 =?utf-8?B?SkUxRXhRbDFreFNpRXRNeTJyalQzWnI0QXlNVFBYNFBqeUZKTDg0eDc5V2lS?=
 =?utf-8?B?eHRkTGJiRHY3NU44bVpVQXJra0JDTVBiTTY4YnFpeGg3VHc3Sm44MU5zSkR4?=
 =?utf-8?B?RmRnUnBPNDM3VHZrQXJaMm9qNTJCUjh0MVFsU3NCQlJrTDdnUm1NamNobm5H?=
 =?utf-8?B?Q09Pb1BUS3RERnhzdEJMMTFjVFowVllQRkMweWN6MHhvQnpSc0ZEd0dLRkJo?=
 =?utf-8?B?MWF2ZWZLZVk3QmxsYzI4UmswUXpPNWxqcWRRTWdUN2lZYU92V2t6OGhCODBl?=
 =?utf-8?B?R3ZJYjIzbXJaMkxIbEprV0hmSDNTYWtTbVFOQ1hWY293bWRVUmpzdC9vYUly?=
 =?utf-8?B?ZGZRVmRIdis5dXdrc25pam9lYWE0NXhLcjBKcTl1QURwMlpUcllBUWx4RW9y?=
 =?utf-8?B?QlNIQWJYelRKdXcvZTM5UjBRS25janZ1RmRKOHpLS0VTUm1SUHVGYTM4OWc5?=
 =?utf-8?B?c0dtbW1JbnJDYVB4azBjY29NYmJZMnVpdVcyM0FPanRUc0hDS0FYREtwQUc3?=
 =?utf-8?B?aGlHbVpmbThMZXhhdnR6emFvY1MzcWhhWVRGNUNNV2Jzb1pjdTV5NjdKZVp5?=
 =?utf-8?B?RmxrS1ZodnVkNHpEclVRazV2VzBnK3h6N3FoRnU0VVhpcXlkdDE4Z1V3UVNO?=
 =?utf-8?B?cXQ3Z0ZvU0l4MUtBb01sa3FRSFJycG40NDBMT3ZqNG5qeUJWaWlwNCtMYmtF?=
 =?utf-8?B?NTJCRklEbTNoUW9Ba0ljekUxdlhCR2MwN1FUTjdDTUlETFJnRFFRMHA1WjEx?=
 =?utf-8?B?OU1acFZyb280TFVGbE1OZk5JWDltbHVORmRJd0F3R295VEF2aklNY2I2TWFq?=
 =?utf-8?B?TjJkRXJtTW9lODY2Y3VBVXpiYklFampiZmtzTXBGb29YSnJRZXlOVmVYaXJG?=
 =?utf-8?B?QUNsTHlTUU51RFIrZkVFV2JRM1RWazQ1V3NteDdSekNaRzA3WVZFaFRKWW1z?=
 =?utf-8?Q?n1e4gDxpHlQs4eS4B10kSX4Mg0VNBfDMjbryVLgD2aopU?=
X-MS-Exchange-AntiSpam-MessageData-1: dQD/JlOJeBrMhA==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5f32a04-b9ce-4f4a-dba7-08df5a9bc8ae
X-MS-Exchange-CrossTenant-AuthSource: AS1PR04MB9358.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:08:44.6881
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sq5QbakQsIcscD0IoHUcgl/ad2AXZINon9jTCBhw3eOt1cW9IuwIjJfNdb4K+Lar7ZY1gCw0MC57bztDJvPOfDcPuFszmXCCqaChdXjZJ8aeuxQlOm33PiS8iuK+kcSe
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8380

Hi Jeff,

On Wed, Dec 09, 2026 at 12:22:01PM -0500, Jeff Barnes wrote:
> Gentle ping on this two-patch series submitted on November 19.

Sorry for the delayed response. We are reviewing the series and
will get back to you in the coming days.

Regards,
Sahil
