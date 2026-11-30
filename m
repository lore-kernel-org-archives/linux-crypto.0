Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034397;
	b=QpyEpuirHtseP1BGo5hAkZYIg8EDPifFacBnOcrFOybhnHzn825tkF/peMoIpKG59szU
	 jLcUu8yVRW2k9efVVbGhJFfMbLWWPCUg80/giwduwZZvduglPXX1xntMI+koOygVMCSeB
	 PQnWWe8pasjZ1qzAmWr8+YcynEHi/JBmrLCW3IRBjx9XSC5QwV81J3SYc5R8Ge1aX6PJQ
	 I99Ax4W3HZiE41BJK04HXBLgCH0uMcGyqncEgTIhpODAQs2HEs+RK/H6EZfpc/FxeFRhs
	 7rDCeTxybbswoskzNwZQwUT+wdn1Tvcf6lCLnpWj8+4jz/xmqq/0JvWJTuyd5mLaGOQ==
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
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IXhUIr9iRMMB5wBa0L60ZdRH2z4aj2ef9dhNOb05rRs=;
	b=DDEYYgSMYL49fXtYw4ZMK/9cfD1UcGwewr4eg0dbYlUSVgvxQ7tnyo8cUo752pj/Ti6E
	 DeYJ8FacAiMJLEi5NXVlF7sctFjJ9YYIhIyPk97HujCADKEBDa1R/JLhQazwu2Y2er03R
	 fP3cAbaDkuHsa7F5Fn/Np/qRfJlAYivGuIkkTJjCnXGFRjPyleQc3ef2LesY55GTEBB+5
	 DI0rOhlds4egL1Wd8r28VyMWt3Q0WWP+BlnoHiCjUbqwzY4jYloEMKXnKwLhqBNn7nw41
	 UiB3YFDIkalXmg23kTbHb+RjYkD46si3YC7VH8aQqi+nho0x0sQwc9b9flI3hlNegjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VH98VmVU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.27
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013027.outbound.protection.outlook.com [52.101.83.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E6C606A329;
	Mon, 30 Nov 2026 10:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E6C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VH98VmVU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ojVoEuF5+JZfFBEktil4wYZ2jeHCWYvUPUOXTvbmkqfby0N7KcqoE9Cg3pIyrTkysUHWaXqAu7jjbHToU+/LugCkUKNK6RGi3/FSw2wS7/rxb49VtOVZWGyhrjND41tLVzpmXn9HVNGpm+w/tsE2CYKCtGmS/sqaN47p4dI3fb2x3qpTFJPTCG1daCov6v+GtfVXHNedaYPjd9ngkEaoplo2Vj86XD0Ucjr93pm+Hjkrgb6GjVIwhebkzPQSmF8pNDaN089Sx57ehpdzg0rxDJxUCgffi33IMEfFbVpruVttKSxrlvVPylTiz+uGGc1VIJGmyksRqmrsBLAXKb+G7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IXhUIr9iRMMB5wBa0L60ZdRH2z4aj2ef9dhNOb05rRs=;
 b=l20V48e6hlQesjpSQZi+re1PGZNq1zO0E8DADuLN/3Xrr2gRuzouYXGFWMBz6phmGjE5IT8IngWMADnMQTNYH47h2i44BvsujxXOBzSAlRqwPan7n18aGSVABfLTfywr6elPrZgGLUTu6/3r/+l7I9LBvKwXTT2TScwy8wpqK6fmRZvJfXbapdWCrQ5LVM06YHYiBtjLqSll3IF8orZg+PNzRQ6Sb+wiTGDCdrOkogF9Bmrc5C9eEXcgteSecqmp1h7mVZvExIRRTfWWYZ4+oo9vjVduhvpkluwum2da5LgBF5+6PbJwc5699KtxEBUiC3I8HNxtYU8i7yFzRk9UEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IXhUIr9iRMMB5wBa0L60ZdRH2z4aj2ef9dhNOb05rRs=;
 b=VH98VmVUf6VKzqpnQDddtzvlEVaiw5g6Cn3ygbICpaHG4LrtiIyYFO1yTEgLs5jiOGZriWQBWyQvJ6d3UvrTk2h+TB33glZr+vAnXeMk2d4ygyRVpbgA6cJkVWSeVd6oM1HWBRIK9yLdCTM3nbKv27kVFw4p+1bBmeDMwXX74llQXi9udyL0NessucE5W+0uE8tVUxTlLLBdDSC30GeK174E35RHuaMt1J2xAVv3zpaFTlDZPYvViEo6moQgjvMFwmw+PAPZdKCQzCpb4Y1PZshS9lXgov2FoFxtWXnhbuC30j3767Bba8EI4iZmFhKXfS+GNtoH/MH5i6zEaBkHow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com (2603:10a6:20b:4dc::19)
 by VI1PR04MB7087.eurprd04.prod.outlook.com (2603:10a6:800:12a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:26:34 +0000
Received: from AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4]) by AS1PR04MB9358.eurprd04.prod.outlook.com
 ([fe80::677:d5bf:c3ce:3ad4%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:26:34 +0000
From: Sahil Malhotra <sahil.malhotra@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: herbert@gondor.apana.org.au,
	horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	davem@davemloft.net,
	kernel@pengutronix.de,
	meenakshi.aggarwal@nxp.com,
	Keisuke Tsukuda <tkdkei@outlook.jp>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 01/10] crypto: caam - Fix descriptor buffer overflow in caam_process_blob()
Date: Mon, 30 Nov 2026 11:26:32 +0100
Message-ID: <20261130102632.4032882-1-sahil.malhotra@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123151055.2533735-2-lee@kernel.org>
References: <20261123151055.2533735-1-lee@kernel.org> <20261123151055.2533735-2-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR5P281CA0010.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f2::11) To AS1PR04MB9358.eurprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 7a560587-3e7e-40f8-1dc8-08df4ecc6832
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	6vNSO2uuSlHRVui/k8ZUbgWxDW4gtVS56JZKLK+ZrEKzGvi4l4H0EAzTRKagPqEhgaDsZReZD4JgkqrqWh1A2zHOb5Nh8dudJb0eND0Z/o7T0uGLvrKRgM6szYTrGy0SJ8R/TfsHmwLimLMngJLKlIKAQG08cHkd3UjG/sLtLA/jWPcEu4mqEY6vlD4URnmMHrXmxUZa7gP+y2PKiDrnvprff0zy9zg1aL5Bq0Gs6k254UxIxar4Zk0U12t6qHwXm1glyFh2iK1ipzzvkNhWnAlPSieP5YPmFrr6LPgeYFS6X7oL93VQjiYpbI15HyNRneaVL/XSeNiSvyaeSbHCNXPo8XcSTM2IO/kQjWn1kjfILtSng/5Xzt55y3jGhykAHJUJw0hE3YwH2BZ8xp0xNdxsDnI4MuhtAmo2GeRTPY2slFftBEAl0zMdFxl1fjDUG1cdqot9+cmwxSMe9rJ58AYZYJlBMGS4x2v05x/nWCF8ZUmXlpY4aOGQTA5mOLZEojPHVUcux6XdWp0UQPpoCEKlRXYkW9Vtnn+EOpxCn6xAEqVQHGuaoaqzuSYpTKHMZOyzE1oMXlkI03G2uxW8lcgaHnSv4s2TmzuAaYsjN7GkErXK4Vuw+im03g75jFSX
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS1PR04MB9358.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WUE5VmprM2xYVk15eCtLQ1JNUi8vTHpnS0JRN0E5b0JGYStPVmhTbVlqR3dl?=
 =?utf-8?B?MUtndUtuVVN3ZDc4b3l2OURMclM3TzhqZmkvL1pic09UUHA3d1FNYmhQaXo4?=
 =?utf-8?B?anNiRWJXSXJHMnFxeHV1MzN3WTlxRmExQVUxN1pZdmErVVdKcytFZXNGSmNl?=
 =?utf-8?B?WlZtZ0dzR2MzcktTTm5UNFZyN09YY1JQVDlDT3BiT3FDN1FXTTlZWXZETVdD?=
 =?utf-8?B?U2ZGaUpTa3J1SExCaHJ0cHFaNXNneDhCNFVEb2pNMGpQLzVYRW11RU9OQkdD?=
 =?utf-8?B?S3V3em9TbHZZbjRZTUgrejM4VW9aWU55T0xaWEFVNDl4eUIxWHJ6YUUvd2pR?=
 =?utf-8?B?dS82andVYXBuZnhpVkxvdjNuVFRWNlkzRUMxcjBmdklNUXJtbmFSSUUxUk1Q?=
 =?utf-8?B?ZXBiKzM4NlFldWZVZi8xaWFwNHBVSk5YQ2l0b0FWNDhSSHB3aEJXYzd6YjRn?=
 =?utf-8?B?cTVBMjJPMlhEMzlzM3VhQzJtUVBDL1Arbm5oM2NRZzZ5WHZvSzdRN0NuL0JM?=
 =?utf-8?B?bWdHOEhIbi9ydFNiek5jbk1VK0MrSU5YWlFGbnVHb015SEpLcm0wUzNialAw?=
 =?utf-8?B?RDhvVklhQ3IrOEdIbVZPZ3pFem1jYU1lSFdCWUtTaTA5ZlVVSUdaZ0Z0QlFo?=
 =?utf-8?B?dE03VXArK2drMWFoc0t3ZlZVRVQybFZCQUNNem9LZDcrdlVHdzdVRG1YakNu?=
 =?utf-8?B?QU5oZUs4M1BMUG5ZNW1rVk01dTJtc2ZjMlJUd3V1Z0FyYWg4a3E0d202REVI?=
 =?utf-8?B?ME9Ub0hSNHhqZXo5WUhLeDBxTEZrdVFJQkRVd09NNDZxaUxLbncvWUFvUjM1?=
 =?utf-8?B?Zi9XbFUvczJ2aXB4OXVzb2lLZUlJVy85L3ByZk5wbTVqdFZaanpKZDFQOUpj?=
 =?utf-8?B?aHlwalhRdnk3RHFETnczV1FnWWEzOEdlT2p5NHp4SDVoZGwxVVVWa3A3SmtK?=
 =?utf-8?B?eUxweTkra3BxZkNpbkhZaUFTZStubHRKbXFkd3ZaakRJeUU3ZmZXdkFST2kw?=
 =?utf-8?B?aEcvZHFjaW0vdS9tSjludTluT2NjOGNUd0VtK1NUbkNpWmd3NUZkaUQ3aEdk?=
 =?utf-8?B?NE5PRzN6SWFQZld3eHdCcHdFbXVtSFdZMG8xMHk4ekl0SjZLSkdlU09WdHha?=
 =?utf-8?B?ZnF5SmF1dWh4dDdWOVNrM24zTENJN0pJdSs3TWZyK0dmbDk2RWNHZzA5Y1pO?=
 =?utf-8?B?MjdET29CWFNYZ0Q2Z1lzM0JpTDNzRUJ4djF6aWRrT2FPNGdiMlI2RUl4dTh3?=
 =?utf-8?B?bUpEemN3bTFWU0dxZnRpK1o0OU4xUXVnUDBTdC95NGZsbklwcHQ4SWtPclZq?=
 =?utf-8?B?Z1ZRQnhVOGxsVmRwOVlEYWNmQTBRTGVveklhK1Yyb3BzTmV1MGpkRUlIWXpw?=
 =?utf-8?B?QW1QQVIwV3ZWQjFDa3hLK3RraUc5VEUyTC80bmd5SXhUTDQvdER0SEgwT2hv?=
 =?utf-8?B?V0g4SXpSaktYM1ZXU2FKWnorZnlEdWtBKzNrZCtJSExKQkV1cXdyTGFyRXI0?=
 =?utf-8?B?VndWVGJiT2Y2YVR3WWY4ZERNdCttaVRxejIySHRzMlp2OUtYM1lmR2JMdytP?=
 =?utf-8?B?Rm9MeHV2TWROYkxlb05wclhKVE9Nd0pxZnAxTFJ6eFlnUk9mMGdId05XdW1t?=
 =?utf-8?B?T1JaSjFENkFuTUdVdHNJM2tsTVhnRGVoRFpSTW4rdUFSOGtSalA0cDVETmtu?=
 =?utf-8?B?Rk0yWjREZVFSZmRlMWtPeTVrejh0RmtCUFEvdUoveFR0Mk5sMWo0K1ZUSlc0?=
 =?utf-8?B?YWVERnBQcElNVmtFMk5paTY5cEpzS3pZN2Q4SHh6cmZBNjRmcytKeXVkd3F3?=
 =?utf-8?B?SXNJRDNoL2I0Ym05M3Q5TWNqVkgyUk0wMHQ3TGNOdVBYcXg3MFVFRnpoV0pV?=
 =?utf-8?B?eDdPWEczcDhaREhTcE5BdWNyZnhzRy9JdUlQd0FyRUlTdmJneHlPekZIbGhn?=
 =?utf-8?B?Z3dGNEFnZnMrTmpCYmlJTFA4d01STlJhejI1cTd1NzJLQnFTa1cyQ3o0dTdB?=
 =?utf-8?B?YWdkcjNLMnRSVEhwWnN1U3R5VTlXTUhCTzAraXFhaUZ2Zmt0cENpbTJFVnVN?=
 =?utf-8?B?cEV1REJwL0RNRVBsZ29UVDMrZXVNaWtIUmVTd3ZYYVJWcWtEL1FYZWR0b1Yz?=
 =?utf-8?B?eW1rR0pXSGRTa29hbTRVUFUrbU1HRTV0eUs0cFZiZnFwR05WM3lxdXErd0Uv?=
 =?utf-8?B?Yi9jc2J2VjUwTmc3OUZ5MlpvYTZRZkVRT2x1NldSbTZmQllvTjJGYUdyeWs0?=
 =?utf-8?B?aWRoR000SDB1NWNJR1ZvRm5wQzBVNHBDVXdLMC9RRjU4OUNFYkNhdTkwUmVS?=
 =?utf-8?B?OWJBRUNVZHhtc1Fkb09wR1BiZllhWkdINS9URU5ZRWZPbThQa3FsT3BRVnRu?=
 =?utf-8?Q?cOnd67uii10RLBerk+p6dfaWLKHPSA9K6qYDm?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a560587-3e7e-40f8-1dc8-08df4ecc6832
