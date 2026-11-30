Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034397;
	b=xhpcy2SvpSEWFE6SBwi0Ro9zMtWO1M7LN1roVeabQIv83hRrE8AVaUEGGAoHYjvZ164k
	 dPzWEc7XCAUI0ty0eUqrML2LOON4Dm5SXxRCGyVUPg9fAUBn6iYDxKkmjHxH59VPtAXh/
	 7jHcNi9S+mUaHvTBer01UtLnDicKGDgtaoY3mczjPrHtEJRSHdi9iRJoufIRsaGE47tqk
	 g2EKNhmCXUj2xCzll8xWBomTQqeXGzclEzvG+IQy4Kvn6+09+epp5JnTJMLaxDRVDU88x
	 +0/K0GsU2p7iJy/0daI+OE8S0tEa2aG6uUM/u7/AJwozGW9I6fPYMlFr7uywZmjB0Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034397;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=BouRk0f8dL4AKsPQ7S19Bd89oLJ/ag6TeA2Gy5tLn9s=;
	b=AoIeMaKCM1FLSd6ApO3Gu85O+Q5c2YsT/bRxASJbMrwEpFUbcnXG1CPFvMTuSzUEJVVF
	 qp7uP5g71WknWI6GIUKotcHLePw7Xx/Zn7AkzTWkQnVVrg5e1RL7q+7wGn3bk8bd78VK1
	 o7v9rulSMlaUKn2gXAVzOXKpn5mhk+zWbCra5viuL7wgtrAzeSRIEYywCG4XO0EhY9YEP
	 kvOwuBxvalwjyFgz1D30To/2mxKIXPA1KISgNTsaFK8krs+Pvjk9A17JD8ak3uIqRVErA
	 GNYaRQqBp6ZB1LvVL1m4RNgkhkWzWcgGtqi5dcAV7crcgtotG2gXabUEL+W7qNvxZkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BRLeHr14;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.27
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013027.outbound.protection.outlook.com [52.101.83.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7872E606A31C;
	Mon, 30 Nov 2026 10:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7872E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BRLeHr14
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aKkwQAILY4F9f9p+NLb5Qx0/ZgxW5UcONg/kur3xCkyjuez26SHxjExcx1uOvMtmmZjVv38sbkVmwHIDGU2F3A6e5oxMaFuS2qPnoh5Lw1QXPqwnWP26EnqzqgxiqvNqfUYjSORn+KSgFFm0hAT+Wn+u6lWXn81rbiL335o0zfGzTqa4Hzxk/tnJ6YORviIUW35Bsf+0STffvo/v8sm7dKEof3mPU8jdIbJRyTc9pEmi5jj3rPvbb4qBQqKd9sJiQab83NluLcDp9h2u7NpVx/sAjkksqNI9r4C1m2sv3YeUzQMfGKgZG5rQSTtIlMI0fE21L4M+sQSU+px7CzIUHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BouRk0f8dL4AKsPQ7S19Bd89oLJ/ag6TeA2Gy5tLn9s=;
 b=qm+pzwf92/axUSPtde7qv7HQngXiRYd1CeEH/LBjSDn49C61Pe9ZnS4sg9ezRu0Q9RhgVcZ+i07EsPN1O6prioztGty2sDXB84OQcKe1YLuw7BzoL/EO4CMZYTOjgHakm6lz1XFdNzV47h34QGo33C1WaO82oXy/PIR7B+JqP6iq1/26mFItCcNHBVQCyWRSFJJdbDq7kLrrJZuJy05faQ+kmqKCx2JneCE/vwRK3XAUbwJTz84/UTGWTpUQeWfzPuvd7whaj71fD0KmGrvN6btTxAnHcgZUvJc/aDq2Mhz65W7qZWh4e4/q3yGpcJb3T2/XHlVyHf6Feeu7Cf3Wxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BouRk0f8dL4AKsPQ7S19Bd89oLJ/ag6TeA2Gy5tLn9s=;
 b=BRLeHr14XHF/y7h28O5xJhSEzAQE4CwNt+rXv4BW/pJGJYIlXRSsy/oqelbvo3CfIXznDdqVTFoKiHgC3wk55aTaSruU+WxmYunExV+47gsVERXxb3RJ9LHP28Pkr4l3HEZrpXDkvEeCmuf5ACdX2mpM7U4BmmhVh4GMAbq9BcPSrWlH7gWtKaDtLYMeCORP2qPplW3UW4cqKoCXBCxxPdyv5LeSa1EtxPAmisRcHtWPBX5FVlYEBrqtr7gaIthyHR8Zp5t2dZVMAmXIVmSPVf5UVIWRPv++TUXGilJzsV7IOIx5KOoRuA6C01QtCY0wkF6lRk3gds5S/48X9iL6GQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com (2603:10a6:20b:4dc::19)
 by VI1PR04MB7087.eurprd04.prod.outlook.com (2603:10a6:800:12a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:26:32 +0000
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4]) by AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:26:32 +0000
From: Sahil Malhotra <sahil.malhotra@oss.nxp.com>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
Cc: herbert@gondor.apana.org.au,
	horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	davem@davemloft.net,
	Lee Jones <lee@kernel.org>,
	linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] crypto: caam - allocate enough space for blob descriptors
