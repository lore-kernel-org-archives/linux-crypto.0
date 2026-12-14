Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269884;
	b=VI8ZugHw4a6NSaQFUF2d7BOPlaRYAZyq3S7bH7aM8gNxXYv+2XTZdIhJEwX3hkkKTrva
	 YRoEm8GPtvHLV4m2W0gqkwcRk6Oat4VPNRuCVwzeCNgtXzDB6ZzKj/TqIqEvXmxe4k9Kp
	 wyOm+IAgVMuVx3tFihgmM4N5Har0akqIs+qiz5GrFgcJDO2GKp1qzk6Fzk/eKy5hKbTtm
	 YJsWn6mDumnVeL7lD8kkzhYgdZTWm9qKrq8mmsH/oQLMHpU82bmkywwwxGhEDJeL2NXgB
	 GtVU5JcdbfT4hEb3wxpMJu2uk+Fh7/bXZuP4JNO+bP82PbEWDeEew+EpdCC9z8jUUVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269884;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=dWm0j2/WQLx08EJHEBMHeb7zoOpk1NT9t2YSZII72Io=;
	b=EnjMGYI94qRinCT1xePL8sUNMs4yMAx7bBgsMb2uMgiZ2FUAzMJ30+7WMubjQ4Mk743w
	 VXe3kqninwo6tMmJFSffLWem2W4cb6zBdilrmqIYQbF/24ZaVgIYDlc+McpDMzcABqtsi
	 7yQvlxD+OTMLBIsa4nywGDnsonjlOU7xgdA122ONvz9gk3/aQPsBDIkCwvSuO7v7gyINr
	 e7b8/CzY6W2O/ZCyDDLHUSa2ietlVZqj5gVhA7tRkeBUi4LpxJxgf6wkZhXe8kmhzHlWV
	 I1q3U6+VCi5OqRjcmAYijJ6j/ydLCwN52KN++1DG9/NBnGehsAE7a9dDt6I9JR0XNeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=C3ClgDK+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.5
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013005.outbound.protection.outlook.com [52.101.83.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A59606A31D;
	Mon, 14 Dec 2026 17:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=C3ClgDK+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=phWRa4QyLG/Xwx/dzteXWmDEQpe7KR4JwHeEOpL7kY3vTRbXlG5NLi+3gaQJv5SkCQ/9/ryil8yPFd5JqiLcxdvFsvESPXmg75Wb2Fxxiw97JCMCTBt4qICGXEX13w0tHofcgHWL2yv+ntvoZbDsj87yGql02gwfEx1LPekvVveq2FmE5Rcl56JiAQTzo5D4TVuAKZo8arBcpI30JVQqUhUfjav2xIaSt7Jx71ZDmSPAPxbH2mp/mMZ8II3d3WsHbSdfJMGHS3DQlMMNtxXSfKl8Lhz6IIWWh1yS2K2fLHnBmBZPDw4ztFASlOhnLETsecjOalqJTMEK0+RaYZzUeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dWm0j2/WQLx08EJHEBMHeb7zoOpk1NT9t2YSZII72Io=;
 b=vMCFa0Hm9CtHzVFXdmvsojQYkE+turkw96y6UY8+sTkCyNkqQDCSfuj27ad5d1AP8Pyq0Ox17zlzF71/IpzvkOPPRgGNcLjksd7ulvxaB1NjVVQkpPis9kz2qfhPHmdV//tM4ZXOEqZO/aXva7uSueQecSR0Danaa2G/ihhc4n7IN0r22vq8vDAWlVBbDO45m4gcVtPbHK3fQFXI0gxkpXEXka1ZIYc2jtyImm7+WrChrDdu80bm8wHy9fnbc9sA6jvKSOZtMQFCgsiR8fDt8iorwPPUDHt23quq9NCkXFarQNLJzXoVNP3M4ukk0+0UFfp4twMXTDxkMSJMrncK9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dWm0j2/WQLx08EJHEBMHeb7zoOpk1NT9t2YSZII72Io=;
 b=C3ClgDK+W0OGxG7MguJTzarkApvhPB6/n+wmVuzGH9VfJCmQX37r8rut2eqJuF1X5mWJ/qxmcKW6O0FD5vpPpMe9/PP8NqreKxZCFt0Fq1kxhPCPGESMtALwaLrz1TqoCaQGQSgSCj4rEm+Zn6M/MuWhCnSzOZNlR1bNw6biflqAn/q38R9ICn7a3OWXfFHkZ4HNjyV3okaifF3aIZKz9045CDKnmfTk9B882m8V4oFIgMmRByMtv9ahfKE5rqkebiDd3G2zHiAb9/KSNxuL41il/YLh5rw6t9o7c/KLCUHs4kuaBh9J4bfBKXcm7SeXUlraMb0jibSgF7A0zIxLqg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by OSKPR04MB11317.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:37:27 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:37:27 +0000
Date: Mon, 14 Dec 2026 11:37:17 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>, linux-crypto@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/6] crypto: mxs-dcp - Process AES requests without a
 kernel thread