X-MS-Exchange-CrossTenant-AuthSource: AS1PR04MB9358.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:26:34.0250
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ishujyRKkJ6lFj0HjVoDtOb2SbJhBgrFgIA3fJJwjhmWhtR/rU4i49QCur93ksJhfEy0SArCCyfPY9o0iXXV92/mA+KhpCH5LWM70oQh0YhY4DZs5rb3ZvNXh/H/Hlr9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7087

On Mon, Nov 23, 2026 at 03:09:52PM +0000, Lee Jones wrote:
> However, CAAM_BLOB_DESC_BYTES_MAX was not updated and still reserves
> only 44 or 52 bytes (for 32-bit or 64-bit DMA addresses), whereas
> caam_process_blob() now writes up to 60 bytes for standard blobs on
> 64-bit DMA platforms and up to 72 or 88 bytes when encapsulating a
> protected key, overflowing the kzalloc()-allocated job descriptor
> buffer into adjacent slab memory.

[...]

> Update CAAM_BLOB_DESC_BYTES_MAX to account for the protected-key
> commands and the extended sequence pointer length words.

Hi Lee,

Thanks for the patch.

The analysis is correct, and the new macro covers the worst case of the
current code.

Keisuke Tsukuda has posted a fix for the same overflow:

https://lore.kernel.org/linux-crypto/20261124002830.35444-1-tkdkei@outlook.jp/

It drops CAAM_BLOB_DESC_BYTES_MAX and allocates CAAM_DESC_BYTES_MAX,
the hardware limit for a job descriptor. I would prefer that approach.
The overflow came from the hand-written size falling out of sync with
the descriptor code, and a fixed maximum avoids the same problem the
next time a command is added.

Only one of the two should go in. Unless Herbert prefers this version,
please drop this patch from the series and let Keisuke's go in.

Thanks,
Sahil
