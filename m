Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269543;
	b=Sw99KUxNDkpZsmFE5pEewhQriizdOi31cXT2c87olA6XZCArC1BVAPTDI9zndYB3hgm/
	 lFOKBK/c/O3rydkQXPTpPIwaLhfgxkMcRRHu7k/0NsbkLUQIS5Q2wTofBNbN94QkNLxlH
	 wudxeOzmqDx/YI0h+g1mIKk2xmun5tB0uJxF34CKMsP60iEsa1gr4/6jJ9FLlEK7DfVMp
	 Tr89vJlSN9+UckjtkO7U1CNTKDX17z21wIteB6bm4enb9cisvcsnfn0mL4IlD0Oezq2KP
	 h37K1dp5uiFkm9e1oLUXK5zOzMIUsMV90Ihg4Qufgz+aZHr9pHXLmX6bjGXyScWtHtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269543;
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
	bh=S+Dr9LSzk+SDMkasitmoCd5ZfMPW1JgRjyyYw7vmEBE=;
	b=wMZrzfQtxU1LwdPa3FUtS+bOTHGa2IZVNc5hD1S3s/EOTFxOv6Wdp8VXB9iqGfNmGpRZ
	 7PduypcxgpIYFaNoEVVjyGa/b6GIxBC5WvgzKO7Y4npA6IAsjLOzdKPElqF/xhWER6tl/
	 f9NmB6msDDRtfl6mAXc2eak9NmD243uxoPyYIp7KW42DYLD0DOiERCwWohV4lFVhOHL+Y
	 wpBo54aQChS0QKweBou688uCXU5qHhQ7Y21JydloXtehmnh6Ki8B+y+yi/uRnep5nGK3q
	 EXU5Er9nJe6lRT8Xpmk6EieK25xBdQtbuoGGEZ2FhfcKHUHZUMQFQd1TX1LV7B8QiTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fHzlNj64;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.7
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011007.outbound.protection.outlook.com [52.101.70.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B86F606A329;
	Mon, 14 Dec 2026 17:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B86F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fHzlNj64
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tpscYkLHMn4tUiKjOQG5i5oiPgZJQatBR8J6jeEi8SHpbvKrmh+r4wQ2f7xhdbZc51EI0l760bLiNhqPUgsMVjJB27RYL1VFCLPdpX9XkBqtLlq2YcLOkniIU5Q3pTRnePk6HprT4WhseEf1Jr3Wcg1WXN8tm7SKE2sy1vp5UniTPhKpZmKuu+id3+YPN7UWup0R8ypubQSi1uSrGIQ0DIxnfzUhLPh/5fQmNJcNNBDc1jH9lk+IVoynEl7Ts0ivhckT8TiKUEp0pjHM9lp3aKd6FlIbnkTOFBVIuafs9rVxISJN/Hl2sfX3L//F6XdIU1Njw3pj9mJToFMGaXgDkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S+Dr9LSzk+SDMkasitmoCd5ZfMPW1JgRjyyYw7vmEBE=;
 b=x0+4ELcaO2ZiRytsR/7xCtjlvs90hnlYzjsUbpLvT8CQGfBLyYCbIjyo/8VeJx/1IxUPFfgynjErhijpE5eJwAaiC2gVG0M2DFT3cpR4kk1XmecpkpKCKXmwFt+d6OQ2jMJpBiy6cFx0ji6B9snbAoAmERr8Qc9D+8B38DP/o0oeCIsebvLBnybZbyyQ6v8iapwk9VynjyztcPzcZiI2/0Rawl78wZC7z72Yij56LWulESnebA9NluZCnp+KGmikUNz7e0gijtpqhUkIw+ORaeAGDWH5r53fiBhEFSfsaTzaBGEIanOJrPWYdFcKaET/cm2Guo1NRxZoX9wnZjtfEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S+Dr9LSzk+SDMkasitmoCd5ZfMPW1JgRjyyYw7vmEBE=;
 b=fHzlNj64ZMaDm7mZQSXOdrRf/s0INim4izGqTwP7DcRJB0dMHkMxXeNAtBeXH8iORM1av6S9qKjvE8tCdLUSKYp6m+fFE1RSw63BWoPeJcVYSIQCZIUkqjUP60ZXQoeCSWqeR6da+K+Bcs47xKm3cTy9KdIW2JxJoBxgcMccnGfNna3+JNd3OtFwP7s88CEfYS7zfc88HLxhgqv7urOZpqKj+uGrwaAmXW6is/x//rGSqXw1vUuuNaUImb+sPPf73yxxQhaahaRifP8ofrU33b04ljhid2E5uxhWXN5zuVSFAS/HFNpFT1q1WpdGJ09RhN6XCdNsXdOW/85S99OrBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10796.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:32:18 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:32:16 +0000
Date: Mon, 14 Dec 2026 11:32:07 -0600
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
Subject: Re: [PATCH 3/6] crypto: mxs-dcp - Do not map the bounce buffers for
 each transfer
Message-ID: <ayAoFx4kz1K4yl2v@SMW015318>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
 <20261213231310.397182-4-tomaspaukrt@email.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213231310.397182-4-tomaspaukrt@email.cz>
X-ClientProxiedBy: SJ0PR03CA0166.namprd03.prod.outlook.com
 (2603:10b6:a03:338::21) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10796:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3b3a331b-edbf-4a26-a848-6d2f2b475707
request-id: f557cde7-8aa2-4f51-ff41-08df5a0832a3
X-MS-Office365-Filtering-Correlation-Id: f557cde7-8aa2-4f51-ff41-08df5a0832a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261026135527099003|261026140227099003|261021123027099003|261021135927099003|261021130227099003|261022075727099003|261022113327099003|261022115727099003|261022105027099003|261026121527099003|261028144727099003|261021133027099003|261021121427099003|261026130827099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	1q1b7pRz14rKfLbPATQD7Vzi9w25k/dlud4w4hngupIEQZBwpkkpzChSPsxb4KyY+dRn/3l5XZU97DiwTy22Sx5cwosEjI3DXO6SiIwcvcrs65+pONW4ZI1Z6JjNuPZVfZCjvVkTZtf2pKvgrv497BPfEer7GWxTKIntGz45FlYXDyB9sEKwjRmG7STi2tsC8zwYBlYTLdsuzxrExehb5K0sYnvTVIZB8YDuNk6BWfKSXU4NUWJ32kAHDq0kgi/NIKsFMx6uG5DmMh9CuNnjdd3iaTn0F2glct5DQP3ymCN2zDtWxoTBuD9hlC5CVs/3do2SNeeKcwIWZHp2/RIb/ThzvpPUg4ipLmaw8E7huxOATQmRjWuZNgEdre79KHZ4g1nu9Ld5afoYhTwlE2u3wMckbDHS1zxrPLHsFd1Aw/jpd+nZ6G2w+MFgHZmVtBe/+3j+1pwxTvBv7bhcwQXDYBBsBUe6sQA8guYJnvTlFZCP+K2wqP1VHD+UjZYSmEg+F5klh/2RQvR1xrGojSwlL3xrqi0Gy/h7xWGkqjp+K6BgATX/11KcWjd2vVH0AHTIRZn0PAbTGnmCRl2opS1xAvM2UZDezzBzF6VKZqNqE/gUMgOfxBxQgXaPtRNTCJWVlgcj3sYEbebq52s1FVEczJyFU+FtXGM9vVE6IMIsiI8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261026135527099003)(261026140227099003)(261021123027099003)(261021135927099003)(261021130227099003)(261022075727099003)(261022113327099003)(261022115727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021133027099003)(261021121427099003)(261026130827099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fTFjRUtf96+Lwzl2BTECGpyJGqXjjzDDO1+eYbPCYGeX11yey2gcwHwsYLnV?=
 =?us-ascii?Q?RsyF4HSDSCNQanlj4nO70YUMoABSiYDurcNtf12E2EMFNlJEDkvQDn+RTPpU?=
 =?us-ascii?Q?hGvOSekDinR3m965P3JIUxljM8JhGfQX9eQ8byv67VLZZ8KqmuMwwt28P2HF?=
 =?us-ascii?Q?yMrC+5rNtRfAsHMwL35XoKfgdmvsXEnOzkpAAxnlNYSWOcE2UqnDW9X2BQwy?=
 =?us-ascii?Q?mPPVmFW0LVw7khfOgp06cD0cTygC/PgsbRwmIVUODQ5jvaq6SWQ4LLlfOehr?=
 =?us-ascii?Q?dfPNsT41w77DuO875h2KMkzxTQHU61ZozYxbibBjp6tB3Mzep9/Jeq6gATON?=
 =?us-ascii?Q?9yt+jOC+rU6ctRAKT+N6pOvF3oU0hwyrK9NDXw7+DSi2lue9uX26N9peksba?=
 =?us-ascii?Q?Kp8Sua9C90J+pfTpMfQW7daUbA2KxLyIXVNh4qhk7vik90OOgvDqvwJxwJHq?=
 =?us-ascii?Q?lpYxHMREAZDcBefwZvwIUIXEglOi9EWBA8OSO2w28WCaE60l6vsUqgfsheNT?=
 =?us-ascii?Q?Wfeu7eODXiBu4lDtbAlnicLja3s47EEM6yJchyhu0qMLhfppkXxBBdEY7cVl?=
 =?us-ascii?Q?8PqvaaP29NRSeu8c/KkczOJC/l/c6jGn2YdLyY2bZLOy+ThWzmqPhsLrt8qJ?=
 =?us-ascii?Q?qAGG4QmRacnJcLja4bmfIhkZsftxUoZcCZH8Lf4L8KMSsEDOjK0PN/Qt6kUW?=
 =?us-ascii?Q?EzVDEbBCgxYC0LJv4DVEdb7mSzodLlomO0/e2CUiMhD0bMP7kCekJanRJ3/l?=
 =?us-ascii?Q?6rZBW6xNAWHVgyw/G2kmyUzyfeGQq5L5KR3UwtrpiaHAHohLnjxC3fTSPskh?=
 =?us-ascii?Q?e/8rh0VBVN73NVfy86B9Vj8YNajoJ0BaMEvbvJW4x4+IQjUqCwCasbrg2AfU?=
 =?us-ascii?Q?Geb9Q7aPlekgpShG+jg5OvG3+JJGLV1+T44HZlEZoLixrCwkbSXdxrjkP0V7?=
 =?us-ascii?Q?lVA4xfts3VJJC3sS73UNT+dGg76B0wybKi+JaQkqdAIj2VGRBPkQVjsqHbHL?=
 =?us-ascii?Q?wUkWsgMhri0l3DJ3EfBwsy/O9B9JzxQGqSXMVAUEox4IlJCCloBrUwagyaub?=
 =?us-ascii?Q?/N9o0x6V8/lsJhxhRc/13/HNG99qPseT2K3QDkA5jOXzuZM2AUjja8YusndO?=
 =?us-ascii?Q?4Y53JTVOGZ7sQYyuEAj3P4e6cnQ7RZl9xIFwxNiwcuCBr2UTWxhJiBngY+bP?=
 =?us-ascii?Q?LOzTHDY6nurS20JMeoAIZuj2H51xMpAcUSmqpI3kEnB1Xes1W+Z/YCNCpAqb?=
 =?us-ascii?Q?oaLUy8PNpred3mWdztX0TG55/ZzqWNxtSZZ0aHikHHlTu8QS3wYamLDJZk/3?=
 =?us-ascii?Q?/o3b2QGJaUETVrOzzCO8sM+C8H/+LrCjv3sWI742ZVuxFd9tYE79fuV9WQwl?=
 =?us-ascii?Q?UFtt31KLAAQ2jv1oo3oQn8vTqUFj1Vz4ubFp3YcHgiipCc7M5Z2nd1R3wZie?=
 =?us-ascii?Q?HRNuqpXqnPR9er20XhPG9g3ydZ7ZsaCsf73xucNNifWyxA2E5Khv37DLyBPs?=
 =?us-ascii?Q?riKdzp1Ui11OPYHQtEpw+DqZR9kUIBiBtkp/xUhmLWgnwfugGFUVTAlJ6L0b?=
 =?us-ascii?Q?yKtOq1FZUI5XoiBNPS8Af70Q6siinDiFbNnOoH2Sl7GRXKv7vDQFIcYyGNll?=
 =?us-ascii?Q?l/dfsDqOuVTzALeSLEp12QPql81sUTOpo1zHLSSvsuvcU6zRwopBVbzNx401?=
 =?us-ascii?Q?aQyrowqrsQN21cK/cydGdMoCVOaGSkefmipAmivver84XupBkSYe4l6jxvnm?=
 =?us-ascii?Q?l0oqxN1kEbl8V7nQyW6/Tdko6R/Q0G0kLZNcT9PL8ILm7OLdlger?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f557cde7-8aa2-4f51-ff41-08df5a0832a3
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:32:16.7125
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WQ0mFzZ8TEKohayQ4QURQvGbyXfRGdXiTe62+7oGrbiGimnixUA7HN3Jej58XuXQZ182tpMjCXwzx5f9G6K8g/+555i9U0w16ZoJRCqS1gzz+cBJhKOx67Ye+hu7tBYc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10796

On Mon, Dec 14, 2026 at 12:11:29AM +0100, Tomas Paukrt wrote:
> [You don't often get email from tomaspaukrt@email.cz. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> The descriptor, the payload and the bounce buffers are mapped and
> unmapped for each transfer, so the cache lines of the whole 4 KB bounce
> buffers are cleaned or invalidated for every transfer, even if only a
> single block is processed.

Suppose have performance by this patch. Can you put some test data here?

Frank
>
> Allocate the descriptors, the payloads and the input buffers, which the
> CPU mostly writes, as coherent memory. As reading uncached memory is
> slow, allocate the output buffer of the AES channel once as non-coherent
> memory, which is synchronized for the length of each transfer only, and
> copy the digest from the coherent memory at once.
>
> This also removes the error handling of the mappings and the manual
> alignment of the coherent block.
>
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
> ---
>  drivers/crypto/mxs-dcp.c | 136 +++++++++++++++------------------------
>  1 file changed, 52 insertions(+), 84 deletions(-)
>
> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index 0034be2be359..25d3e5c1862d 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c
> @@ -28,8 +28,6 @@
>  #define DCP_BUF_SZ     PAGE_SIZE
>  #define DCP_SHA_PAY_SZ  64
>
> -#define DCP_ALIGNMENT  64
> -
>  /*
>   * Null hashes to align with hw behavior on imx6sl and ull
>   * these are flipped for consistency with hw output
> @@ -59,7 +57,6 @@ struct dcp_dma_desc {
>  /* Coherent aligned block for bounce buffering. */
>  struct dcp_coherent_block {
>         uint8_t                 aes_in_buf[DCP_BUF_SZ];
> -       uint8_t                 aes_out_buf[DCP_BUF_SZ];
>         uint8_t                 sha_in_buf[DCP_BUF_SZ];
>         uint8_t                 sha_out_buf[DCP_SHA_PAY_SZ];
>
> @@ -75,6 +72,9 @@ struct dcp {
>         uint32_t                        caps;
>
>         struct dcp_coherent_block       *coh;
> +       dma_addr_t                      coh_phys;
> +       uint8_t                         *aes_out_buf;
> +       dma_addr_t                      aes_out_phys;
>
>         struct completion               completion[DCP_MAX_CHANS];
>         spinlock_t                      lock[DCP_MAX_CHANS];
> @@ -173,20 +173,19 @@ static struct dcp *global_sdcp;
>
>  #define MXS_DCP_CONTROL1_KEY_SELECT_SHIFT      8
>
> +/* DMA address of a member of the coherent block. */
> +static dma_addr_t dcp_phys(struct dcp *sdcp, void *p)
> +{
> +       return sdcp->coh_phys + ((uint8_t *)p - (uint8_t *)sdcp->coh);
> +}
> +
>  static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
>  {
> -       int dma_err;
>         struct dcp *sdcp = global_sdcp;
>         const int chan = actx->chan;
>         uint32_t stat;
>         unsigned long ret;
>         struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
> -       dma_addr_t desc_phys = dma_map_single(sdcp->dev, desc, sizeof(*desc),
> -                                             DMA_TO_DEVICE);
> -
> -       dma_err = dma_mapping_error(sdcp->dev, desc_phys);
> -       if (dma_err)
> -               return dma_err;
>
>         reinit_completion(&sdcp->completion[chan]);
>
> @@ -194,7 +193,7 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
>         writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(chan));
>
>         /* Load the DMA descriptor. */
> -       writel(desc_phys, sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
> +       writel(dcp_phys(sdcp, desc), sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
>
>         /* Increment the semaphore to start the DMA transfer. */
>         writel(1, sdcp->base + MXS_DCP_CH_N_SEMA(chan));
> @@ -214,8 +213,6 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
>                 return -EINVAL;
>         }
>
> -       dma_unmap_single(sdcp->dev, desc_phys, sizeof(*desc), DMA_TO_DEVICE);
> -
>         return 0;
>  }
>
> @@ -225,7 +222,7 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
>  static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
>                            struct skcipher_request *req, int init)
>  {
> -       dma_addr_t key_phys, src_phys, dst_phys;
> +       dma_addr_t key_phys;
>         struct dcp *sdcp = global_sdcp;
>         struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
>         struct dcp_aes_req_ctx *rctx = skcipher_request_ctx(req);
> @@ -233,31 +230,13 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
>         int ret;
>
>         if (key_referenced)
> -               key_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_key + AES_KEYSIZE_128,
> -                                         AES_KEYSIZE_128, DMA_TO_DEVICE);
> +               key_phys = dcp_phys(sdcp, sdcp->coh->aes_key + AES_KEYSIZE_128);
>         else
> -               key_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_key,
> -                                         2 * AES_KEYSIZE_128, DMA_TO_DEVICE);
> -       ret = dma_mapping_error(sdcp->dev, key_phys);
> -       if (ret)
> -               return ret;
> -
> -       src_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_in_buf,
> -                                 DCP_BUF_SZ, DMA_TO_DEVICE);
> -       ret = dma_mapping_error(sdcp->dev, src_phys);
> -       if (ret)
> -               goto err_src;
> -
> -       dst_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_out_buf,
> -                                 DCP_BUF_SZ, DMA_FROM_DEVICE);
> -       ret = dma_mapping_error(sdcp->dev, dst_phys);
> -       if (ret)
> -               goto err_dst;
> +               key_phys = dcp_phys(sdcp, sdcp->coh->aes_key);
>
>         if (actx->fill % AES_BLOCK_SIZE) {
>                 dev_err(sdcp->dev, "Invalid block size!\n");
> -               ret = -EINVAL;
> -               goto aes_done_run;
> +               return -EINVAL;
>         }
>
>         /* Fill in the DMA descriptor. */
> @@ -288,25 +267,21 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
>                 desc->control1 |= sdcp->coh->aes_key[0] << MXS_DCP_CONTROL1_KEY_SELECT_SHIFT;
>
>         desc->next_cmd_addr = 0;
> -       desc->source = src_phys;
> -       desc->destination = dst_phys;
> +       desc->source = dcp_phys(sdcp, sdcp->coh->aes_in_buf);
> +       desc->destination = sdcp->aes_out_phys;
>         desc->size = actx->fill;
>         desc->payload = key_phys;
>         desc->status = 0;
>
> +       /* Only the used part of the output buffer is synchronized. */
> +       dma_sync_single_for_device(sdcp->dev, sdcp->aes_out_phys, actx->fill,
> +                                  DMA_FROM_DEVICE);
> +
>         ret = mxs_dcp_start_dma(actx);
>
> -aes_done_run:
> -       dma_unmap_single(sdcp->dev, dst_phys, DCP_BUF_SZ, DMA_FROM_DEVICE);
> -err_dst:
> -       dma_unmap_single(sdcp->dev, src_phys, DCP_BUF_SZ, DMA_TO_DEVICE);
> -err_src:
> -       if (key_referenced)
> -               dma_unmap_single(sdcp->dev, key_phys, AES_KEYSIZE_128,
> -                                DMA_TO_DEVICE);
> -       else
> -               dma_unmap_single(sdcp->dev, key_phys, 2 * AES_KEYSIZE_128,
> -                                DMA_TO_DEVICE);
> +       dma_sync_single_for_cpu(sdcp->dev, sdcp->aes_out_phys, actx->fill,
> +                               DMA_FROM_DEVICE);
> +
>         return ret;
>  }
>
> @@ -324,7 +299,7 @@ static int mxs_dcp_aes_block_crypt(struct crypto_async_request *arq)
>
>         const int out_off = DCP_BUF_SZ;
>         uint8_t *in_buf = sdcp->coh->aes_in_buf;
> -       uint8_t *out_buf = sdcp->coh->aes_out_buf;
> +       uint8_t *out_buf = sdcp->aes_out_buf;
>
>         uint32_t dst_off = 0;
>         uint8_t *src_buf = NULL;
> @@ -607,21 +582,12 @@ static int mxs_dcp_paes_init_tfm(struct crypto_skcipher *tfm)
>  static int mxs_dcp_run_sha(struct ahash_request *req)
>  {
>         struct dcp *sdcp = global_sdcp;
> -       int ret;
>
>         struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
>         struct dcp_async_ctx *actx = crypto_ahash_ctx(tfm);
>         struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
>         struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
>
> -       dma_addr_t digest_phys = 0;
> -       dma_addr_t buf_phys = dma_map_single(sdcp->dev, sdcp->coh->sha_in_buf,
> -                                            DCP_BUF_SZ, DMA_TO_DEVICE);
> -
> -       ret = dma_mapping_error(sdcp->dev, buf_phys);
> -       if (ret)
> -               return ret;
> -
>         /* Fill in the DMA descriptor. */
>         desc->control0 = MXS_DCP_CONTROL0_DECR_SEMAPHORE |
>                     MXS_DCP_CONTROL0_INTERRUPT |
> @@ -631,7 +597,7 @@ static int mxs_dcp_run_sha(struct ahash_request *req)
>
>         desc->control1 = actx->alg;
>         desc->next_cmd_addr = 0;
> -       desc->source = buf_phys;
> +       desc->source = dcp_phys(sdcp, sdcp->coh->sha_in_buf);
>         desc->destination = 0;
>         desc->size = actx->fill;
>         desc->payload = 0;
> @@ -646,32 +612,16 @@ static int mxs_dcp_run_sha(struct ahash_request *req)
>                         (actx->alg == MXS_DCP_CONTROL1_HASH_SELECT_SHA1) ?
>                         sha1_null_hash : sha256_null_hash;
>                 memcpy(sdcp->coh->sha_out_buf, sha_buf, halg->digestsize);
> -               ret = 0;
> -               goto done_run;
> +               return 0;
>         }
>
>         /* Set HASH_TERM bit for last transfer block. */
>         if (rctx->fini) {
> -               digest_phys = dma_map_single(sdcp->dev, sdcp->coh->sha_out_buf,
> -                                            DCP_SHA_PAY_SZ, DMA_FROM_DEVICE);
> -               ret = dma_mapping_error(sdcp->dev, digest_phys);
> -               if (ret)
> -                       goto done_run;
> -
>                 desc->control0 |= MXS_DCP_CONTROL0_HASH_TERM;
> -               desc->payload = digest_phys;
> +               desc->payload = dcp_phys(sdcp, sdcp->coh->sha_out_buf);
>         }
>
> -       ret = mxs_dcp_start_dma(actx);
> -
> -       if (rctx->fini)
> -               dma_unmap_single(sdcp->dev, digest_phys, DCP_SHA_PAY_SZ,
> -                                DMA_FROM_DEVICE);
> -
> -done_run:
> -       dma_unmap_single(sdcp->dev, buf_phys, DCP_BUF_SZ, DMA_TO_DEVICE);
> -
> -       return ret;
> +       return mxs_dcp_start_dma(actx);
>  }
>
>  static int dcp_sha_req_to_buf(struct crypto_async_request *arq)
> @@ -685,7 +635,7 @@ static int dcp_sha_req_to_buf(struct crypto_async_request *arq)
>         struct hash_alg_common *halg = crypto_hash_alg_common(tfm);
>
>         uint8_t *in_buf = sdcp->coh->sha_in_buf;
> -       uint8_t *out_buf = sdcp->coh->sha_out_buf;
> +       uint8_t digest[SHA256_DIGEST_SIZE];
>
>         struct scatterlist *src;
>
> @@ -739,8 +689,9 @@ static int dcp_sha_req_to_buf(struct crypto_async_request *arq)
>                 actx->fill = 0;
>
>                 /* For some reason the result is flipped */
> +               memcpy(digest, sdcp->coh->sha_out_buf, halg->digestsize);
>                 for (i = 0; i < halg->digestsize; i++)
> -                       req->result[i] = out_buf[halg->digestsize - i - 1];
> +                       req->result[i] = digest[halg->digestsize - i - 1];
>         }
>
>         return 0;
> @@ -1066,6 +1017,15 @@ static irqreturn_t mxs_dcp_irq(int irq, void *context)
>         return IRQ_HANDLED;
>  }
>
> +static void mxs_dcp_free_out_buf(void *data)
> +{
> +       struct dcp *sdcp = data;
> +
> +       dma_free_noncoherent(sdcp->dev, DCP_BUF_SZ,
> +                            sdcp->aes_out_buf, sdcp->aes_out_phys,
> +                            DMA_FROM_DEVICE);
> +}
> +
>  static int mxs_dcp_probe(struct platform_device *pdev)
>  {
>         struct device *dev = &pdev->dev;
> @@ -1107,13 +1067,21 @@ static int mxs_dcp_probe(struct platform_device *pdev)
>                 return ret;
>
>         /* Allocate coherent helper block. */
> -       sdcp->coh = devm_kzalloc(dev, sizeof(*sdcp->coh) + DCP_ALIGNMENT,
> -                                  GFP_KERNEL);
> +       sdcp->coh = dmam_alloc_coherent(dev, sizeof(*sdcp->coh),
> +                                       &sdcp->coh_phys, GFP_KERNEL);
>         if (!sdcp->coh)
>                 return -ENOMEM;
>
> -       /* Re-align the structure so it fits the DCP constraints. */
> -       sdcp->coh = PTR_ALIGN(sdcp->coh, DCP_ALIGNMENT);
> +       /* The output buffer is synchronized for each transfer. */
> +       sdcp->aes_out_buf = dma_alloc_noncoherent(dev, DCP_BUF_SZ,
> +                                                 &sdcp->aes_out_phys,
> +                                                 DMA_FROM_DEVICE, GFP_KERNEL);
> +       if (!sdcp->aes_out_buf)
> +               return -ENOMEM;
> +
> +       ret = devm_add_action_or_reset(dev, mxs_dcp_free_out_buf, sdcp);
> +       if (ret)
> +               return ret;
>
>         /* DCP clock is optional, only used on some SOCs */
>         sdcp->dcp_clk = devm_clk_get_optional_enabled(dev, "dcp");
> --
> 2.43.0
>
>