Message-ID: <ayApTbzJoreVfEJD@SMW015318>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
 <20261213231310.397182-5-tomaspaukrt@email.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213231310.397182-5-tomaspaukrt@email.cz>
X-ClientProxiedBy: PH8P221CA0031.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:346::7) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|OSKPR04MB11317:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4d63f1d7-0bd9-4c3f-98e6-537bcb281ff4
request-id: 2e2fc5f7-0246-42a5-7dde-08df5a08eb84
X-MS-Office365-Filtering-Correlation-Id: 2e2fc5f7-0246-42a5-7dde-08df5a08eb84
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|19092799006|23010399003|366016|56012099006|11063799006|4143699003|18002099003|22082099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	X5i2yRdShnhnMQ2OAYfaybdhNhAwS0ymAllUh80K+wjug+F2WSxw/Uh71UffteyOcLpZebKmeCqw5ROaEylKE7uzHyDz+Nrm8GZOWheyileCHYpEI5++WosjbOI66r+nvPs22E3LdKen4vX2ZaBY7ef3l6mkr9MiO1saqJPCXSD2lMqGHKEV/UoKcoIvSdluSZ1BIeyMf3w8GBebYubRqQD6XnlJjw6ZiwKC/Ku0h4Gby7wYjc/0mvwLzrcGU170Pb3w2vmKh8v8nQ5CLiB71Et4J43thd+w0v+G7CQuWLpxUq8jMd18/Z4i2DdZzrxF+JdDnp0/GswWdOf/VieKoaG9EITB0hsucCtoU5+wZeMFedaOkdwFgjdbrnQbBjy7t/A2xIbwpo+LlPY/q9odDOO1u3m1lY5PoSCEOxu42eRmqfjhuTw1Ae4xinFg1Iu0rYG8fMSkzDk6eVYjvaT5rILnmBJVmzEoMLEwaiL9hL5g6z/L0d+1LbiMQHCRFGcpejEH3OOEgo9yyC7dGqp7iHW6v7ZxeS8B57C+chSOzqjlQA9Q5fA69o5WWEhFqJReJ5ADrKY3WsKU6udIX9CYs2X4R0mLT1GhD1VmCvp1RRx+LNNSHQxdIcABHQd+5lBdr+izC+Wr3B4iVx+gAe7V+cbOrPuSzmvQHWMLar3ehCM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(19092799006)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TpQu9vfo+QFfC+qgnGBTWpzhtBtqdSR6Sc4AXn48tLnpmi5QqAvPv6XkHLDs?=
 =?us-ascii?Q?OZyyjoLWgf5jqIK7jqYdDWnWMSgaUwU/YcsfSu6xsqkYcMsv2Bt4+c9yvrmQ?=
 =?us-ascii?Q?UPhPOOGE+Im7wGbyLiYWDC44Tjf+bGBTD37lyeM8Zm7pHkzjWgCX870xruzy?=
 =?us-ascii?Q?T2V1CbkgrwMKTNYjGg32vXTyT5M8pvgBgqx6BrdnATcdgHHB8gbdF9QJp9qK?=
 =?us-ascii?Q?MuIx9rvPNQj9oiO++3LT39Zsbgf+a4t40ZmAfD2Nemgw3Wh447rAgF3Lsz6L?=
 =?us-ascii?Q?J+6iy7o2uXiKXN6YZrLL6ls3SvDamgv6hHhS+dJcfZnskQ4TvDUOGZdZd8uF?=
 =?us-ascii?Q?24V6pXWxd0juGkaOIHkWqlBGq251P16fFCbe3X2PBhkNtwnP7GYbhjy+rmQU?=
 =?us-ascii?Q?XTVAsB91GQnfp/RYRfZNbI4vPgodZXOXIp1tc127PmcgojkHpBZ/MTM2E/Qp?=
 =?us-ascii?Q?OR88nm3wgvsaZVOZBnRC6s4wzPywjoVv7DGpP9saUzfUqNOd4Po79Q7qNPol?=
 =?us-ascii?Q?08FhuZlggokOLGjUWs1phQowCCouAS4+3ypWAGN+eYePCAGAIjYXDApOur19?=
 =?us-ascii?Q?oMbwv9skY6CPTzYPImlrny1SZAVJgB8tEdIOFJctwUC4jFkFSlf60j4fXkOU?=
 =?us-ascii?Q?ZsJCXpv1PCtOiLJI/nwN2ii8BcBtCT60kfn9MwGEkacWT7Z7f6yClvc9z6Cw?=
 =?us-ascii?Q?AGbhPTrXP3y16AsKUPhAkIkM41yGxmBBwkNFwjelyvCH//R44eLPtSJs6IHT?=
 =?us-ascii?Q?LSR0yD3Ao+EeLA+qmDJfB8FAce48bkZTbacp5w3tJDUQ1IlsPhAw0fgpcU30?=
 =?us-ascii?Q?wlH59mcNQEKwYUdnx67rTKWwYqMEPIup4dkLKzIHQARG2LdzzFqE1x8Jy+1B?=
 =?us-ascii?Q?bccU+7q7dFHzs6jiGr5VJlUOmGSWfnkyVX+1ifE9y3QTFpivWmvQ1zpZaWdV?=
 =?us-ascii?Q?qDGtUnfOeM5GdJ9DoEwiTsSiWHpY52zHBpO8SXHZK8Dcpl8BS/cVEKr2b1Xh?=
 =?us-ascii?Q?LbSRJ7SgbBZz+mja/sjkAD6F+iNikqB1LOTY0oxEV6R0klRc3RX5a5jaSfUa?=
 =?us-ascii?Q?H8grfaTltT0y1csuIdUnnMsmsMBs5tzPi7+RDjtewWpSTLoC0wOa4HHj0YC0?=
 =?us-ascii?Q?cB+9zkr5387uvSBL8wfAiuSEj6mp3UtZQMm8wDDbbwVzFhonF2PlnAxEPLrm?=
 =?us-ascii?Q?ZHeeKLoSPGNeAkhdNddiqbNueeWAMCG3fqDRp4GLLeP1w6tgSypZOROFsaHO?=
 =?us-ascii?Q?vioel8JmsNGKS3qXQpGzLQl1qzEfUx1Xns+4WjCJpFuI7W04iXNDGhJXX0BV?=
 =?us-ascii?Q?d+Q3Hbi9Gg0YMdw765OJWJ8iTJwNpOsluggL0xHEvgRXGpwZGPKzlFrRHGBm?=
 =?us-ascii?Q?CdT0c4ONjEH7DKeStWDRWsQ2Atl6gVT5Xd8eI1NOZCiRS5gFVP3b0NHLiZyi?=
 =?us-ascii?Q?yvClnTBlujO9q6+ZUlHghR4ccgCylBHeb4NWqeEqxqfqK3mn0xT71vuxJDRy?=
 =?us-ascii?Q?/VYX2C8CFnvrjn/Wh/NNn+VzfxpQN6JsdH1wQ+qmpe2xhF3ldzU6RqLYEMB6?=
 =?us-ascii?Q?s/24TpRf+K3i+pOhu0GUAn17fdezWgsCPPDZSLG8eo//fJJNSGVyD+fHjSe6?=
 =?us-ascii?Q?MyxyHFjfyDhjYf8AsOEdTDn8sQV4+iWRzCijowJIj8TEh1nwz3S2uCTZKk8i?=
 =?us-ascii?Q?3EEaBDwbrDjKCZamiUBU9FptbSYg2LOYvLooFZ8TjRXW8voxXBsmTYnESnBp?=
 =?us-ascii?Q?kNoIMcchl7M4j7JccWep3NriWt6dbyAnMo5yHJeCtkLidK/hf8hb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e2fc5f7-0246-42a5-7dde-08df5a08eb84
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:37:26.9887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 64UG+K8wJAw/IocY6ZLKf0dHxAsuad4xqWCWJ+Bp+zywbLJm8Nok+PZfd1iIgaGQgUE0ACVB5TwINvm6wPGKFz19e7zTXSZ5l1f3qSzjQJ887fQ+bbgtMwl8hIVChAhN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSKPR04MB11317