Date: Mon, 30 Nov 2026 11:26:30 +0100
Message-ID: <20261130102630.4032861-1-sahil.malhotra@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124002830.35444-1-tkdkei@outlook.jp>
References: <20261124002830.35444-1-tkdkei@outlook.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR5P281CA0014.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f2::7) To AS1PR04MB9358.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS1PR04MB9358:EE_|VI1PR04MB7087:EE_
X-MS-Office365-Filtering-Correlation-Id: 82d56f1e-e4b7-4a94-33f3-08df4ecc673e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	OKRb7OEc8rLbLYUaFWxP/j0KCe+TRf8kiAdCA9zAmUyQyXuuy6SsVYSHIuuWSDC4xTT6qsxbwA4wWLP9XuRzKvi8uRL8PMywbEF6bQP/mljOmxIQpCs6YE2OqwYAqzzqQ5EdRl7kKz9cqZdj5jIoJJpk7yG/OBm8hvcHYI0PAzdlYXFU3t4mFzzppA9SlFueroAZkEpI7T3l8lBxNiFfm3IA5uVrHxZDljDrCIAC+/BEPi80rGwO8Qh6SbKhm+TA/Zjp7kLSUWJ9hYYFDGjjVYyYqMrD5xnOlu/1HhSP/eL2T/oPhLixR+3VjAh4WBeC86w0IOodTTIi958+gmxKqab6Hk3X7nYhmt4V74Z7AyyGwnlxXYyUTNEEOuvBYBc4kJZYUP/Iez7KmlNfdjoa9U2iY2r07tB3L97gshkSrPB5Xex64JX2zGD4VvhH+m4O5qDPmKJJZ0a+Nrh0NhT0AYihgw8uDAk63JKLyd3GEpKw22LfeuHNIIKevNbdEj8VaPiyleEuJfLbpC3DlWralMIiZApNIote7JdDamV3vFh+KrUEioqzvLl8Tq6cKkkT/EZAuo8w0EAa9RhK7BT7FZ6IIYOANRIOeNlgQQ1k0Ex0pN0gVOm9c/pWwtEhVbQz
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS1PR04MB9358.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aWljNVZWVjVCNnJDU1AwOE5ORTR2VEExQk1iWS9wMGpyNnpLNzdJMTZzTnFw?=
 =?utf-8?B?cUR2alAzZ1dPaFJBb1RhcldYZzZ0dlpUZE1FNG1LK1BLTm1hZ2ErVm14ZUkv?=
 =?utf-8?B?bjI3dVNuc0VURjRvQVFmcm93WG1UVmdJV2t5akNLMkNrSnZtN3RHR08yN0M1?=
 =?utf-8?B?eDRoZDQyamMyUnpzaUg3RFh0bW9sZm8vR0haUkNoOVFKcVZRVVFueUIyZ3hJ?=
 =?utf-8?B?cVEvczVIOXJWU2p2VThqc2s5SXpHYUV6dkdUMHpKWkRsWC9mRk83N2dxZ213?=
 =?utf-8?B?Ky9PeVNqN1VOaDVrMnhiK09EYmExa0tVaTNvclBNSnZlV1dSWk95dlFsbHNR?=
 =?utf-8?B?T0ZOcnZyV3RNLzU4azRVbzhrL3NZSXJzeW9SbWhBS1RvNkk5dWNkeVNrbytt?=
 =?utf-8?B?V0pPSi9aQ0dnbkZEUDZudUw1MWpPV3FtZTJ3WG5qaHp0T1J4K1pRRXp6enF3?=
 =?utf-8?B?MmRtb1QzeUVXUXl1WUFSMEVtajBKNnZ2Mk1qa1NrQlRjSUxyZWhoVi9pTUJm?=
 =?utf-8?B?bis3WHVoR3FDZjZFUnN6WmNwc1AvQTdVdzJ1TUI5bldTSFVtbStuMzF5V09I?=
 =?utf-8?B?bXVzcjF1NzNTQ1dOdXZtckN5MlAwOEQrbHp4VXhWaS9RRkZ3c255MENxUDQ4?=
 =?utf-8?B?THRWSitoY1R5bjZodWdtUTNESVdabGR1elppdHk0ZHlVVTFzbnhuS2FHaThk?=
 =?utf-8?B?TkpYZGl6NnVCbyt5S0ZrSTVEWjVOems5aXZwR3llSG5HQlJFaVp4WjVDUm5J?=
 =?utf-8?B?Sk5JN1JneE9PTWF1Nmk0N0NMNENVdnJhRWVpcEtaaVRUeERJZ0Y3ditLeW9W?=
 =?utf-8?B?UTU3TGVXbjFWaXRJalB0MlIwNTRxdDdhbFUyZDVIbEpEdTFWZ0VOaWcvVGpa?=
 =?utf-8?B?dWtLL3dXK0tieVFNWXE1NnNodzIydjE0TzVUTGNiSUFNMFUwbmZlV2d4aXlV?=
 =?utf-8?B?d2ZDZmczRGxkYUJEQzdzSWFtT2U4SHUwSFVZek16SjhLeDFZd29uWUlDUldj?=
 =?utf-8?B?cVJXRmhPays4L3c0VXJYMkZIU1pkckpVN3VKWGpTaEtydHFpWmZPOW55N2VX?=
 =?utf-8?B?clYzUlFvR2doR2RVdzZ4NjhveUdZMXBoQTd1UUpYWXhzTHdiNGJjTzNjcXBQ?=
 =?utf-8?B?dDBtV3lGcFVNK3JIWDZnVGNkcWErN2EvSGRZOVNsdEh2QStpVENhQWl5ZU00?=
 =?utf-8?B?czM5cHdINDlGb01nTGxWWnVWdERMMWpBNUNqek5UL3BFb2E1T3IraUNEOGgw?=
 =?utf-8?B?aC9tdVJub1dlTXVCRXVRcmFZUGxFWXNub0tOa0hubzU4WVltWGlnSi9RYjRB?=
 =?utf-8?B?VGd5MnNGdklpVFE3SFdjbzh0R2lhWUtZYWFoN1FRWUtsVzFZZWNhd0o1UDE2?=
 =?utf-8?B?K012bnhOWnY4b3lVYVhqc3Y4QkFSbjllSWhKaWYvU1R3NDFrUSt4eVloNUNq?=
 =?utf-8?B?bFRaYTVQYkZEZGRabjRMVThaQzJKd3grMS9qalVwS0NZYkUweW9kdWtOR0pu?=
 =?utf-8?B?ai90QU9RbVNNMENMeGdzamt1MTFlUHcyYXk4RTNjWnVwZVRaWnEvMmhKalFw?=
 =?utf-8?B?dVR4cEE1NjBNNTFwVVhsbDMrMFNBS0NOcklJRjBCYys5Q3JUS3g2T3g5MTRJ?=
 =?utf-8?B?dVVsd25MQms3c2FKSnkweTJpa2lJZkUvUGlBVHFJeUE3aytOMHlSYmNKZWlQ?=
 =?utf-8?B?TENucGN1ZkxnOTQ2VUNWUS85MnBGTUNZV2IvZ1B2OGtIZ2JqSyt3d1RSMWZR?=
 =?utf-8?B?Qi8xUVNqREk4Z0J3TVBNSkNDVjRhUmNSVWxrdEJ1WlhUYTFOdEVjdHQ2bVpL?=
 =?utf-8?B?ZVhhRmF5dUhJZ2o2bDFYTEtIK1pFQmtROHFpT20xYnB1QWxEcGcyRUhBUFZJ?=
 =?utf-8?B?aTA2b3Fmc3VtQThtM3NLNkRrTGZYRGpUYTFNMlJlSUNGVWpMWVNYWmJLTXZt?=
 =?utf-8?B?NUhHMXVicHdaR2duRFVrdHlRZFR1SStVVDU0U05hdG1aaHV6RklOZFFNdzhm?=
 =?utf-8?B?dXpVYjNyUWdFc0VJdUdIekJGelNCeGd0NDFDY1U1NXE1R3VnYXg4RVpYTWZq?=
 =?utf-8?B?K1R1Q20weXROaVJPQTljbFZxbzlJN1RVWktTTHJtWjJTSWFQNldNSzBxNjZo?=
 =?utf-8?B?bXBsYWRxVjZxaVpvYVBzeGF6amdnQTl5VW9jTFBOYkM2NVBuNFY1cjFnMHlZ?=
 =?utf-8?B?QVRYSCswbzVlVlgzNG9KWjBsM0RQUnZCZ0FGOWFmcUFXQmtKVTRUY3ZhV2FN?=
 =?utf-8?B?SzF3MjJlRDZZUnliS2s2cjJnUVR0YnNudko3SHpZOFFXN2JqK0dRbHFhNmZ5?=
 =?utf-8?B?TmE2THI2NnZvc2NYdXUraENjVGZGMksweThKSWFVa29xQ0EvOUE2ekhhVFN2?=
 =?utf-8?Q?OSyQJPbxu7XvFnRr79eYk8qV91zT2xxduU+uS8TBWokLX?=