On Mon, Dec 14, 2026 at 12:11:30AM +0100, Tomas Paukrt wrote:
> [You don't often get email from tomaspaukrt@email.cz. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Each AES request is handed over to the kernel thread of the AES channel,
> which copies the data to the bounce buffer, starts the transfer, sleeps
> until the interrupt arrives and completes the request. This costs at
> least two context switches per transfer, and the hardware is idle while
> the thread wakes up and prepares the next transfer.
>
> Start a request directly from the context of the caller if the channel
> is idle, otherwise queue it. The interrupt handler only schedules a BH
> work item, which processes the result of the transfer, starts the next
> transfer of the channel and completes the request after the lock has
> been released. A timer detects a lost interrupt after one second, as
> before. The status of the channel is not cleared before each transfer
> any more, as a channel does not recover from an error without a reset
> of the block anyway.
>
> Prepare up to two transfers per channel in slots, which contain the
> descriptor and the payload, so that the next transfer is started as
> soon as the previous one has finished, before its result is processed.
> The data is copied between the scatterlists and the bounce buffers with
> scatter walks. Requests whose length is not a multiple of the block
> size are rejected before they are queued.
>
> One lock protects all channels now. The hash channel still uses its
> kernel thread. The block is reset when the driver is removed or the
> probe fails, so that the hardware is stopped before the timer and the
> work item are cancelled, and a failed probe clears the global pointer
> to the device.
>
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
> ---
>  drivers/crypto/mxs-dcp.c | 586 ++++++++++++++++++++++++++-------------
>  1 file changed, 389 insertions(+), 197 deletions(-)
>
> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index 25d3e5c1862d..e029864bf5e6 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c
> @@ -15,6 +15,8 @@
>  #include <linux/platform_device.h>
>  #include <linux/stmp_device.h>
>  #include <linux/clk.h>
> +#include <linux/timer.h>
> +#include <linux/workqueue.h>
>  #include <soc/fsl/dcp.h>
>
>  #include <crypto/aes.h>
> @@ -28,6 +30,11 @@
>  #define DCP_BUF_SZ     PAGE_SIZE
>  #define DCP_SHA_PAY_SZ  64
>
> +/* Number of transfers prepared in advance for each channel. */
> +#define DCP_NR_SLOTS   2

why 2 here, I remember dcp support dymatic append new request.

> +
> +#define DCP_TIMEOUT    msecs_to_jiffies(1000)
> +

Need unit for macro

Frank