X-MS-Exchange-AntiSpam-MessageData-1: 11F9TzmDgUU/Vw==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82d56f1e-e4b7-4a94-33f3-08df4ecc673e
X-MS-Exchange-CrossTenant-AuthSource: AS1PR04MB9358.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:26:32.5138
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KTIz4rtXk72z+GdU219S9C37pFnqRqXTnL6Es72MdZkWTnIAmSwmbe73RIHYYufQkj/YkQng2UQALjgDPjGoGMoNAs/mlNTn4TX01nU5pEdiY73f0xud000dguyMfn0s
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7087

On Tue, Nov 24, 2026 at 12:28:38AM +0000, Keisuke Tsukuda wrote:
> Commit a703a4c2a328 ("KEYS: trusted: caam based protected key")
> replaced the _intlen sequence-pointer helpers in caam_process_blob()
> with append_seq_in_ptr() and append_seq_out_ptr(). These helpers append
> an external length word for each u32 length, but
> CAAM_BLOB_DESC_BYTES_MAX accounts for neither word.

[...]

> Allocate CAAM_DESC_BYTES_MAX, the existing 64-word descriptor limit,
> instead of maintaining an incomplete blob-specific size calculation.

Hi Keisuke,

Thanks for the patch.

I went through caam_process_blob() and agree with the analysis. With
P being the pointer size, the descriptor is 44 + 2P bytes for a normal
blob and 56 + 4P bytes for the protected-key encap path. The old macro
only reserved 36 + 2P bytes, so both paths overflow.

Using CAAM_DESC_BYTES_MAX is the better fix. It is the hardware limit
for a job descriptor, so we do not have to keep a separate size
calculation in sync with the descriptor code.

Note that Lee Jones posted a fix for the same issue a day earlier, as
part of a larger series:

https://lore.kernel.org/linux-crypto/20261123151055.2533735-2-lee@kernel.org/

That one updates CAAM_BLOB_DESC_BYTES_MAX instead. I would prefer your
version, and only one of the two should be applied.

Since a703a4c2a328 is in v6.19, please add:

Cc: stable@vger.kernel.org

Reviewed-by: Sahil Malhotra <sahil.malhotra@nxp.com>

Thanks,
Sahil
